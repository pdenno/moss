

;;; PURPOSE: Read a XMI 1 UML model and produce MOP/MOF .lisp (used for MEXICO).
;;;          This uses the same predicates and same print-mm as m2-to-model.
;;;
;;; MIGRATION INCOMPLETE -- I really haven't touched this one (from MEXCIO) yet. 
;;;
;;; Provenence : Expresso/MEXICO uml-reader.lisp
;;;
;;; Date: 2005-11-30

;;; TODO: (1) association.comment is not being picked up (they DO exist, but many are "<p></p>").
;;;       (2) Try to get them m2/uml using the same predicates, then same print-mm code. 

(in-package :mofi)

(defgeneric parse-uml1 (elem-type dself &key model &allow-other-keys))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-parse-uml1 (&rest args)
    `(pod::def-parse parse-uml1 model ,@args)))

(defvar *mmm* nil "diagnostic")

;;; (xmlp:document-parser #P"expo:express;emm;060615;exp-mof-060615.xmi")
;;; Navigate to Model, bind to rrr
;;; (with-open-file (s "~/projects/expresso/source/express/emm/060615/model.xml" 
;;;                   :direction :output :if-exists :supersede)
;;;   (xmlp:write-node rrr s))
(defun process-mm (&optional doc-in)
  "Toplevel function to produce the EXPRESS meta-model file 'emm.lisp'."
  (let* ((doc (or doc-in (xmlp:document-parser #P"expo:express;emm;mexico-060615.xml")))
	 (model (xml-find-child "Model" (xqdm:children doc))))
    (setf *mmm* doc)
    (ensure-trie-db :uml2mopmof) ; does clear-tries too.
    (with-trie-db (:uml2mopmof)
      (parse-uml1 :model model)
      (assert-assoc-end-domain)
      (gen-schema)
      (pprint-mm)
      (clear-tries))))


(def-parse-uml1 (:model)
  ("Namespace.ownedElement"))

;;; This is called on both :model and :package
(def-parse-uml1 (:namespace.owned-element &key package)
  ("Stereotype") ;; do these first...
  ("TagDefinition" :direct t) ;; ...you will need them.
  ("Package")
  ;; These are from the call from package. 
  ("Class" :package package)
  ("Association")
  ("Generalization"))

(def-parse-uml1 (:package "name")
  ("Namespace.ownedElement" :package name))

(def-parse-uml1 (:stereotype "xmi.id" "name")
  (:self 
   (trie-add `(stereotype.name ,xmi.id ,name)))
  ("Stereotype.definedTag" :stereotype xmi.id))

(def-parse-uml1 (:stereotype.defined-tag &key stereotype)
  ("TagDefinition" :stereotype stereotype))

(def-parse-uml1 (:tag-definition "xmi.id" "name" &key stereotype direct)
  (:self 
   (cond (stereotype ; pod could be better
	  (trie-add `(stereotype.tag-definition ,stereotype ,xmi.id))
	  (trie-add `(stereotype-tag-definition.name ,xmi.id ,name)))
	 (direct
	  (trie-add `(tag-definition ,xmi.id))
	  (trie-add `(tag-definition.name ,xmi.id ,name))))))
  

#| Pop Tutorial: What does the next form do?
  A: It defines a method parse-uml1 that should be called with an XML element 
     named "Class" (see where it is called above -- the method name 
     is made lispy by c-name2lisp). The method binds name to the "name" attribute
     and xmi.id to the "xmi.id" attribute of the element. The values bound are 
     interned symbols if they were strings not representing integers, 
     and integers otherwise. It then executes the body defined in (:self ...) 
     with these bindings, plus the element itself bound to the name "self". 
     After that, it loops through the children of this element and calls the 
     methods parse-uml1 specialized by :classifier.feature and 
     :model-element.tagged-value for each child of the corresponding type. 
     These methods are called with the keywords arguments :class and 
     :object respectively. |#
(def-parse-uml1 (:class "name" "xmi.id" "isAbstract" &key package)
  (:self 
   (trie-add `(class ,xmi.id))
   (trie-add `(class.name ,xmi.id ,name))
   (trie-add `(class.package ,xmi.id ,package))
   (when (string-equal (string is-abstract) "true") ; case-indifferent
     (trie-add `(class.is-abstract ,xmi.id))))
  ("Classifier.feature" :class xmi.id)
  ("ModelElement.taggedValue" :object xmi.id))

