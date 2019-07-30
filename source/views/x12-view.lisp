
(in-package :views)

;;; Purpose: Present X12 directory structure.

(defparameter *cbp-numbering-p* nil)

(defparameter *cbp-numbering*  
  '((100 . 30) (200 . 40) (400 . 50) (600 . 60) (700 . 70) (800 . 80) (850 . 90) (1000 . 100)
    (1100 . 110) (1200 . 120) (1230 . 130) (1250 . 140) (1260 . 150) (1300 . 160) (1350 . 170)
    (1500 . 180) (1550 . 181) (1570 . 182) (1600 . 190) (1650 . 200) (1660 . 210) (2000 . 220)
    ;; segment groups
    (201 . 41) (401 . 51) (851 . 91) (1261 . 151) (1351 . 171) (1571 . 183) (1600 . 191) (1631 . 192))
  "Relates segment position numbers from X12 Directory with those from CBP MIG.")


(defun url-x12-msg (msg-name &key override-with-moss)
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
(defun x12-index-dsp ()
  (with-trie-db (:x12)
    (app-page-wrapper (:view "X12 Views" :menu (sidebox-menu '(:root :reference-views :x12-view)))
      (:h1 "X12 Messages used in MOSS")
      (x12-index-table))))

(defun x12-index-table ()
  "Present a list of the messages the project uses."
  (with-html-output (*standard-output*)
    (:h2 "X12 Messages")
    (:b "X12 data on this site is not to be distributed outside NIST.")(:br)
    (:table :border 0 :cellpadding 2 :cellspacing 0
     (htm	    
       (loop for msg in (sort (mapcar #'second (trie-query-all '(msg ?x)))
			      #'string< :key #'string)
	     for msg-title = (third (trie-query `(msg.name ,msg ?title))) do
	     (htm
	      (:tr 
	       (:td :align "right" (:a :href (format nil "x12-view/x12-msg?msg=~A" msg) (str msg)))
	       (:td (str msg-title)))))))))

;;;=================================================================
;;; Message : Prefix /moss/x12-view/x12-msg?msg=CUSCAR&pos=30
;;;=================================================================
(defun x12-msg-structure-dsp ()
  (with-trie-db (:x12)
    (when-bind (msg (kintern (safe-get-parameter "msg")))
      (app-page-wrapper (:view (format nil "~A Message" msg)
			       :menu (sidebox-menu '(:root :reference-views :x12-view)
						   :leaf (safe-leaf msg)))
	(let ((expand-pos (when-bind (pos (safe-get-parameter "pos")) (read-from-string pos))))
	  (with-html-output (*standard-output*)
	    (:h1 (str (format nil "X12 Message ~A <br/> ~A" 
			      msg (third (trie-query `(msg.name ,msg ?name))))))
	    (:h2 "Functional Definition")
	    (str (third (trie-query `(functional-text ,msg ?text))))
	    (:h2 "Message Structure")
	    (:table :border 0 :cellpadding 0 :cellspacing 1 
		    (htm
		     (loop for pos in (readers:x12-message-positions msg :include-groups-p t) 
			   if (trie-query `(msg-pos.segment ,msg ,pos ?seg))
			   do (x12-msg-detail :segment msg pos (equal pos expand-pos))
			   else do (x12-msg-detail :group msg pos (equal pos expand-pos)))))))))))
  
(defmethod x12-msg-detail ((detail (eql :segment)) msg pos expand-p)
  (declare (ignore expand-p))
  (with-html-output (*standard-output*)
    (lt-bind (?tag ?desc ?card ?status)
	     `(and (msg-pos.segment ,msg ,pos ?tag)
		   (msg-pos.description ,msg ,pos ?desc)
		   (msg-pos.cardinality ,msg ,pos ?card)
		   (msg-pos.status ,msg ,pos ?status))
     (htm
      (:tr 
       (:td (:a :name (format nil "~A" pos)
		:href (format nil "x12-seg?seg=~A" (str ?tag))
		(str (format nil "~4,'0D" 
			     (if *cbp-numbering-p* 
				 (cdr (assoc (mod pos 100000) *cbp-numbering*)) 
				 (mod pos 100000))))))
       (:td (:a :href (format nil "x12-seg?seg=~A" ?tag) (str ?tag)))
       (:td :colspan 2 (str ?desc))
       (:td (str (strcat "&nbsp;" (string ?status))))
       (:td :colspan 2 :align "right" (str ?card))
       (:td :align "right" (:tt (:strong (str (x12-nesting-chars msg pos))))))))))

#+nil
(defun tryme ()
  (with-trie-db (:x12)
    (let ((msg :|309|) 
	  (pos 51))
      (lt-bind (?loop-name ?card)
	  `(and 
	    (segment-group.name ,msg ?loop-name ,pos)
	    (segment-group.cardinality ,msg ?loop-name ?card))
	(VARS ?loop-name ?card)))))


