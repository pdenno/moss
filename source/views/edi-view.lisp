
(in-package :views)

;;; Purpose: Present EDIFACT directory structure .
;;;         (edi-view.lisp is a misnomer since this isn't for X12, etc.)

#|
  TODO: 
    1) Why not leave multiple expansions open?
    2) Consider transforming text that has '-' style bullets in edifact-msg-pos.description 
       into html. ... and getting rid of all the spaces.
    3) Need descriptions on segments: "Function: ..."
|#

(defun url-edifact-msg (msg-name &key override-with-moss)
  "Return anchored text to the URL to the message for argument MSG-NAME, a string.
   When :override-with-moss is T and a MOSS message by that name exits, 
   return the URL to that message instead."
  (if (and override-with-moss
	   (gethash (kintern msg-name) readers::*container-plans*))
      (format nil "<a href='/moss/moss-views/msg-view?msg=~A'>~A</a>" msg-name msg-name)
      (format nil "<a href='/moss/edi-view/edifact-msg?msg=~A'>~A</a>" msg-name msg-name)))

;;;===========================================
;;; Index View : Prefix "/moss/edi-view/"
;;;===========================================
(defun edifact-index-dsp ()
  (with-trie-db (:edifact)
    (app-page-wrapper (:view "EDIFACT Views" :menu (sidebox-menu '(:root :reference-views :edi-view)))
      (:h1 "EDIFACT Messages used in MOSS")
      (edifact-index-table))))

(defun edifact-index-table ()
  "Present a list of the messages the project uses."
  (with-html-output (*standard-output*)
    (:b "EDIFACT data on this site is from directory version D.05B.")(:br)
    (:table :border 0 :cellpadding 2 :cellspacing 0
     (htm	    
       (loop for msg in (sort (mapcar #'second (trie-query-all '(msg ?x)))
			      #'string< :key #'string)
	     for msg-title = (third (trie-query `(msg.name ,msg ?title))) do
	     (htm
	      (:tr 
	       (:td :align "right" (:a :href (format nil "edi-view/edifact-msg?msg=~A" msg) (str msg)))
	       (:td (str msg-title))
	       (:td (str (if-bind (equiv (mapcar #'second (trie-query-all `(x12-edifact ?x12 ,msg))))
			    (format nil "&nbsp;(X12 ~{~A~^, ~})" equiv)
			    "&nbsp;--"))))))))))

