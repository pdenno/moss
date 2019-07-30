
(in-package :edifactp)

;;; Purpose: Convert the msg-neutral-msg to an instance of the message meta-model.

#|
   It might be reasonable to have provisions for extra data, 
   that is, to create ElementContainers and CompositeContainer where 
   "unanticipated" but EDIFACT-legal data exists. It is probably best to just push 
   the string on the list and build the container while doing the validation. And it
   is probably only something to do at the de-ctr comp-ctr level. Warn on unanticipated
   segments, and (at least for now) don't traverse unanticipated segment groups. 

   There are three kinds of 'containers' used here, it gets confusing:
      (1) Container plan containers - from processing the data matrix.
      (2) mn-segments - basically just lists from the parser
      (3) Subtypes of EDIFACT:|Container|
|#

(defvar *mnm* nil "diagnostic mesg-neutral-msg")
(defvar *current-container* nil "The msg-ctr or sgrp-ctr currently parsing into.")
(defvar *current-sg-num* 0 "The highest segment group number parsed into (no turning back).")

(defun edifact-post-process (msg-neutral-msg)
  "Parse a msg-neutral-msg into an instance of a MOSS message."
  (with-slots (payload-segments header-segments) msg-neutral-msg
    (let ((msg-type 
	   (when-bind (unb (find (find-class 'mn-header-unh) header-segments :key #'class-of))
	     (slot-value unb 'msg-type))))
      (if-bind (msg-ctr (gethash msg-type *container-plans*))    
	(let* ((mofi:*model* (mofi:find-model :name msg-type)) 
	       (mofi:*population* (mofi:ensure-model (format nil "My~A" msg-type) :force t
						     :model-class 'mofi:population
						     :model-n+1 mofi:*model*
						     :source-file msg-neutral-msg
						     :processing-results mofi:*results*)))
	  (setf *mnm* payload-segments)
	  (setf *current-container* msg-ctr)
	  (setf *current-sg-num* 0)
	  ;; Set readers:*containers*, used by just-type
	  (setf *containers* nil)
	  (depth-first-search msg-ctr #'fail #'content
			      :do #'(lambda (n) (push n *containers*)))
	  ;(with-debugging (:parser 5)
	    (loop for mn-seg in payload-segments
		  do  (parse-segment mn-seg)) ;)
	  (validate-model mofi:*population*))
	(error "Unrecognized message type: ~A. Parsing halted." msg-type)))))

(defun validate-model (edifact-pop)
  "Validate syntactic, and presence constraints on EDIFACT-POP
   a population of a EDIFACT n+1 model."
  edifact-pop)

(defun data-content-p (content)
  "Returns true if the mnm.seg-content contains data."
  (notevery #'keywordp content))

(defun parse-segment (mn-seg)
  "Select a |SegmentContainer| and populate with |ElementContainer|s 
   and |CompositeContainers| using values from SEGMENT a mnm segment."
  (dbg-message :parser 5 "~2%Parsing ~A" mn-seg)
  (when-bind (segm-ctr (select-segment mn-seg))
    (dbg-message :parser 5 "~%Selecting segm-ctr ~A" segm-ctr)
    (let ((mm-seg (populate-segm-ctr segm-ctr mn-seg)))
      (dbg-message :parser 5 "~%Completed segment ~A" mm-seg)))
  (values))

(defun mig-trigger-segments ()
  "Return a list of segm-ctrs that are trigger segments for the MIG. Uses *containers*"
  (mapcar #'(lambda (sgrp-ctr) (car (content sgrp-ctr)))
	  (just-type 'sgrp-ctr)))

(defun names-trigger-p (mn-seg)
  "Returns true if mn-seg.mn-tag names a trigger segment." 
  (member (mn-tag mn-seg) (mig-trigger-segments) 
	  :test #'string= 
	  :key #'(lambda (x) (string (seg-name x)))))

(defun match-on-tag (mn-seg containers)
  "Return those containers that have the same tag as MG-SEG"
  (let ((tag (mn-tag mn-seg)))
    (remove-if-not #'(lambda (c) (string= tag (string (seg-name c)))) containers)))

#|	    
Can test this by walking through the message and updating the msg-pos as you go. 

Note that a trigger segment doesn't uniquely identify a segment in a message, 
but I think it must in conjunction with knowledge of the current (where reading 
is occurring) segment group. Thus *current-sgrp-ctr*. Segment group number can
only increase or revert to nil on subsequent calls.

To Do: The cardinality column values of the data matrix, should be carried in the
       the "objects" (segments and segment groups) to which they apply. And this
       column is specific to the message type. Reason: It might be useful to use the 
       cardinality column data to eliminate the possibility that it is that 
       trigger segment being referred to: If before that trigger segment there are 
       segment groups and segments that are mandatory, then it cannot be the 
       trigger segment to which this mn-seg refers. (Should also look at the 
       ISO 9735 spec, to be certain that the selection conditions I'm referring to here 
       are consistent with the spec...that it doesn't provide another, more syntactic
       means to do this.)

   Clause 12: "The UGH/UGT segment group shall be used in a message specification when it is 
   not otherwise possible to ensure unambiguous identification of each message segment upon 
   receipt THROUGH THE BASIS OF THE SEGMENT TAG AND THE SEGMENT'S POSITION IN THE TRANSFERRED 
   MESSAGE (see annex C)." (POD: an element in UGH names the sg number)... that's pretty much
   all it says on the topic, but I'm interpreting it to mean that if there is a mandatory
   segment, non-target, prior to the segment, that's sufficient.

Procedure to identify the segm-ctr:

 (1) If mn-seg matches a non-trigger segment in *current-container* return it. 
 (2) Else mn-seg must be a trigger segment.
     (3) Identify, by mn-seg.tag, the sgrp-ctrs (and msg-ctr) where mn can reside. (Against MIG)
     (4) Eliminate all segment-groups (but not nil) prior to *current-sgrp* using sg-num.
     (5) On remaining segment-groups, use sg-qualifiers against mn-seg, and
             other mn-seg.next(...next) to determine which sg-ctr we are in. 
|#
(defun select-segment (mn-seg)
  "Return the segm-ctr that matches mn-seg, based on *current-container* and values
   found in MN-seg and segments following MN-SEG in the file (used in sgrp-qualifying)."
  (let (candidates consider)
    (cond ((setf candidates (loop for can in 
				  (setf consider 
					(match-on-tag ; (1)
					 mn-seg 
					 (remove-if #'(lambda (x) (member x (mig-trigger-segments)))
						    (just-type 'segm-ctr (content *current-container*)))))
				  when (instance-qualifying-p mn-seg can) collect can))
	   (if (cdr candidates) 
	     (warn 'edi-ambiguity-in-instance-qualification
		   :object mn-seg
		   :considered consider)
	     (car candidates)))
	  ((not (names-trigger-p mn-seg)) ; (2)
	   (warn 'edi-no-match-on-tag :object mn-seg :tag (mn-tag mn-seg)))
	  (t ;; POD First need to decide whether to pop out of *current-container* (sg2 not in sg1)
	     ;; maybe do this in a loop, until you are back to the msg-ctr???
	   (loop for container = *current-container* then (parent container)
		 while container do
		 ;; POD 2008-02-25 -- put (setf *current-sg-num*) here???
		 (setf candidates
		       (loop for can in 
			     (setf consider
				   (match-on-tag ; (3)
				    mn-seg
				    (mapcar #'(lambda (sgrp) (first (content sgrp)))
					    ;; POD! 2008-02-25 Is this 'no going back' thing true?
					    ;; *current-sg-num* must decrement for multiple instances
					    ;; of a segment group (consider invoice line item). 
					    (remove-if #'(lambda (sgrp) ; no going back to past segment groups 
							   (< (sg-num sgrp) *current-sg-num*)) ; (4)
						       (just-type 'sgrp-ctr (content container))))))
			     when (sgrp-qualifying-p mn-seg can) ; (5)  No need to check instance-qualifiers...
			     collect can))                       ; ...trigger is always M 1.
		 when candidates return nil)
	   ;; Entering new segment group (if candidates)
	   (when candidates 
	     (setf *current-container* (parent (car candidates)))
	     (setf *current-sg-num* (max *current-sg-num* (sg-num (parent (car candidates))))))
	   (cond ((null candidates)
		  (warn 'edi-no-match-on-qualifications :object mn-seg
			:considered consider))
		 ((cdr candidates)
		  (let ((best-candidate (remove-if #'null candidates :key #'sg-qualifiers)))
		    (cond ((cdr best-candidate)
			   (warn "Ambiguous selection of target segment instance, segment ~A" mn-seg)
			   (car best-candidate))
			  (t (car candidates)))))
		 (t (car candidates)))))))

;;; In almost all uses of x-qualifying-p this will return mn-seg!
(defun mn-seg-in-vicinity (mn-seg tag)
  "Search starting at MN-SEG for a mn-seg with tag TAG (a string)."
  (loop for i from 1 to 25
	for seg = mn-seg then (mn-next seg)
	when (string= (mn-tag seg) tag) return seg
	finally do (warn "No ~A segment in vicinity of ~A." tag mn-seg)))

(defun segm-ctr-in-vicinity (segm-ctr tag)
  "Return the first segm-ctr that is a sibling of SEGM-CTR and has
   tag (string) TAG."
  (if (string= (seg-name segm-ctr) tag)
      segm-ctr
      (find tag (remove-if-not #'(lambda (n) (after-p n segm-ctr))
			       (just-type 'segm-ctr (content (parent segm-ctr))))
	    :test #'string= :key #'seg-name)))

(defun sgrp-qualifying-p (mn-seg segm-ctr)
  "Return T if MN-SEG (and its mn-seg.next etc. as necessary) matches the 
   sg-qualifier constraints of SEGM-CTR. Those constraints may require examining
   mn-seg.next etc." ; Constraints look like (2 'NAD' '3035=BY').
  (if-bind (constraints (sg-qualifiers segm-ctr))
    (loop for c in constraints
	  for tag = (second c)
	  for ct-val = (second (split (third c) #\=))
	  for segm = (mn-seg-in-vicinity mn-seg tag)
	  for mn-val = (get-value-by-constraint segm (segm-ctr-in-vicinity segm-ctr tag) c)
	  unless ct-val do 
	  (progn (warn "Segment qualification error on constraint ~A." (third c))
		 (return-from sgrp-qualifying-p nil))
	  unless (and (stringp mn-val)
		      (string= mn-val ct-val)) return nil
	  finally return t)
    ;; No constraints, return T...
    t))

(defun instance-qualifying-p (mn-seg segm-ctr)
  "Returns T if the values in mn-segment pass the instance-qualifier conditions
   of the argument SEGM-CTR." ; Constraints look like (2 'NAD' '3035=BY').
  (if-bind (constraints (instance-qualifiers segm-ctr))
    (loop for c in constraints
	  for ct-val = (second (split (third c) #\=))
	  for segm = mn-seg ; pod no need for 'vicinity' ?... 
	  for mn-val = (get-value-by-constraint segm segm-ctr c) ;..or here?
	  unless ct-val do 
	  (progn (warn "Segment instance qualification error on constraint ~A." (third c))
		 (return-from instance-qualifying-p nil))
	  unless (and (stringp mn-val)
		      (string= mn-val ct-val)) return nil
	  finally return t)
    ;; No constraints, return T...
    t))

(defun get-value-by-constraint (mn-seg segm-ctr constraint)
  "Return the value in mn-seg or some segment following it, that matches CONSTRAINT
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


(defun edifact-data-p (val)
  "Return T if the argument VAL is data (as opposed to service character keywords)."
  (not (keywordp val)))

(defmethod make-one ((ctr readers::container) &rest initargs)
  "Create an instance of the argument container."
  (let ((class-name (intern (readers::name ctr) (readers::msg-type ctr))))
    (let ((result
	   (typecase ctr
	     (segm-ctr
	      (let ((result (apply #'make-instance class-name initargs)))
		(setf (edifact:%segment-name result) (seg-name ctr))
		result))
	     (t (apply #'make-instance class-name initargs)))))
      (setf (edifact:%ctr-ref result) ctr)
      (setf (edifact:%edi-path result) (edipath-string ctr))
      (dbg-message :parser 5 "~%Made a ~S, initargs = ~S" result initargs)
      result)))

(defmethod insert-content ((ctr readers::container) value (parent edifact:|Container|))
  "Create an ElementContainer or CompositeContainer for CTR.
   Set mm-ctr.value = VALUE and push-last the new container into the 
   parent Container."
;  (format t "~%Inserting value ~A into ~A" value ctr)
  (let ((mm-container (etypecase ctr
			(de-ctr (make-one ctr :value value))
			(comp-ctr (make-one ctr :content value)))))
    (push-last mm-container (edifact:%content parent))
    mm-container))

(defun tryme (segm-ctr mn-segm)
  "Diagnosic to populate one segment container."
  (with-debugging (:parser 5)
  (let* ((msg-type :invoic)
	 (mofi:*model* (mofi:find-model :name msg-type)) 
	 (mofi:*population* (mofi:ensure-model (format nil "My~A" msg-type) :force t
					       :model-class 'mofi:population
					       :model-n+1 mofi:*model*
					       :processing-results mofi:*results*)))
    (populate-segm-ctr segm-ctr mn-segm))))

;;; Recall that the first + (before 10 position) is not in mn-content.
(defun populate-segm-ctr (segm-ctr mn-segm)
  "Create the meta-model segment container and populate it."
  (let ((mn-tokens (mn-content mn-segm))
	(mm-segm (make-one segm-ctr))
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

;(declaim (inline after-p))
(defun after-p (ctr1 ctr2)
  "Return T if ctr1 is after ctr2 in the msg-ctr structure."
  (and (not (eql ctr1 ctr2))
       (eql ctr1 (second (sort-containers (list ctr1 ctr2))))))

;;; There once was a tryme like this, but now I don't use peek-segm,
;;; and no :eof. If you want to see what the sort looks like, print Kim's XML.
#+nil
(defun tryme ()
  (setf *cursor* (car (readers::just-type 'msg-ctr)))
  (loop for i from 1 to 500 until (eql *cursor* :eof) 
	do (setf *cursor* (adv-cursor))))




  


  