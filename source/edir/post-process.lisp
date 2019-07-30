
(in-package :edir)

;;; Purpose: Convert the msg-neutral-msg to an instance of the message meta-model.

#|
   It might be reasonable to have provisions for extra data, 
   that is, to create ElementContainers and CompositeContainer where 
   "unanticipated" but EDI-legal data exists. It is probably best to just push 
   the string on the list and build the container while doing the validation. And it
   is probably only something to do at the de-ctr comp-ctr level. Warn on unanticipated
   segments, and (at least for now) don't traverse unanticipated segment groups. 

   There are three kinds of 'containers' used here, it gets confusing:
      (1) Container plan containers - from processing the data matrix.
      (2) mn-segments - basically just lists from the parser
      (3) Subtypes of EDI:|Container|
|#

(defvar *mnm* nil "diagnostic mesg-neutral-msg")
(defvar *current-container* nil "The msg-ctr or sgrp-ctr currently parsing into.")
(defvar *model-sg* nil "The instance of edi:|Container| or |Message| which
     is currently being parsed into.")

(defun edi-post-process (mnm)
  "Parse a msg-neutral-msg into an instance of a MOSS message."
  (with-slots (payload-segments) mnm
    (loop for sublis on payload-segments
	  while (cdr sublis) do (setf (slot-value (second sublis) 'mn-prev) (first sublis)))
    (let ((msg-type (msg-type mnm)))
      (if-bind (msg-ctr (gethash msg-type *container-plans*))    
	(let ((mofi:*model* (mofi:find-model :name msg-type)))
	  (setf mofi:*population* (mofi:ensure-model (format nil "My~A" msg-type) :force t
						     :model-class 'mofi:population
						     :model-n+1 mofi:*model*
						     :source-file mnm
						     :processing-results mofi:*results*))
	  (setf *model-sg* (make-instance 
			    (find-class (intern (format nil "~Acontainer" msg-type)
						msg-type))
			    :ctr-ref msg-ctr
			    :name (mofi:model-name mofi:*population*)))
	  (setf *mnm* payload-segments)
	  (setf *current-container* msg-ctr)
	  ;; Set readers:*containers*, used by just-type
	  (setf *containers* nil)
	  (depth-first-search msg-ctr #'fail #'content
			      :do #'(lambda (n) (push n *containers*)))
	  ;(with-debugging (:post 5)
	    (loop for mn-seg in payload-segments do
		  (parse-segment mn-seg)) ;)
	  (validate-model mofi:*population*))
	(error "Unrecognized message type: ~A. Parsing halted." msg-type)))))

(defun validate-model (edi-pop)
  "Validate syntactic, and presence constraints on EDI-POP
   a population of a EDI n+1 model."
  (loop for m across (members edi-pop) 
	when (typep m 'edi:|ElementContainer|) do
	(validate-field-length m)
	(validate-numeric-field m))
  edi-pop)

(defun segment-of (elem)
  "Return the Segment containing the argument data element, ELEM."
  (if (typep (mof:%owner elem) 'edi:|SegmentContainer|)
      (mof:%owner elem)
      (mof:%owner (mof:%owner elem))))

(defun validate-field-length (elem)
  "Warn when the data value length exceeds the maximum allowed."
  (let* ((val (edi:%value elem))
	 (elem-name (edi:%element-name elem)))
    (when-bind (max (readers:edifact-field-length (get elem-name 'edi::as-number)))
      (when (and (stringp val)
		 (> (length val) max))
	(warn 'edi-exceed-field-length
	      :property elem
	      :elem-name (get elem-name 'edi::as-number)
	      :object (segment-of elem)
	      :max-allowed max)))))

;;; POD decimal?
(defun validate-numeric-field (elem)
  "Warn when a field that should be numeric doesn't look numeric."
  (let ((val (edi:%value elem))
	(elem-name (edi:%element-name elem)))
    (when-bind (elem-num (get elem-name 'edi::as-number))
      (when (readers:edifact-numeric-p elem-num)
	(unless (cl-ppcre:scan "^\\d+$" val)
	  (warn 'edi-numeric-expected
		:property elem
		:elem-name (get elem-name 'edi::as-number)
		:object (segment-of elem)))))))

(defun data-content-p (content)
  "Returns true if the mnm.seg-content contains data."
  (notevery #'keywordp content))

(defun parse-segment (mn-seg)
  "Select a |SegmentContainer| and populate with |ElementContainer|s 
   and |CompositeContainers| using values from SEGMENT a mnm segment."
  (dbg-message :post 3 "~5%Parsing ~A" mn-seg)
  (when-bind (segm-ctr (select-segment mn-seg))
    (dbg-message :post 3 "~%Selecting segm-ctr ~A" segm-ctr)
    (unless (null (content segm-ctr))
      (populate-segm-ctr segm-ctr mn-seg)))
  (values))

(defun mig-trigger-segments ()
  "Return a list of segm-ctrs that are trigger segments for the MIG. Uses *containers*"
  (mapcar #'(lambda (sgrp-ctr) (car (content sgrp-ctr)))
	  (just-type 'sgrp-ctr)))

(defun trigger-segment-p (mn-seg)
  "Returns true if mn-seg.mn-tag names a trigger segment." 
   (member (mn-tag mn-seg) (mig-trigger-segments) 
	   :test #'string= 
	   :key #'(lambda (x) (string (tag x)))))

(defun control-segment-p (mn-seg)
  "Returns true if arg MN-SEG is a UNS segment control segment."
  (or (eql (mn-tag mn-seg) :UNS)
      (null (mn-content mn-seg))))
  
(defun match-on-tag (mn-seg containers)
  "Return those containers that have the same tag as MN-SEG"
  (let ((tag (mn-tag mn-seg)))
    (remove-if-not #'(lambda (c) (eql tag (tag c))) containers)))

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
     (4) Eliminate all segment-groups (but not nil) prior to *current-container* using sg-num.
         Note that sg-num will decrement in this loop as the search backs outwards to parent sg-ctrs.
         Include forward segment-groups for which the mn-seg is a trigger.
     (5) On remaining segment-groups, use sg-qualifiers against mn-seg, and
         other mn-seg.next(...next) to determine which sg-ctr we are in. 

What the "'can't go back" condition on sg-num (see (4) below) means is that 
the only way back to a lower sg-num is through popping up to the parent 
in which the current segment is nested. 
|#
(defun select-segment (mn-seg)
  "Return the segm-ctr that matches mn-seg, based on *current-container* and values
   found in MN-seg and segments following MN-SEG in the file (used in sgrp-qualifying)."
  (let (candidates consider)
    (cond ((setf candidates 
		 (loop for can in 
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
	  ((not (or (trigger-segment-p mn-seg) ; (2)
		    (control-segment-p mn-seg)))
	   (warn 'edi-no-match-on-tag :object mn-seg :tag (mn-tag mn-seg)))
	  (t ; 'container' is a way to pop out of *current-container* to its parent.
	   (loop for container = *current-container* then (progn (dbg-message :post 3 "~% Nothing in sg ~A" 
									      (sg-num container))
								 (parent container))
		 ;; commits = constraints in-force at this container.
		 for commits = (remove-if #'(lambda (x) (> x (sg-num container))) ; 2008-12-03 was >=
					  (and container (sg-qualifiers container))
					  :key #'car)
		 with sg-num = nil
		 while container do
		 (setf sg-num (sg-num container))
		 (dbg-message :post 3 "~% sg-num = ~A" sg-num)
		 (dbg-message :post 5 "~% container = ~A commits = ~A" container commits)
		 (setf candidates
		       (loop for can in 
			     (setf consider
				   (match-on-tag ; (3)
				    mn-seg
				    (mapcar #'(lambda (sgrp) (first (content sgrp)))
					    (remove-if #'(lambda (sgrp) ; no going back to past segment groups 
							   (< (sg-num sgrp) sg-num)) ; (4) 
						       (remove-duplicates ; 2008-12-01
							(append
							 (forward-trigger sg-num (mn-tag mn-seg))
							 (just-type 'sgrp-ctr (content container))))))))
			     when (and ;(content can)                ; 2008-06-10 ignore if null segment.
				   (parent-qualifying-p can commits) ; 2008-10-5 new
				   (sgrp-qualifying-p mn-seg can))   ; (5)  No need to check instance-qualifiers...
			     collect can))                       ; ...trigger is always M 1.
		 when candidates return nil)
	   ;; Entering new segment group (if candidates)...create an object for it too.
	   (let ((chosen-segm
		  (cond ((null candidates)
			 (unless (control-segment-p mn-seg)
			   (warn 'edi-no-match-on-qualifications :object mn-seg
				 :considered consider)))
			((cdr candidates)
			 (let ((best-candidate (remove-duplicates (remove-if #'null candidates :key #'sg-qualifiers))))
			   (cond ((cdr best-candidate)
				  (warn "Ambiguous selection of target segment instance, segment ~A." mn-seg)
				  (dbg-message :post 3 "~%candidates= ~{~%  ~A~}" best-candidate)
				  (car best-candidate))
				 (t (car candidates)))))
			(t (car candidates)))))
	     (when (eql (mn-tag mn-seg) :UNS) ; not control-segment-p, just this one.
	       (setf *current-container* (car (just-type 'msg-ctr))))
	     (when chosen-segm
	       (let* ((sg (parent chosen-segm))
		      (model-sg (make-instance (find-class (intern (readers::name sg) 
								   (readers::msg-type sg)))
					       :ctr-ref sg
					       :segment-group-number (sg-num sg)))
		      (parent-sg (last-object-of-type (parent sg)))) ; parent-sg may be a |MessageContainer|
		 (dbg-message :post 3 "~% Putting ~A in owned-elements of ~A" model-sg parent-sg)
		 (setf (mof:%owner model-sg) parent-sg)
		 (setf *model-sg* model-sg)
		 (setf *current-container* sg)))
	     chosen-segm)))))


;;; candidate = ((2 "NAD" "3035=BY") (5 "CTA" "3139=IC"))
;;; commits  =  ((2 "NAD" "3035=UD"))
(defun parent-qualifying-p (candidate commits)
  "Return t if candidate (a segm-ctr) satisfies the COMMITS (sg-qualifiers)."
  (loop for (sg-num tag test) in commits do 
	(when-bind (check-me (find-if #'(lambda (x) (and (= (first x) sg-num) (eql (second x) tag)))
				      (sg-qualifiers candidate)))
	  (unless (string= (third check-me) test)
	    (return-from parent-qualifying-p nil)))
	finally (return t)))


(defun last-object-of-type (ctr)
  "Find the most recently created member of the mofi:*population*
  that has CTR as it's ctr-ref."
  (let ((mems (members mofi:*population*)))
    (loop for i from (1- (fill-pointer mems)) downto 0
	  for obj = (aref mems i)
	  when (eql ctr (edi:%ctr-ref obj)) return obj)))

(defun visible-at-sg-num (sg-num)
  "Return the list of consing SG-NUM with sg-nums that are visible in the MIG at SG-NUM."
  (sort 
   (remove-duplicates
    (cons sg-num ; POD needed for null trigger segm?
	  (remove-if #'null 
		     (if (zerop sg-num)
			 ;; This returns the sg-nums of things visible where SG-NUM=0 is parent. 
			 (mapcar #'(lambda (s) (car (nesting s))) (just-type 'segm-ctr))
			 (loop for s in (just-type 'segm-ctr)
			       for pos = (position sg-num (nesting s) :test #'=)
			       with result = nil
			       when pos do (pushnew (nth (1+ pos) (nesting s)) result)
			       finally return result))))
    :test #'=)
   #'<))

;;; "AT" and visible-segs test added 2008-06-11. 
;;; 'one segment group forward' means it is visible from the parent of SG-NUM.
(defun forward-trigger (sg-num tag)
  "Return nil or a list of one sgrp-ctr in segment groups AT or 
  'one segment group forward' of SG-NUM (integer) that have TAG (a string) as a trigger."
  ;; fwd-sg must be sorted because trigger elements are NOT unique 
  ;; (might be unique at a given level of nesting, haven't checked)
  (let ((visible-segs (visible-at-sg-num sg-num)))
    (loop for fwd-sg in (sort (remove-if #'(lambda (sg) ; was <= pre 2008-06-11
					     (or (< (sg-num sg) sg-num) ; not forward
						 (not (member (sg-num sg) visible-segs :test #'=))))
				       (just-type 'sgrp-ctr))
			    #'< :key #'sg-num)
	for segm = (car (content fwd-sg))
	when (and segm (string= tag (string (tag segm))))
	collect fwd-sg)))

(defun segm-ctr-in-vicinity (segm-ctr tag)
  "Return the first segm-ctr that is a sibling of SEGM-CTR and has
   tag (string) TAG."
  (if (string= (tag segm-ctr) tag)
      segm-ctr
      (find tag ;2008-05-24 why only after? (remove-if-not #'(lambda (n) (after-p n segm-ctr))
	    (just-type 'segm-ctr (content (parent segm-ctr)))
	    :test #'string= :key #'tag)))

(defun parent-at-sg-num (ctr sg-num)
  "Return the parent container (a sgrp-ctr or msg-ctr) of CTR  at segment group SG-NUM."
  (cond ((null ctr) (warn "No parent of ~A at sg-num ~A." ctr sg-num)) 
	((null sg-num) ctr)
	((equal sg-num (sg-num ctr)) ctr) ; nil or an integer
	(t (parent-at-sg-num (parent ctr) sg-num))))

;;; Note that this is only called while parsing an inner segment group, and it
;;; is called with the outer segment group, which therefore has at least one 
;;; segm-ctr instantiated. 
(defun mn-seg-starting-at (sgrp-ctr)
  "SGRP-CTR.content contains segm-ctrs at least one of which must have been instantiated.
   (A mn-seg.assigned-ctr references a segm-ctr in it). This returns a list of length <= LEN 
   of mn-segs beginning at the first in the sgrp-ctr (first is already instantiated).
   SGRP-CTR might be the msg-ctr."
  ;; Find first container used. POD why am I having a hard time writing this? :
  (or (loop for ctr in (readers::content sgrp-ctr)
	    for mn-seg = (find ctr *mnm* :key #'assigned-ctr)
	    when mn-seg return mn-seg)
      (error "No starting segment: ~A" (readers::name sgrp-ctr))))

(defun mn-segs-processed-same-parent (mn-seg parent)
  "Return a list of mn-segs that have been processed (segm-ctrs have been assigned)
   starting at MN-SEG and for which PARENT is the parent of the assigned-ctr."
  (loop for prev = mn-seg then (mn-prev prev) with result = nil
	while (and prev 
		   (assigned-ctr prev) 
		   (eql parent (parent (assigned-ctr prev))))
	do (push prev result) finally return result))

(defun next-n-mn-segs (mn-seg &optional (n 10))
  "Return a list of at most n mn-segs after mn-seg."
  (loop for i from 1 to n 
	for next = (mn-next mn-seg) then (mn-next next)
	while next collect next))

;;; Typically this just returns mn-seg, or another nearby (can look forward(!) or back over mn-segs). 
;;; 2008-05-24: But when the constraint concerns another (already processed) segment group instance, it goes there.
(defun mn-at-constraint (mn-seg constraint segm-ctr)
  "Return the mn-seg that is the concern of CONSTRAINT. 
   If constraint.sg-num = segm-ctr.sg-num it, then it concerns this segment group:
        If constraint.tag = mn-seg.tag, then return MN-SEG. 
        Otherwise the constraint might concern another tag in this sg-grp instance.
   If NOT constraint.sg-num = segm-ctr.sg-num, then have to start the search
   at the parent-at-sg-num of SEGM-CTR. That entails using assigned-ctr to
   find your way to the mn-seg to return."
  (dbind (sg-num tag exp) constraint ; constraints look like (4 :NAD "3035=UD")
    (declare (ignore exp)) 
    (cond ((and (equal sg-num (sg-num segm-ctr)) ; Match. Return it.
		(eql tag (mn-tag mn-seg)))
	   mn-seg)
	  ((equal sg-num (sg-num segm-ctr)) ; Look forward, (and backward if there were mn-segs processed).
	   (find tag (append (mn-segs-processed-same-parent (mn-prev mn-seg) (parent segm-ctr))
			     (list mn-seg)
			     (next-n-mn-segs mn-seg)) ; POD don't want to leave the current sgrp here, 
		 :key #'mn-tag))                      ; but not processing to know that.
	  (t 
	   (unless nil ; (constraint-violates-mn-parent mn-seg constraint)
	     ;; Here we navigate to a parent segment. The mn-seg we need to look
	     ;; at is guaranteed to have already been processed.
	     (let ((parent (parent-at-sg-num segm-ctr sg-num)))
	       (unless parent (error "Segment ~A: Segment not linked. (No group?): ~A" 
				     (line-number mn-seg) (mn-segment-string mn-seg)))
	       (let ((mn-start (mn-seg-starting-at parent)))
		 (find tag (append (mn-segs-processed-same-parent mn-start parent)
				   (list mn-start)
				   (next-n-mn-segs mn-start))
		       :key #'mn-tag :test #'string=))))))))

;;; Note * : 2008-05-24: Typically the constraint concerns the segment group we are
;;;          parsing in, but like in IFTMBF TSR, it could concern a parent segment group.
;;;          (In IFTMBF TSR case, SG15 TSR info is only associated with SG10 NAD 3035=FW.)
;;;          This is where use of mn-segment.assigned-ctr began. 

#| Note ** : Here is an example motivating the checking at the loop 'finally': 
    - The mn-at-constraint for the NAD is the PortOfLoading NAD, segment 18, which is where we are parsing. 
    - The mn-at-constraint for the CL is 17, because we are matching against PlaceOfReceipt. It should be 19!
    - 19 would cause the match to fail (correctly). 
    It should be 19 because 18 starts a new segment group. 
    ==> Fail when the MN-SEG is a trigger for the sgrp-ctr of SEGM-CTR and one of the mns-used
        is prior to MN-SEG and in the sg-num of SEGM-CTR.
segm-ctr = #<segm-ctr PlaceOfReceipt_NAD EDIPath=IFTMBF.SG10[NAD.3035=CL,LOC.3227=88].NAD(470)> 
c = (10 "NAD" "3035=CL") mn-at-constraint = #<mn-segment (18) NAD+CL+++Rotterdam'> mn-val = NIL ct-val = "CL" 
c = (10 "LOC" "3227=88") mn-at-constraint = #<mn-segment (17) LOC+88+NLRTM::6'> mn-val = "CL" ct-val = "88" 
|#
(defun sgrp-qualifying-p (mn-seg segm-ctr)
  "Return T if MN-SEG (and its mn-seg.next etc. as necessary) matches the 
   sg-qualifier constraints of SEGM-CTR. Those constraints may require examining
   mn-seg.next, (2008-05-24 ...and might require looking at parent SGs)."
  ;(dbg-message :post 3 "~%In sgrp-qualifying-p segm-ctr = ~A" segm-ctr)
  (if-bind (constraints (sg-qualifiers segm-ctr)) ;; Constraints look like (2 :NAD '3035=BY').
     (loop for c in constraints
	   for tag = (second c)
	   for exp = (third c)
	   for ct-val = (second (split exp #\=))
	   for mn-at-cnstrnt = (mn-at-constraint mn-seg c segm-ctr) ; Note *
	   for mn-val = (get-value-by-constraint mn-at-cnstrnt
						 (or (assigned-ctr mn-at-cnstrnt) 
						     (segm-ctr-in-vicinity segm-ctr tag))
						 c)
	   collect mn-at-cnstrnt into mns-used
	   unless ct-val do 
	   (progn (warn "Segment qualification error on constraint ~A." exp)
		  (return-from sgrp-qualifying-p nil))
	   unless (and (stringp mn-val)
		       (string= mn-val ct-val)) return nil
	       ;; Note **
           finally return (let ((trigger-seg (when-bind (sg-num (sg-num segm-ctr))
					       (string (readers:edi-trigger-segment 
							(readers::msg-type segm-ctr) sg-num)))))
			    (or (not (string= trigger-seg (mn-tag mn-seg)))
				(let ((prior (remove-if #'(lambda (x) (>= x (line-number mn-seg)))
							mns-used :key #'line-number))
				      (this-sg-num (sg-num segm-ctr)))
				  (notany #'(lambda (x) (= (sg-num (assigned-ctr x))
							   this-sg-num)) 
					  prior)))))
     ;; No constraints, return T...
     t))


;;; POD This should probably change to be like sgrp-qualifying-p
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
  "Return the mn-de in mn-seg, if any, that is at the same position as the
   element named in CONSTRAINT (searching thorugh SEGM-CTR for that position). 
   CONSTRAINT is an sg-qualifiers or instance-qualifiers, eg (2 'NAD' '3035=BY').
   We only need here the element number (e.g. the 3035)."
  (let ((elem (first (split (third constraint) #\=))))
    (setf elem (read-from-string elem nil 0))
    (when-bind (de-ctr (find elem (de-content segm-ctr) :key #'elem-num :test #'=))
      ;; found de-ctr with that correct element number...
      (let ((elem-pos (pos-in-seg de-ctr))
	    (celem-pos (pos-in-celem de-ctr)))
	(when-bind (result (find-if #'(lambda (de) (and (= elem-pos (pos-in-seg de))
							(= celem-pos (pos-in-celem de))))
				    (mn-content mn-seg)))
	  (mn-de-val result))))))

(defmethod make-one ((ctr readers::container) parent &rest initargs)
  "Create an instance of the argument container."
  (let ((class-name (intern (readers::name ctr) (readers::msg-type ctr))))
    (let ((result (apply #'make-instance class-name initargs)))
      (typecase ctr
	(segm-ctr (setf (edi:%tag result) (tag ctr)))
	(comp-ctr (setf (edi:%composite-name result) (kintern (readers::celem-num ctr))))
	(de-ctr   (setf (edi:%element-name result) (kintern (format nil "E~A" (readers::elem-num ctr))))))
      (setf (edi:%ctr-ref result) ctr)
      (setf (edi:%edi-path result) (edipath-string ctr))
      (setf (mof:%owner result) parent)
      (dbg-message :post 3 "~%Made a ~S, initargs = ~S" result initargs)
      result)))

(defmethod insert-content ((ctr readers::container) value (parent edi:|Container|))
  "Create an ElementContainer or CompositeContainer for CTR.
   Set mm-ctr.value = VALUE and push-last the new container into the 
   parent Container."
  (dbg-message :post 5 "~%Inserting value ~A into ~A" value ctr)
  (let ((mm-container (etypecase ctr
			(de-ctr (make-one ctr parent :value value))
			(comp-ctr (make-one ctr parent)))))
    ;(push-last mm-container (edi:%content parent))
    mm-container))

#+nil
(defun tryme (segm-ctr mn-segm)
  "Diagnosic to populate one segment container."
  (with-debugging (:post 3)
  (let* ((msg-type :invoic)
	 (mofi:*model* (mofi:find-model :name msg-type)) 
	 (mofi:*population* (mofi:ensure-model (format nil "My~A" msg-type) :force t
					       :model-class 'mofi:population
					       :model-n+1 mofi:*model*
					       :processing-results mofi:*results*)))
    (populate-segm-ctr segm-ctr mn-segm))))

(defun populate-segm-ctr (segm-ctr mn-segm)
  "Create the meta-model segment container and populate it."
  (let ((tokens (copy-seq (mn-content mn-segm)))
	(containers (copy-seq (content segm-ctr))) ; this is 'top-level' (some are comp-ctr).
	(mm-segm (make-one segm-ctr *model-sg*)))
    (setf (assigned-ctr mn-segm) segm-ctr)
    (dbg-message :post 3 "~% containers = ~{~%       ~A~}" containers)
    (dbg-message :post 3 "~% tokens = ~{~%        ~A~}" tokens)
    (loop for ctr = (car containers)
	  for token = (car tokens)
	  for val = (and token (mn-de-val token))
	  while (and tokens containers) do ; POD not good for repeating.
	  (dbg-message :post 3 "~% token = ~A ctr = ~A" token ctr) do
	  (dbg-message :post 5 "~% pos-in-seg (tok) = ~A pos-in-seg (ctr) = ~A" 
		       (pos-in-seg token) (pos-in-seg ctr))
	  (cond ((= (pos-in-seg token) (pos-in-seg ctr))
		 (etypecase token
		   (sa-mn-de ; comsumes one token
		    (unless (or (typep ctr 'de-ctr)  (eql :ignore val))
		      (warn "Position ~A: Stand-alone data. MOSS composite ~A expected." 
			    (pos-in-seg ctr) (readers::name ctr)))
		    (unless (eql :ignore val) (insert-content ctr val mm-segm))
		    (pop tokens))
		   (cp-mn-de ; comsumes (0,*) tokens. 
		    (unless (or (typep ctr 'comp-ctr) (eql :ignore val))
		      (error "Position: ~A: Composite data. MOSS Stand-alone ~A expected." 
			     (pos-in-seg ctr) (readers::name ctr)))
		    (setf tokens (populate-composite ctr mm-segm tokens mn-segm))))
		 (pop containers))
		((> (pos-in-seg token) (pos-in-seg ctr)) ; then no data for this composite
		 (pop containers))
		(t ; Not something we are looking for. 
		 (unless (eql :ignore val)
		   (warn 'edi-no-mapping-for-value :object mn-segm :mn-de token))
		 (pop tokens))))))

(defun populate-composite (comp-ctr mm-segm tokens mn-segm)
  "Populate the comp-ctr COMP-CTR with values form the list TOKENS.
   return tokens not consumed"
  (dbg-message :post 3 "~%==== Entering composite loop: ~A" comp-ctr)
  (let ((containers (copy-seq (content comp-ctr)))
	(mm-comp (insert-content comp-ctr nil mm-segm))
	(pos-in-seg (pos-in-seg (car tokens))))
    (loop for ctr = (car containers)
	  for token = (car tokens)
	  for val = (and token (mn-de-val token))
	  while (and tokens containers (= pos-in-seg (pos-in-seg token))) do
	  (dbg-message :post 3 "~% token = ~A ctr = ~A" token ctr)
	  (cond ((= (pos-in-celem token) (pos-in-celem ctr))
		 (unless (eql :ignore val) (insert-content ctr val mm-comp))
		 (pop containers)
		 (pop tokens))
		(t ; Not something we are looking for. 
		 (unless (eql :ignore val)
		   (warn 'edi-no-mapping-for-value :object mn-segm :mn-de token))
		 (pop tokens))))
    (dbg-message :post 3 "~%----- Leaving composite loop with tokens: ~A" tokens)
    tokens))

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




  


  