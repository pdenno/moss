
(in-package :edifact)

;;; Names are not useful. Everything here is a instance of a population.

(defmethod print-object ((obj |MessageContainer|) stream)
  (format stream "<~A::~A (MSG) ~A id=~A>" 
	  (if (typep (mof:%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof:%of-model obj)))
	      (mofi:model-name (mof:%of-model obj)))
	  (mof:%name obj) 
	  (%name obj)
	  (%debug-id obj)))

(defmethod print-object ((obj |SegmentGroupContainer|) stream)
  (format stream "<~A::~A (SG ~A) id=~A>" 
	  (if (typep (mof:%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof:%of-model obj)))
	      (mofi:model-name (mof:%of-model obj)))
	  (class-name (class-of obj)); (mof:%name obj) 
	  (%segment-group-number obj)
	  (%debug-id obj)))

(defmethod print-object ((obj |CompositeContainer|) stream)
  (format stream "<~A::~A (COMP) id=~A>" 
	  (if (typep (mof:%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof:%of-model obj)))
	      (mofi:model-name (mof:%of-model obj)))
	  (class-name (class-of obj)); (mof:%name obj) 
	  (%debug-id obj)))

(defmethod print-object ((obj |ElementContainer|) stream)
  (format stream "<~A::~A (ELEM) id=~A>" 
	  (if (typep (mof:%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof:%of-model obj)))
	      (mofi:model-name (mof:%of-model obj)))
	  (class-name (class-of obj)); (mof:%name obj) 
	  (%debug-id obj)))

(defmethod print-object ((obj |SegmentContainer|) stream)
  (format stream "<~A::~A (SEG) ~A id=~A>" 
	  (if (typep (mof:%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof:%of-model obj)))
	      (mofi:model-name (mof:%of-model obj)))
	  (class-name (class-of obj)); (mof:%name obj) 
	  (elip (iso-9735-string obj) 35)
	  (%debug-id obj)))

;;;================================================
;;; Printing of these objects in ISO 9735-1 format
;;;================================================
(defmethod iso-9735-string ((obj |SegmentContainer|))
  (with-slots (|tag| mof:|ownedElement|) obj
      (format nil "~A~A'" |tag| 
	      (string-right-trim 
	       '(#\+ #\:) 
	       ;; POD But these things ought to be initialized to a Set of 0.
	       (if mof:|ownedElement|
		   (edi-string-aux (ocl:value mof:|ownedElement|))
		   "")))))

(defmethod x12-string ((obj |SegmentContainer|))
  (with-slots (|tag| mof:|ownedElement|) obj
    (format nil "~A^"
	    (string-right-trim 
	     '(#\* #\:) 
	     (format nil "~A*~A" |tag| 
		     ;; POD But these things ought to be initialized to a Set of 0.
		     (if mof:|ownedElement|
			 (edi-string-aux (ocl:value mof:|ownedElement|) :elem-sep #\* :comp-sep #\: :seg-pos-inc 1)
			 ""))))))


(defvar *zippy* nil) 

;;; 8.8.2 If one or more component data elements at the end of a composite data element are omitted, 
;;; the component data element separators which would normally follow them shall also be omitted.
;;; GEFEG gets this wrong!
(defun edi-string-aux (elems &key (elem-sep #\+) (comp-sep #\:) (seg-pos-inc 10))
  "Write the |content| of a SegmentContainer in ISO 9735 form."
    (let ((salone-cursor 10) 
	  (comp-cursor 1))
      (with-output-to-string (s)
	(loop for elem in elems
	      for ctr = (%ctr-ref elem) do
	      ;; skip over to whatever element we are now on.
	      ;;(format s "~%  salone-cursor = ~A, pos-in-seg = ~A " salone-cursor (readers:pos-in-seg ctr))
	      (loop for pos from salone-cursor to (readers:pos-in-seg ctr) by seg-pos-inc
		    do (write-char elem-sep s) 
		    finally (setf salone-cursor (+ seg-pos-inc (readers:pos-in-seg ctr))))
	      (etypecase ctr
		(readers::de-ctr
		 (format s "~A" (%value elem)))
		(readers:comp-ctr
		 (setf comp-cursor 1)
		 (loop for elem in (ocl:value (mof:%owned-element elem))
		       for ctr = (%ctr-ref elem) do
		       ;(VARS comp-cursor elem)
		       ;(format t "~% pos-in-celem = ~A" (1- (readers:pos-in-celem ctr)))
		       ;; minus 1, unlike element separators, suppress first.
		       (loop for pos from comp-cursor to (1- (readers:pos-in-celem ctr)) do
			     (write-char comp-sep s)
			     finally (setf comp-cursor (readers:pos-in-celem ctr)))
		       (format s "~A" (%value elem)))))))))


;;; POD And this really belongs here ???
(loop for enum in (mofi:enum-values (find-class 'edifact:|MOSSElementNumber|))
      do (setf (get enum 'as-number) 
	       (read-from-string (subseq (format nil "~A" enum) 1))))

#| These are now created by enumerate-used-edifact and placed in models/edifact.lisp
   Did this really need all possible segments in the EDIFACT message? (Not MOSS MIG?)
(defun populate-segment-name-enumeration ()
  "Populate the |SegmentName| class enumeration values.
   (Necessary load sequence requires this be done late.)"
  (tr:with-trie-db (:edi)
    (setf (slot-value (find-class '|SegmentName|) 'mofi:enum-values)
	  (mapcar #'kintern
		  (sort
		   (mapcar #'second (tr:trie-query-all '(readers:edifact-segment ?x)))
		   #'string< :key #'string)))))
|#
					  


	    
		 
	    
	