(defmethod x12-msg-detail ((detail (eql :group)) msg pos expand-p)
  "Unlike edifact, there is no information on segment groups. Expansion only shows nesting."
  (with-html-output (*standard-output*)
    (lt-bind (?loop-name ?card)
      `(and 
	(segment-group.name ,msg ?loop-name ,pos)
	(segment-group.cardinality ,msg ?loop-name ?card))
      (htm
       (:tr (:td " "))
       (:tr (:td " "))
       (:tr ;; unlike edifact, no message pos printed
	(:td :colspan 2 :align "left" 
	     (:a :name (format nil "~A" pos)
                 :href (format nil "x12-msg?msg=~A&pos=~A#~A" msg pos pos)
		 (str (format nil "Loop ID - ~A" ?loop-name))))
	(:td :colspan 4 (:hr))
	;; segment-title colspans these 2:
	(:td :align "right" (str ?card))
	(:td :align "right" (:tt (:strong (str (x12-nesting-chars msg pos)))))))
      (when expand-p
	(htm (:tr (:td "") (:td "") (:td ""))
	     (:tr (:td "") (:td "")
		  (:td (:a :name (format nil "~A" pos)
			   :href (format nil "x12-msg?msg=~A#~A" msg pos) 
			   (:img :src "/moss/image/remove22.png")))
		  (:td (str (format nil "Segment Group ~A <br/> ~A." 
				    ?loop-name (x12-nested-in-groups msg pos)))))
	     (:tr (:td "") (:td "") (:td (:hr))))))))

(defun x12-nesting-chars (msg pos)
  (let ((spaces "                  ")
	(dashes "------------------"))
    (cond ((x12-seg-p msg pos)
	   (loop for i from 1 to (fourth (trie-query `(msg-pos.depth ,msg ,pos ?depth)))
		 with result = ""
		 do (strcat* result "|")
		 finally (return (strcat (subseq spaces 0 (- 10 (length result))) result))))
	  (t 
	   (loop for i from 1 to (1- (fourth (trie-query `(msg-pos.depth ,msg ,pos ?depth))))
		 with result = "+"
		 do (strcat* result "|")
		 finally (return (strcat (subseq dashes 0 (- 10 (length result))) result)))))))

(defun x12-nested-in-groups (msg pos)
  "Return a string for presentation describing the nesting of sequence-num POS in message MSG."
  (let* ((sg-nums
	  (sort 
	   (mapcar #'fourth
		   (trie-query-all 
		    `(nested-in ,msg ,pos ?sg-num)))
	   #'<))
	 (names 
	  (mapcar #'(lambda (sg-num)
		      (caar
		       (lt-query (?name) 
				 `(and 
				   (segment-group.pos  ,msg ,sg-num ?pos)
				   (segment-group.name ,msg ?name ?pos)))))
		  sg-nums)))
    (if names
	(format nil "Nested in loop~:[~;s~] ~{~a~^,~}" (cdr names) names)
	"Not nested")))

;;;===============================================
;;; Segment pages
;;;===============================================
(defun x12-segment-dsp ()
  (with-trie-db (:x12)
    (when-bind (tag (kintern (safe-get-parameter "seg")))
      (app-page-wrapper (:view (format nil "Segment ~A" tag)
				:menu (sidebox-menu '(:root :reference-views :x12-view)
						    :leaf (safe-leaf (format nil "Segment ~A" tag))))
	(let ((expand-pos (when-bind (pos (safe-get-parameter "pos")) (read-from-string pos)))
	      (expand-elem (when-bind (elem (safe-get-parameter "elem")) (kintern elem))))
	  (with-html-output (*standard-output*)
	    (:h3 (str (format nil "X12 Segment ~A - ~A" 
			      tag (third (trie-query `(segment.name ,tag ?name))))))
	    (:strong "Purpose: ")
	    (str (third (trie-query `(functional-text ,(kintern tag) ?text))))
	    (:p)
	    (:table :border 0 :cellpadding 2 :cellspacing 1 
		    (htm
		     (loop for pos from 1
			   if (x12-elem-p tag pos)
			   do (x12-seg-detail :elem tag pos (equal pos expand-pos))
			   else if (x12-composite-p tag pos)
			   do (x12-seg-detail :composite tag pos (equal pos expand-pos) 
						  :expand-elem expand-elem)
			   else return nil)))
	    (htm (x12-segment-notes tag))))))))

(defun x12-segment-notes (tag)
  "Return HTML for the syntax and semantic notes and comments."
  (with-html-output (*standard-output*)
    (loop for (fact title) in '((segment.syntax-note "Syntax notes")
				(segment.semantic-note "Semantic notes")
				(segment.comment "Comments"))
	  do (when-bind (data (sort (trie-query-all `(,fact ,tag ?pos ?note))
				    #'< :key #'third))
	       (htm
		(:h3 (str title))
		(:table :border 0 :cellpadding 1 :cellspacing 4
			(loop for f in data do
			      (htm (:tr (:td (str (format nil "~2,'0D" (third f))))
					(:td (str (fourth f))))))))))))

