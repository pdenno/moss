
(in-package :mofi)

(defvar *path-p* nil)
(defvar *path-r* nil)

(defmacro diffwarn (p type &rest args)
  "Macro to do like warn, but sidestep issues of conditions not being objects."
  `(vector-push-extend 
    (make-instance ',type :args (list ,@args))
    (diffs (processing-results ,p))))
    
(defclass diffcon ()
  ((directive :initarg :directive :reader directive)
   (path-p :initarg :path-p :initform nil)
   (path-r :initarg :path-r :initform nil)
   (args :initarg :args :reader args)))

(defclass diffcon-incompatible-models (diffcon) 
  ((directive :initform "Models ~a and ~a are incompatible.")))

(defclass diffcon-collections-unequal-size (diffcon) 
  ((directive :initform "The collections ~a and ~a differ in size.")))

(defparameter *diff-hit-table* (make-hash-table :test #'equal))

;;; POD probably want a path in the index.
(declaim (inline diff-hit-p))
(defun diff-hit-p (p r)
  "Returns T if the pair p r have already been compared. Set it too."
  (prog1 (gethash (list p r) *diff-hit-table*)
    (setf (gethash (list p r) *diff-hit-table*) t)))

(declaim (inline diff-hit))
#+nil
(defun diff-hit (p r)
  "Set the pair to having been checked."
    (setf (gethash (list p r) *diff-hit-table*) t))
  
(defun diff-models (p r)
  "Compare the population P to a reference population R, 
   producing a collection of diff-objects in population.processing-results."
  (clrhash *diff-hit-table*)
  (setf *path-p* '("Model"))
  (setf *path-r* '("Model"))
  (if (or (eql (find-model :name :uml) (model-n+1 p))
	  (eql (find-model :name "SysML") (model-n+1 p)))
      (let* ((uml-model (intern "|Model|" :uml))
	     (p-model (find-if #'(lambda (x) (typep x uml-model)) (members p)))
	     (r-model (find-if #'(lambda (x) (typep x uml-model)) (members r))))
	(when (and p-model r-model) (diff-prop p-model r-model)))
      (diffwarn p diffcon-incompatible-models p r)))

(defun diff-slot (slot p r)
  "Filter out derived-union slots and derived slots for which there
   is no derivation. For all other, call diff-prop on value."
  (unless (slot-definition-is-derived-union-p slot)
    (diff-prop (funcall (mm-accessor-fn-name slot) p)
	       (funcall (mm-accessor-fn-name slot) r))))

(defmethod diff-prop ((p uml:|Element|) (r uml:|Element|))
  (unless (diff-hit-p p r)
    (loop for slot in (mapped-slots (class-of p)) 
	  for slot-name = (slot-definition-name slot) do
	  (setf *path-p* (append *path-p* (list slot-name)))
	  (setf *path-r* (append *path-r* (list slot-name)))
	  (diff-slot slot p r))))

(defmethod diff-prop ((p ocl:|Collection|) (r ocl:|Collection|))
  "Either check pairs of like position (ordered) or try to pair elements and check."
  ;; AFAICS, it is not possible that the collections have differing -typ.
  (if (ocl:ordered-p (ocl:typ-d p))
      (diff-ordered (ocl:value p) (ocl:value r))
      (diff-unordered (ocl:value p) (ocl:value r))))

(defun diff-ordered (p r)
  "Compare two collections whose content is ordered."
  ;; On ordered lists (only) we don't bother to check element counts differ.
  (cond ((not (= (length p) (length r)))
	 (warn "~2%diffcon-collections-unequal-size ~A ~A" p r))
	(t 
	 (setf *path-p* (append *path-p* t)) ; thrown away below.
	 (setf *path-r* (append *path-r* t))
	 (loop for pe in p 
	       for re in r 
	       for i from 1 do 
	       (setf *path-p* (append (butlast *path-p*) (list (list i))))
	       (setf *path-r* (append (butlast *path-r*) (list (list i))))
	       (diff-prop pe re)))))

;;; Now comes the hard part!
(defun diff-unordered (p r)
  "Apply one strategy after another to match until one works."
  (let ((p-len (length p))
	(r-len (length r)))
    (unless  (= p-len r-len)
      (warn "~2%diffcon-collections-unequal-size: ~A ~A ~A ~A" p r *path-p* *path-r*))
    ;; They are empty.
    (when (and (zerop p-len) (zerop r-len))
      (return-from diff-unordered t))
    ;; They have only one element. 
    (when (= 1 p-len r-len)
      (diff-prop (car p) (car r))
      (return-from diff-unordered t))
    ;; They have consistent naming. 
    (when (typep (car r) 'uml:|NamedElement|)
      (mvb (success p-ordered r-ordered)
	  (pair-by-name p r)
	(cond (success 
	       (format t "~% name matching success!")
	       (loop for pe in p-ordered
		     for re in r-ordered 
		     for name = (uml:%name pe) do
		     (setf *path-p* (append (butlast *path-p*) (list (list name))))
		     (setf *path-r* (append (butlast *path-r*) (list (list name))))
		     (diff-prop pe re)))
	      (t (warn "~2%Name matching failed: ~A ~A" p r))))
      (return-from diff-unordered t))))

;;; POD I'm not looking at the case that they are unequal length collections.     
(defun pair-by-name (p r)
  "P and R are lists of NamedElement. Return values (nil nil nil) or 
  (T P-prime R-prime) where P-prime and R-prime may reorder the elements of P and R respectively.
  and P-prime[i].name = R-prime[i].name for all i."
  (let* ((p-names (mapcar #'uml:%name p))
	 (p-len (length p-names))
	 (r-names (mapcar #'uml:%name r))
	 (r-len (length r-names)))
    ;; Quit if some duplicate names, including multiple nulls
    (unless (= p-len 
	       r-len
	       (length (remove-duplicates p-names :test #'equal))
	       (length (remove-duplicates r-names :test #'equal)))
      (return-from pair-by-name (values nil nil nil)))
    ;; Quit unless they really do have the same named members.
    (unless (= p-len (length (intersection p-names r-names :test #'equal)))
      (return-from pair-by-name (values nil nil nil)))
    (let ((r-hash (make-hash-table :test #'equal)))
      (loop for r-name in r-names
	    for r-elem in r
	    do (setf (gethash r-name r-hash) r-elem))
      (values t 
	      p 
	      (loop for pn in p-names collect (gethash pn r-hash))))))

(defmethod diff-prop (p r)
  "diff-prop on primitive types."
  (unless (equal p r)
    (warn "~2%Unequal values ~A ~A (~A ~A)" p r *path-p* *path-r*)))
  
    
    
    
    
    
    
  


	 

    

  


