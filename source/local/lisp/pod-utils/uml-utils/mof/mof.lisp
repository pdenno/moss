
;;; Purpose: MOP programming to implement MOF2- / UML Core-style properties and their facets 
;;; (subsetting etc.) This is a refactoring that combines MEXICO and UML/SysML MM work, 
;;; for subsequent use with the QVT implementation. 

;;; Thanks to the use of Pascal Costanza's excellent "Closer To MOP,"
;;; there is NO lisp-implementation-specific code here.

;;; Date: 2007-10-11 

;;; ToDo:
;;;   - Isn't it the case that I want hyphenated keywords for initargs? (2008-01-21)

(in-package :mofi)

;;;=================================
;;; The M3 Object Definitions  
;;; POD I'd still like to learn how to do metaobject subtypes....
;;;=================================
(defclass mm-type-mo (standard-class)
  ;; abstract-p = T if the class is abstract
  ((abstract-p :initarg :abstract-p :accessor abstract-p :initform nil)
   ;; In Plugfest application only used in a few cases (|NamedElement|, |Function|).
   ;; In QVT applications, used a lot. See also Model.tracks-instances-p.
   ;; Note that for efficiency, this was changed to a vector.
   (instances :reader instances :initform (make-array 100 :adjustable t :fill-pointer 0))
   ;; Pointer to the model to which this class belongs.
   (of-model :accessor of-model :initform nil)
   ;; The model.lisp-package identifies the implementation. model-package
   ;; could be uses (as in MEXICO) to define names in 'packages' from  
   ;; the "model perspective" (lisp package is the "implementation perspective")
   (model-package :initarg :model-package :accessor model-package :initform :mof)
   ;; A list of ocl-operation objects."
   (type-operations :accessor type-operations :initform nil)
   ;; A list of ocl-constraint objects."
   (type-constraints :accessor type-constraints :initform nil)
   ;; Due to limitations of MOP (or my understanding of it), these -p slots are unavoidable!
   (class-p :reader class-p :initform nil)
   (enum-p :reader enum-p :initform nil)
   (datatype-p :reader datatype-p :initform nil)
   (primitive-type-p :reader primitive-type-p :initform nil)
   ;; A list of class names. A programmatic subclass is made for each of these.
   ;; (and possibly for subtypes too). 
   (extended-metaclasses :reader extended-metaclasses :initform nil)
   ;; Only useful for enumerations (and I can't use a subclass of mm-type-mo in LW!
   (enum-values :reader enum-values :initarg :enum-values :initform nil)
   ;; non-xmi-hidden slots in class precedence, and then alphabetical order.
   (mapped-slots :reader mapped-slots :initform nil)))

(defmethod print-object ((obj mm-type-mo) stream)
  (if-bind (pkg (symbol-package (class-name obj)))
   (format stream "{~A ~A}"  (package-name pkg) (class-name obj))
   (format stream "{??? ~A}" (class-name obj))))

;;; From Kiczales: "Defining a method on validate-superclass requires detailed knowledge
;;; of of (sic) the internal protocol followed by each of the two class metaobject classes.
;;; A method on validate-superclass which returns true for two different class metaobjects classes
;;; declares that they are compatible."
(defmethod validate-superclass ((class mm-type-mo)
                                (superclass standard-class))
  t)

;;; Representation for MOF classes
;;; Like the MEXICO one, but sets 7 more slot options and moves things around 
;;; to pick up :documentation strings.
;;;==================================================================
;;; Class and Datatype definition, 
;;;==================================================================
(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-mm-class (name model+packages superclasses doc-string slots)
    `(def-mm-etc :class 
      ,name 
      ,(if (consp model+packages) `,(car model+packages) model+packages)
      ,(if (consp model+packages) `,(cdr model+packages) model+packages)
      ,superclasses ,doc-string ,slots)))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-mm-datatype (name model+packages superclasses doc-string slots)
    `(def-mm-etc :datatype 
      ,name 
      ,(if (consp model+packages) `,(car model+packages) model+packages)
      ,(if (consp model+packages) `,(cdr model+packages) model+packages)
      ,superclasses ,doc-string ,slots)))

;;; 2008-03-14 POD I'm still not satisfied with this implementation of stereotypes.
;;; The slot stereotype-p doesn't distinguish between extended metaclasses and 'super stereotypes'
;;; SysML:Copy and Verify for example, are subtypes of the Std UML Stereotype Trace.
;;; And SysML:Discrete and Continuous are subtypes of SysML:Rate. 