;;;=================================================================
;;; Message : Prefix /moss/edi-view/edifact-msg?msg=CUSCAR&pos=30
;;;=================================================================
(defun edifact-msg-structure-dsp ()
  (with-trie-db (:edifact)
    (when-bind (msg (kintern (safe-get-parameter "msg")))
      (app-page-wrapper (:view (format nil "~A message" msg)
			       :menu (sidebox-menu '(:root :reference-views :edi-view)
						   :leaf (safe-leaf msg)))
	(let ((expand-pos (when-bind (pos (safe-get-parameter "pos")) (read-from-string pos))))
	  (with-html-output (*standard-output*)
	    (:h1 (str (format nil "EDIFACT Message ~A <br/> ~A" 
			      msg (third (trie-query `(msg.name ,msg ?name))))))
	    (:h2 "Purpose")
	    (str (third (trie-query `(functional-text ,msg ?text))))
	    ;;(:h2 "Field of Application") ; boring..
	    ;;(str (third (trie-query `(application-text ,msg ?text))))
	    (:h2 "Principles")
	    (str (third (trie-query `(principles-text ,msg ?text))))
	    (:h2 "Message Structure")
	    (:table :border 0 :cellpadding 2 :cellspacing 1 
		    (htm
		     (loop for pos from 10 by 10 
			   if (edifact-seg-p msg pos)
			   do (edifact-msg-detail :segment msg pos (equal pos expand-pos))
			   else if (edifact-group-p msg pos)
			   do (edifact-msg-detail :group msg pos (equal pos expand-pos))
			   else return nil)))))))))

  
(defmethod edifact-msg-detail ((detail (eql :segment)) msg pos expand-p)
  (with-html-output (*standard-output*)
    (lt-bind (?seg-name ?seg-title ?card ?status ?desc)
	     `(and (msg-pos.segment ,msg ,pos ?seg-name)
		   (msg-pos.segment-title ,msg ,pos ?seg-title)
		   (segment.cardinality ,msg ,pos ?card)
		   (segment.status ,msg ,pos ?status)
		   (msg-pos.description ,msg ,pos ?desc))
     (htm
      (:tr 
       (:td (:a :name (format nil "~A" pos)
		:href (format nil "edifact-msg?msg=~A&pos=~A#~A" msg pos pos)
		(str (format nil "~4,'0D" pos)))) ; pos 
       ;; 2007-10-31 POD next was "edifact-seg?msg=~A&seg=~A" why?
       (:td (:a :href (format nil "edifact-seg?seg=~A" ?seg-name) (str ?seg-name))) 
       (:td :colspan 2 (str ?seg-title))
       (:td (str ?status))
       (:td (str ?card))
       (:td :align "right" (:tt (:strong (str (edifact-nesting-chars msg pos)))))))
       (when expand-p
	   (htm (:tr (:td "") (:td "") (:td (:hr)))
		(:tr (:td "") (:td "")
		     (:td (str 
			   (format nil "Segment ~A ~A:<br/>~A.<br/> ~A" 
				   pos ?seg-name (nested-in-groups msg pos) (trim ?desc)))))
		(:tr (:td "") (:td "")
		     (:td (:a :href (format nil "edifact-msg?msg=~A#~A" msg pos) 
			      (:img :src "/moss/image/remove22.png"))))
		(:tr (:td "") (:td "") (:td (:hr))))))))

(defmethod edifact-msg-detail ((detail (eql :group)) msg pos expand-p)
  (with-html-output (*standard-output*)
    (lt-bind (?gnum ?desc ?status ?card)
      `(and 
	(segment-group.pos ,msg ?gnum ,pos)
	(segment-group.description ,msg ?gnum ?desc)
	(segment-group.cardinality ,msg ?gnum ?card)
	(segment-group.status ,msg ?num ?status))
      (htm
       (:tr (:td " "))
       (:tr (:td " "))
       (:tr
	(:td (:a :name (format nil "~A" pos)
		 :href (format nil "edifact-msg?msg=~A&pos=~A#~A" msg pos pos)
		 (str (format nil "~4,'0D" pos)))) ; pos 
	(:td (:hr)) ; seg-name
	;; segment-title colspans these 2:
	(:td :align "center" (:strong (str (format nil "Segment Group ~A" ?gnum))))
	(:td #|:width "10%"|# (:hr))

	(:td (str ?status))
	(:td (str ?card))
	(:td :align "right" (:tt (:strong (str (edifact-nesting-chars msg pos)))))))
      (when expand-p
	(htm (:tr (:td "") (:td "") (:td (:hr)))
	     (:tr (:td "") (:td "")
		  (:td (str (format nil "Segment Group ~A:<br/>~A.<br/> ~A" 
				    ?gnum (nested-in-groups msg pos) ?desc))))
	     (:tr (:td "") (:td "") (:td (:a :href (format nil "edifact-msg?msg=~A#~A" msg pos) 
					     (:img :src "/moss/image/remove22.png"))))
	     (:tr (:td "") (:td "") (:td (:hr))))))))

;;;  2007-10-31 POD next was "edifact-seg?msg=~A&seg=~A" why?
;;;=================================================================
;;; Segment : Prefix /moss/edi-view/edifact-seg?seg=PAC
;;;=================================================================
(defun edifact-segment-dsp ()
  (with-trie-db (:edifact)
    (when-bind (tag (kintern (safe-get-parameter "seg")))
      (app-page-wrapper (:view (format nil "Segment ~A" tag)
				:menu (sidebox-menu '(:root :reference-views :edi-view)
						    :leaf (safe-leaf (format nil "Segment ~A" tag))))
	(let ((expand-pos (if-bind (p (safe-get-parameter "pos")) (read-from-string p) -1))
	      (expand-elem (when-bind (e (safe-get-parameter "elem")) (read-from-string e))))
	  (with-html-output (*standard-output*)
	    (:h3 (str (format nil "EDIFACT Segment ~A - ~A" 
			      tag (third (trie-query `(segment.name ,tag ?name))))))
	    (:strong "Purpose: ")
	    (str (third (trie-query `(segment.description ,tag ?text))))
	    (:p)
	    (:table :border 0 :cellpadding 2 :cellspacing 1 
		    (htm
		     (loop for pos from 10 by 10 
			   if (edifact-elem-p tag pos)
			   do (edifact-seg-detail :elem tag pos (= pos expand-pos))
			   else if (edifact-composite-p tag pos)
			   do (edifact-seg-detail :composite tag pos (= pos expand-pos)
						  :expand-elem expand-elem)
			   else return nil)))))))))
  
(defgeneric edifact-seg-detail (type seg pos expand-p  &key &allow-other-keys))

(defmethod edifact-seg-detail ((detail (eql :elem)) seg pos expand-p &key)
  (with-html-output (*standard-output*)
    (lt-bind (?elem ?elem-title ?card ?status ?desc ?form)
       `(and (segment-pos.element ,seg ,pos ?elem)
	     (element.name ?elem ?elem-title)
	     (segment-pos.cardinality ,seg ,pos ?card)
	     (segment-pos.status ,seg ,pos ?status)
	     (segment-pos.format ,seg ,pos ?form)
	     (element.description ?elem ?desc))
     (htm
      (:tr 
       (:td (:a :name (format nil "~A" pos)
		:href (format nil "edifact-seg?seg=~A&pos=~A#~A" seg pos pos)
		(str (format nil "~4,'0D" pos)))) ; pos 
       (:td (:a :href (format nil "edifact-seg?seg=~A&pos=~A#~A" seg pos pos) (str ?elem)))
       (:td :colspan 2 (str ?elem-title))
       (:td (str ?status))
       (:td (str ?card))
       (:td (str ?form)))
       (when expand-p
	 (expand-elem seg pos ?elem (trim ?desc)))))))



;;; POD This needs to include desc and any notes. 
;;; And it ought to be more self-contained (fewer args). 
(defun expand-elem (seg pos elem name)
  "Write the html for an expanded element description." 
  (with-html-output (*standard-output*)
    (let ((desc (trim (third (trie-query `(element.description ,elem ?desc)))))
	  (notes (third (trie-query `(element.note ,elem ?note)))))
      (htm (:tr (:td "") (:td "") (:td (:hr)))
	   (:tr (:td "") (:td "")
		(:td (str (format nil "Element ~A:<br/> ~A<br/>~A~A" 
				  elem 
				  name
				  (if (equal name desc) "" desc)
				  (if notes (strcat "<br/>Notes: " (trim notes)) "")))))
	   (when (trie-query `(element.code-value-name ,elem ?cval ?name))
	     (htm
	      (:tr (:td "") (:td "")
		   (:td (:a :href (format nil "edifact-code?elem=~A" elem)
			    "Code Values")))))
	   (:tr (:td "") (:td "")
		;; 2007-10-31 POD next was "edifact-seg?msg=~A&seg=~A" why?
		(:td (:a :href (format nil "edifact-seg?seg=~A#~A" seg pos)
			 (:img :src "/moss/image/remove22.png"))))
	   (:tr (:td "") (:td "") (:td (:hr)))))))

(defmethod edifact-seg-detail ((detail (eql :composite)) seg pos expand-p &key expand-elem)
  (with-html-output (*standard-output*)
    (lt-bind (?celem ?celem-title ?card ?status ?desc)
       `(and (segment-pos.composite ,seg ,pos ?celem)
	     (element.name ?celem ?celem-title)
	     (segment-pos.cardinality ,seg ,pos ?card)
	     (segment-pos.status ,seg ,pos ?status)
	     (composite.description ?celem ?desc))
     (htm
      (:tr 
       ;; 2007-10-31 POD next was "edifact-seg?msg=~A&seg=~A" why?
       (:td (:a :name (format nil "~A" pos)
		:href (format nil "edifact-seg?seg=~A&pos=~A#~A" seg pos pos)
		(str (format nil "~4,'0D" pos)))) ; pos 
       (:td (:a :href (format nil "edifact-seg?seg=~A&elem=~A" seg ?celem) (str ?celem)))
       (:td :colspan 2 (str ?celem-title))
       (:td (str ?status))
       (:td (str ?card)))
      (loop for i from 1 
	    while (trie-query `(segment-composite-i.subelement ,seg ,pos ,i ?sub)) do
	    (lt-bind (?sub ?title ?status ?format)
	       `(and (segment-composite-i.subelement ,seg ,pos ,i ?sub)
		     (element.name ?sub ?title)
		     (segment-composite-i.status ,seg ,pos ,i ?sub ?status)
		     (segment-composite-i.format ,seg ,pos ,i ?sub ?format))
		 (htm ;; POD NEXT Need to check for an elem parameter and expand inside of here.
		  (:tr (:td " ")
		       ;; 2007-10-31 POD next was "edifact-seg?msg=~A&seg=~A" why?
		       (:td (:a :href (format nil "edifact-seg?seg=~A&elem=~A" seg ?sub)
				(str ?sub)))
		       (:td :colspan 2 (str ?title))
		       (:td (str ?status))
		       (:td "")
		       (:td (str ?format))))
		 (when (eql ?sub expand-elem)
		   (expand-elem seg pos ?sub (trim ?title)))))
       (when expand-p ;; This expands the composite element, putting stuff below all its elements.
	   (htm (:tr (:td "") (:td "") (:td (:hr)))
		(:tr (:td "") (:td "")
		     (:td (str (format nil "Element ~A:<br/> ~A" ?celem (trim ?desc)))))
		(:tr (:td "") (:td "")
		     ;; 2007-10-31 POD next was "edifact-seg?msg=~A&seg=~A" why?
		     (:td (:a :href (format nil "edifact-seg?seg=~A#~A" seg pos)
			      (:img :src "/moss/image/remove22.png"))))
		(:tr (:td "") (:td "") (:td (:hr)))))))))

;;;===============================================================================
;;; Code Values : Prefix /moss/edi-view/edifact-code?elem=1507
;;;===============================================================================
(defun edifact-code-dsp ()
  (with-trie-db (:edifact)
    (when-bind (elem (when-bind (e (safe-get-parameter "elem")) (read-from-string e)))
      (app-page-wrapper (:view (format nil "Element ~A Code" elem)
				:menu (sidebox-menu '(:root :reference-views :edi-view)
						    :leaf (safe-leaf (format nil "Code for ~A" elem))))
	(lt-bind (?name ?format) 
	    `(and (element.name ,elem ?name)
	      (element.format ,elem ?format))
	  (with-html-output (*standard-output*)
	    (:h3 (str (format nil "EDIFACT Element ~A Code Values" elem)))
	    (htm (:p) (str (format nil "Description: ~A" ?name))
		 (:br) (str (format nil "Format: ~A" ?format)) (:p)
		 (when-bind (?change-status 
			     (third (trie-query `(element.change-status ,elem ?change-status))))
		   (htm (:p) (str (format nil "Change Status: ~A" ?change-status))))
		 (when-bind (?note
			     (third (trie-query `(element.note ,elem ?note))))
		   (htm (:p) (str (format nil "Note: ~A" ?note)))))))
	(let ((cvals
	       (lt-query (?code-val ?name ?desc)
			 `(and 
			   (element.code-value-name ,elem ?code-val ?name)
			   (element.code-value-description ,elem ?code-val ?desc)))))
	  (setf cvals (sort cvals #'(lambda (x y)
				      (cond ((or (and (stringp x) (stringp y))
						 (and (symbolp x) (symbolp y)))
					     (string< x y))
					    ((and (numberp x) (numberp y))
					     (< x y))
					    (t (if (numberp x) x y)))) :key #'car))
	  (htm
	   (:table :border 0 :cellpadding 2 :cellspacing 1 
		   (htm
		    (loop for (cvalue name desc) in cvals
			  do
			  (with-html-output (*standard-output*)
			    (:tr (:td (str (format nil "~A" cvalue)))
				 (:td (str name)) 
				 (:td (str desc)))))))))))))
  
;;;=====================================
;;; Utilities
;;;=====================================
(defun edifact-nesting-chars (msg pos)
  (let ((chars (or (fourth (trie-query `(msg-pos.depth-string ,msg ,pos ?string))) "")))
    (when (and (not (zerop (length chars)))
	       (char= #\+ (char chars 0)))
      (loop for i from (length chars) to 8 do (setf chars (strcat "-" chars))))
    chars))

(defun nested-in-groups (msg pos)
  "Return a string for presentation describing the nesting of sequence-num POS in message MSG."
  (let ((nesting 
	 (sort 
	  (mapcar #'fourth 
		  (trie-query-all 
		   `(nested-in ,msg ,pos ?group))) #'<)))
    (if nesting
	(format nil "Nested in Segment Group~:[~;s~] ~{~a~^,~}" (cdr nesting) nesting)
	"Not nested")))

