
(in-package :mof)

(defmethod print-object ((obj mm-root-supertype) stream)
  (format stream "<~A::~A, id=~A>" 
	  (if (typep (mof::%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof::%of-model obj)))
	      (mofi:model-name (mof::%of-model obj)))
	  (class-name (class-of obj))
	  (%debug-id obj)))

(defmethod print-object ((obj |NamedElement|) stream)
  (with-slots ((name |name|) (id |debug-id|)) obj
    (format stream "<~A::~A ~A, id=~A>" 
	  (if (typep (mof::%of-model obj) 'mofi:population)
	      (mofi:model-name (model-n+1 (mof::%of-model obj)))
	      (mofi:model-name (mof::%of-model obj)))
	    (class-name (class-of obj))
	    (cond ((string= "" name) "[unnamed]")
		  ((find #\Space name) (format nil "'~A'" name))
		  (name name)
		  (t "[unnamed]"))
	    id)))

(defmethod (setf %owner) :after (val (obj T))
  "Automatically update the inverse slot |ownedElement|."
  (if-bind (set (%owned-element val))
    (pushnew-last obj (value set))
    (setf (%owned-element val)
	  (make-instance 'ocl:|Set| 
			 :value (list obj)
			 :typ-d (make-instance 'ocl::collection-typ
					       :unique-p t 
					       :base-type 'mof:|Element|)))))
					       
(defmethod %defined-at ((obj T))
  "Fallback method used when called with non-mm-root-supertype object."
  (values "?"))

(defmethod (setf %defined-at) (val (obj T))
  "Fallback method used when called with non-mm-root-supertype object."
  (declare (ignore val)))

(defmethod %token-position ((obj T))
  "Fallback method used when called with non-mm-root-supertype object."
  (values "?"))

(defmethod (setf %token-position) (val (obj T))
  "Fallback method used when called with non-mm-root-supertype object."
  (declare (ignore val)))



#|
(defmethod print-object ((obj |NamedElement|) stream)
  (with-slots (|name|) obj
    (if |name|
	(format t "<~A ~A>" (class-name (class-of obj)) |name|)
	(call-next-method))))
|#