(defgeneric x12-seg-detail (type seg pos expand-p  &key &allow-other-keys))

#+nil
(defun tryme ()
  (with-trie-db (:x12)
    (let ((pos 1) (tag :dtm))
      (format t "~% 1 ~A" (trie-query `(segment-pos.element ,tag ,pos ?elem)))
      (format t "~% 2 ~A" (trie-query `(element.name ?elem ?elem-title)))
      (format t "~% 3 ~A" (trie-query `(segment-pos.status ,tag ,pos ?status)))
      (format t "~% 4 ~A" (trie-query `(element.description ?elem ?desc)))
      (format t "~% 5 ~A" (trie-query `(element.format ?elem ?form)))
      (format t "~% 6 ~A" (trie-query `(element.min-field ?elem ?min-field)))
      (lt-bind (?elem ?elem-title ?status ?desc ?form ?min-field ?max-field)
       `(and (segment-pos.element ,tag ,pos ?elem)
	     (element.name ?elem ?elem-title)
	     (segment-pos.status ,tag ,pos ?status)
	     (element.description ?elem ?desc)
	     (element.format ?elem ?form)
	     (element.min-field ?elem ?min-field)
	     (element.max-field ?elem ?max-field))
	(VARS ?elem ?elem-title ?status ?desc ?form ?min-field ?max-field)))))


(defmethod x12-seg-detail ((detail (eql :elem)) tag pos expand-p &key)
  (with-html-output (*standard-output*)
    (lt-bind (?elem ?elem-title ?status ?desc ?form ?min-field ?max-field)
       `(and (segment-pos.element ,tag ,pos ?elem)
	     (element.name ?elem ?elem-title)
	     (segment-pos.status ,tag ,pos ?status)
	     (element.description ?elem ?desc)
	     (element.format ?elem ?form)
	     (element.min-field ?elem ?min-field)
	     (element.max-field ?elem ?max-field))
     (htm
      (:tr 
       (:td (:a :name (format nil "~A" pos)
		;; 2007-10-31 POD next was "x12-seg?msg=~A&seg=~A" why?
		:href (format nil "x12-seg?seg=~A&pos=~A#~A" tag pos pos)
		(str (format nil "~2,'0D" pos)))) ; pos 
       (:td (:a :href (format nil "x12-seg?seg=~A&pos=~A#~A" tag pos pos) (str ?elem)))
       (:td :colspan 3 (str ?elem-title))
       (:td (str ?status))
       (:td (str ?form))
       (:td (str (format nil "~A/~A" ?min-field ?max-field))))
       (when expand-p
	 (x12-expand-elem tag pos ?elem (trim ?desc)))))))


(defmethod x12-seg-detail ((detail (eql :composite)) seg pos expand-p &key expand-elem)
  (with-html-output (*standard-output*)
    (lt-bind (?celem ?celem-title ?desc)
       `(and (segment-pos.composite ,seg ,pos ?celem)
	     (element.name ?celem ?celem-title)
	     ;(x12-composite-pos.status ,seg ,pos ?status)
	     (composite.description ?celem ?desc))
     (htm
      (:tr 
       (:td (:a :name (format nil "~A" pos)
		:href (format nil "x12-seg?seg=~A&pos=~A#~A" seg pos pos)
		(str (format nil "~2,'0D" pos))))
       (:td (:a :href (format nil "x12-seg?seg=~A&elem=~A" seg ?celem) (str ?celem)))
       (:td :colspan 2 (str ?celem-title))
       (:td "status")) ; pod nyi
      (let ((celem ?celem))
	(loop for i from 1 
	      while (trie-query `(composite-pos.element ,celem ,i ?sub)) do
	      (lt-bind (?sub ?title ?status ?format ?min-field ?max-field)
		  `(and 
		    (composite-pos.element ,celem ,i ?sub)
		    (composite-pos.status  ,celem ,i ?status)
		    (element.name ?sub ?title)
		    (element.format ?sub ?format)
		    (element.min-field ?sub ?min-field)
		    (element.max-field ?sub ?max-field))
		(htm 
		 (:tr (:td "") 
		      (:td :align "right" (str (format nil "~2,'0D" i)))
		      (:td (:a :href (format nil "x12-seg?seg=~A&elem=~A" seg ?sub)
			       (str ?sub)))
		      (:td :colspan 1 (str ?title))
		      (:td "")
		      (:td (str ?status))
		      (:td (str ?format))
		      (:td (str (format nil "~A/~A" ?min-field ?max-field)))))
		(when (eql ?sub expand-elem)
		  (x12-expand-elem seg pos ?sub (trim ?title)))))
	(when expand-p ;; This expands the composite element, putting stuff below all its elements.
	  (htm (:tr (:td "") (:td "") (:td (:hr)))
	       (:tr (:td "") (:td "")
		    (:td (str (format nil "Element ~A:<br/> ~A" ?celem (trim ?desc))))
		    )
	       (:tr (:td "") (:td "")
		    (:td (:a :href (format nil "x12-seg?seg=~A#~A" seg pos)
			     (:img :src "/moss/image/remove22.png"))))
	       (:tr (:td "") (:td "") (:td (:hr))))))))))

;;; POD This needs to include desc and any notes. 
;;; And it ought to be more self-contained (fewer args). 
(defun x12-expand-elem (tag pos elem name)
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
	   (when (trie-query `(element-code-value.desc ,elem ?cval ?name))
	     (htm
	      (:tr (:td "") (:td "")
		   (:td (:a :href (format nil "x12-code?elem=~A" elem)
			    "Code Values")))))
	   (:tr (:td "") (:td "")
		;; 2007-10-31 POD next was "x12-seg?msg=~A&seg=~A" why?
		(:td (:a :href (format nil "x12-seg?seg=~A#~A" tag pos)
			 (:img :src "/moss/image/remove22.png"))))
	   (:tr (:td "") (:td "") (:td (:hr)))))))


