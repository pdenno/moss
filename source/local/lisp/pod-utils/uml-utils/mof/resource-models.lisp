
(in-package :mofi)

#|
(defun read-resource-models ()
  "Read resource models (Intrastructure and Superstructure). 
   These are used to resolve hrefs in some files (such as UPDM-L0 model.xmi).
   This gets called by mexico-start."
  (setf *resource-models* nil)
  (loop for (path uri short-name) in 
	'((#P"expo:data;uml;resource;org-eclipse-uml2-uml;model;infrastructure.uml" 
	   ("platform:/resource/org.eclipse.uml2.uml/model/Infrastructure.uml"  "Infrastructure.uml")
	   "Eclipse Infrastructure Library")
	  (#P"expo:data;uml;resource;org-eclipse-uml2-uml;model;superstructure.uml" 
	   ("platform:/resource/org.eclipse.uml2.uml/model/Superstructure.uml" "Superstructure.uml")
	   "Eclipse UML (Superstructure Library)"))
	do (push (read-resource-model path uri short-name) *resource-models*))
  (loop for model in *resource-models* 
	initially (format t "~2%**** Resource Models ****")
	do (format t "~% ~A: ~A" (short-name model) (hash-table-count (xmiid2mmobj-ht model)))))

;pod7    (let ((resource-model (make-instance 'resource-model :uri-list uri-list :short-name short-name)))
(defun read-resource-model (path uri-list short-name)
  "Read a single resource model and create a resource-model object."
  (let ((resource-model (ensure-model short-name :model-class 'resource-model
				      :uri-list uri-list :short-name short-name)))
    (let ((*model* (find-model :name short-name)))
      (process-m1-xmi :file path :validate-p nil)
      (with-vo (xmiid2obj-ht)
	(with-slots (xmiid2mmobj-ht) resource-model
	  (loop for obj being the hash-value of xmiid2obj-ht using (hash-key key) do
		(when (or (typep obj '|Class|) (typep obj '|PrimitiveType|))
		  (let ((%name (funcall (intern "%NAME" (lisp-package *model*)) obj)))
		    (if-bind (mm-class (mm-find-class %name nil))
			     (setf (gethash key xmiid2mmobj-ht) mm-class)
			     (unless (and (null %name) ; href to infrastructure, probably.
					  (string= "Eclipse UML (Superstructure Library)" short-name))
			       (warn "Could not find MM object corresponding to ~A." %name))))))))
      resource-model)))

|#