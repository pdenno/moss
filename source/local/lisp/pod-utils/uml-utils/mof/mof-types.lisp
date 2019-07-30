
(in-package :mofi)

;;; Purpose: Stuff that would go in mof.lisp, except that there are loading problems!

;;; Problem: I'd like mm-root-supertype to have as its metaclass an abstract metaclass that 
;;; has subclasses for classes, enumerations, datatypes and primitives. 
;;; However, these instances are instances of the subclasses mm-class-mo  mm-enum-mo etc, and
;;; the implementation doesn't seem to understand that this is OK. (Maybe it isn't!).
;;; Don't I get around this in Expresso? NO. The root type metaclass is what is used in the def-whatever.
;;; What if (and this is ugly) I just have four disjoint metaclasses, and four mm-class-supertype,
;;; etc. with their methods?  Thus:

;;; Everything made with def-mm-class is one of these. N.B. When this is evaluated,
;;; *model* should be set to +MOF+ (which should be #<Model MOF>). The slots (and accessors?)
;;; land in mofi. 

(defvar *mm-debug-id* 0 "A non-thread-specific annotation for debugging.")

;;; POD Note use of :mof here. I'm forcing everything here to be in MOF not MOFI.
(def-mm-class mofi:mm-root-supertype :mof (:none)
  "Every MOF-based object (class, primitive, datatype, enumeration) has this a superclass."  
  ;; The Model object ot which this class belongs."
  ((mof:|of-model| :range T :multiplicity (1 1) :xmi-hidden T :initarg :of-model)
   ;; line number tracking, from parsing
   (mof:|defined-at| :range T :multiplicity (1 1) :xmi-hidden T :initarg :defined-at)
   ;; file-position tracking, from parsing
   (mof:|token-position| :range T :multiplicity (1 1) :xmi-hidden T :initarg :token-position)
   ;; xmi XML element, from XML parsing
   (mof:|source-elem| :range T :multiplicity (1 1) :xmi-hidden T :initarg :source-elem)
   ;; integer incremented with each object initialized.
   (mof:|debug-id| :range T :multiplicity (1 1) :xmi-hidden T :initarg :source-elem)))

;;; Not part of a model -- need to finalize it explicitly. 
(class-finalize-slots (find-class 'mm-root-supertype))

(defmethod initialize-instance :after ((obj mm-root-supertype) &key)
  "Set a few tracking slots in the object created, and perhaps track this instance."
  (with-slots (mof:|of-model| mof:|defined-at| mof:|debug-id|) obj
    (let ((m (or *population* *model*))) ; *population* if it is bound.
      (setf mof:|of-model| m)
      (setf mof:|defined-at| *line-number*)
      (setf mof:|debug-id| (incf *mm-debug-id*))
      (when (typep m 'population)
	(when-bind (install-fn (instance-install-fn m))
	  (funcall install-fn obj))))
    ;; Set default values
    (loop for slot in (mapped-slots (class-of obj))
	for d-value = (slot-definition-default slot)
	when d-value do
	(let ((slot-name (closer-mop:slot-definition-name slot)))
	  (unless (slot-value obj slot-name)
	    (setf (slot-value obj slot-name) d-value))))))

#|
;;;==========================================================
;;; MOF Model content
;;;==========================================================
(ensure-model :mof :force t 	  
	      :model-class 'essential-compiled-model
	      :package-use-list '(:cl :pod :ocl :mofi) 
	      :classes-path #P"lisplib:pod-utils;uml-utils;models;mof-mm.lisp"
	      :postload-path #P"lisplib:pod-utils;uml-utils;models;mof-postload.lisp")
|#