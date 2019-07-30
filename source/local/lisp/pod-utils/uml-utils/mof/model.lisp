
;;; Purpose: Model management -- collects all the details of the model (the files defining it,
;;;          the package in which it resides, other files that must be loaded with it).     

(in-package :mofi)

;;; POD What is this doing here?
(defun xintern (sym) (intern (string sym) (find-package :xmi)))

(defparameter *essential-model-names* '("OCL" "MOF" "QVT" "UML" "SysML" "MEXICO" "MOSScm" "MMM"
                                        "UML Standard Profile" "AP233"
					"ORDERS" "DELFOR" "DELJIT" "DESADV" "INVOIC" "CATAIR" "204" 
                                        "IFTMIN" "IFTMBF" "IFTMBC" "IFTMCS" "CUSCAR" "309" "IFTMAN" 
					"RECADV" "315" "EDI"  "MossDataElements" "315" :EXERCISE1)
  "Names of models that the running system keeps, and cannot be modified by the user. ")

(defvar *essential-models* nil "A list of models that are shared among users.")

(defvar *models* nil "Dynamically bound to a user's list of models. Used by find-model, at least.")

(eval-when (:compile-toplevel :load-toplevel :execute)
(let ((unique-names (make-hash-table :test #'equal)))
  (defun unique-name (name)
    "A slight nicer version of gensym (lower numbers, sequential on NAME)."
    (let ((name (string name)))
      (if-bind (count (gethash name unique-names))
	       (progn
		 (setf (gethash name unique-names) (1+ count))
		 (format nil "~A-~A" name (1+ count)))
	       (progn 
		 (setf (gethash name unique-names) 0)
		 name)))))
)

;;;===============================================================================================
;;; Model definition - a container for types, constraints and operations. 
;;; The concrete types:
;;;    - COMPILED-MODEL : anything model read in (XMI, or EXPRESS Schema). It defines types.
;;;    - ESSENTIAL-COMPILED-MODEL : a compiled model read in at system initialization. Retained
;;;                                 by the system, because it is part of the system (UML, SysML, etc).    
;;;    - ESSENTIAL-LEXICAL-MODEL  : an essential-compiled-model that also records grammatical properties 
;;;                                 of the Mn+1 model for use in parsing of Mn models. 
;;;    - POPULATION               : An model whose elements are instances of another model.
;;;                                 It does not define types. It has 'members' that are instances
;;;                                 of its Population.model-n+1
;;;===============================================================================================
(defclass abstract-model () 
  (;; The name of the model. It is set by initialization code, not directly. 
   (model-name :reader model-name :initarg :name :initarg :force)
   ;; An alternative name, typical of QVT mapping.
   (nickname :accessor nickname :initarg :nickname :initform nil)
   ;; Models that this model depends on. 
   (documentation :initform "" :initarg :documentation)
   ;; Types inherited by this model.
   (inherited-types :reader inherited-types :initform #())
   ;; Mostly documentation, the thing read to create the model. 
   (source-file :initarg :source-file :initform nil)
   ;; Models which this one makes reference to for definitions of types. 
   (depends-on-models :reader depends-on-models :initform nil :initarg :depends-on-models)
   ;; POD 2008-03-31 Mystery as to why/when this disappeard
   (mapped-slots :initform (make-hash-table))
   ;; Lisp package object in which symbols in this model are interned. 
   (lisp-package :accessor lisp-package :initform nil
		 :initarg :package-use-list :initarg :shadow-list :initarg :shadowing-import-list)
   ;; An object that collects information about errors found in the model, relations
   ;; between object created and the xmi read, etc. See mofi::processing-results.
   (processing-results :accessor processing-results :initarg :processing-results :initform nil))
  (:default-initargs 
      :force nil :shadow-list nil :shadowing-import-list nil 
      :name (unique-name "UNNAMED-MODEL")))

;;; POD Remember :afters are least-specific first. Good. 
(defmethod initialize-instance :after ((m abstract-model) &key name force)
  "Set the model's name."
  (when (member (string name) '("CL" "POD") :test #'string=)
    (error "Invalid model name: ~A" name))
  (with-slots (model-name depends-on-models) m
    (setf depends-on-models 
	  (mapcar #'(lambda (s) (if (typep s 'abstract-model) s (find-model :name s)))
		  depends-on-models))
    (setf model-name (if force name (unique-name name)))))

(defmethod print-object ((obj abstract-model) stream)
  (with-slots (model-names) obj
    (format stream "#<Model ~A (abstract)>" model-name)))

;;; A model that defines a new lisp package. The Abstract-model.lisp-package
;; is set to this new package (typically named by Abstract-model.name
(defclass interning-model-mixin ()
  ())

(defmethod initialize-instance :after ((m interning-model-mixin) &key force
				       (package-use-list '(:cl :pod :ocl :mofi))
				       shadow-list shadowing-import-list
				       nicknames)
  (with-slots (lisp-package model-name) m
      (unless force (warn "An interning model, ~A, is not creating a package???" model-name))
      (let ((package (or (find-package model-name) (make-package model-name :nicknames nicknames))))
	(use-package package-use-list package)
	(setf lisp-package package)
	(when shadow-list (shadow shadow-list package))
	(when shadowing-import-list (shadowing-import shadowing-import-list package))
	(shadowing-import '(mof:%of-model mof:%defined-at mof:%token-position 
			    mof:%source-elem mof:%debug-id) package))))

;;; A model whose native representation is used to produce the implementational model.
;;; ...at least that's the idea. I might hand-write the models in the -paths too.
(defclass compiled-model (abstract-model interning-model-mixin)
  (;; Types defined by this model.
   (types :reader types :initform (make-array 200 :adjustable t :fill-pointer 0))
   ;; Types inherited by this model.
   (inherited-types :initform (make-array 200 :adjustable t :fill-pointer 0))
   ;; Path to file defining UML (typically created by uml2clos.lisp or cmof2clos.lisp).
   (classes-path :initarg :classes-path :initform nil)
   ;; Path to file defining OCL constraints. These are created from OCL-synax
   ;; definitions defined in the model in classes-path. And written by ppclos.lisp.
   (constraints-path :initarg :constraints-path :initform nil)
   ;; Path to file of stuff needed to be done before loading.
   (preload-path :initarg :preload-path :initform nil)
   ;; Path to file of stuff needed to be done after loading. This might go away. 
   (postload-path :initarg :postload-path :initform nil)
   ;; Strings naming operators (OCL operators and operators called in constraints, for example). 
   (operator-strings :initarg :operator-strings :accessor operator-strings :initform nil)
   ;; A list of names of abstract classes, used to set the class's abstract-p slot. 
   ;; pod should be called abstract types... better, should not be recorded.
   (abstract-classes :initform nil)
   ;; An list of direct slot objects that are declared derived, but for which no derivation specified.
   (derived-slots-no-fn :reader derived-slots-no-fn :initform nil)))

(defmethod print-object ((obj compiled-model) stream)
  (with-slots (model-name types) obj
    (format stream "#<Model ~A types:~A>" model-name 
	    (fill-pointer types))))

;;; Models that the running system keeps, and cannot be modified by the user. 
(defclass essential-model-mixin (interning-model-mixin)
  ())

(defmethod initialize-instance :after ((m essential-model-mixin) &key)
  (with-slots (model-name) m
    (unless (member (string model-name) *essential-model-names* :test #'string=)
      (error "Invalid model name: ~A" model-name))
    (setf *essential-models* (remove model-name *essential-models* :key #'model-name :test #'equal))
    (pushnew (kintern model-name) *features*)
    (push m *essential-models*)))

;; A model which has these lexical properties (e.g. QVT, EXPRESS). 
(defclass lexical-model-mixin () ; pod7 was %%scope
  (;; Reserved words of concrete syntax (used in OCL, QVT, for example)
   (reserved-words :reader reserved-words :initarg :reserved-words :initform nil)
   ;; Constant string of the concrete syntax (used in OCL, for example)
   (constant-strings :reader constant-strings :initarg :constant-strings :initform nil)))

;;; MOF, UML, SysML
(defclass essential-compiled-model (compiled-model essential-model-mixin) ())

(defvar +MOF+ (make-instance 'essential-compiled-model :name :MOF :force t))

(defvar *model* +MOF+
  "Dynamically bound to the current model, but for bootstrapping, set to the M3 model.")

(defvar *population* nil "Dynamically bound to a population, in situations where *model*
   may be bound to the Mn+1 model. DO NOT SETF THIS.")

;;; Mexico, QVT, OCL
(defclass essential-lexical-model
    (essential-compiled-model lexical-model-mixin) ())

;;; A Population is a Model whose instances (Population.members) are governed by another model. 
;;; The models that 'govern' this model are the Models in its model-n+1 slot, which should
;;; also be a model in its Model.depends-on-models slot.
(defclass population (abstract-model)
  (;; The model to which this model conforms
   (model-n+1 :reader model-n+1 :initform nil :initarg :model-n+1)
   ;; The instances comprising the model.
   (members :reader members :initform (make-array 300 :adjustable t :fill-pointer 0))
   ;; A function called, when 'instance tracking', to install the instance somewhere.
   ;; A function of one argument, the instance.
   (instance-install-fn :reader instance-install-fn :initarg 
			:instance-install-fn :initform #'population-install-fn)))

(defmethod initialize-instance :after ((m population) &key)
  "Populations look to the lisp package of the model-n+1, primarily."
  (with-slots (lisp-package model-n+1 source-file model-name) m
    (unless (typep m 'interning-model-mixin)
      (setf lisp-package (lisp-package model-n+1)))
    ;; This is so that we can use ensure-model in essential-load.lisp
    ;; Used particularly for Plugfest reference xmi. 
    (when (and source-file (member model-name *essential-model-names*))
      (setf *essential-models* (remove model-name *essential-models* :key #'model-name :test #'equal))
      (push m *essential-models*)
      (xmi2model-instance :file source-file :model-n m :model-n+1 model-n+1))))

(defun population-install-fn (obj)
  "A function called by initialize-instance :after -- this one installs OBJ
   in Population.members slot."
  (vector-push-extend obj (members *population*)))

(defmethod print-object ((m population) stream)
  (with-slots (model-name model-n+1 members) m
    (format stream "#<Population ~A (of ~A) members:~A>" 
	    model-name 
	    (model-name model-n+1)
	    (fill-pointer members))))

;;; OCL parsing, where *in-scope-model* legitimately includes populations, 
;;; because these can define new operator-strings. 
;;; (In QVT, for example, operator-strings are defined by the population being
;;; the user's qvt transformation defs). But by definition, they don't define types. 
(defconstant +empty-array+ (make-array 100 :adjustable t :fill-pointer 0))
(defmethod types ((m population)) +empty-array+)

(defclass profile (essential-compiled-model)
  ())

(defmethod print-object ((obj profile) stream)
  (with-slots (model-name types) obj
    (format stream "#<Profile ~A types:~A>" model-name 
	    (fill-pointer types))))

(defun ensure-model (suggested-name &rest initargs &key (model-class 'compiled-model) verbose
		     suppress-load (features '(:always)) inherit-from &allow-other-keys)
  "If model with name NAME exists, remove it. make-instance with INIT-ARGS. Return new Model"
  (let ((mk-args (loop while initargs for key = (pop initargs) for val = (pop initargs)
		       unless (member key '(:model-class :suppress-load :features :inherit-from :verbose))
		       collect key and collect val)))
    (when (or (intersection features *features*)
	      (member :always features))
      ;(format t "~2%=================== Loading model ~A ===================~2%" suggested-name)
      (let ((m (apply #'make-instance model-class :name suggested-name mk-args)))
	;; 2009-02-25 I add this to remove same-name model.
	(setf *models* (remove (model-name m) *models* :key #'model-name :test #'equal))
	(push m *models*) ; 2009-02-25 was pushnew. I don't know why.
	(when (eql :mof suggested-name) (setf +mof+ m))
	(unless suppress-load (load-model m :inherit-from inherit-from :verbose verbose))
	m))))

(defgeneric load-model (model &key &allow-other-keys))

(defmethod load-model :around ((m abstract-model) &key verbose)
  "Start or start over loading definitions of model NAME (a keyword)."
  (clear-model m)
  (let ((*model* m))
    (call-next-method)
    (when verbose
      (format t "~2%=================== Loaded model ~A ===================~2%" m))))

(defmethod load-model :around ((m compiled-model) &key)
  (let ((*model* m))
    (with-slots (postload-path) m
      (call-next-method) 
      (when postload-path (load postload-path))
      (unless (or (eql m (find-model :name :mof))
		  (eql m (find-model :name :ocl :error-p nil))
		  (eql m (find-model :name :uml :error-p nil))
		  (eql m (find-model :name "MEXICO" :error-p nil)))))))

;;; THIS ONE IS NOT USED!!!!!!!!!!!!!!!!!! SEE model-stuck.lisp
;;; pod8 I have found that these problems are typically due to the bindings
;;; of global variable (setf them instead and the problem goes away). 
(defmethod load-model ((m compiled-model) &key inherit-from)
  "Do all the classes related stuff."
  (let ((*package* (lisp-package m)))
    (with-slots (preload-path classes-path) m
      (when preload-path (load preload-path)) ;pod8 moved here from the :around method
      (when classes-path 
	(load classes-path) ; little reason to compile it -- no code.
	;; Do this before class-finalize-slots. Needed to make accessors.
	(set-derived-slot-no-fn m)
	;; Sets Model.types Finalize classes.
	(with-slots (types abstract-classes) m
	  (loop for class across types
		do (class-finalize-slots class))
	  (loop for class across types
		do (compute-derived-union-sources class))
	  ;; pod7 can't this go away? Replace with abstract-p on the class?
	  (loop for cname in abstract-classes
		do (setf (abstract-p (find-class cname)) t)))
    (unless (or (eql m +mof+)                    ;; ocl:compile-constraints not yet defined
		(eql m (find-model :name :ocl))) ;; (and no constraints anyway).
      (let ((oclp:*in-scope-models* (list (find-model :name :ocl) m)))
	(loop for class across (types m) 
	      do (ocl:compile-operations class)
	      do (ocl:compile-constraints class))))
    (when inherit-from
      (loop for im-name in inherit-from
	    for im = (find-model :name im-name) 
	    with ivec = (inherited-types m) 
	    with pkg = (lisp-package m) do
	    (loop for ty across (types im) do
		  (vector-push-extend ty ivec)
		  (loop for slot in (closer-mop:class-direct-slots ty) do
			(import (car (closer-mop::slot-definition-readers slot)) pkg)))))
    m))))

(defmethod load-model :after ((m profile) &key)
  "Iterate through extended-metaclasses slot, which currently contains symbols or nil
   and replace those with all direct and inherited objects from the extended-metaclasses slot."
  (with-slots (types) m
    (loop for type across types
	  when (stereotype-p type) do
	  (let ((metaclasses
		 (mapcar #'(lambda (x) (if (symbolp x) (find-class x) x))
			 (loop for c in (closer-mop:class-precedence-list type)
			       when (stereotype-p c) append (extended-metaclasses c)))))
	    (setf (slot-value type 'extended-metaclasses) metaclasses)
	    ;; I make these now only so there is something to look at in the browser
	    ;; even before a file is loaded. There will possibly be more of these created
	    ;; through reading files.
	    (loop for m in metaclasses do
		  (find-programmatic-class (cons (class-name m) (class-name type))))))))

;;; pod7 I don't know what it wrong here. 
;;; Error says I'm getting a list for slot-definition-source but I don't see it.
(defmethod set-derived-slot-no-fn ((m compiled-model))
  "This set the slot Model.derived-slot-no-fn, which is used in the changelog
   and in generating the reader method on the slot."
  (with-slots (derived-slots-no-fn) m
    (setf derived-slots-no-fn
;	  (sort 
	   (loop for class across (types m) append
		 (loop for slot in (closer-mop:class-direct-slots class)
		       when (and (slot-definition-is-derived-p slot)
				 (not (slot-definition-is-derived-union-p slot))
				 (not (member (format nil "~A.1" (closer-mop:slot-definition-name slot))
					      (type-operations class)
					      :key #'operation-name
					      :test #'string=)))
		       collect slot)))))
;	   #'string<
;	   :key #'(lambda (x) (string (class-name (slot-definition-source x))))))))

(defmethod load-model :around ((m lexical-model-mixin) &key)
  (let ((*model* m))
    (with-slots (reserved-words lisp-package) m
      (loop for word in reserved-words do 
	    (export (intern word lisp-package) lisp-package)))
    (call-next-method)))

(defmethod load-model ((m abstract-model) &key) m)

;;; POD load ordering makes it difficult to make this a method 
;;; specialized on mm-root-supertype. 
(defun class-finalize-slots (class)
  "Finalize inheritance, make accessors, export them, resolve slot-range and -source
   to the class objects the symbol represents, set slot mapped-slots in class object."
  (closer-mop:finalize-inheritance class)
  (let ((*package* (lisp-package *model*))
	(class-name (class-name class)))
    (flet ((resolve-source/range (slot)
	     (unless (slot-definition-xmi-hidden slot)
	       (let ((source-name (slot-definition-source slot))
		     (source-class nil))
		 (when (symbolp source-name) ;pod7 simplify?
		   (setf source-class (find-class source-name nil))
		   (if (or (typep source-class 'mm-type-mo)
			   ;; pod7 I just did (setf (find-class)) on the ocl types.
			   ;; I'd like to do the following typep, but during MOF load-model
			   ;; OCL types are not yet defined. Should I defer the load-model
			   ;; of MOF until after OCL is loaded? BTW, any hope of moving ocl-mm
			   ;; and mof-mm into essential load??? That might be the cleanest approach.
			   (typep source-class 'ocl:|Ocl-type-proxy|))
		       (setf (slot-value slot 'source) source-class)
		       (warn "Unknown type while setting slot source: ~A.~A ~S" 
			     class-name (closer-mop:slot-definition-name slot) source-name))))
	       (let ((range-name (slot-definition-range slot))
		     (range-class nil))
		 (when (symbolp range-name)
		   (setf range-class (find-class range-name nil))
		   (if (or (typep range-class 'mm-type-mo)
			   (typep range-class 'ocl:|Ocl-type-proxy|))
		       (setf (slot-value slot 'range) range-class)
		       (warn "Unknown type while setting slot range: ~A.~A ~S" 
			     class-name (closer-mop:slot-definition-name slot) range-name)))))))
      (export class-name)
      ;; Make accessor, export it and export slot name. 
      (loop for slot in (closer-mop:class-direct-slots class) 
	    for slot-name = (closer-mop:slot-definition-name slot)
	    for accessor = (make-accessors slot class) do
	    (export slot-name)
	    (when (eql *package* (symbol-package accessor)) (export accessor))
	    (resolve-source/range slot))
      ;; resolve on effective-slots too.
      (loop for slot in (closer-mop:class-slots class)
	    do (resolve-source/range slot))
      (set-mapped-slots-cpl-order class)
      class)))

(defun set-mapped-slots-cpl-order (class)
  "Set the class's mapped-slots slot to non-hidden slots listed in
   class precedence list-, and then alphabetical-, order."
  (let ((cpl (closer-mop:class-precedence-list class)))
    (setf (slot-value class 'mapped-slots)
	  (sort (remove-if #'slot-definition-xmi-hidden
			   (closer-mop:class-slots class))
		#'(lambda (x y)
		    (let ((pos-x (position (slot-definition-source x) cpl))
			  (pos-y (position (slot-definition-source y) cpl)))
		      (cond ((null pos-x) nil) ; error, warned above?
			    ((null pos-y) nil) ; error, warned above?
			    ((<  pos-x pos-y) t)
			    ((>  pos-x pos-y) nil)
			    (t (string< (closer-mop:slot-definition-name x) 
					(closer-mop:slot-definition-name y))))))))))

(defmethod clear-model :around ((m compiled-model))
  "Clean up most knowledge of the model (stuff that came from reading its XMI) 
   Returns model."
  (loop for c across (types m) do
	(setf (type-operations c) nil)
	(setf (type-constraints c) nil))
  (call-next-method))

(defmethod clear-model ((m abstract-model)) m)
(defmethod clear-model ((m lexical-model-mixin)) m)
(defmethod clear-model ((m population)) (with-slots (members) m (setf (fill-pointer members) 0)) m)
(defmethod clear-model ((m compiled-model))
  (with-slots (types) m
    (setf (fill-pointer types) 0))
  m)
  
(defun find-model (&key name nickname pkg (models (append *essential-models* *models*)) (error-p t))
  "Return the model object with NAME, or NICKNAME, or which has package (think MEXICO) PKG."
  (let ((model
	 (cond (name (find (string name) models :key #'(lambda (x) (string (model-name x)))  :test #'string=))
	       (nickname (find (string nickname) models :key #'(lambda (x) (string (nickname x)))
				:test #'string=)))))
    (if error-p
	(or model (error "Cannot find model ~A" (or name nickname pkg)))
	model)))

(defun find-class-by-symbol (symbol &key (error-p t))
  "SYMBOL names a symbol interned in the package corresponding to the model, 
   call find-class-in-model with this the symbol and its model."
  (when-bind (model (find-model :name (package-name (symbol-package symbol)) :error-p error-p))
    (find-class-in-model symbol model :error-p error-p)))

(defmethod find-class-in-model (class-name (m population) &key (error-p t))
  (find-class-in-model class-name (model-n+1 m) :error-p error-p))
	  
(defmethod find-class-in-model (class-name (m abstract-model) &key (error-p t))
  "Search MODEL and models in MODEL.depends-on-models.
   Return the class object named by CLASS-NAME, a symbol interned in a package
   whose package-name also names a model."
  (when (stringp class-name) (setf class-name (intern class-name (lisp-package m))))
  (or (find-class class-name nil)
      (get class-name 'mof-type-proxy)
      (loop for m-dep in (depends-on-models m) 
	    with result = nil with cname = (string class-name)
	    do (mvb (sym status) (find-symbol cname (lisp-package m-dep))
		 (when (and (eql status :external)
			    (setf result (find sym (types m-dep) :key #'class-name)))
		   (return result))))
      (when error-p 
	(error "No class ~S found in model ~A or its supporting models." class-name m))))

;;; Compilation DOES report an error when performed from toplevel with asdf.		
;;; May just be yet undefined functions however, since I can't duplicate it. 
(eval-when (:load-toplevel)
  (load #P"lisplib:pod-utils;uml-utils;mof;model-stuck.lisp"))