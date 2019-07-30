
;;; PURPOSE: Read a XMI 2.1 UML model into tries for subsequent (see ppmop.lisp) generation of MOP/MOF .lisp
;;;          This uses the same predicates and same print-mm as cmof2mop.
;;;  Date: 2007-11-11

(in-package :mofi)

(defgeneric parse-uml (elem-type dself &key model &allow-other-keys))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-parse-uml (&rest args)
    `(def-parse parse-uml model ,@args)))

(defvar *mmm* nil "diagnostic")
(defvar *zippy* nil "diagnostic")

;;; Needed here and not in cmof2clos.lisp 
(defparameter *id2name* (make-hash-table) "hashtable keyed by xmi:id, provides NamedElement.name.")

#| This is called by MOSS to read the conceptual model and produce the model specified by :classes-path.
 (process-uml "MOSScm" "/home/pdenno/moss/source/ontology/moss.mdxml"
               :classes-path #P"moss:qvt;schemas;moss-cm.lisp")
 Similarly for MEXICO:
 (process-uml :MEXICO #P"lisplib:pod-utils;uml-utils;data;exp-rfc-mantis-08-02-03.xmi"
              :uml-xqdm *mmm* :classes-path #P"lisplib:pod-utils;uml-utils;models;mexico-new.lisp")
 2008-12-04:
 (process-uml :MMM #P"moss:mmm;mm-messageconcepts081103.mdxml"
              :classes-path #P"lisplib:pod-utils;uml-utils;models;mmm-new.lisp")
 Very different than xmi2model-instance, (instance-reader.lisp) -- which doesn't create a
 classes-file, but rather a population. pod7: It also differs from cmof2clos, in that
 (at least) that explicitly defines opposites, and UML doesn't seem to. What I've
 done here is create opposite information if the opposite side of the association
 is navigable. Hmmm... not quite. See the test on uml-opposites (ppclos).

2009-01-28
 (process-uml :ap233 #P"expo:data;price;ap233-systems-engineering-arm-lf.mdxml"
              :classes-path #P"lisplib:pod-utils;uml-utils;models;ap233.lisp")
|#
(defun process-uml (model-name xmi-file &key classes-path uml-xqdm)
  "Toplevel function to read a UML XMI 2.1 file (typically produced by a UML tool) and produce 
   a file containing def-mm-whatever statements representing it."
  (let* ((doc (or uml-xqdm (xmlp:document-parser xmi-file)))
	 (model-elem (breadth-first-search doc #'(lambda (n) (xml-typep n "Model")) #'xqdm:children)))
    (when (eql model-elem :fail) (error "Could not find model element."))
    (setf *mmm* doc) ; for future execution, while debugging.
    (init-id2name model-elem) ; differs from cmof2clos.lisp
    (ensure-trie-db :uml2clos) ; this does clear-tries too. 
    (let ((*package* (find-package :mofi)))
      (with-trie-db (:uml2clos)
	;(process-package-membership model-elem)
	(parse-uml :model model-elem)
	(when classes-path
	  (pprint-mm :model :trie-db :uml2clos :model-name model-name 
		     :input-file xmi-file :output-file classes-path))
	;(clear-tries)
	)
      (values))))

(defun init-id2name (model)
  "depth-first search through the xml, creating names in id2names ht."
  (clrhash *id2name*)
  (depth-first-search 
   model 
   #'fail 
   #'xqdm:children 
   :do #'(lambda (n)
	   (when (xqdm:element-p n)
	     (when-bind (name (xml-get-attr n "name"))
	       (when-bind (id (xml-get-attr n "id"))
		 (setf (gethash (intern id :mofi) *id2name*) (intern name :mofi))))))))

(declaim (inline id2name))
(defun id2name (id) (gethash id *id2name*))
		      
(defun separate-attr-args (str) ; actually a symbol, but want its symbol-name
  "Return a list of symbols that are the #\Space separated components of STR."
  (when str
    (loop for sub in (split (string str) #\Space)
	  unless (zerop (length sub))
	  collect (intern sub)))) ; ppp

(defun other-type-attr (elem)
  "Find a attribute of ELEM named 'type' in the package whose name is a null string.
 (All this extra work because there is also an xmi:type attribute.)"
   (when-bind (type-attr (find-if #'(lambda (x) 
				      (and (typep x 'xqdm:string-attr-node)
					   (when-bind (name (slot-value x 'xqdm::name))
					     (and (equal (string name) "type")
						  (eql (find-package "") (symbol-package name))))))
				  (xqdm:attributes elem)))
	      (intern (car (xqdm:children type-attr))))) ; ppp

(def-parse-uml (:model)
  ("ownedMember")
  ("packagedElement")) ; pod 2008-08-09 added for MOSScm 

(def-parse-uml (:owned-member "type")
  (:self 
   (when (member type '(|uml:Class| |uml:Asscociation| |uml:Enumeration| 
			|uml:PrimitiveType| |uml:Package| |uml:DataType|))
     (parse-uml type dself)))) ; Specializes on an attribute!

; pod 2008-08-09 added for MOSScm 
(def-parse-uml (:packaged-element "type")
  (:self 
   (when (member type '(|uml:Class| |uml:Asscociation| |uml:Enumeration| 
			|uml:PrimitiveType| |uml:Package| |uml:DataType|))
     (parse-uml type dself)))) ; Specializes on an attribute!

(def-parse-uml ('|uml:Package|)
    ("ownedMember")
    ("packagedElement")) ; pod 2008-08-09 added for MOSScm 

(def-parse-uml ('|uml:Profile|)) ; ... one of the attributes not used.

(defun enclosing-packages (elem)
  "Return a list of strings naming uml:Packages in which ELEM is contained, largest first."
  (loop for p = (xqdm:parent elem) then (xqdm:parent p)
	with packages = nil
	while p 
	when (and (xml-get-attr p "name") ; Then it isn't an href (profile etc).
		  (or (and (xml-typep p "packagedElement")
			   (string= (xml-get-attr p "type" :ns "xmi") "uml:Package"))
		      (xml-typep p "Model")))
	do (push (xml-get-attr p "name") packages)
	finally (return packages)))

(defun name-or-collision (elem name)
  "When NAME already names a named element, warn and
   return a package-qualified name, otherwise, return NAME.
   ELEM is the chunk of XML defining the UML:Element with .name=NAME."
  (if-bind (pack-lists (mapcar #'third (trie-query-all `(enclosing-packages ,name ?packs))))
     (let ((my-list (enclosing-packages elem)))
       (warn "Naming collision ~S ~S with: ~%~{   ~S~^~%~}" name my-list pack-lists)
       (when (member my-list pack-lists :test #'equal)
	 (error "Identical package nesting on ~A ~A" name my-list))
       (loop for pnames on my-list
	     for i from 0 
	     while (and pnames 
			(loop for plis in pack-lists
			      unless (string= (car pnames) (nth i plis)) return nil
			      finally (return t)))
	     finally (return (format nil "~{~A::~}~A" pnames name))))
     name))

