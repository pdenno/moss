
;;; Purpose: Perform type-checking and OCL validation
;;; Date : 2006-09-22
(in-package :mofi)

(defvar *results* nil "Dynamically bound to the processing-results obj.")

(defmethod validate-mof ((model population) &key (collections-p t))
  "Check for missing mandatory value, incorrect multiplicity, wrong type specified for attribute
   and OCL constraint violations"
  (macrolet ((warn! (type object source slot &optional range value value-type)
	      `(warn ',type :object ,object :class ,source :slot ,slot
		     ,@(when range (list :slot-range range))
		     ,@(when value (list :value value))
		     ,@(when value-type (list :value-type value-type)))))
  (flet ((value-symbol (v)
	   (typecase v
	     ((or symbol string) (intern (string v) (lisp-package *model*)))
	     (mm-root-supertype (intern (string (class-name (class-of v))) (lisp-package *model*))))))
    (let ((*model* model)
	  (*results* (processing-results model)))
      (with-slots (members) model
	(dbg-message :time 1 "~%Start specific validation tests: ~A" (now))
	(loop for obj across members
	      unless (typep obj 'mm-type-mo) do
	      (loop for slot in (mapped-slots (class-of obj))
		    for source = (slot-definition-source slot) ; pod7 or effective-source?
		    for range = (slot-definition-range slot)
		    for val = (funcall (mm-accessor-fn-name slot) obj)
		    do (dbind (lower upper) (slot-definition-multiplicity slot)
			 (cond ((not (typep source 'mm-type-mo))
				(warn 'mof-class-not-found :object obj :class-name source))
			       ((null val)
				(unless (zerop lower) 
				  (warn! mof-missing-mandatory obj source (slot-direct-slot slot))))
			       ((or (typep val 'ocl:|Collection|)
				    (and (not collections-p) (listp val)))
				(let* ((ocl-value (if collections-p (ocl:value val) val))
				       (len (length ocl-value)))
				  (unless (or (<= lower len upper) (and (<= lower len) (= upper -1)))
				    (warn! mof-violates-multiplicity obj source (slot-direct-slot slot)))
				  (when val ; If mandatory, will be pickup up above
				    (loop for v in ocl-value 
					  unless (or (null v) (mm-typep v range)) ; POD HUH?
					  do (warn! mof-violates-type obj source (slot-direct-slot slot)
						    range v (value-symbol v))))))
			       (t (when val ; If mandatory, will be pickup up above
				    (unless (mm-typep val range)
				      (warn! mof-violates-type obj source (slot-direct-slot slot)
					     range val (value-symbol val)))))))))
	(dbg-message :time 1 "~%Start OCL validation tests: ~A" (now))
	(loop for obj across members
	      unless (typep obj 'mm-type-mo) do
;	      (let (t1)
;		(when-debugging (:time 5) (setf t1 (get-universal-time)))
		(ocl:ocl-constraints obj)
;		(dbg-message :time 5 "~% ~A obj = ~A" (- (get-universal-time) t1) obj) 
;		(when-debugging (:time 5) 
;		  (when (> (- (get-universal-time) t1) 2)
;		    (setf *zippy* obj) (break "Takes too long!")))
		)
	(dbg-message :time 1 "~%End validation: ~A" (now)))))))

;;; Make sure *debug-population* is set. Usually better than this is to simply run the lisp
;;; found in the constraint body against the instance. 
#+nil
(defun tryme ()
  (let ((tbnl:*session* (slot-value *spare-session-vo* 'project-http::tbnl-session))
	(*results* (make-instance 'processing-results))
	(*model* (find-model :name :uml))
	(instance (mm-find-instance :id 51)))
    (ocl:ocl-constraints instance)))

(defun mm-typep (val type)
  "Like cl:typep but adds a few types."
  (cond ((or (eql type (find-class 'ocl:|UnlimitedNatural|)) 
	     (eql type (find-class 'uml:|UnlimitedNatural|)))
	 (or (eql val '*) (integerp val)))
	((or (eql type (find-class 'ocl:|Boolean|))
	     (eql type (find-class 'uml:|Boolean|)))
	 (or (eql val :true) (eql val :false)))
	((or (eql type (find-class 'ocl:|String|))
	     (eql type (find-class 'uml:|String|)))
	 (stringp val))
	((or (eql type (find-class 'ocl:|Integer|))  
	     (eql type (find-class 'uml:|Integer|)))
	 (integerp val))
	((enum-p type) (member val (enum-values type)))
	;; POD It's referencing a UML MM object (test data is probably a meta-model).
	((typep val 'mofi::mm-type-mo) t) ; I'm just letting it happen.
	;; I stringify here instead of using uml::String etc, because these aren't known,
	;; and might not be UML anyway. ... POD Still need to identify complete set of simple types.
	(t (typep val type))))

#+nil
(defun find-an-ocl-error (&optional (index 0))
  (aref (remove-if-not #'(lambda (x) (typep x 'ocl-execution-error)) 
		       (conditions (processing-results (model-under-test *spare-session-vo*))))
	index))