(def-parse-uml1 (:classifier.feature &key class)
  ("Attribute" :class class))

(def-parse-uml1 (:association "xmi.id")
  (:self (trie-add `(association ,xmi.id)))
  ("Association.connection" :assoc xmi.id)
  ("ModelElement.taggedValue" :object xmi.id))

(def-parse-uml1 (:association.connection &key assoc)
  ("AssociationEnd" :assoc assoc))

(def-parse-uml1 (:association-end "xmi.id" "name" "isNavigable" &key assoc)
  (:self 
   (trie-add `(association-end ,xmi.id))
   (trie-add `(association.end ,assoc ,xmi.id))
   (when name 
     (when (char= #\/ (char (string name) 0))
       (setq name (intern (subseq (string name) 1) :emm)))
     (trie-add `(association-end.name ,xmi.id ,name)))
   (when (string-equal (string is-navigable) "true") ; case-indifferent.
     (trie-add `(association-end.is-navigable ,xmi.id))))
  ("AssociationEnd.participant" :end xmi.id)
  ("AssociationEnd.multiplicity" :object xmi.id)
  ("ModelElement.taggedValue" :object xmi.id))

(def-parse-uml1 (:association-end.participant &key end)
  (:self 
   (when-bind (class (xml-find-child "Class" dself))
     (when-bind (id (xml-get-attr class "xmi.idref"))
       (trie-add `(association-end.participant ,end ,(intern id :emm)))))))

(def-parse-uml1 (:association-end.multiplicity &key object)
  ("Multiplicity" :object object))

(def-parse-uml1 (:structural-feature.multiplicity &key object)
  ("Multiplicity" :object object))

(def-parse-uml1 (:multiplicity &key object)
  ("Multiplicity.range" :object object))

(def-parse-uml1 (:multiplicity.range &key object)
  ("MultiplicityRange" :object object))

(def-parse-uml1 (:multiplicity-range "lower" "upper" &key object)
  (:self 
   (trie-add `(range.lower ,object ,lower))
   (trie-add `(range.upper ,object ,upper))))

(def-parse-uml1 (:attribute "name" "xmi.id" &key class)
  (:self 
   (trie-add `(attribute ,xmi.id))
   (when (char= #\/ (char (string name) 0))
     (setq name (intern (subseq (string name) 1) :emm)))
   (trie-add `(attribute.name ,xmi.id ,name))
   (trie-add `(attribute.class ,xmi.id ,class)))
  ("StructuralFeature.multiplicity" :object xmi.id)
  ("StructuralFeature.type" :object xmi.id)
  ("ModelElement.taggedValue" :object xmi.id))

(def-parse-uml1 (:structural-feature.type &key object)
  (:self 
   (when-bind (class (xml-find-child "Class" dself))
     (when-bind (id (xml-get-attr class "xmi.idref"))
       (trie-add `(structural-feature.type ,object ,(intern id :emm)))))))

(def-parse-uml1 (:generalization &key &aux (gen-name (gensym)))
  ("Generalization.child"  :gen gen-name)
  ("Generalization.parent" :gen gen-name))

(def-parse-uml1 (:generalization.child &key gen)
  (:self
   (when-bind (class (xml-find-child "Class" dself))
     (when-bind (id (xml-get-attr class "xmi.idref"))
       (trie-add `(generalization.child ,gen ,(intern id :emm)))))))

(def-parse-uml1 (:generalization.parent &key gen)
  (:self
   (when-bind (class (xml-find-child "Class" dself))
     (when-bind (id (xml-get-attr class "xmi.idref"))
       (trie-add `(generalization.parent ,gen ,(intern id :emm)))))))

(def-parse-uml1 (:model-element.tagged-value &key object)
  ("TaggedValue" :object object))

