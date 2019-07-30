
(in-package :xqdm)

;;;======= Modified from cl-xml/code/xquerydatamodel/xqdm-classes.lisp ======
(defMethod my-clone-node
           ((instance abstract-node) &rest initargs &aux new)
  (declare (dynamic-extent initargs))
  (setf new (allocate-instance (class-of instance)))
  ;; initialize overriding slot values.
  ;; do this first, to inhibit side-effects from copying
  (when initargs (apply #'shared-initialize new nil initargs))
  (my-copy-node instance new)
  new)

(defMethod my-clone-node ((instance string) &key) instance)

(defMethod my-clone-node ((nodes list) &rest initargs)
  (mapcar #'(lambda (x) (apply #'my-clone-node x initargs)) nodes))


(defGeneric my-copy-node (from to)
  (:documentation
   "copy slot values from one node to another.
    slots with bound values are left unchanged.")
  (:method-combination progn :most-specific-last)
  (:method progn ((from abstract-node) (to abstract-node))
           (unless (slot-boundp to 'parent)
             (setf (slot-value to 'parent) nil))
           (unless (slot-boundp to 'children)
             (setf (slot-value to 'children) (my-clone-node (children from)))))
  (:method progn ((from typed-node) (to typed-node))
           (unless (slot-boundp to 'def) 
             (setf (slot-value to 'def) (slot-value from 'def))))
  (:method progn ((from named-node) (to named-node))
           (unless (slot-boundp to 'name) 
             (setf (slot-value to 'name) (slot-value from 'name))))
  (:method progn ((from ns-node) (to ns-node))
           (unless (slot-boundp to 'value) 
             (setf (slot-value to 'value) (slot-value from 'value)))
           (unless (slot-boundp to 'namespace) 
             (setf (slot-value to 'namespace) (slot-value from 'namespace))))
  (:method progn ((from attr-node) (to attr-node))
           (unless (slot-boundp to 'value) 
             (setf (slot-value to 'value) (slot-value from 'value))))
  ;; POD Added these methods.
  (:method progn ((from elem-node) (to elem-node))
	   (unless (slot-boundp to 'namespaces)
             (setf (slot-value to 'namespaces) (slot-value from 'namespaces)))
	   (unless (slot-boundp to 'attributes)
             (setf (slot-value to 'attributes) (slot-value from 'attributes))))
  (:method progn ((from document-scoped-node) (to document-scoped-node))
	   (unless (slot-boundp to 'document)
             (setf (slot-value to 'document) (slot-value from 'document)))))




	   