;;;===============================================================================
;;; Code Values : Prefix /moss/x12-view/x12-code?elem=1507
;;;===============================================================================
(defun x12-code-dsp ()
  (with-trie-db (:x12)
    (when-bind (elem (read-from-string (safe-get-parameter "elem")))
      (app-page-wrapper (:view (format nil "Element ~A Code" elem)
				:menu (sidebox-menu '(:root :reference-views :x12-view)
						    :leaf (safe-leaf (format nil "Code for ~A" elem))))
	(lt-bind (?name ?format) 
	    `(and (element.name ,elem ?name)
	          (element.format ,elem ?format))
	  (with-html-output (*standard-output*)
	    (:h3 (str (format nil "X12 Element ~A Code Values" elem)))
	    (htm (:p) (str (format nil "Description: ~A" ?name))
		 (:br) (str (format nil "Format: ~A" ?format)) (:p)))
	  (let ((cvals 
		 (sort 
		  (trie-query-all `(element-code-value.desc ,elem ?code-val ?desc))
		  #'(lambda (x y)
		      (cond ((or (and (stringp x) (stringp y))
				 (and (symbolp x) (symbolp y)))
			     (string< x y))
			    ((and (numberp x) (numberp y))
			     (< x y))
			    (t (if (numberp x) x y))))
		  :key #'third)))
	    (htm
	     (:table :border 0 :cellpadding 2 :cellspacing 1 
		     (htm
		      (loop for cval in cvals do
			    (dbind (ignore ignore1 name desc) cval
				(declare (ignore ignore ignore1))
				(with-html-output (*standard-output*)
				  (:tr (:td (str name)) 
				       (:td (str desc)))))))))))))))


  



	