; Identifies what type of tagged.value ((:enumeration :value) :documentation)
(def-parse-uml1 (:tagged-value &key object)
  (:self 
   (when-bind (tag-type (xml-find-child "TaggedValue.type" dself))
    (when-bind (def (xml-find-child "TagDefinition" tag-type))
     (when-bind (idref (xml-get-attr def "xmi.idref"))
      (setf idref (intern idref :emm))
      (let ((type (cond ((lt-query (?tag) `(and
					    (tag-definition ,idref)
					    (tag-definition.name ,idref |documentation|)))
			 :documentation)
			((lt-query (?tag) `(and 
					    (stereotype.name ?stereo |enumeration|)
					    (stereotype.tag-definition ?stereo ,idref)
					    (stereotype-tag-definition.name ,idref |values|)))
			 :enumeration))))
	(loop for child in (xqdm:children dself)
	      when (xml-typep child "TaggedValue.dataValue")
	      do (parse-uml1 :tagged-value.data-value child :object object :type type))))))))

(def-parse-uml1 (:tagged-value.data-value &key object type)
  (:self 
   (case type
     (:documentation
      (when-bind (cdata (xml-find-cdata-child dself))
       (cond ((trie-query `(class ,object))
	      (trie-add `(class.comment ,object ,cdata)))
	     ((trie-query `(attribute ,object))
	      (trie-add `(attribute.comment ,object ,cdata)))
	     ((trie-query `(association ,object))
	      (trie-add `(association.comment ,object ,cdata)))
	     ((trie-query `(association-end ,object))
	      (trie-add `(association-end.comment ,object ,cdata))))))
     (:enumeration
      (when-bind (cdata (xml-find-cdata-child dself))
	(trie-add `(enumeration-type ,object))
	(loop for val in (mapcar #'(lambda (x) (string-trim '(#\Space) x)) (split cdata #\,))
	      do (trie-add `(enumeration.value ,object ,val))))))))

