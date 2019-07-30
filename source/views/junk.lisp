

(defun tryme ()
  (with-trie-db (:edifact)
    (let ((msg :deljit) (pos 10))
      (format t "~% 1 ~A" (trie-query `(msg-pos.segment ,msg ,pos ?seg-name)))
      (format t "~% 2 ~A" (trie-query `(msg-pos.segment-title ,msg ,pos ?seg-title)))
      (format t "~% 3 ~A" (trie-query `(msg-segment.cardinality ,msg ,pos ?card)))
      (format t "~% 4 ~A" (trie-query `(msg-segment.status ,msg ,pos ?status)))
      (format t "~% 5 ~A" (trie-query `(msg-pos.description ,msg ,pos ?desc)))
      (lt-bind (?seg-name ?seg-title ?card ?status ?desc)
	  `(and (msg-pos.segment ,msg ,pos ?seg-name)
	    (msg-pos.segment-title ,msg ,pos ?seg-title)
	    (msg-segment.cardinality ,msg ,pos ?card)
	    (msg-segment.status ,msg ,pos ?status)
	    (msg-pos.description ,msg ,pos ?desc))
	(VARS ?seg-name ?seg-title ?card ?status ?desc)))))



(defun id2ctr (msg-type id)
  "Return the container with with .ctr-id = ID. If (minusp id), then return
   the first sgrp-ctr for which self.sg-num = (abs id)."
  (let ((start (gethash msg-type *container-plans*) ))
    (if (plusp id)
	(depth-first-search 
	 start
	 #'(lambda (n) (= (ctr-id n) id))
	 #'readers::content
	 :on-fail nil)
	(depth-first-search
	 start
	 #'(lambda (n) (and (typep n 'sgrp-ctr) (= (abs id) (sg-num n))))
	 #'readers::content
	 :on-fail nil))))

(defun edi-example-string (ctr)
  "Print the ISO-9735 segment string of the example-data of CTR. Emphasize the 
   data string of the argument <strong>ctr.data-element</strong>."
  (let ((segm-ctr (loop for c = ctr then (readers::parent c) when (typep c 'segm-ctr) return c)))
    (with-slots (tag readers::content) segm-ctr
      (format nil 
	      (if (eql ctr segm-ctr) "<strong>~A</strong>~A'" "~A~A'")
	      tag
	      (string-right-trim 
	       '(#\+ #\: #\*) 
	       (funcall (if (x12-p ctr) #'x12-example-string-aux #'iso-9735-example-string-aux)
			readers::content
			(pos-in-seg ctr)
			(pos-in-celem ctr)))))))


;;; 8.8.2 If one or more component data elements at the end of a composite data element are omitted, 
;;; the component data element separators which would normally follow them shall also be omitted.
;;; GEFEG gets this wrong!
(defun iso-9735-example-string-aux (content emph-in-seg emph-in-celem)
  "Write the content of a segm-ctr in ISO 9735 form."
  ;; Write any #\+ that might occur before the first element.
    (let ((pos-in-seg 10) 
	  (pos-in-celem 1))
      (with-output-to-string (s)
	(loop for ctr in content do
	      (loop for pos from pos-in-seg to (pos-in-seg ctr) by 10 
		    do (write-char #\+ s)
		    finally (setf pos-in-seg (+ 10 (pos-in-seg ctr))))
	      (typecase ctr
		(de-ctr
		 (when-bind (data (readers::example-data ctr))
		   (when (and (zerop emph-in-celem)
			      (= (- pos-in-seg 10) emph-in-seg))
		     (write-string "<strong>" s))
		   (write-string (elip (format nil "~A" data) 10) s)
		   (when (and (zerop emph-in-celem)
			      (= (- pos-in-seg 10) emph-in-seg))
		     (write-string "</strong>" s))))
		(comp-ctr
		 (setf pos-in-celem 1)
		 (loop for elem in (readers::content ctr) do
		       ;; minus 1, unlike element separators, suppress first.
		       (loop for pos from pos-in-celem to (1- (readers:pos-in-celem elem)) 
			     do (write-char #\: s)
			     finally (setf pos-in-celem (readers:pos-in-celem elem)))
		       (when-bind (data (readers::example-data elem))
			 (when (and (= (- pos-in-seg 10) emph-in-seg) 
				    (= pos-in-celem emph-in-celem))
			   (write-string "<strong>" s))
			 (write-string (elip (format nil "~A" data) 10) s)
			 (when (and (= (- pos-in-seg 10) emph-in-seg) 
				    (= pos-in-celem emph-in-celem))
			   (write-string "</strong>" s))))))))))

(defun x12-example-string-aux (content emph-in-seg emph-in-celem)
  "Write the content of a segm-ctr in ISO 9735 form."
  ;; Write any #\+ that might occur before the first element.
    (let ((pos-in-seg 1) 
	  (pos-in-celem 1))
      (with-output-to-string (s)
	(loop for ctr in content do
	      (loop for pos from pos-in-seg to (pos-in-seg ctr)
		    do (write-char #\* s)
		    finally (setf pos-in-seg (1+ (pos-in-seg ctr))))
	      (typecase ctr
		(de-ctr
		 (when-bind (data (readers::example-data ctr))
		   (when (and (zerop emph-in-celem)
			      (= (- pos-in-seg 1) emph-in-seg))
		     (write-string "<strong>" s))
		   (write-string (elip (format nil "~A" data) 10) s)
		   (when (and (zerop emph-in-celem)
			      (= (- pos-in-seg 1) emph-in-seg))
		     (write-string "</strong>" s))))
		(comp-ctr
		 (setf pos-in-celem 1)
		 (loop for elem in (readers::content ctr) do
		       ;; minus 1, unlike element separators, suppress first.
		       (loop for pos from pos-in-celem to (1- (readers:pos-in-celem elem)) 
			     do (write-char #\: s)
			     finally (setf pos-in-celem (readers:pos-in-celem elem)))
		       (when-bind (data (readers::example-data elem))
			 (when (and (= (- pos-in-seg 1) emph-in-seg)
				    (= pos-in-celem emph-in-celem))
			   (write-string "<strong>" s))
			 (write-string (elip (format nil "~A" data) 10) s)
			 (when (and (= (- pos-in-seg 1) emph-in-seg) 
				    (= pos-in-celem emph-in-celem))
			   (write-string "</strong>" s))))))))))



(defmethod x12-msg-detail ((detail (eql :group)) msg pos expand-p)
  "Unlike edifact there is no information on segment groups. Expansion only shows nesting"
  (with-html-output (*standard-output*)
    (lt-bind (?loop-name ?card)
      `(and 
	(x12-msg-segment-group.name ,msg ?loop-name ,pos)
	(x12-msg-segment-group.cardinality ,msg ?loop-name ?card))
      (htm
       (:tr (:td " "))
       (:tr (:td " "))
       (:tr ;; unlike edifact, no message pos printed
	(:td :colspan 2 :align "left" (:strong (str (format nil "Loop ID - ~A" ?loop-name))))
	(:td :colspan 4 (:hr)) ; seg-name
	;; segment-title colspans these 2:
	(:td :align "right" (str ?card))
	(:td :align "right" (:tt (:strong (str (x12-nesting-chars msg pos)))))))
      (when expand-p
	(htm (:tr (:td "") (:td "") (:td (:hr)))
;	     (:tr (:td "") (:td "")
;		  (:td (str (format nil "Segment Group ~A:<br/>~A.<br/> ~A" 
;				    ?loop-name (nested-in-groups msg pos) ?desc))))
	     (:tr (:td "") (:td "") (:td (:a :href (format nil "x12-msg?msg=~A#~A" msg pos) 
					     (:img :src "/moss/image/remove22.png"))))
	     (:tr (:td "") (:td "") (:td (:hr))))))))


(sort-ids 
				 msg-type
				 (remove-duplicates
				  (append 
				   open 
				   (mapappend #'(lambda (o) (child-ids msg-type o)) open))
				  :test #'=))


			 (let ((x-ctr (first-sgrp x))
			       (y-ctr (id2ctr msg-type y)))
			   (not (member (sg-num x-ctr) (readers::nesting y-ctr)))





(defun child-html (ctr)
  "Return a list of html strings describing the content of argument CTR. 
   There is one string for each subset of the content that share a common sg-num."
  (remove-duplicates 
   (loop for child in (readers::content ctr)
	 append (typecase child
		  (sgrp-ctr (list (format nil "~A - Segment Group ~A" 
					  (tag (car (readers::content child))) (sg-num child))))
		  (segm-ctr (list (format nil "~A - ~A" (tag child) (readers::name child))))
		  (comp-ctr (child-html child))
		  (de-ctr (list (format nil "Property ~A" (readers::name child))))))
   :test #'string=))


		(if open
		    (setf open 
			  (loop for o in open
				collect o
				when (member select (child-ids msg-type o))
				collect select))
		    (setf open (list select))))


(sort-ids msg-type (cons select open))))


		      (loop for closed-child in (child-ids msg-type id)
			    for indent = (msg-table-indent msg-type closed-child) do
			    (htm (:tr (:td (str (format nil "~A~A" 
							indent 
							(url-moss-msg 
							 msg-type 
							 closed-child
							 open 
							 (entry-text msg-type closed-child))))))))))))))))))

