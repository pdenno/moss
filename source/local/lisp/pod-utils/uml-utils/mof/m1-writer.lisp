;;; Purposes:  - Read a UML file (XMI 2.1 file) creating elements in the UML MM.
;;;            - Write XMI 2.1 for a model
;;;            - Model diff

(in-package :mofi)

(defvar *mapped-p* (make-hash-table) "Keys are Element type only. Values are xmi:idref")
(defvar *xmi-id-num* 0 "Used for the xmi:id and xmi:idref attributes")

(defun add-attr (val name elem doc)
  "Add VAL (a string) as attribute NAME to ELEM. If the value is an object idref, 
   and an attribute by that name already exists, concatenated (space separated) 
   the value to the existing value (XMI encoding rule 2j)."
  (let (attr)
    (if (setq attr (find name (xqdm:attributes elem) 
			 :key #'xqdm:name
			 :test #'(lambda (name this-name) 
				   (and
				    (string-equal name (xqdm:local-part this-name))
				    (string-equal "" (xqdm:prefix this-name)))))) ;"" is default package, uml
	(setf (xqdm:children attr) (list (strcat (car (xqdm:children attr)) " " 
						 (format nil "~A" val))))
      ;; else it's a new attribute...
      (setf (xqdm:attributes elem)
	    (append (xqdm:attributes elem)
		    (list (setq attr (xml-make-node doc elem name val))))))
    attr))

(defun add-elem (name parent doc)
  (let (elem)
    (setf (xqdm:children parent) 
	  (append (xqdm:children parent) 
		  (list (setq elem (xml-make-node doc parent name nil :type 'xqdm:elem-node)))))
    elem))

(defun element-p (obj)
  (and (typep obj 'mm-root-supertype)
       (member +Element+
	       (closer-mop:class-precedence-list (class-of obj)))))

(declaim (inline next-id))
(defun next-id () (format nil "e_~A" (incf *xmi-id-num*)))

(defun xmi-write-model (&key (model (mofi:mm-find-instance :type '|Model|)) (stream *standard-output*))
  "Writes the complete uml:Model element to STREAM."
  (clrhash *mapped-p*)
  (setf *xmi-id-num* 0)
  (when model 
    (let* ((xqdm:*default-namespace* (xqdm:find-namespace "http://schema.omg.org/spec/UML/2.0"))
	   (doc (xmlp::parse-document #P"expo:uml;sysml;xmi-template-2-1.xml"))
	   (root (xqdm:root doc))
	   (model-elem (add-elem (intern "uml:Model" (xmi-package *model*)) root doc))
	   (id (next-id)))
      (setf (gethash model *mapped-p*) id)
      (add-attr id (xintern "id") model-elem doc)
      (loop for slot in (closer-mop:class-slots (find-class '|Model|)) ; pod7-sbcl was c-e-s
	    for val = (slot-value model (closer-mop:slot-definition-name slot))
	    when (and val (not (slot-definition-xmi-hidden slot))) do
	    (xmi-map-elem val slot model-elem doc))
      (xmi-post-process model-elem)
      (let ((*print-pretty* t))
	(xml-parser:write-node doc stream)))))

;pod7
(defun xmi-package (model) (make-package "stub package pod7"))

(defun xmi-map-elem (val slot parent doc)
  "Recursive function to map, to XMI 2.1 form, the non-toplevel uml item(s) VAL
   found in attribute SLOT of the PARENT instance."
  (let ((slot-name (intern (closer-mop:slot-definition-name slot) (xmi-package *model*)))
	xmi-id)
    (cond ((or (stringp val) (numberp val))
	   (add-attr val slot-name parent doc))
	  ((keywordp val)
	   (add-attr (string-downcase (string val)) slot-name parent doc))
	  ((and (element-p val) (setq xmi-id (gethash val *mapped-p*)))
	   (add-attr xmi-id slot-name parent doc))
	  ((element-p val)
	   (let ((id (setf (gethash val *mapped-p*) (next-id)))
		 (child (add-elem (intern (closer-mop:slot-definition-name slot) (xmi-package *model*))
				  parent doc)))
	     (add-attr (intern (strcat "uml:" (string (class-name (class-of val))))
			       (xmi-package *model*))
		       (xintern "type") child doc)
	     (add-attr id (xintern "id") child doc)
	     (loop for slot in (closer-mop:class-slots (class-of val)) ; pod7-sbcl was class-effective-slots
		   for v = (slot-value val (closer-mop:slot-definition-name slot))
		   when (and v (not (slot-definition-xmi-hidden slot))) do
		   (xmi-map-elem v slot child doc))))
	  ((and (listp val) (every #'element-p val))
	   (loop for obj in (reverse val) do (xmi-map-elem obj slot parent doc)))
	  (t 
	   (error "Validator baffled by value type ~A" val)))))

(defun xmi-post-process (elem)
  "Look for situations where there is both an attribute and a child mapping values
   from the same property. Delete the attribute and add elements."
  (loop for child in (xqdm:children elem) 
	for ename = (xqdm:name child) do
	(loop for attr in (xqdm:attributes elem) 
	      for aname = (xqdm:name attr) 
	      when (eql aname ename) do
	      (let* ((doc (xqdm:document elem))
		     (pos (position child (xqdm:children elem)))
		     (new-elems
		      (loop for id-ref in (split (xqdm:value attr) #\Space)
			    for new-elem = (xml-make-node doc elem ename nil :type 'xqdm:elem-node) 
			    do (add-attr id-ref (xintern "idref") new-elem doc)
			    collect new-elem)))
		(setf (xqdm:attributes elem) (remove attr (xqdm:attributes elem)))
		(setf (xqdm:children elem) ; POD Sure new ones don't belong *after* ?
		      (append (subseq (xqdm:children elem) 0 pos) ;; In fact, might need to reference uml model 
			      new-elems                           ;; to recover ordering.
			      (subseq (xqdm:children elem) pos)))))
	(xmi-post-process child)))

