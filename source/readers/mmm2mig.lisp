
;;; Purpose: Create Configurations in an MMM-based EDIFACT RepositorySet for some set of MOSS Messages.

(in-package :mmm-user)

(defvar *def* nil "Dynamically bound to the current MM object in scope of with-instance.")

;;; This IS NOT a candidate for pod-utils. Each implementation differs (See the EXPRESS one.)
(defmacro with-instance ((type &rest init-args) &body body)
  "A macro that creates an object and provides with-slots to use it." 
  (let ((slot-names (mapcar #'clos:slot-definition-name (clos:class-slots (find-class type)))))
    ;; mofi:*population* will be bound, causing this to be pushed into *population*.members
    `(let* ((*def* (make-instance ',type ,@init-args)))
      (with-slots ,slot-names *def*
	(declare (ignorable ,@slot-names))
	,@body
	*def*))))

(declaim (inline popu))
(defun popu ()
  "Return the members vector of the MMM population."
  (mofi:members
   (mofi:find-model :name "MMM-DELJIT-DESADV-INVOIC" 
		    :models (session-models *spare-session-vo*))))

;;; POD Where to set this needs thought. 
#+nil
(defparameter *clean-repo-set-pos* (fill-pointer (popu))
  "Position where adding MIG objects starts.")

(defun toplevel-complete-mig ()
  "Add to the RepositorySet Configurations for the MOSS messages."
    (setf (fill-pointer (popu)) *clean-repo-set-pos*)
    (loop for msg-type in '(:deljit :desadv :invoic) 
	  do 
	  (setf *containers* nil)
	  (depth-first-search (gethash msg-type *container-plans*)
			      #'fail #'readers::content
			      :do #'(lambda (n) (push n *containers*)))
	  (mmm2mig msg-type)))

(defvar *msg-content-model* nil "The ContentModel of the current message.")
  
(defun mmm2mig (msg-type)
  "Create and populate a Configuration for the argument MSG-TYPE."
  (let ((mofi:*population* (mofi:find-model :name "MMM-DELJIT-DESADV-INVOIC" 
					    :models (session-models *spare-session-vo*)))
	(msg-ctr (gethash msg-type *container-plans*)))
    (setf *msg-content-model* (content-model-of msg-ctr))
    (with-instance (|Configuration|)
      (setf |name| (format nil "MOSS ~A" msg-type))
      (setf |forMessage| (content-model-of msg-ctr))
      (moss-restriction msg-ctr)
      (setf |restrictions|
	    (remove-if #'null (mapcar #'restriction *containers*)))
      (loop for r in |restrictions|
	    do (setf (%owner r) *def*)))))

;;; ---  content-model-of  ---

(defmethod content-model-of ((ctr msg-ctr))
  "Return the EDIFACT ContentModel from which the CTR will be MOSS-specialized."
  (let ((msg-name (readers::name ctr)))
    (find-if #'(lambda (x)
		 (and (typep x '|ElementModel|)
		      (string= (%comp-type x) "Message")
		      (%name x)
		      (string= msg-name (%name (%name x)))))
	     (popu))))

(defmethod content-model-of ((ctr sgrp-ctr))
  "Return the EDIFACT ContentModel from which the CTR will be MOSS-specialized."
  (let ((find-name (format nil "SG~A" (sg-num ctr))))
    (depth-first-search *msg-content-model*
			#'(lambda (n)
			    (and (typep n '|ElementModel|)
				 (when-bind (typ (%comp-type n))
				   (string= typ "SegmentGroup"))
				 (when-bind (name (%name n))
				   (string= (%name name) find-name))))
			#'(lambda (n)
			    (let ((defines (%defines n)))
			      (typecase defines
				(ocl:|Collection| (ocl:value defines))
				(list defines)))))))

;;; ---  content-use-of  ---

(defmethod content-use-of ((ctr msg-ctr))
  "Return the EDIFACT ContentUse from which the CTR will be MOSS-specialized.
   For the msg-ctr argument (like the sgrp-ctr argument), this have to be 
   created for the MIG."
  (msg-content-use (content-model-of ctr)))

(defmemo msg-content-use (msg-content-model)
  (with-instance (|ContentUse|) 
    (setf |content| msg-content-model)
    (setf |isConditional| :false)
    ;; POD Should have 1 or more restrictions....Don't know what those would be.
    (setf |maxOccurs| 1 |minOccurs| 1)))

(defmethod content-use-of ((ctr sgrp-ctr))
  "Return the EDIFACT ContentUse from which the CTR will be MOSS-specialized.
   These have to be created for the MIG, and then the created content use
   will be referenced as .restricts by multiple UseRestrictions, one for 
   each instance of the segment group -- so what here is the same ContentUse
   instance for each instance of the segment group with a given sg-num."
  (sgrp-content-use (content-model-of ctr)))

(defmemo sgrp-content-use (sgrp-content-model)
   "Create or return a ContentUse for the argument segment group ContentModel."
   (with-instance (|ContentUse|) 
     (setf |content| sgrp-content-model)
     (setf |isConditional| :false)
     ;; POD Should have 1 or more restrictions....Don't know what those would be.
     (setf |maxOccurs| 1 |minOccurs| 1)))

;;; Failing on content-use-of is often due to Ed's XMI not being in sync 
;;; with the data matrix. 
(defmethod content-use-of ((ctr segm-ctr))
  "Return the EDIFACT ContentUse from which the CTR will be MOSS-specialized
   These don't have to be created, and may be referenced multiple times, 
   one for each segm-ctr, if they all use the same EDIFACT segment 
   (e.g. if all are RFF segments in SG1 -- EDIFACT schema view)."
  (with-slots (tag sg-num) ctr
    (let* ((containing-model (if (zerop sg-num) ; containing-model is a ContentModel of a sgrp.
				 *msg-content-model*
				 (find (format nil "Segment group ~A" sg-num)
				       (remove-if-not 
					#'(lambda (x) (typep x '|ElementModel|))
					(ocl:value (%defines *msg-content-model*))) ; They aren't nested.
				       :key #'%title 
				       :test #'string=)))
	   (result
	    (when containing-model
	      (find tag 
		    (remove-if-not #'(lambda (x) (typep x '|ContentUse|))
				   (ocl:value (%contains (%content-model containing-model))))
		    :test #'string=
		    :key #'(lambda (x) (%name (%name (%content x))))))))
      (or result
	  (warn "Failed content-use-of on ~A" ctr)))))
				      
(defmethod content-use-of ((ctr comp-ctr)) 
  (with-slots (readers::celem-num) ctr
    (let* ((containing-model (when-bind (use (content-use-of (readers::parent ctr))) ; a ContentModel of a segm-ctr.
					(%content use)))
	   (result
	    (when containing-model 
	      (loop for m in (ocl:value (%defines containing-model))
		    with found = nil
		    when (and (typep m '|StructuredContent|)
			      (setf found
				    (find readers::celem-num
					  (remove-if-not #'(lambda (x) (typep x '|ContentUse|))
							 (ocl:value (%contains m)))
					  :test #'string=
					  :key #'(lambda (x) (%name (%name (%content x)))))))
		    return found))))
      (or result
	  (warn "Failed content-use-of on ~A" ctr)))))

;;; 2 look into the stack problem with qualifiers
;;; 3 write UseRestriction for unused. 
(defmethod content-use-of ((ctr de-ctr)) 
  (with-slots (readers::elem-num) ctr
    (let* ((containing-model (when-bind (use (content-use-of (readers::parent ctr))) 
			       (%content use)))
	   (elem-num (format nil "~A" readers::elem-num))
	   (result
	    (when containing-model
	      (loop for m in (ocl:value (%defines containing-model))
		    with found = nil
		    when (and (typep m '|StructuredContent|)
			      (setf found
				    (find elem-num
					  (remove-if-not #'(lambda (x) (typep x '|ContentUse|))
							 (ocl:value (%contains m)))
					  :test #'string=
					  :key #'(lambda (x) (%name (%name (%content x)))))))
		    return found))))
      (or result
	  (warn "Failed content-use-of on ~A" ctr)))))
  
;;; Currently there is no restriction on the message itself. 
(defmethod moss-restriction ((ctr msg-ctr))
  "Called recursively on content."
  (mapcar #'moss-restriction (readers::content ctr)))

;;; POD 3 the same ???
(defmethod moss-restriction ((ctr sgrp-ctr))
  (with-instance (|PathRestriction|)
    (setf |minOccurs| 1 |maxOccurs| 1) ; POD fix this.
    (setf |appliesTo| (path-of ctr))
    (setf (restriction ctr) *def*)
    (mapcar #'moss-restriction (readers::content ctr))))

(defmethod moss-restriction ((ctr segm-ctr))
  (with-instance (|PathRestriction|)
    (setf |minOccurs| 1 |maxOccurs| 1) ; POD fix this.
    (setf |appliesTo| (path-of ctr))
    (setf (restriction ctr) *def*)
    (mapcar #'moss-restriction (readers::content ctr))))

(defmethod moss-restriction ((ctr comp-ctr))
  (with-instance (|PathRestriction|)
    (setf |minOccurs| 1 |maxOccurs| 1) ; POD fix this.
    (setf |appliesTo| (path-of ctr))
    (setf (restriction ctr) *def*)
    (mapcar #'moss-restriction (readers::content ctr))))

(defmethod moss-restriction ((ctr de-ctr))
   (with-instance (|PathRestriction|)
     (setf |minOccurs| 1 |maxOccurs| 1) ; POD fix this.
     (setf |appliesTo| (path-of ctr))
     (setf (restriction ctr) *def*)))

(defun path-of (ctr &key exclude-qualifiers)
  "Return the Path object for the argument CTR, a container.
   EXCLUDE-QUALIFIERS is a list of segment groups at and below which 
   qualifiers should not be specified."
  (with-instance (|Path|)
    (setf |expression| (edipath-string ctr))
    (setf |form| :edipath)
    ;; pod I'm starting at root. Maybe could do better. 
    (setf |source| *msg-content-model*)
    (let ((legs (compute-path-legs ctr :exclude-qualifiers exclude-qualifiers)))
      (setf (%on-path (first legs)) *def*) ; emf xmi thing.
      (setf |firstLeg| (first legs))
      (setf |endLeg| (last1 legs)))))

(defun compute-path-legs (ctr &key exclude-qualifiers)
  "Return a list of PathLeg objects describing the argument CTR, a container."
    (let* ((ctr-path (loop for result = (list ctr) then (cons (readers::parent (car result)) result)
			  when (typep (car result) 'msg-ctr) return result))
	   (result
	    (loop for c in ctr-path
		  for nesting = (readers::nesting c)
		  collect (with-instance (|PathLeg|)
			    (setf |selects| (content-use-of c))
			    (unless exclude-qualifiers ; pod TEMP!!!!
			    (setf |qualifiers| 
				  (unless (or (intersection exclude-qualifiers nesting)
					      (and (member 0 exclude-qualifiers) (null nesting)))
				    (make-instance 'ocl:|Set|
						   :typ-d (mmm-typ-d '|KeyValue|)
						   :value (path-leg-qualifiers c)))))))))
      (loop for leg in result
	    for next in (cdr result) 
	    while next do (setf (%last-leg next) leg))
      result))

(defmemo mmm-typ-d (class-name)
  "Return a (0 -1) Set -typ-d objects for CLASS-NAME."
    (make-instance 'ocl::collection-typ
		   :l-bound 0 :u-bound -1
		   :ordered-p nil
		   :unique-p t 
		   :base-type (find-class class-name)))

(defun path-leg-qualifiers (ctr)
  "Return a list of KeyValue objects representing conditions 
   (instance and sg qualifiers) on the argument CTR, a container."
  (loop for qualifier in (append (readers::instance-qualifiers ctr) (readers::sg-qualifiers ctr))
	for (sg-num tag exp) = qualifier
	for elem-val = (second (split exp #\=)) ; yes, it wants a string.
	do (declare-ignore sg-num tag)
	collect (with-instance (|KeyValue|)
		  (setf |keyPath| (path-of (find-container ctr :relative qualifier)
					   :exclude-qualifiers (or (readers::nesting ctr) (list 0))))
		  (setf |matchingValue| 
			(make-instance '|Value| ; POD more work here
				       :datatype nil ; trust-me-its-a-string
				       :form elem-val)))))
				       
;;;=======================================================================
#+nil
(defun unused-sgrps (msg-type)
  "Return a list of UseRestrictions describing unused segment groups."
  (let* ((used (remove-duplicates (mapcar #'sg-num (just-type 'sgrp-ctr)) :test #'=))
	 (all (mapcar #'third 
		      (edi-trie-query-all 
		       `(edifact-msg-segment-group ,(k2s msg-type) ?sg-num))))
	 (unused (sort (set-difference all used :test #'=) #'<)))
    (loop for sg-num in unused do
	  (with-instance (|Restriction|)))))
	    
	  

				      
			  
    

