
(in-package :edi)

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
  "Print the OBJ with EDI string using the usual non-readable object directive."
  (let ((of-model (mof:%of-model obj)))
    (format stream "<~A::~A (SEG) ~A id=~A>" 
	    (if (typep (mof:%of-model obj) 'mofi:population)
		(mofi:model-name (model-n+1 of-model))
		(mofi:model-name of-model))
	    (class-name (class-of obj)); (mof:%name obj) 
	    ; POD ugh!
	    (elip (if (numberp (read-from-string (string (mofi:model-name (model-n+1 of-model)))))
		      (x12-string obj)
		      (iso-9735-string obj))
		  35)
	    (%debug-id obj))))

;;;================================================
;;; Printing of these objects in ISO 9735-1 format
;;;================================================
(defmethod iso-9735-string ((obj |SegmentContainer|) &key (emph-sa -1) (emph-comp -1))
  "Serialize the OBJ in ISO 9735-1 format. EMPH-SA and EMPH-COMP can be used
   to insert HTML emphasis in the string returned."
  (with-slots (|tag| mof:|ownedElement|) obj
      (format nil 
	      (if (zerop emph-sa) "<strong>~A</strong>+~A'" "~A+~A'") 
	      |tag| 
	      (string-right-trim 
	       '(#\+ #\:) 
	       ;; POD But these things ought to be initialized to a Set of 0.
	       (if mof:|ownedElement|
		   (edi-string-aux (ocl:value mof:|ownedElement|)
				   :emph-sa emph-sa :emph-comp emph-comp)
		   "")))))

(defmethod x12-string ((obj |SegmentContainer|) &key (emph-sa -1) (emph-comp -1))
  "Serialize the OBJ in ANSI X12 format. EMPH-SA and EMPH-COMP can be used
   to insert HTML emphasis in the string returned."
  (with-slots (|tag| mof:|ownedElement|) obj
    (format nil 
	    "~A"
	    (string-right-trim 
	     '(#\* #\:) 
	     (format nil 
		     (if (zerop emph-sa) "<strong>~A*</strong>~A" "~A*~A")
		     |tag| 
		     ;; POD But these things ought to be initialized to a Set of 0.
		     (if mof:|ownedElement|
			 (edi-string-aux (ocl:value mof:|ownedElement|) 
					 :elem-sep #\* :seg-pos-inc 1 
					 :emph-sa emph-sa :emph-comp emph-comp)
			 ""))))))

;;; 8.8.2 If one or more component data elements at the end of a composite data element are omitted, 
;;; the component data element separators which would normally follow them shall also be omitted.
;;; GEFEG gets this wrong!
(defun edi-string-aux (elems &key (elem-sep #\+) (comp-sep #\:) (seg-pos-inc 10)
		       (emph-sa -1) (emph-comp -1))
  "Write the |content| of a SegmentContainer in ISO 9735-1 or X12 form depending
   on the values of separators and seg-pos-inc. Also do HTML emphasis depending on values 
   EMPH-SA and EMPH-COMP."
  (let ((salone-cursor seg-pos-inc)
	(comp-cursor 1))
    (with-output-to-string (s)
      (loop for elem in elems 
	    for ctr = (%ctr-ref elem) 
	    for pos-in-seg = (readers:pos-in-seg ctr) do
	    ;; skip over to whatever element we are now on.
	    ;;(format t "~%  pos-in-seg = ~A " pos-in-seg)
	    (loop for pos from (+ salone-cursor seg-pos-inc) to pos-in-seg by seg-pos-inc
		  do (write-char elem-sep s))
	    (setf salone-cursor pos-in-seg)
	    (etypecase ctr
	      (readers:de-ctr
	       (when (and (= pos-in-seg emph-sa) (minusp emph-comp)) (princ "<strong>" s))
	       (princ (%value elem) s)
	       (when (and (= pos-in-seg emph-sa) (minusp emph-comp) (princ "</strong>" s))))
	      (readers:comp-ctr
	       (setf comp-cursor 1)
	       (loop for elem in (ocl:value (mof:%owned-element elem))
		     for ctr = (%ctr-ref elem) 
		     for pos-in-celem = (readers:pos-in-celem ctr) do 
		     ;; minus 1, unlike element separators, suppress first.
		     (loop for pos from (1+ comp-cursor) to pos-in-celem do
			   (write-char comp-sep s)
			   finally (setf comp-cursor pos-in-celem))
		     (when (and (= pos-in-seg emph-sa) (= comp-cursor emph-comp))
		       (princ "<strong>" s))
		     (princ (%value elem) s)
		     (when (and (= pos-in-seg emph-sa) (= comp-cursor emph-comp))
		       (princ "</strong>" s)))))))))

;;; POD And this really belongs here ???
(loop for enum in (mofi:enum-values (find-class 'edi:|MOSSElementNumber|))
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
					  


	    
		 
	    
	