;;; In this one, the things in the superclass slot are each supertypes individually
;;; It appears that there is no way to make a stereotype multiply-inherit ???
(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-mm-stereotype (name model+packages superclasses extends-metaclasses doc-string slots)
    `(progn 
      (def-mm-etc :class 
	  ,name 
	,(if (consp model+packages) `,(car model+packages) model+packages)
	,(if (consp model+packages) `,(cdr model+packages) model+packages)
	,superclasses ,doc-string ,slots)
      (setf (slot-value 
	     (find-class (intern ,(string name) (find-package ,(if (consp model+packages) 
								   `,(car model+packages) 
								   model+packages))))
	     'extended-metaclasses)
       ',extends-metaclasses))))

;;; Adaptation for MEXICO -- POD8MEX no longer used.
;(eval-when (:compile-toplevel :load-toplevel :execute)
;  (defmacro def-mm-class-e (name model-package superclasses slots)
;    `(def-mm-etc :class ,name "MEXICO" ,superclasses "" ,slots, model-package)))

(defmacro def-mm-etc (type name model packages superclasses doc-string slots)
  (with-gensyms (class-symbol class-name? class)
   `(progn
     ;(format t "~%Doing = ~A" ',name)
     (let* ((*model* (find-model :name ,model))
	    (*package* (find-package ,model))
	    (,class-name? (intern (string ',name) *package*))
	    (,class-symbol
	     (if (or (eql *package* (symbol-package ,class-name?))
		     (string-equal (string ',name) "MM-ROOT-SUPERTYPE"))
		 ,class-name?
		 (progn 
		   (warn "Shadowing package ~A's symbol ~S in model ~A." 
			 (package-name (symbol-package ,class-name?))
			 ',name (model-name *model*))
		   ;; 2008-06-21 was intern
		   (unintern ',name)
		   (shadow ',name *package*)
		   (find-symbol (string ',name) *package*))))
	    (,class nil))
       (unless (find-class (find-symbol (string ',name)) nil)
	 (setf (find-class (find-symbol (string ',name)))
	       (make-instance 'closer-mop:forward-referenced-class 
		      :name (find-symbol (string ',name)))))
       (setf ,class
	     (closer-mop:ensure-class
	      (find-symbol (string ',name))
	      :metaclass (find-class 'mm-type-mo)
	      :direct-superclasses ,(cond ((equal superclasses '(:none)) nil)
					  (superclasses `',superclasses)
					   (t ''(mm-root-supertype)))
	      :direct-slots (list 
			     ,@(mapcar #'(lambda (s) 
					   (canonicalize-direct-slot class-symbol s))
				       slots))
	      :documentation ,(or doc-string "")))
       (setf (type-operations ,class) nil)
       (setf (type-constraints ,class) nil)
       ,(case type
	      (:datatype `(setf (slot-value ,class 'datatype-p) t))
	      (:class    `(setf (slot-value ,class 'class-p) t)))
       (setf (of-model ,class) *model*)
       (with-slots (types) *model* 
	 (vector-push-extend ,class types)
	 (setf (model-package ,class) ',packages)
	 ,class)))))

#| Something like Kickzales p286. Typical usage is:
  (canonicalize-direct-slot
    'mof::|Element|
    '(|importingNamespace| :range |Boolean| :multiplicity (1  1) 
     :subsetted-properties ((|Element| |owner|) (|DirectedRelationship| |source|)) 
     :documentation  "whatever")) |#
(defun canonicalize-direct-slot (class spec)
  "CLASS is the class symbol, spec is like above, produced by def-mm-class."
  (let ((name (car spec))
	(pairs (cdr spec))
	initform initfunction initargs range other-options)
    (loop while pairs for key = (pop pairs) for val = (pop pairs) do
	  (case key
	    (:initform
	     (setf initfunction `(function (lambda () ,val)))
	     (setf initform `',val))
	    (:range
	     (setf range val)
	     (setf initform  (if (eql '|Boolean| val) :false nil)))
	    (:initarg (push-last val initargs))
	    (otherwise 
	     (push-last key other-options) 
	     (push-last `',val other-options))))
    `(list 
      :name ',name
      :source ,class
      ,@(if initargs `(:initargs ',initargs) `(:initargs '(,(kintern (c-name2lisp (string name))))))
      ,@(if initfunction
	    `(:initform ,initform :initfunction ,initfunction)
	    `(:initform nil :initfunction (function (lambda () nil))))
      ,@(if range `(:range ',range) '(:range t))
      ,@other-options)))

;;;==================================================================
;;; Enumeration definition
;;;==================================================================
(defmacro def-mm-enum (name model-package superclasses vals &optional doc-string)
  `(progn
    (intern ,(string name) ,(lisp-package *model*))
    (defclass ,name 
	,(append superclasses '(mm-root-supertype)) () 
      (:documentation ,(or doc-string ""))
      (:metaclass mm-type-mo))
    (setf (slot-value (find-class ',name) 'enum-values) (mapcar #'kintern ',vals))
    (setf (slot-value (find-class ',name) 'enum-p) t)
    (setf (model-package (find-class ',name))
     ,(if (consp model-package) `',(cdr model-package) model-package))
    (setf (of-model (find-class ',name)) *model*)
    (vector-push-extend (find-class ',name) (types *model*))
    (export ',name)))

;;;==================================================================
;;; Primitive definition
;;;==================================================================
(defmacro def-mm-primitive (name model-package superclasses &optional doc-string)
  `(progn
    (intern ,(string name) ,(lisp-package *model*))
    (defclass ,name 
	,(append superclasses '(mm-root-supertype)) () 
      (:documentation ,(or doc-string ""))
      (:metaclass mm-type-mo))
    (setf (slot-value (find-class ',name) 'primitive-type-p) t)
    (setf (model-package (find-class ',name)) 
     ,(if (consp model-package) `',(cdr model-package) model-package))
    (setf (of-model (find-class ',name)) *model*)
    (vector-push-extend (find-class ',name) (types *model*))
    (export ',name)))

;;;==================================================================
;;; Constraint/Operation definition
;;;==================================================================
(defclass abstract-ocl-op ()
  ;; A string (no .1)? naming the operator.
  ((operation-name :initarg :operation-name :reader operation-name)
   ;; a symbol naming the class?
   (operation-class :initarg :operation-class :reader operation-class)
   ;; OCL text of the operation
   (operation-body :reader operation-body :initarg :operation-body)
   ;; ocl2lisp translation of operation-body, performed at load-model.
   (operation-lisp :accessor operation-lisp :initarg :operation-lisp :initform nil)
   ;; -- Stuff for tracking
   (operation-comment :initarg :operation-comment)
   ;; One of :original, :draft :rewritten
   (operation-status :initarg :operation-status :reader operation-status)
   ;; Original string, whe operation-status not :original
   (original-body :initarg :original-body)
   (editor-note :initarg :editor-note)))

(defclass ocl-constraint (abstract-ocl-op)
  ())

(defmethod print-object ((obj ocl-constraint) stream)
  (with-slots (operation-class operation-name) obj
     (format stream "#<constraint ~A.~A>" 
	     (class-name operation-class) operation-name)))

(defmacro def-mm-constraint (name class-name comment 
			     &key operation-body (operation-status :original) 
			     original-body editor-note)
  "Create the ocl-constraint object for the given specification. 
   Completion (translation to lisp) is performed in load-model."
  (with-gensyms (obj class)
    `(let* ((,class (find-class ',class-name))
	    (,obj (make-instance 'ocl-constraint :operation-name ,name
				 :operation-comment ,comment 
				 :operation-class ,class
				 :operation-status ,operation-status
				 :operation-body ,operation-body
				 :original-body ,original-body
				 :editor-note ,editor-note)))
      (setf (slot-value ,obj 'operation-class) ,class)
      (setf (type-constraints ,class) 
       (remove ,name (type-constraints ,class) :test #'string= :key #'operation-name))
      (push ,obj (type-constraints ,class)))))

(defclass ocl-operation (abstract-ocl-op)
  ((operation-parameters :initarg :operation-parameters :initform nil)))

(defmethod print-object ((obj ocl-operation) stream)
  (with-slots (operation-class operation-name) obj
     (format stream "#<operation ~A.~A>" 
	     (class-name operation-class) operation-name)))

(defmethod initialize-instance :after ((op ocl-operation) &key)
  (with-slots (operation-name) op
   (let ((name operation-name)) ; don't change the cname
     (when-bind (pos (search ".1" operation-name)) (setf name (subseq name 0 pos)))
     (pushnew name (operator-strings *model*)))))

(defmacro def-mm-operation (name class-name comment 
			    &key operation-body parameters (operation-status :original) 
			    original-body editor-note)
  (with-gensyms (obj class)
    `(if-bind (,class (find-class-in-model ',class-name *model*))
      (let ((,obj (make-instance 
		   'ocl-operation 
		   :operation-name ,name 
		   :operation-class ,class
		   :operation-comment ,comment 
		   :operation-status ,operation-status
		   :operation-body ,operation-body 
		   :original-body ,original-body
		   :operation-parameters ,parameters
		   :editor-note ,editor-note)))
	(setf (slot-value ,obj 'operation-class) ,class)
	(setf (type-constraints ,class) 
	      (remove ,name (type-constraints ,class) :test #'string= :key #'operation-name))
	(push ,obj (type-operations ,class)))
      (error ,(format nil "Cannot find class ~A" class-name)))))

(defclass ocl-parameter ()
  ((parameter-name :initarg :parameter-name :initform nil :reader parameter-name)
   (parameter-type :initarg :parameter-type :reader parameter-type)
   (parameter-return-p :initarg :parameter-return-p :reader parameter-return-p)))

;;;===============================
;;; Slot implementation
;;;===============================
(defclass mm-direct-slot-definition (closer-mop:standard-direct-slot-definition)
  ((range :initarg :range :initform nil :reader slot-definition-range)
   (multiplicity :initarg :multiplicity :initform nil :reader slot-definition-multiplicity)
   (source :initarg :source :initform nil :reader slot-definition-source)
   (is-derived-union-p :initarg :is-derived-union-p :initform nil :reader slot-definition-is-derived-union-p)
   (is-readonly-p :initarg :is-readonly-p :initform nil :reader slot-definition-is-readonly-p)
   (is-composite-p :initarg :is-composite-p :initform nil :reader slot-definition-is-composite-p)
   (is-ordered-p :initarg :is-ordered-p :initform nil :reader slot-definition-is-ordered-p)
   (is-derived-p :initarg :is-derived-p :initform nil :reader slot-definition-is-derived-p)
   (subsetted-properties :initarg :subsetted-properties :initform nil :reader slot-definition-subsetted-properties)
   (redefined-property :initarg :redefined-property :initform nil :reader slot-definition-redefined-property)
   (specializes :initarg :specializes :initform nil :reader slot-definition-specializes) ;called "general" in the MM
   (default :initarg :default :initform nil :reader slot-definition-default)
   (opposite :initarg :opposite :initform nil :reader slot-definition-opposite)
   (xmi-hidden :initarg :xmi-hidden :initform nil :reader slot-definition-xmi-hidden)))

;;; The tie-in to the MOP slot definition is to define this method,
;;; which returns the specialization of standard-direct-slot-definition.   
(defmethod closer-mop:direct-slot-definition-class ((class mm-type-mo) &rest initargs)
  (declare (ignore initargs))
  (find-class 'mm-direct-slot-definition))

(defun mm-accessor-fn-name (slot)
  "Returns the reader function (symbol) for an argument SLOT-NAME."
  (car
   (closer-mop:slot-definition-readers
    (typecase slot
      (mm-effective-slot-definition
       (car
	(member (closer-mop::slot-definition-name slot)
		(closer-mop:class-direct-slots (slot-definition-source slot))
		:key #'closer-mop::slot-definition-name)))
      (mm-direct-slot-definition slot)))))

(defun compile-time-mm-accessor-fn-name (slot)
  "Returns the reader function name for an argument SLOT-NAME, 
   a symbol available in the package where the reader will be found.
   Used while the class is being compiled."
  (let* ((slot-name (closer-mop:slot-definition-name slot))
	 (str (strcat "%" (string-upcase (c-name2lisp (string slot-name))))))
    ;;(intern str (symbol-package slot-name) 2009-03-22 The slot-name's package??? Why?
    (intern str (lisp-package *model*))))

(defun mm-make-gf-reader (slot)
  "Returns a generic function for a %reader function."
  (ensure-generic-function
   (compile-time-mm-accessor-fn-name slot)
   :lambda-list '(instance)
   :generic-function-class 'standard-generic-function))

;;; pod7 should probably check for derived?
(defun mm-make-gf-writer (slot)
  "Returns a generic function for a %reader function."
  (ensure-generic-function
   `(setf ,(compile-time-mm-accessor-fn-name slot))
   :lambda-list '(new-value object)
   :generic-function-class 'standard-generic-function))

(defun mm-make-reader-fn (class-name slot gf) 
  "Returns a %reader method, which might just be a call to slot-value 
   or might be a funcall to a method derive the value"
  (let ((slot-name (closer-mop:slot-definition-name slot)))
    (closer-mop:make-method-lambda 
     gf
     (closer-mop:class-prototype (find-class 'standard-method))
     `(lambda (instance) ; need reader-failed (and not next-constraint) because 
       (catch 'reader-failed ; access occurs during xmi post-processing too. (AND THROW NIL)
	 ,(cond ((and (slot-definition-is-derived-p slot) 
		      (member slot (derived-slots-no-fn *model*))
		      (slot-definition-default slot))
		 (warn "Ugh! Derived slot, no derivation but has default!: ~A.~A" class-name slot-name)
		 `(slot-value instance ',slot-name))
		((and (slot-definition-is-derived-p slot)
		      (member slot (derived-slots-no-fn *model*)))
		 (warn "Derived slot, no derivation: ~A.~A" class-name slot-name)
		 `(progn (warn 'ocl-attempts-executing-absent-derived
			  :object instance :class-name ',class-name  :attribute-name ',slot-name)
		   (throw 'reader-failed nil)))
		((and (slot-definition-is-derived-p slot)
		      (not (slot-definition-is-derived-union-p slot)))
		 (let ((fname (intern (format nil "~A.1" (string-upcase (c-name2lisp (string slot-name))))
				      (lisp-package *model*))))
		 `(handler-bind ;; Derived slot. This to catch bad derivations...
		   ((error #'(lambda (c) 
			       (warn 'ocl-error-calculating-derived
				     :object instance :class-name ',class-name
				     :reader-name ',fname :lisp-error c)
			       (throw 'reader-failed nil))))
		   (let ((val (funcall ',fname instance)))
		     (if (typep val 'ocl::|Collection|)
			 (make-instance (class-name (class-of val))
					:typ-d (ocl::typ-d val) 
					:value (copy-list (ocl::value val)))
			 val)))))
		;; Normal usage (not derived)...
		(t `(slot-value instance ',slot-name)))))
     nil)))

;;; POD This could do more, like setting the :opposite slot.
(defun mm-make-writer-fn (slot gf) 
  "Returns a %write method, which is (currently) just a call to (setf slot-value)."
  (let ((slot-name (closer-mop:slot-definition-name slot)))
    (closer-mop:make-method-lambda 
     gf
     (closer-mop:class-prototype (find-class 'standard-method))
     `(lambda (new-value instance)
       ,(if (slot-definition-is-derived-p slot)
	    `(error 'setting-derived-attribute :attribute ',slot-name :object instance)
	    `(setf (slot-value instance ',slot-name) new-value)))
     nil)))

;;; POD This previously inherited from bad-operand
(define-condition setting-derived-attribute ()
  ((attribute :initarg :attribute)
   (object    :initarg :object))
  (:report
   (lambda (err stream)
     (with-slots (attribute object) err
       (format stream "Trying to set the value of the derived attribute ~A of ~A"
	       attribute object)))))

(defclass mm-effective-slot-definition (closer-mop:standard-effective-slot-definition) 
  ((range  :accessor slot-definition-range :initform nil)
   (multiplicity  :accessor slot-definition-multiplicity :initform nil)
   ;; Source is the slot is defined, a symbol while reading the model, resolved afterward.
   (source :initarg :source :initform nil :reader slot-definition-source)
   ;; effective slot is a pointer back to the containing class. 
   (effective-source :initarg :source :initform nil :reader slot-definition-effective-source)
   (is-derived-union-p :initarg :is-derived-union-p :initform nil :reader slot-definition-is-derived-union-p)
   (derived-union-sources :initform nil :accessor slot-definition-derived-union-sources)
   (is-readonly-p :initarg :is-readonly-p :initform nil :reader slot-definition-is-readonly-p)
   (is-composite-p :initarg :is-composite-p :initform nil :reader slot-definition-is-composite-p)
   (is-ordered-p :initarg :is-ordered-p :initform nil :reader slot-definition-is-ordered-p)
   (is-derived-p :initarg :is-derived-p :initform nil :accessor slot-definition-is-derived-p)
   (subsetted-properties :initarg :subsetted-properties :initform nil :accessor slot-definition-subsetted-properties)
   (redefined-property :initarg :redefined-property :initform nil :reader slot-definition-redefined-property)
   (specializes :initarg :specializes :initform nil :reader slot-definition-specializes)
   (default :initarg :default :initform nil :reader slot-definition-default)
   (opposite :initarg :opposite :initform nil :reader slot-definition-opposite)
   (xmi-hidden :initarg :xmi-hidden :initform t :reader slot-definition-xmi-hidden)))

(defmethod slot-direct-slot ((slot mm-direct-slot-definition))
  slot)

(defmethod slot-direct-slot ((slot mm-effective-slot-definition))
  (find (closer-mop:slot-definition-name slot)
	(closer-mop:class-direct-slots (slot-definition-source slot))
	:key #'closer-mop:slot-definition-name))
  
(defmethod closer-mop:effective-slot-definition-class ((class mm-type-mo) &rest initargs)
  (declare (ignore initargs))
  (find-class 'mm-effective-slot-definition))

(defmethod compute-derived-union-sources ((class mm-type-mo))
  "For each slot of CLASS, when it subsets something, push the slot name into 
   the sources of that derived-union."
  (let ((uml-slots (mapped-slots class)))
    (loop for slot in uml-slots 
	  for supersets = (slot-definition-subsetted-properties slot) do
	  (loop for class/slot in supersets
		for super-slot = (find (second class/slot) uml-slots :key #'closer-mop:slot-definition-name)
		do (copy-du-sources-downward class class/slot super-slot (closer-mop:slot-definition-name slot))))))

(defun copy-du-sources-downward (class class/slot super-slot source-property-name)
  "Push PROPERY, a symbol naming a slot into the derived-union-sources of SUPER-SLOT, 
   and call itself with PROPERTY for each slot that SUPER-SLOT is a subset. 
   CLASS/SLOT (one element of a sltos subsetted-properties, is a list of (class-name slot-name)."
  (if (null super-slot)
      (format *error-output* "~%Warning: While copying to a derived union property ~A.~A is not found."
	      (car class/slot) (second class/slot))
      (when (slot-definition-is-derived-union-p super-slot)
	(pushnew source-property-name (slot-definition-derived-union-sources super-slot))
	(loop for class/slot in (slot-definition-subsetted-properties super-slot)
	      for super-slot = (find (second class/slot) (mapped-slots class) :key #'closer-mop:slot-definition-name)
	      do (copy-du-sources-downward class class/slot super-slot source-property-name)))))

(defun safe-class-precedence-list (class)
  "Finalize the class if necessary, and return its class-precedence-list."
  (if (closer-mop:class-finalized-p class)
      (closer-mop:class-precedence-list class))
  (closer-mop:compute-class-precedence-list class))

(defmethod closer-mop:compute-slots ((class mm-type-mo))
  (closer-mop:compute-class-precedence-list class) ; Always first thing in compute-slots. Sets it too.
  (let* ((all-slots (mapappend #'closer-mop:class-direct-slots
			       (safe-class-precedence-list class)))
	 (all-names (remove-duplicates (mapcar #'closer-mop:slot-definition-name all-slots))))
    (loop for name in all-names    ;; object semantics: same-named slots are refinements
	  for dslots = (remove-if  ;; effective slot have :range of most specific.
			#'(lambda (s) (not (eql name (closer-mop:slot-definition-name s))))
			all-slots)
	  collect (closer-mop:compute-effective-slot-definition class name dslots))))

(defmethod closer-mop:compute-effective-slot-definition ((class mm-type-mo) name direct-slots)
  "For same-named slots, set the :range, :multiplicity and :source values to those in
   the 'most specific' source. Slot-definition-source are symbols, until call-finalize-slots."
  (let* ((most (most-specific-type (mapcar #'slot-definition-source direct-slots)))
	 (eslot (call-next-method))
	 (dslot (find most direct-slots :test 
		#'(lambda (m x) 
		    (let ((source (slot-definition-source x)))
		      (if (symbolp source)
			  (eql source m)
			(eql (class-name source) m)))))))
    ;; POD Augfggf!
    (setf (closer-mop:slot-definition-initargs eslot) 
	  (if (eql name 'enum-symbol) '(:enum-symbol) (list (kintern (c-name2lisp (string name))))))
    (with-slots ((d-range range) (d-multiplicity multiplicity) (d-source source)
		 (d-du-p is-derived-union-p) (d-ro-p is-readonly-p)
		 (d-comp-p is-composite-p) (d-ord-p is-ordered-p) (d-spec specializes)
		 (d-der-p is-derived-p) (d-sub subsetted-properties) (d-def default)
		 (d-redef redefined-property) (d-opp opposite) (d-xmi xmi-hidden)) dslot
       (with-slots ((e-range range) (e-multiplicity multiplicity) (e-source source) 
		    (e-du-p is-derived-union-p) (e-ro-p is-readonly-p)
		    (e-comp-p is-composite-p) (e-ord-p is-ordered-p) (e-spec specializes)
		    (e-der-p is-derived-p) (e-sub subsetted-properties) (e-def default)
		    (e-redef redefined-property) (e-opp opposite) (e-xmi xmi-hidden)) eslot
	 (setf e-range d-range e-multiplicity d-multiplicity e-source d-source 
	       e-du-p d-du-p e-ro-p d-ro-p e-comp-p d-comp-p e-ord-p d-ord-p e-spec d-spec
	       e-der-p d-der-p e-sub d-sub e-redef d-redef e-def d-def e-opp d-opp e-xmi d-xmi)))
    (with-slots (effective-source) eslot
      (setf effective-source class))
    eslot))

;;; Restriction: all argument classes must be defined (but possibly not yet finalized). 
;;; Also, of course, could be more than one 'most specific', if args include 
;;; leaves of two 'equal' branches. (Won't happen in compute-effective-slot usage).
(defun most-specific-type (classes-or-names &key (error-p t))
  "Return the class name of the most specific of the arguments, which must have a
   common ancestor more-specific than mm-root-supertype."
  (let ((classes 
	 ;(remove-if #'null ; pod7-sbcl added remove-if #'null and nil on find-class
		    (mapcar #'(lambda (c?) 
				(if (symbolp c?) (find-class c?) c?))
			    classes-or-names)))
    (mapc #'(lambda (c) (unless (closer-mop:class-finalized-p c)
			  (closer-mop:compute-class-precedence-list c)))
	    classes)
    (when (single-p classes) (return-from most-specific-type (class-name (car classes))))
    (let ((plists (mapcar #'(lambda (c)  (member (find-class 'mm-root-supertype)
						 (reverse (safe-class-precedence-list c))))
			  classes))
	  (commons nil))
      (when (and (null (setf commons (reduce #'intersection plists))) error-p)
	(error "POD: The classes (~{~a~^, ~}) do not have a common ancestor." 
	       (mapcar #'class-name classes)))
      (let ((most-common (find-if
			  #'(lambda (x) ;  doesn't have any of the others as a supertype.
			      (null (intersection (closer-mop:class-direct-superclasses x) commons)))
			  commons)))
      ;; Count hops back, not lengths of lists, since multiple inheritance.
	(loop for c in classes
	      for path-back = (depth-first-search c #'(lambda (x) (eql x most-common))
						  #'closer-mop:class-direct-superclasses :tracking t)
	      with len = 0 with longest = nil
	      when (> (length path-back) len) do (setf longest c len (length path-back))
	      finally (return (class-name longest)))))))

;;;=========================================================
;;; Stereotype Implementation 
;;;=========================================================
(defun make-programmatic-class (class/stereo)
  "Return an mm-class-mo having a name 'class <<stereotype>>' for some CLASS/STEREO cdr-coded list.
   where the first is a symbol naming a class and the second is a symbol naming a stereotype.
   Also sets the cons-name property of the new class name to the dotted list (class . sterotype)."
  (dbind (base-name . stereo-name) class/stereo
     (let* ((base-class (find-class base-name))
	    (stereo-class (find-class stereo-name))
	    (new-class-name (intern (format nil "~A <<~A>>" base-name stereo-name) (lisp-package *model*)))
	    ;; pod7 Can this be? The stereotype already inherits from the base class?
	    (directs (if (member base-class (safe-class-precedence-list stereo-class))
			 (list stereo-class)
		       (list stereo-class base-class)))
	    new-class)
       (setf new-class (make-instance 'mm-type-mo
				  :name new-class-name
				  :direct-superclasses directs
				  :direct-slots nil))
       (setf (find-class new-class-name) new-class)
       ;pod7 over it? (setf (get 'cons-name new-class-name) class/stereo)
       (setf (of-model new-class) (of-model stereo-class))
       (class-finalize-slots new-class)
       (compute-derived-union-sources new-class)
       new-class)))

(defun find-programmatic-class (class/stereo)
  (dbind (base-name . stereo-name) class/stereo
    (or 
     (find-class (intern (format nil "~A <<~A>>"  base-name stereo-name) 
			 (lisp-package *model*)) nil)
     (make-programmatic-class class/stereo))))

(defun stereotype-p (obj)
  "A Stereotype is a class mm-type-mo that is in a profile 
   (Profiles can't define other kinds of metaclasses.)"
  (and (typep obj 'mm-type-mo)
       (class-p obj)
       (typep (of-model obj) 'profile)))

;;; POD I regret switching away from 'cons names' for stereotypes!
;;; MOFI> (stereotype-base-names (find-class '|SysML|:|Rate|))
;;; ("base_ActivityEdge <<Rate>>" "base_Parameter <<Rate>>") So DONT MAKE programmatics!
(defmemo stereotype-base-names (stereotype-class)
   "See comments on stereotype-base-metaclasses." 
   (mapcar #'(lambda (b) (format nil "base_~A" (class-name b)))
	   (extended-metaclasses stereotype-class)))

; POD THIS WHOLE THING CAN GO AWAY it is ARG.extended-metaclasses, but
; I have to fix that slot in sterotypes like Discrete, (they inherit the
; value from their superclasses). 
(defmemo stereotype-base-metaclasses (stereotype-class)
  "Return a list of 'base classes' of the argument class, a stereotype.
  'base_names' are names of the form base_classname, where classname names
  a class that the profile declares is extended by the metaclass. Thus, 
  SysML:Block has base name base_Class, because Block extends UML:Class.
  A sterotype can extend multiple classes, so this returns a list. The base_name
  appears in the XMI for the stereotype. It only tells you which programmatic class
  to make. The other information in that XML tells you what properties and their
  values to add. "
  (when (stereotype-p stereotype-class)
    (let (result)
      (breadth-first-search 
       stereotype-class
       #'fail
       #'(lambda (n) 
	   (remove-if-not #'(lambda (c) (typep c 'mm-type-mo))
			  (closer-mop:class-direct-superclasses n)))
       :do #'(lambda (n) 
	       (unless (stereotype-p n)
		 (push 
		  (find-if-not #'(lambda (m) (typep m 'profile))
			       (remove-if-not #'(lambda (n) (VARS n) (typep n 'mm-type-mo))
					      (closer-mop:class-precedence-list n))
			       :key #'of-model)
		  result))))
      result)))

(defmethod mapped-slots ((class mm-type-mo))
  "Return a list of slots ('properties') of the user's class (memoized, sort of).
   That's all slots except those marked xmi-hidden. This might
   filter out 'implicit' associations. It filters out slots of mm-root-supertype."
  (with-slots (mapped-slots) *model*
    (mvb (val present-p) mapped-slots
      (if present-p
	  val
	  (setf (gethash class mapped-slots)
		(remove-if #'slot-definition-xmi-hidden (closer-mop:class-slots class)))))))

;;;=================================================
;;; Finalization stuff (POD some 'model-specific')
;;;=================================================
(defmethod finalize ((class t)) t)

(defmethod finalize ((class closer-mop:forward-referenced-class))
  (finalize (find-class (class-name class))))

(defmethod finalize ((class mm-type-mo))
  "Do closer-mop:finalize-inheritance from most-general to least."
  (closer-mop:finalize-inheritance class))

(defmethod make-accessors ((slot mm-direct-slot-definition) class)
  "Create reader and writer methods for the slot. They either call slot-value or, 
   if :is-derived-p t, one that calls the OCL to derive the value. 
   Return accessor name."
  (let ((class-name (class-name class))
	(fn-name (compile-time-mm-accessor-fn-name slot)))
    (setf (closer-mop:slot-definition-readers slot) (list fn-name))
    (setf (closer-mop:slot-definition-writers slot) (list `(setf ,fn-name)))
    (let* ((gfr (mm-make-gf-reader slot))
	   (reader-fn (coerce (mm-make-reader-fn class-name slot gfr) 'function))
	   (gfw (mm-make-gf-writer slot))
	   (writer-fn (coerce (mm-make-writer-fn slot gfw) 'function)))
      (flet ((add-reader-meth (specializers fn)
	      (add-method 
	       gfr (make-instance 'standard-method :lambda-list '(object) :qualifiers ()
				 :specializers specializers :function fn)))
	     (add-writer-meth (specializers fn)
	       (add-method
		gfw
		(make-instance 'standard-method 
			       :lambda-list '(new-value object) :qualifiers ()
			       :specializers specializers  :function fn))))
	(add-reader-meth (list class) reader-fn)
	(add-writer-meth (list (find-class t) class) writer-fn)))
    fn-name))

(defmemo-equal slot-typ (class/slot) ; pod should uniquify class/slot vals, or put in slot-def.
  "Returns the -typ object if the list CLASS/SLOT of form (class-name slot-name) 
   names a slot whose value is a Collection, nil otherwise"
  (dbind (class-name slot-name) class/slot
    (let ((slot (find slot-name (mapped-slots (find-class class-name)) ; pod7 was mm-find-class
		      :key #'closer-mop:slot-definition-name)))
      (unless (slot-definition-xmi-hidden slot) 
	(let ((mult (slot-definition-multiplicity slot)))
	  (unless (= 1 (cadr mult))
	    (make-instance 'ocl::collection-typ
			   :l-bound (car mult) :u-bound (cadr mult)
			   :ordered-p (slot-definition-is-ordered-p slot)
			   :unique-p t ; POD not in L3! (Is that a modeling choice? Could be.)
			   :base-type (slot-definition-range slot))))))))