;;; This is done after the model has been navigated by parse-uml1.
(defun assert-assoc-end-domain () ; POD hope they are binary!
  "For each association-end, assert a trie defining it domain, and the other end."
  (loop for end in (mapcar #'second (trie-query-all '(association-end ?end)))
	for domain = (third (trie-query `(association-end.participant ,end ?x))) do
	(trie-add `(association-end.domain ,(assoc-other-end end) ,domain))
	(trie-add `(association-end.other-end ,end ,(assoc-other-end end)))))

;;;========================================================================
;;; Output the Express meta-model CLOS definitions
;;;========================================================================
;;; Purpose: Use the tries above to define lisp class definitions for the MM objects.

(defvar *mm-class-defs* (make-hash-table) "Class objects to be pprinted.")
(defvar *mm-enum-defs* (make-hash-table) "Enumeration objects to be pprinted.")

(defun gen-schema ()
  (gen-enums)
  (gen-classes))

(defun gen-enums ()
  (clrhash *mm-class-defs*)
  (loop for id in (mapcar #'second (trie-query-all `(enumeration-type ?id))) do
	(setf (gethash id *mm-enum-defs*)
	      `(def-mm-enum ,(third (trie-query `(class.name ,id ?x)))
		 ,(sort 
		   (mapcar #'third (trie-query-all `(enumeration.value ,id ?val)))
		   #'string< #|:key #'symbol-name|#)))))

;;; 'gen-' prefix on function name means it goes to the tries to generate its value.
(defun gen-classes ()
  (clrhash *mm-class-defs*)
  (loop for id in (mapcar #'second (trie-query-all '(class ?x)))
	for uml-package = (third (trie-query `(class.package ,id ?x)))
	for supertypes = (gen-class-supertypes id)
	for attrs = (gen-class-attributes id)
	for assocs = (gen-class-assocs id)
	unless (trie-query `(enumeration-type ,id))
	do (setf (gethash id *mm-class-defs*)
		 `(def-mm-class ,(third (trie-query `(class.name ,id ?x)))
		    ,uml-package
		    ,supertypes
		    (,@attrs ,@assocs)))))

(defun gen-class-supertypes (class-id)
  "Return a list of the names of classes of supertypes of CLASS-ID (an xmi.id)."
  (flatten
   (lt-query (?name) `(and (generalization.child ?gen ,class-id)
			   (generalization.parent ?gen ?parent)
			   (class.name ?parent ?name)))))

(defun gen-class-attributes (class-id)
  "Return a list of the 'attributes defs' of CLASS-ID (an xmi.id).
   An 'attribute def' defines multiplicity and domain."
  (loop for attr-id in (flatten (lt-query (?id) `(attribute.class ?id ,class-id)))
	collect `(,(third (trie-query `(attribute.name ,attr-id ?name)))
		  :range
		  ,(caar (lt-query (?name)
				   `(and (structural-feature.type ,attr-id ?class-id)
					 (class.name ?class-id ?name))))
		  :multiplicity
		  (,(third (trie-query `(range.lower ,attr-id ?val)))
		   ,(third (trie-query `(range.upper ,attr-id ?val)))))))

;;; The ae.domain of one end is the ae.participant of the other end. 
;;; isNavigable should be on an end with a name attribute. 
;;; isNavigable should mean that we can reach the participant (range) from the domain.
(defun gen-class-assocs (class-id)
  "Return a list of the 'attributes defs' of CLASS-ID (an xmi.id).
   An 'attribute def' defines multiplicity and domain."
  (loop for end-id in (flatten (lt-query (?end-id) ; end-id = 'the domain end'
					 `(and (association-end.domain ?end-id ,class-id)
					       (association-end.is-navigable ?end-id))))
	for attr-name = (third (trie-query `(association-end.name ,end-id ?name)))
	if attr-name
	collect `(,attr-name
		  :range 
		  ,(caar (lt-query (?name)
				   `(and
				     (association-end.participant ,end-id ?class)
				     (class.name ?class ?name))))
		  :multiplicity
		  (,(third (trie-query `(range.lower ,end-id ?val)))
		   ,(third (trie-query `(range.upper ,end-id ?val)))))
       else do (warn "Unnamed navigable end from ~A to ~A."
		     (caar (lt-query (?name) `(and (association-end.domain ,end-id ?domain)
						    (class.name ?domain ?name))))
		     (caar (lt-query (?name) `(and (association-end.participant ,end-id ?range)
						    (class.name ?range ?name)))))
       (when-bind (name (caar (lt-query (?name) `(and (association-end.other-end ,end-id ?other-end)
						      (association-end.name ?other-end ?name)))))
		  (format t "~%(Other end is named '~A'.)~2%" name))))

#|
(defun tryme ()
  (lt-query (?end) `(and (association-end.domain ?end ?domain-id)
			 (class.name ?domain-id |Query|)
			 (association-end.participant ?end ?range-id)
			 (class.name ?range-id |FullExpression|)
			 (association-end.name ?end |select-condition|)
			 (association-end.is-navigable ?end))))


(defun tryme1 ()
  (lt-query (?end) `(and (association-end.domain ?end ?domain-id)
			 (class.name ?domain-id |FullExpression|)
			 (association-end.participant ?end ?range-id)
			 (class.name ?range-id |Query|)
			 ;(association-end.name ?end |select-condition|)
			 (association-end.is-navigable ?end))))
|#

(defun association-between (assoc-id)
  "returns the class names of classes in this association"
  (flatten
   (lt-query (?name)
	     `(and
	       (association.end ,assoc-id ?end)
	       (association-end.participant ?end ?class-id)
	       (class.name ?class-id ?name)))))

(defun assoc-other-end (assoc-end-id)
  "Returns the other end of the association having ASSOC-END-ID as one end."
  (let* ((assoc (second (trie-query `(association.end ?assoc ,assoc-end-id))))
	 (ends  (flatten (lt-query (?end) `(association.end ,assoc ?end)))))
    (if (eql assoc-end-id (car ends))
	(cadr ends)
      (car ends))))

;;;================================================
;;; PPrinting
;;;================================================
(defmethod pprint-mm (:mexico &optional (file #P"expo:express;emm;emm-new.lisp"))
  (with-open-file (s file :direction :output :if-exists :supersede)
    (format s ";;; Automatically generated from pdenno UML tools on ~A" (now))
    (format s "~%(in-package :emm)") ; POD safe enough?
    (pprint-mm-enums s)
    (pprint-mm-classes s)
    (format s 
"~2%(eval-when (:load-toplevel)
 (loop for class being the hash-value of *mm-classes* using (hash-key class-name) do
       (clos:finalize-inheritance class)
       (export class-name)
       (loop for slot in (clos:class-direct-slots class)
	     for slot-name = (clos:slot-definition-name slot) do
	     (export slot-name)
	     (export (intern (strcat \"%\" (c-name2lisp (string slot-name))) :emm)))))~2%")
    (loop for class in (mapcar #'second (trie-query-all '(class ?id)))
	  when (trie-query `(class.is-abstract ,class)) do
	  (format s "~%(setf (abstract-p (find-class '~S)) t)"
		  (third (trie-query `(class.name ,class ?name)))))
    (pprint-setf-after-methods s)
    (format s "~2%;;; End of Output")))

(defun pprint-mm-enums (s)
  (loop for def being the hash-value of *mm-enum-defs* do
       (dbind (d class-name vals) def
	(if-bind (comment (comment-on :class class-name))
		 (format s comment)
		 (terpri s))
	 (format s "~%(~a ~a~%  (" d class-name)
	 (loop for val in vals
	       for i from 1 
	       when (zerop (mod i 5)) do (format s "~%   ")
	       do (format s "~S " val))
	 (format s "))"))))

(defun pprint-mm-classes (s)
  (let ((sorted (sort (ht2list *mm-class-defs*) #'string< 
		      :key #'(lambda (x) (symbol-name (second x))))))
    (loop for val in sorted
	  do (dbind (def class-name uml-package supers body) val ; pod...wasted structuring
		    (if-bind (comment (comment-on :class class-name))
			     (format s comment)
			     (terpri s))
		    (format s "~%(~a ~S ~S ~S~%  (" 
			    (string-downcase (string def)) class-name uml-package supers)
		    ;;
		    (loop for slot in (sort body #'(lambda (x y) (string< (string x) (string y))) :key #'car)
			  for slot-name = (car slot)
			  for comment = (comment-on :slot class-name slot-name)
			  when comment do (format s "~A" comment)
			  do (format s "~S~%   " slot)
			  finally do (format s "))"))))))

(defmethod comment-on ((object (eql :slot)) class-name &optional slot-name)
  "Query for a comment on an association, association.end or attribute using
   only CLASS-NAME and SLOT-NAME. (sounds like a challenge ;^)"
  (when-bind (comment
	      (or 
	       (caar (lt-query (?comment)
			       `(and (class.name ?class-id ,class-name)
				     (attribute.class ?attr-id ?class-id)
				     (attribute.name ?attr-id ,slot-name)
				     (attribute.comment ?attr-id ?comment))))
	       (caar (lt-query (?comment) ; POD this one is broken
			       `(and (class.name ?class-id ,class-name)
				     (association-end.domain ?end ?class-id)
				     (association-end.name ?end ,slot-name)
				     (assocciation.end ?assoc-id ?end)
				     (association.comment ?assoc-id ?comment))))
	       (caar (lt-query (?comment)
		   `(and (class.name ?class-id ,class-name)
			 (association-end.domain ?end ?class-id)
			 (association-end.name ?end ,slot-name)
			 (association-end.comment ?end ?comment))))))
     (format nil "~{~%   ;; ~A~}~%   " 
	     (mapappend #'(lambda (l) (split l #\Space :min-size 70))
			(split comment #\Newline)))))
	     
	     
(defmethod comment-on ((object (eql :class)) class-name &optional slot-name)
  (when-bind (comment (caar (lt-query (?comment) 
				      `(and 
					(class.name ?class-id ,class-name)
					(class.comment ?class-id ?comment)))))
    (format nil "~%~{~%;;; ~A~}" 
	    (mapappend #'(lambda (l) (split l #\Space :min-size 70))
		       (split comment #\Newline)))))

#+debug
(defun assoc-other-class (assoc-id class-id)
  "Returns the class-id of the other side of an association."
  (let ((class-ids (flatten (lt-query (?class-id)
				      `(and
					(association.end ,assoc-id ?end)
					(association-end.participant ?end ?class-id))))))
    (if (eql class-id (car class-ids))
	(cadr class-ids)
      (car class-ids))))

#+debug
(defun write-model (node)
   (with-open-file (s "/home/pdenno/projects/expresso/source/mm/mexico-051216.xml" 
		      :direction :output :if-exists :supersede)
      (xmlp:write-node node s)))


