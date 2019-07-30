

(defclass ocl-metaclass-singleton (standard-class)
  ((the-instance :initform nil)))

(defmethod validate-superclass ((class ocl-metaclass-singleton) 
                                (superclass standard-class))
  t)

(defmethod make-instance :around ((class singleton) &rest initargs &key)
  (declare (ignore initargs))
  (with-slots (the-instance) class
    (or the-instance
	(setf the-instance (call-next-method)))))

(defmethod mofi:enum-p ((obj ocl-metaclass-singleton)) nil)
(defmethod mofi:abstract-p ((obj ocl-metaclass-singleton)) nil)
(defmethod mofi:primitive-type-p ((obj ocl-metaclass-singleton)) t)
(defmethod mofi:datatype-p ((obj ocl-metaclass-singleton)) nil)
(defmethod mofi:mapped-slots ((obj ocl-metaclass-singleton)) nil)

;;; I think I need these only for the singletons ?
(defmethod mofi:enum-p ((obj |OclVoid|)) nil)
(defmethod mofi:abstract-p ((obj |OclVoid|)) nil)
(defmethod mofi:primitive-type-p ((obj |OclVoid|)) t)
(defmethod mofi:datatype-p ((obj |OclVoid|)) nil)
(defmethod mofi:mapped-slots ((obj |OclVoid|)) nil)


;;; I think I need these only for the singletons ?
(defmethod mofi:enum-p ((obj |OclInvalid|)) nil)
(defmethod mofi:abstract-p ((obj |OclInvalid|)) nil)
(defmethod mofi:primitive-type-p ((obj |OclInvalid|)) t)
(defmethod mofi:datatype-p ((obj |OclInvalid|)) nil)
(defmethod mofi:mapped-slots ((obj |OclInvalid|)) nil)
