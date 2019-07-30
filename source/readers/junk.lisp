#|
(defmacro un-trie-query (query)
  "Run a query in the context of the :edi trie-db."
  `(with-trie-db (:edifact) (trie-query ,query)))

(defmacro un-trie-query-all (query)
  "Run a query-all in the context of the :edi trie-db."
  `(with-trie-db (:edifact) (trie-query-all ,query)))

(defmacro x12-trie-query (query)
  "Run a query in the context of the :edi trie-db."
  `(with-trie-db (:x12) (trie-query ,query)))

(defmacro x12-trie-query-all (query)
  "Run a query-all in the context of the :edi trie-db."
  `(with-trie-db (:x12) (trie-query-all ,query)))
|#
 

(loop for n in nesting with result = "" 
      do (setf result (strcat result (format nil "SG~A" n)))
      if (assoc n sg-qualifiers)
      do (setf result 
	       (strcat result 
		       (format nil "[~{~A.~A~^,~}]." 
			       (loop for q in sg-qualifiers when (= n (car q)) append (cdr q)))))
      else do (setf result (strcat result "."))
      finally return result)


(loop for n in (append nesting (list sg-num)) with result = "" 
      do (setf result (strcat result (format nil "SG~A" n)))
      when (assoc n sg-qualifiers)
      do (setf result 
	       (strcat result 
		       (format nil ".[~{~A.~A~^,~}]" 
			       (loop for q in sg-qualifiers when (= n (car q)) append (cdr q)))))
      finally return result)


(loop for n in nesting with result = "" 
      do (setf result (strcat result (format nil "SG~A" n)))
      if (assoc n sg-qualifiers)
      do (setf result 
	       (strcat result 
		       (format nil "[~{~A.~A~^,~}]." 
			       (loop for q in sg-qualifiers when (= n (car q)) append (cdr q)))))
      else do (setf result (strcat result "."))
      finally return result)))









(defun tryme (arg)
  (reduce #'(lambda (&optional x y)
	      (when x
		(setf x (mklist x))
		(cond ((and (stringp (last1 x)) (stringp y))
		       (append (butlast x) (list (strcat (last1 x) y))))
		      (t (append x (list y))))))
	  arg))




(defun x12-compute-segment-nesting (msg)
  "Assert x12-nested-in facts for each position in the message."
  (let ((old-depth 0) 
	(depth 0)
	(stack nil))
    (loop for pos in (x12-message-positions msg :include-groups-p t)
	  when (x12-group-p msg pos) do
	  (setf depth
		(caar (lt-query (?depth)
				`(and (x12-msg-pos.depth ,msg ?seg-name ?depth) ;dkfjdsak
				  (x12-msg-segment-group.pos ,msg ?seg-name ,pos)))))
	  (when (>= old-depth depth) ; must have closed some in addition to opening this one
	    (dotimes (i (1+ (- old-depth depth))) (format t "~% popping") (pop stack)))
	  (push (third (trie-query `(x12-msg-segment-group.pos ,msg ?g-name ,pos))) stack)
	  (VARS pos stack depth old-depth)
	  (setf old-depth depth)
	  do (mapcar #'(lambda (g) (format t "~%~A" `(x12-nested-in ,msg ,pos ,g))) stack))))




  (flet ((is-heading-p (r title)
	   (and (xml-typep r "TR")
		(xml-typep (xnth 0 r) "TD")
		(stringp (xcar (xnth 0 r)))
		(string= (xcar (xnth 0 r)) title))))
    ;; Screwed-up structure!
    (let ((rows (xml-find-child "TR"  table)))
      (VARS rows) (setf *zippy* rows) (break "here")

      (loop while rows
	    do (cond ((is-heading-p (car rows) "Syntax Notes")
		      (format t "~% Found syntax")
		      ;(pop rows)
		     ((is-heading-p (car rows) "Semantic Notes")
		      (format t "~% Found semantic")
		      (pop rows)
		      (loop for row = (car rows) then (car rows)
			    until (or (null rows)
				      (is-heading-p row "Syntax Notes")
				      (is-heading-p row "Comments"))
			    do (dbind (pos text) (children-sans-strings row)
				 (pop rows)
				 (princ `(x12-segment.semantic-note ,tag ,(xcar pos) ,(xcar text))))))
		     ((is-heading-p (car rows) "Comments")
		      (format t "~% Found comments")
		      (pop rows)
		      (loop for row = (car rows) then (car rows)
			    until (or (null rows)
				      (is-heading-p row "Syntax Notes")
				      (is-heading-p row "Semantic Notes"))
			    do (dbind (pos text) (children-sans-strings row)
				 (pop rows)
				 (princ `(x12-segment.comment ,tag ,(xcar pos) ,(xcar text))))))
		     (t (warn "ignoring row") (pop rows)))))))

  

(defun tryme (arg)
  (mklist
   (reduce #'(lambda (&optional x y)
	       (VARS x y)
	       (setf x (mklist x))
	       (cond ((null y) x)
		     ((and (stringp (last1 x)) (stringp y))
		      (append (butlast x) (list (strcat (last1 x) y))))
		     (t (append x (list y)))))
	   arg)))




(defmethod moss-restriction ((sgrp-ctr sgrp-ctr))
  "Return a UseRestriction for the argument SGRP-CTR."
  (with-instance (|UseRestriction|)
    (setf |maxOccurs| 1 |minOccurs| 1) ; POD NotifyParty ???
    (setf |restricts| (content-use-of sgrp-ctr))
    (setf |content| (moss-content-model sgrp-ctr)) ; See Note ***
    (setf |restrictions| 
	  (make-instance 'ocl:|Set|
			 :typ-d (find-class '|UseRestriction|)
			 :value
			 (mapcar #'moss-restriction (readers::content sgrp-ctr))))))


;;; NYI. I'm waiting on this one to hear back from Ed. 
(defmethod moss-content-model ((ctr msg-ctr))
  "Return a ContentModel patterned after CONTENT-MODEL, but with the
   restrictions of the MOSS MSG-TYPE."
  (content-model-of ctr))

;;; Note *** What these probably should be are NOT (content-model-of ctr)
;;; but a StructuredContent that describes the use in the context of 
;;; what is actually contained in this sgrp-ctr.  I'll do this next.
(defmethod moss-content-model ((ctr sgrp-ctr))
  "Return a ContentModel patterned after CONTENT-MODEL, but with the
   restrictions of the MOSS MSG-TYPE."
  (content-model-of ctr))
