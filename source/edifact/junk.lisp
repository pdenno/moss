(in-package :edif)

(defun populate-segm-ctr (segm-ctr mn-segm)
  "Create the meta-model segment container and populate it."
  (let ((tokens (copy-seq (mn-content mn-segm)))
	(containers (copy-seq (content segm-ctr))) ; this is 'top-level' (some are comp-ctr).
	(mm-segm (make-one segm-ctr *model-sg*)))
    (setf (assigned-ctr mn-segm) segm-ctr)
    (dbg-message :post 5 "~% containers = ~{~%       ~A~}" containers)
    (dbg-message :post 5 "~% tokens = ~{~%        ~A~}" tokens)
    (loop for ctr = (car containers)
	  for token = (car tokens)
	  for val = (and token (mn-de-val token))
	  while (and tokens containers) do ; POD not good for repeating.
	  (dbg-message :post 5 "~% token = ~A ctr = ~A" token ctr ) do
	  (cond ((= (pos-in-seg token) (pos-in-seg ctr))
		 (etypecase token
		   (sa-mn-de ; comsumes one token
		    (unless (or (typep ctr 'de-ctr)  (eql :ignore val))
		      (warn "Position ~A: Stand-alone data. MOSS composite ~A expected." 
			    (pos-in-seg ctr) (readers::name ctr)))
		    (unless (eql :ignore val) (insert-content ctr val mm-segm))
		    (pop tokens))
		   (cp-mn-de ; comsumes (1,*) tokens. 
		    (unless (or (typep ctr 'comp-ctr) (eql :ignore val))
		      (error "Position: ~A: Composite data. MOSS Stand-alone ~A expected." 
			     (pos-in-seg ctr) (readers::name ctr)))
		    (setf tokens (populate-composite ctr mm-segm tokens mn-segm))))
		 (pop containers))
		(t ; Not something we are looking for. 
		 (unless (eql :ignore val)
		   (warn 'edi-no-mapping-for-value :object mn-segm :mn-de token))
		 (pop tokens))))))


(defun mn-segment-string (mn-segment)
  "Return a string in ISO 9735-1 form, of mn-segment (an EDIFACT segment)."
  (format t "~% NAD+UD+87203456::16++General Motors Corp.   c/o Another Logistics   Co.+417 West Rd+Anytown+MI:::+48111+US'~%")
  (with-slots (mn-tag mn-content) mn-segment
    (if mn-content
	(format nil "~A~A'" 
		mn-tag 
		(with-output-to-string (s)
		  (loop for i from 10 to (pos-in-seg (car mn-content)) by 10 do (write-char #\+ s))
		  (loop for i from 1 to (1- (pos-in-celem (car mn-content))) do (write-char #\: s))
		  (princ (mn-de-val (car mn-content)) s)
		  (loop for elems on mn-content 
			for prev = (first elems)
			for elem = (second elems)
			for next = (third elems)
			for val = (and elem (mn-de-val elem))
			when elem do
			;; skip over to whatever element we are now on.
			(loop for i from (+ 10 (pos-in-seg prev)) to (pos-in-seg elem) by 10 do (write-char #\+ s))
			(unless (eql :ignore val) (format s "~A" val))
			(when next
			  (loop for i from (+ 1 (pos-in-celem elem)) to (pos-in-celem next) do (write-char #\: s))))))
	  (format nil "~A'" mn-tag))))


(defun mn-segment-string (mn-segment)
  "Return a string in ISO 9735-1 form, of mn-segment (an EDIFACT segment)."
  (format t "~% NAD+UD+87203456::16++General Motors Corp.   c/o Another Logistics   Co.+417 West Rd+Anytown+MI:::+48111+US'~%")
  (with-slots (mn-tag mn-content) mn-segment
    (let ((salone-cursor 10) 
	   (comp-cursor 1))
      (if mn-content
	  (format nil "~A~A'" 
		  mn-tag 
		  (with-output-to-string (s)
		    (format s "+~A" (mn-de-val (car mn-content)))
		    (loop for elems on mn-content 
			  for prev = (first elems)
			  for elem = (second elems)
			  for pos-in-seg = (pos-in-seg elem)
			  for pos-in-celem = (pos-in-celem elem)
			  for val = (mn-de-val elem) do
			  ;; skip over to whatever element we are now on.
			  (VARS salone-cursor comp-cursor pos-in-seg pos-in-celem elem)
			  (loop for i from (pos-in-seg prev) to (pos-seg elem) by 10 do (write-char #\+ s))
			  (loop for i from (pos-in-celem prev) to (pos-in-celem elem) do (write-char #\: s))
			  (unless (eql :ignore val) (format s "~A" val))
			  (setf salone-cursor (+ 10 pos-in-seg))
			  (if (typep (second elems) 'cp-mn-de) 
			      (setf comp-cursor (1+ pos-in-celem))
			      (setf comp-cursor 1)))))
	  (format nil "~A'" mn-tag)))))


;;;BGM+870:::Invoice for customs purposes+19296::+9'")
(defun mn-segment-string (mn-segment)
  "Write the |content| of a SegmentContainer in ISO 9735 form."
  (with-slots (mn-tag mn-content) mn-segment
    (if mn-content
	(format
	 nil 
	 "~A+~A'" 
	 mn-tag 
	 (with-output-to-string (s)
	   (loop for elems on (copy-seq mn-content) 
		 for elem = (car elems) do
		 (etypecase elem
		   (sa-mn-de (princ (mn-de-val elem) s))
		   (cp-mn-de (unless (eql :ignore (mn-de-val elem)) (princ (mn-de-val elem) s))))
		 (typecase (second elems) 
		   (sa-mn-de (write-char #\+ s))
		   (cp-mn-de (write-char #\: s))))))
	; no mn-content.
	(format nil "~A'" mn-tag))))


;;; Still not correct!
(defun mn-segment-string (mn-segment)
  "Return a string in ISO 9735-1 form, of mn-segment (an EDIFACT segment)."
  (with-slots (mn-tag mn-content) mn-segment
    (let* ((content (copy-seq mn-content))
	   (str
	    (with-output-to-string (s) 
	      (loop for pos-in-seg from 10 to 10000 by 10
		    for elem = (car content)
		    unless elem do (return nil)
		    when (typep elem 'sa-mn-de) do (write-char #\+ s)
		    when (= pos-in-seg (pos-in-seg elem)) do
		    (typecase elem
		      (sa-mn-de 
		       (unless (eql :ignore (mn-de-val elem))
			 (princ (mn-de-val elem) s))
		       (pop content))
		      (cp-mn-de 
		       (loop for pos-in-celem from 1 to 100
			     for celem = (car content)
			     unless celem do (return nil)
			     when (= pos-in-celem (pos-in-celem celem)) do (pop content)
			     unless (eql :ignore (mn-de-val celem)) 
			     do (princ (mn-de-val celem) s) (pop content)
			     if (= pos-in-seg (pos-in-seg celem))
			     do (if (typep celem 'cp-mn-de) (write-char #\: s) (write-char #\+ s))
			     else do (return nil)
			     finally (when (= 100 pos-in-celem) (error "mn-segment-string (1)")))))
		    finally (when (= pos-in-seg 10000) (error "mn-segment-string (2)"))))))
      (format t "~% wanted: BGM+870:::Invoice for customs purposes+19296::+9'")
      (if mn-content
	  (format nil "~A~A'" mn-tag str)
	  (format nil "~A'" mn-tag)))))


(defun mn-segment-string-debug (mn-segment)
  "Return a string in ISO 9735-1 form, of mn-segment (an EDIFACT segment)."
  (with-slots (mn-tag mn-content) mn-segment
    (let* ((content (copy-seq mn-content))
	   (str
	    (with-output-to-string (s) 
	      (loop for pos-in-seg from 10 to 10000 by 10
		    for elem = (car content)
		    unless elem do (return nil)
		    (write-char #\+ s)
		    when (= pos-in-seg (pos-in-seg elem)) do
		    (typecase elem
		      (sa-mn-de 
		       (unless (eql :ignore (mn-de-val elem))
			 (princ (mn-de-val elem) s))
		       (pop content))
		      (cp-mn-de 
		       (loop for pos-in-celem from 1 to 100
			     for celem = (car content)
			     unless celem do (return nil)
			     ;while (and celem (= pos-in-seg (pos-in-seg celem)))
			     when (= pos-in-celem (pos-in-celem celem)) do (pop content)
			     unless (eql :ignore (mn-de-val celem)) 
			     do (princ (mn-de-val celem) s) 
			     if (and content (= pos-in-seg (pos-in-seg (car content))))
			     do (write-char #\: s)
			     else do (return nil)
			     finally (when (= 100 pos-in-celem) (error "mn-segment-string (1)")))))
		    finally (when (= pos-in-seg 10000) (error "mn-segment-string (2)"))))))
      (if mn-content
	  (format nil "~A~A'" mn-tag str)
	  (format nil "~A'" mn-tag)))))




#| pre 2008-06-11 
(defun forward-trigger (sg-num tag)
  "Return nil or a list of one sgrp-ctr in segment groups AT or forward of 
   SG-NUM (integer) that have TAG (a string) as a trigger."
  ;; fwd-sg must be sorted because trigger elements are NOT unique 
  ;; (might be unique at a given level of nesting, haven't checked)
  (loop for fwd-sg in (sort (remove-if #'(lambda (sg) (<= (sg-num sg) sg-num)) 
				       (just-type 'sgrp-ctr))
			    #'< :key #'sg-num)
	for segm = (car (content fwd-sg))
	when (and segm
		  (string= tag (string (tag segm))))
	return (list fwd-sg)))
|#


(defun populate-segm-ctr (segm-ctr mn-segm)
  "Create the meta-model segment container and populate it."
  (let ((mn-tokens (mn-content mn-segm))
	(mm-segm (make-one segm-ctr *model-sg*))
	(elems/comps (content segm-ctr)))
    (dbg-message :parser 5 "~% elems/comps = ~{~%       ~A~}" elems/comps)
    (dbg-message :parser 5 "~% mn-tokens = ~A~2%" mn-tokens)
    (loop while (and mn-tokens elems/comps) ; POD not good for repeating.
	  for next-ctr = (car elems/comps)
	  with pos-in-seg = 10 do
	  (dbg-message :parser 5 "~% pos-in-seg = ~A next-ctr = ~A" pos-in-seg next-ctr)
	  (dbg-message :parser 5 "~% Token = ~A" (car mn-tokens))
	  (cond ((and (typep next-ctr 'de-ctr) ; ------ data element
		      (= pos-in-seg (pos-in-seg next-ctr))) ; It's element content...
		 (if (edifact-data-p (car mn-tokens))
		     (insert-content (car elems/comps) (car mn-tokens) mm-segm)
		     (warn "No ~A in file." (car elems/comps)))
		 (pop elems/comps) (pop mn-tokens))
		((and (typep next-ctr 'comp-ctr) ; ------ component
		      (= pos-in-seg (pos-in-seg next-ctr))) ; It's composite content...
		 (dbg-message :parser 5 "~2% --- Entering comp loop --- ")
		 (setf mn-tokens (populate-segm--comp-loop pos-in-seg (pop elems/comps) mm-segm mn-tokens)))
		((and (typep next-ctr 'de-ctr)
		      (edifact-data-p (car mn-tokens)))
		 (incf pos-in-seg 10)) ; continue
		((eql :de-sep (car mn-tokens))
		 (incf pos-in-seg 10) (pop mn-tokens))
		(t 
		 (incf pos-in-seg 10)
		 (when (> pos-in-seg (pos-in-seg next-ctr))
		   (pop mn-tokens) 
		   (warn "Mismatch in segm(~A):~%     ~A~%     ~A~%     ~A" 
			 pos-in-seg (mn-segment-string mn-segm) mn-tokens next-ctr)))))
    mm-segm))

(defun populate-segm--comp-loop (pos-in-seg comp-ctr mm-segm mn-tokens)
  "Populate a the comp-ctr COMP-CTR with values for the list MN-TOKENS."
  (let ((elems/ (content comp-ctr))
	(mm-comp (insert-content comp-ctr nil mm-segm)))
    (dbg-message :parser 5 "~% elems/ = ~{~%       ~A~}" elems/)
    (dbg-message :parser 5 "~% mn-tokens = ~A~2%" mn-tokens)
    (loop while (and mn-tokens elems/)
	  for pos-in-celem from 1
	  for next-elem = (car elems/) do
	  (dbg-message :parser 5 "~% pos-in-celem = ~A next-elem = ~A" pos-in-celem next-elem)
	  (dbg-message :parser 5 "~% Token = ~A" (car mn-tokens))
	  (cond ((and (typep next-elem 'de-ctr)
		      (eql comp-ctr (parent next-elem))
		      (= pos-in-seg (pos-in-seg next-elem))
		      (= pos-in-celem (pos-in-celem next-elem)))
		 ;; Position matched, consume container, make object or warn. 
		 (if (edifact-data-p (car mn-tokens))
		     (insert-content (car elems/) (car mn-tokens) mm-comp)
		     (warn "No ~A in file."  (car elems/)))
		 (pop elems/) (pop mn-tokens)) ; pop extra token here
		;; separator, consume. 
		((eql :cp-sep (car mn-tokens)) (pop mn-tokens))
		;; no more components leave comp-loop 
		;; POD But should check that there were enough??? (See ISO 9735). 
		((eql :de-sep (car mn-tokens)) (return nil)))
	  (unless (eql :cp-sep (car mn-tokens)) 
	    (warn "Value ~A (position ~A:~A) not used in MIG." (car mn-tokens) pos-in-seg pos-in-celem))
	  (pop mn-tokens))
    (unless (null elems/) (loop for e in elems/ do (warn "Expected to consume a ~A" e)))
    ;; This should make sure there are enough trailing ones (unless end of segment?). 
    (loop while (eql :cp-sep (car mn-tokens)) do (pop mn-tokens))
    mn-tokens))


(defun edifact-data-p (val)
  "Return T if the argument VAL is data (as opposed to service character keywords)."
  (not (keywordp val)))

(defun edifact-stand-alone-p (tag pos)
  "Return true if POS (multiple of 10) of segment named by TAG is a
   stand-alone data element (not composite)."
  (with-trie-db (:edi) 
    (not (trie-query `(readers::edifact-segment-pos.composite 
		       ,(intern (string tag) :readers)
		       ,pos
		       ?elem)))))







(defun get-value-by-constraint (mn-seg segm-ctr constraint)
  "Return the mn-de in mn-seg or some segment following it, that matches CONSTRAINT
   a triple of the form of sg-qualifiers and instance-qualifiers, eg (2 'NAD' '3035=BY').
   SEGM-CTR is a candidate this segment MIGHT match against. It is used to guide access
   to the value."
  (let ((elem (first (split (third constraint) #\=))))
    (setf elem (read-from-string elem nil 0))
    (if-bind (de-ctr (find elem (de-content segm-ctr)
			   :key #'elem-num :test #'=))
     (let ((elem-pos (pos-in-seg de-ctr))
	   (celem-pos (pos-in-celem de-ctr)))
       (loop for segm-val in (mn-content mn-seg) 
	     for sublis on (mn-content mn-seg) with cursor = 10
	     when (= cursor elem-pos) do
	     (if (zerop celem-pos)
		 (return segm-val)
		 (loop for comp-val in sublis with comp_cursor = 1
		       when (= comp_cursor celem-pos) 
		       do (return-from get-value-by-constraint comp-val)
		       when (eql comp-val :cp-sep) do (incf comp_cursor)))
	     when (eql segm-val :de-sep) do (incf cursor 10)))
     (warn "Cannot find Element matching constraint ~A :~%     ~A." 
	   (third constraint) (mn-segment-string mn-seg)))))


(defun canonicalize-comp-tokens (tokens)
  "Remove component separators and add :no-value as a place-holder. This makes processing simpler."
  (let (result)
    (loop while tokens do
	  (cond ((edifact-data-p (car tokens)) 
		 (push-last (pop tokens) result)
		 (when (and (eql :cp-sep (car tokens))
			    (edifact-data-p (second tokens)))
		   (pop tokens)))
		((eql :cp-sep (car tokens))
		 (push-last :no-comp result)
		 (pop tokens))
		((eql :de-sep (car tokens)) (return nil))))
    result))




	
	
	
	
  


;;; 2008-05-02 original before Jun Ho's error.
(defun populate-segm--comp-loop (pos-in-seg comp-ctr mm-segm mn-tokens)
  "Populate a the comp-ctr COMP-CTR with values for the list MN-TOKENS."
  (let ((elems/ (content comp-ctr))
	(mm-comp (insert-content comp-ctr nil mm-segm))
	(pos-in-celem 1))
    (dbg-message :parser 5 "~% elems/ = ~{~%       ~A~}" elems/)
    (dbg-message :parser 5 "~% mn-tokens = ~A~2%" mn-tokens)
    (loop while (and mn-tokens elems/)
	  for next-elem = (car elems/) do
	  (dbg-message :parser 5 "~% pos-in-celem = ~A next-elem = ~A" pos-in-celem next-elem)
	  (dbg-message :parser 5 "~% Token = ~A" (car mn-tokens))
	  (cond ((and (typep next-elem 'de-ctr)
		      (eql comp-ctr (parent next-elem))
		      (= pos-in-seg (pos-in-seg next-elem))
		      (= pos-in-celem (pos-in-celem next-elem)))
		 (if (edifact-data-p (car mn-tokens))
		     (insert-content (car elems/) (car mn-tokens) mm-comp)
		     (warn "No ~A in file."  (car elems/)))
		 (pop elems/) (pop mn-tokens))
		((eql :cp-sep (car mn-tokens))
		 (pop mn-tokens) (incf pos-in-celem))
		((edifact-data-p (car mn-tokens)) (incf pos-in-celem)) ; continue
		((eql :de-sep (car mn-tokens)) ; no more components
		 (return nil)) ; leave comp-loop.
		(t 
		 (incf pos-in-celem)
		 (when (> pos-in-celem (pos-in-celem next-elem))
		   (warn "Mismatch in comp(~A,~A):~%    ~A~%     ~A~%     ~A" 
			 pos-in-seg pos-in-celem comp-ctr mn-tokens next-elem)
		   (pop mn-tokens)))))
    (loop while (eql :cp-sep (car mn-tokens)) do (pop mn-tokens))
    mn-tokens))


(defun populate-segm-ctr (segm-ctr mn-segm)
  "Create the meta-model segment container and populate it."
  (let ((mn-tokens (mn-content mn-segm))
	(mm-segm (make-one segm-ctr))
	(elems/comps (content segm-ctr)))
;    (VARS elems/comps)
    (loop while (and mn-tokens elems/comps) ; POD not good for repeating.
	  for pos-in-celem = 1
	  for next-ctr = (car elems/comps)
	  with pos-in-seg = 10 do
;	  (VARS pos-in-seg)
	  (loop while (eql :cp-sep (car mn-tokens)) do (pop mn-tokens)) ; not needed?
	  (cond ((and (typep next-ctr 'de-ctr) ; ------ data element
		      (= pos-in-seg (pos-in-seg next-ctr))) ; It's element content...
		 (if (edifact-data-p (car mn-tokens))
		     (insert-content (car elems/comps) (car mn-tokens) mm-segm)
		     (warn "No ~A in file." (car elems/comps)))
		 (pop elems/comps) (pop mn-tokens))
		((and (typep next-ctr 'comp-ctr) ; ------ component
		      (= pos-in-seg (pos-in-seg next-ctr))) ; It's composite content...
		 (let* ((comp-ctr (pop elems/comps))
			(elems/ (content comp-ctr))
			(mm-comp (insert-content comp-ctr nil mm-segm)))
		   (loop while (and mn-tokens elems/)
			 for next-elem = (car elems/) do
;			 (VARS next-elem) (format t "~% token = ~A" (car mn-tokens))
			 (cond ((and (typep next-elem 'de-ctr)
				     (eql comp-ctr (parent next-elem))
				     (= pos-in-seg (pos-in-seg next-elem))
				     (= pos-in-celem (pos-in-celem next-elem)))
				(if (edifact-data-p (car mn-tokens))
				    (insert-content (car elems/) (car mn-tokens) mm-comp)
				    (warn "No ~A in file."  (car elems/)))
				(pop elems/) (pop mn-tokens))
			       ((eql :cp-sep (car mn-tokens))
				(pop mn-tokens) (incf pos-in-celem))
			       ((edifact-data-p (car mn-tokens)) (incf pos-in-celem)) ; continue
			       ((eql :de-sep (car mn-tokens)) ; no more components
				(pop mn-tokens) (incf pos-in-seg 10) (return nil)) ; leave comp-loop.
			       (t (warn "Mismatch in comp(~A,~A):~%    ~A~%     ~A~%     ~A" 
					pos-in-seg pos-in-celem mn-segm mn-tokens next-elem)
				  (pop mn-tokens))))))
		((and (typep next-ctr 'de-ctr)
		      (edifact-data-p (car mn-tokens)))
		 (incf pos-in-seg 10)) ; continue
		((eql :de-sep (car mn-tokens))
		 (incf pos-in-seg 10) (pop mn-tokens))
		(t (pop mn-tokens) (warn "Mismatch in segm(~A):~%     ~A~%     ~A~%     ~A" 
					 pos-in-seg mn-segm mn-tokens next-ctr))))
    mm-segm))




(defvar *cursor* nil 
  "Place (a container) in the MOSS msg-ctr structure where parsing is occurring.")

	  (setf *cursor* msg-ctr) ;; in edifact-post-process

(defun peek-de (&key (cursor *cursor*))
  "Return the next de-ctr in the parse sequence, 
   or :eos (end of segment) if no more elements."
  (loop for place = *cursor* then (parent place)
	for result = (if (null place) 
			 :eos
			 (depth-first-search 
			  place
			  #'(lambda (n) 
			      (and (after-p n cursor)
				   (typep n 'de-ctr)))
			  #'content :on-fail nil))
	when result return result))

(defun adv-cursor (&key (cursor *cursor*))
  "Return the data element in the container plan one step ahead of CURSOR.
   If at the end of a segment, jump over to the next one."
  (let ((result (peek-de :cursor cursor)))
    (dbg-message :parser 5 "~%Cursor now on ~A" result)
    result))




(defun past-container-p (ctr pos-in-seg pos-in-celem)
  "Return T if POS-IN-SEG and POS-IN-CELEM (natural numbers, a cursor position) 
   is past the argument CTR."
 (and (> pos-in-seg (pos-in-seg ctr))
      (> pos-in-celem (pos-in-celem ctr))))




			     (loop while (and elems/
					  (past-container-p (car elems/) pos-in-seg pos-in-celem))
			       do (pop elems/))


	  (t (setf candidates
		   (loop for can in 
			 (remove-if-not 
			  #'(lambda (can)
			      ;; POD The following not quite! sg 2 is not nested in sg 1.
			      (or (and (zerop (sg-num *current-container*)) ; msg-ctr (4)?
				       (single-p (nesting can)))  ; it starts a 'toplevel sgrp'
				  (= (sg-num *current-container*) ; or is nested in the current
				     (last1 (nesting can))))) ; container.
			  (match-on-tag mn-seg (mig-trigger-segments)))
			 when (and (instance-qualifying-p mn-seg can)
				   (sgrp-qualifying-p mn-seg can))
			 collect can))


(defun trigger-segm-ctr-p (segm-ctr)
  "Returns T if segm-ctr is a trigger segment."
  (and (typep segm-ctr 'segm-ctr)
       (= (pos-in-msg segm-ctr) (first-segment segm-ctr))))

;(defmethod all-visible-here ((cursor de-ctr)) (all-visible-here (parent cursor)))
;(defmethod all-visible-here ((cursor comp-ctr)) (all-visible-here (parent cursor)))

(defmethod all-visible-here ((cursor segm-ctr))
  "Return a list of the segm-ctrs that are equally possible at position CURSOR.
   The list returned always contains CURSOR."
    (if (trigger-segm-ctr-p cursor)   ; POD THIS MUST BE A MISTAKE!
	(let ((sg-num (sg-num cursor)))
	  (if (null sg-num)
	      (list cursor)
	      (mapcar #'(lambda (c) (first-segment c :segm-ctr t))
		      (remove-if-not #'(lambda (c) 
					 (and (typep c 'sgrp-ctr)
					      (= (sg-num c) sg-num)))
				     (content (parent (parent cursor)))))))
	(list cursor)))



;;; Example of the use of this: *cursor* is somewhere in DELJITs SG1 DTM, 
;; e.g. (find-container nil :name "BuyerImporterNumberFunctionCode") = DELJIT.SG1.RFF.C506.1153(60:10:1)
;;; what is returned are all the NAD segm-ctrs for the SG2 parties. 
(defun peek-segm (&key (cursor *cursor*))
  "Return the list of potential next segm-ctrs in the parse sequence, 
   or :eof if no more segments. 'potential' means in the context of the 
   MOSS spec, not the EDIFACT standard message."
  (let ((one-candidate
	 (loop for place = cursor then (readers::parent place)
	       for result = (if (null place) 
				:eof
				(depth-first-search 
				 place
				 #'(lambda (n) 
				     (and (after-p n cursor)
					  (typep n 'segm-ctr)))
				 #'content :on-fail nil))
	       when result return result)))
    (VARS one-candidate)
    (if (eql one-candidate :eof) :eof (all-visible-here one-candidate))))


(defun segment-groups-at-pos (msg-type pos)
  "Return the segment group numbers (most-specific last) that contain 
   the position POS, or nil if pos is not nested."
  (sort 
   (mapcar #'fourth
	   (edi-trie-query-all `(edifact-nested-in ,(k2s msg-type) ,pos ?group)))
   #'<))


;;; This appears flawed in that it uses the cursor. Next trigger segment could
;;; move the cursor backward. More generally speaking, I think I'll soon find
;;; that peek-segm is useless.
(defun next-trigger-segment (&key (cursor *cursor*))
  "Return the next trigger segment (readers package intened  3-character symbol) 
   found in the message ata position forward of CURSOR 
   (or 'readers::UNT if no more trigger segments)."
  (if-bind (sgrp (depth-first-search 
		  cursor 
		  #'(lambda (n) (and (typep n 'sgrp-ctr) (after-p n cursor)))
		  #'content :on-fail nil))
	   (string (readers::seg-name (car (content sgrp))))
	   'readers::UNT))


  "Return the most-nested sgrp-ctr containing mn-seg, or nil if MN-SEG does not appear 
   to be in a segment group. If the most-nested sgrp-ctr has not changed since the
   last call to this function, return MSG-POS as the current message position, not that
   starting the segment group. In order for this function to work properly, it has to be
   called sequentially from ."

(defmethod select-segment ((mn-seg mn-segment) msg-type msg-pos)
  "Return values segm-ctr that matches the content of MN-SEG, considering the mn-seg.mn-tag, 
   qualifiers, and the values in mn-seg.mn-content. MSG-POS is only a hint,
   the call to select-segment-group here can reset it."
  (loop while (< msg-pos 10000) with sgrp-ctr = nil do ; look down message for this segment
	(mvs (sgrp-ctr msg-pos) (select-segment-group msg-type msg-pos mn-seg))
	(when-bind (candidates (remove-if-not #'(lambda (segm) 
						  (and (= msg-pos (pos-in-msg segm))
						       (eql sgrp-ctr (readers::parent segm))))
					      (just-type 'segm-ctr)))
	  (if (string= (mn-tag mn-seg) (string (seg-name (car candidates))))
	      (let ((qualified (loop for c in candidates
				     when (instance-qualifying-p mn-seg c) collect c)))
		(if (cdr qualified)
		    (warn "Ambiguous selection of segment instance, segment ~A" mn-seg)
		    (setf qualified (car qualified)))
		(return-from select-segment qualified))))
	(incf msg-pos 10))
  (warn "No match found for message segment ~A" mn-seg))




(defmemo edifact-trigger-segments (msg-type)
  "Return a list of sublists of the form (tag msg-pos segment-group) of the 
   segment groups in the EDIFACT message, MSG-TYPE."
  (with-trie-db (:edi)
    (setf msg-type (k2s msg-type))
    (let ((positions (mapcar #'fourth 
			     (trie-query-all 
			      `(edifact-msg-segment-group.pos ,msg-type ?group-number ?pos)))))
      (loop for group-pos in positions
	    collect (list 
		     (string (fourth 
			      (trie-query 
			       `(edifact-msg-pos.segment ,msg-type ,(+ 10 group-pos) ?segment-name))))
		     (+ 10 group-pos)
		     (last1 (segment-groups-at-pos msg-type (+ 10 group-pos))))))))


  (loop for cur = cursor then (car (peek-segm :cursor cur))
	when (eql cur :eof) return "UNT"
	when (typep cur 'sgrp-ctr) 
	return (string (readers::seg-name (first (readers::content cur))))))



  (macrolet ((warn! (&body format-stuff) 
	       `(progn (warn ,@format-stuff) (return-from parse-segment *current-sc*))))
    (when (and (eql next-de :eos) (data-content-p remaining))
      (warn! "Ignoring content after segment position ~A in ~A" pos segment))

    (loop for remaining on (seg-content segment)
	  for pos from 10
	  with next-de = (peek-de) 
	  when (and (eql next-de :eos) (data-content-p remaining))
	  do (warn ! "Ignoring content after position ~A in ~A" pos segment)
	  unless (string= (seg-tag segment) (seg-name (containing-segm-ctr next-de)))
	  do (warn! "Unanticpated 


(defun peek-segm ()
  "Return the list of potential next segm-ctrs in the parse sequence, 
   or :eof if no more segments. 'potential' means in the context of the 
   MOSS spec, not the EDIFACT standard message."
  (let ((one-candidate
	 (loop for place = *cursor* then (parent place)
	       with result = nil
	       when (null place) do (return-from peek-segm :eof)
	       do (setf result
			(depth-first-search place
					    #'(lambda (n) 
						(and (after-p n place)
						     (typep n 'segm-ctr)))
					    #'content))
	       when (typep result 'container) return result)))
    (all-visible-here one-candidate)))


(defun peek-segm ()
  "Return the list of potential next segm-ctrs in the parse sequence, 
   or :eof if no more segments. 'potential' means in the context of the 
   MOSS spec, not the EDIFACT standard message."
  (let* ((parent (parent *cursor*))
	 (siblings (content parent))
	 (one-candidate
	  (typecase *cursor*
	    (de-ctr
	     (if (eql *cursor* (last1 siblings))
		 
		
		
	 (loop for place = *cursor* then (parent place)
	       for siblings = (content (parent place))
	       with result = nil 
	       if (eql (last1 siblings
	       when (null place) do (return-from peek-segm :eof)
	       do (setf result
			(depth-first-search place
					    #'(lambda (n) 
						(and (after-p n place)
						     (typep n 'segm-ctr)))
					    #'content))
	       when (typep result 'container) return result)))
    (all-visible-here one-candidate)))