(def-parse-uml ('|uml:Class| "name" "isAbstract") 
  (:self
   (setf name (name-or-collision dself name))
   (trie-add `(class ,name)) ; differs from cmof2clos.lisp: "name" not "id" here.
   (trie-add `(enclosing-packages ,name ,(enclosing-packages dself)))
   (when (eql is-abstract '|true|) (trie-add `(class.is-abstract ,name))))
  ("generalization" :class-id name)
  ("ownedAttribute" :class-id name)
  ("ownedOperation" :class-id name)
  ("ownedRule" :class-id name)
  ("ownedComment" :id name))

(def-parse-uml ('|uml:DataType| "name" "isAbstract") 
  (:self
   (setf name (name-or-collision dself name))
   (trie-add `(datatype ,name)) ; differs from cmof2clos.lisp: "name" not "id" here.
   (trie-add `(enclosing-packages ,name ,(enclosing-packages dself)))
   (when (eql is-abstract '|true|) (trie-add `(class.is-abstract ,name)))) ; keep in to reuse class.
  ("generalization" :class-id name)
  ("ownedAttribute" :class-id name)
  ("ownedOperation" :class-id name)
  ("ownedRule" :class-id name)
  ("ownedComment" :id name))

;;; Not in cmof
(def-parse-uml (:generalization "general" &key class-id type) 
    (:self
     (if (null general)
	 (warn "generalization.general not found in class ~A. (Probably a primitive type)."
	       class-id)
	 (case type
	   (:enum      (trie-add `(enumeration.superclass ,class-id ,(id2name general))))
	   (:primitive (trie-add `(primitive.superclass ,class-id ,(id2name general))))
	   (t          (trie-add `(class.superclass ,class-id ,(id2name general)))))))) ; includes datatype

(def-parse-uml ('|uml:Association| "id" "general" "memberEnd")
  (:self
   (trie-add `(association ,id))
   (loop for gen in (separate-attr-args general)
	 do (trie-add `(association.general ,id ,gen)))
   (loop for mem in (separate-attr-args member-end)
	 do (trie-add `(association.member-end ,id ,mem)))))
;  ("ownedEnd" :assoc-id id))
;  ("ownedComment" :id id))

(def-parse-uml ('|uml:Enumeration| "name")
  (:self 
   (setf name (name-or-collision dself name))
   (trie-add `(enumeration ,name)) ; differs from cmof2clos.lisp: "name" not "id" here.
   (trie-add `(enclosing-packages ,name ,(enclosing-packages dself))))
  ("ownedLiteral" :enum-id name)
  ("ownedComment" :id name)
  ("generalization" :class-id name :type :enum))

(def-parse-uml ('|uml:PrimitiveType| "name")
  (:self
   (setf name (name-or-collision dself name))
   (trie-add `(primitive-type ,name))
   (trie-add `(enclosing-packages ,name ,(enclosing-packages dself))))
  ("ownedComment" :id name)
  ("generalization" :class-id name :type :primitive))

(def-parse-uml (:owned-attribute "id" #|"upper" "lower"|# "name" "association"
		"isDerivedUnion" "isReadOnly" "isComposite" "isOrdered" "isDerived"
                "subsettedProperty" "redefinedProperty" "default" &key class-id)
  (:self
   ;pod8mex out again!(let ((id (id2name id))) ; differs from cmof2clos.lisp
     (trie-add `(class.attribute ,class-id ,id))
     (trie-add `(class.attribute.name ,class-id ,id ,name))
     (unless (xml-find-child "upperValue" dself)
	 (trie-add `(class.attribute.lower ,class-id ,id 1)))
     (unless (xml-find-child "upperValue" dself)
	 (trie-add `(class.attribute.upper ,class-id ,id 1)))
     (when association
       (trie-add `(class.attribute.association ,class-id ,id ,association)))
     (when (and is-derived-union (string-equal is-derived-union "true"))
       (trie-add `(class.attribute.is-derived-union ,class-id ,id)))
     (when (and is-read-only (string-equal is-read-only "true"))
       (trie-add `(class.attribute.is-readonly ,class-id ,id)))
     (when (and is-composite (string-equal is-composite "true"))
       (trie-add `(class.attribute.is-composite ,class-id ,id)))
     (when (and is-ordered (string-equal is-ordered "true"))
       (trie-add `(class.attribute.is-ordered ,class-id ,id)))
     (when (and is-derived (string-equal is-derived "true"))
       (trie-add `(class.attribute.is-derived ,class-id ,id)))
     (when subsetted-property 
       (let* ((props (split (string-trim '(#\Space) (string subsetted-property)) #\Space))
	      (class/attrs (mapcar #'(lambda (p) (list (intern (car p)) ; ppp
						       (intern (cadr p)))) ; ppp
				   (mapcar #'(lambda (x) (split x #\-)) props))))
					; trie problem!
					;(trie-add `(class.attribute.subsetted-properties ,class-id ,id ,class/attrs))
	 (loop for c/a in class/attrs do
	       (trie-add `(class.attribute.subsetted-properties ,class-id ,id ,c/a)))))
     (when redefined-property 
       (let ((class/attr (split (string redefined-property) #\-)))
	 (trie-add `(class.attribute.redefined-property ,class-id ,id 
		     ,(list (intern (car class/attr)) ; ppp
			    (intern (second class/attr))))))) ; ppp 
     (when default
       (trie-add `(class.attribute.default ,class-id ,id ,default)))
     (when-bind (type (other-type-attr dself))      ; Either type this way...
       (trie-add `(class.attribute.type ,class-id ,id ,(id2name type)))))
   ;pod8mex("ownedComment" :id (id2name id))
  ("ownedComment" :id id)
  ;pod8mex("type" :class-id class-id :attr-id (id2name id)) ; ...or type type way -- differs from cmof2clos.lisp
  ("type" :class-id class-id :attr-id  id) ; ...or type type way -- differs from cmof2clos.lisp
  ("lowerValue" :class-id class-id :attr-id  id) ;  -- differs from cmof2clos.lisp
  ("upperValue" :class-id class-id :attr-id id) ;  -- differs from cmof2clos.lisp
  ("redefinedProperty" :class-id class-id :attr-id (id2name id)))

;;; DNE in cmof2clos.lisp
(def-parse-uml (:redefined-property "idref" &key class-id attr-id)
    (:self
     (trie-add `(class.attribute.redefined-property ,class-id ,attr-id ,(id2name idref)))))

;;; Not in cmof2clos.lisp
;;; Type of attr may be picked up here (because type XML elem) or above through other-type-attr.
(def-parse-uml (:type "href" &key class-id attr-id)
    (:self
     (trie-add `(class.attribute.type ,class-id ,attr-id ,(intern (second (split (string href) #\#)))))))

;;; Not in cmof2clos.lisp
(def-parse-uml (:lower-value "value" &key class-id attr-id)
    (:self
     (if value
       (trie-add `(class.attribute.lower ,class-id ,attr-id ,(if (minusp value) 0 value)))
       (trie-add `(class.attribute.lower ,class-id ,attr-id 1)))))


;;; Not in cmof2clos.lisp
(def-parse-uml (:upper-value "value" &key class-id attr-id)
    (:self
     (trie-add `(class.attribute.upper ,class-id ,attr-id ,value))))

;;; differs from cmof2lisp ;;; pod this is really wasteful. It is interning these things!
(def-parse-uml (:owned-comment "body" &key id)
    (:self
     (when body
       (trie-add 
       ;pod8mex `(comment ,id ,(substitute #\' #\" (basic-ascii-string (car (xqdm:children dself)) nil))))))
       `(comment ,id ,(substitute #\' #\" (basic-ascii-string (string body) nil))))))
  ("body" :comment-id id))

(def-parse-uml (:body &key comment-id rule-id)
  (:self
   (if comment-id
       (trie-add ; Swap #\' for #\" for easier printing later
	`(comment ,comment-id ,(substitute #\' #\" (basic-ascii-string (car (xqdm:children dself)) nil))))
     (trie-add
      `(rule.body ,rule-id ,(car (xqdm:children dself)))))))

;;; POD Nope Still not using it!
;(def-parse-uml (:owned-end "redefinedProperty" &key assoc-id)
;  (:self 
;   (trie-add `(owned-end ,assoc-id ,id))
;   (when redefined-property
;     (trie-add `(owned-end.redefines ,assoc-id ,id ,redefined-property)))))
;   (when subsetted-property
;     (trie-add `(association.end.subsets ,assoc-id ,id ,subsetted-property)))))

(def-parse-uml (:owned-literal "id" "name" &key enum-id)
  (:self (trie-add `(enumeration.literal ,enum-id ,(id2name id) ,name))) ; need catkey to match comment
  ("ownedComment" :id id))

(def-parse-uml (:owned-operation "id" "name" "isQuery" "redefinedOperation" "bodyCondition" &key class-id)
  (:self 
   (trie-add `(class.operation ,class-id ,(id2name id)))
   (trie-add `(class.operation.name ,class-id ,(id2name id) ,name))
   (when (eql '|true| is-query) (trie-add `(class.operation.is-query ,class-id ,id)))
   (when redefined-operation 
     (trie-add `(class.operation.redefines ,class-id ,id ,redefined-operation)))
   (when body-condition
     (trie-add `(class.operation.body-condition ,class-id ,id ,body-condition)))
   ;; Slight problem, need parameter positions...
   (loop for p in (xml-find-children "ownedParameter" dself) for i from 1 do
	 (trie-add `(operation.parameter.position ,id 
		     ,(intern (xml-get-attr p "id")) ,i)))) ; ppp
  ("ownedRule" :operation-id id)
  ("ownedParameter" :operation-id id)
  ("ownedComment" :id id))

(def-parse-uml (:owned-parameter "id" "direction" &key operation-id)
  (:self 
   (trie-add `(operation.parameter ,operation-id ,id))
   (when direction 
     (trie-add `(operation.parameter.direction ,operation-id ,id ,direction)))
   (when-bind (type (other-type-attr dself))
     (trie-add `(operation.parameter.type ,operation-id ,id ,type)))))

#| Pop Tutorial: What does the next form do?
  A: It defines a method parse-uml that should be called with an XML element 
     named "OwnedRule" (see where it is called above -- the method name 
     is made lispy by c-name2lisp). The method binds name to the "name" attribute,
     xmi:id to the "id" attribute of the element, etc.. The values bound are 
     interned symbols if they were strings not representing numbers, 
     and numbers otherwise. It then executes the body defined in (:self ...) 
     with these bindings, plus the element itself bound to the name "self". 
     After that, it loops through the children of this element and calls the 
     method parse-uml specialized by :specification on subelements named 
     "specification" This method is called with the keywords arguments 
     :rule-id (similar for :owned-comment) |# 
;;; POD differs from cmof2lisp -- not using name
(def-parse-uml (:owned-rule "id" "constrainedElement" &key class-id operation-id)
  (:self 
   ;; POD really ought to use embedded list when id is two elements. Done???
   (trie-add `(rule (,(or class-id operation-id) ,(id2name id))))
   (if class-id
       (trie-add `(class.rule ,class-id ,(id2name id)))
     (trie-add `(operation.rule ,operation-id ,(id2name id))))
   ;; POD is this next one really useful, given that I have class.rule and operation.rule?
   (when constrained-element
     (trie-add `(rule.constrained-element ,(or class-id operation-id) ,(id2name id) 
		 ,constrained-element))))
  ("specification" :rule-id (list (or class-id operation-id) (id2name id)))
  ("ownedComment" :id id))

;;; POD differs from cmof2lisp -- body is an attribute.
(def-parse-uml (:specification "body" &key rule-id)
    (:self 
     (trie-add
      `(rule.body ,rule-id ,(substitute #\' #\" (string-trim '(#\Space) (string body))))))
  ("language" :rule-id rule-id)
  ("body" :rule-id rule-id))

(def-parse-uml (:language &key rule-id)
  (:self
   (unless (equal "OCL" (string-trim '(#\Space) (car (xqdm:children dself))))
     (warn "Language is not OCL: ~A" rule-id))))

;;; END OF PARSE CODE ===============




			    



