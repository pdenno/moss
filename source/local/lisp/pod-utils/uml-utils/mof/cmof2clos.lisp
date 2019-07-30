
;;; PURPOSE: Read a CMOF model (L3 or uml4sysml typically) into tries. 
;;;  (Essentially, read a hierarchical model and generate a relational one.)
;;;  Then use the relational model to pprint a CLOS-based model specialized by 
;;;  MOP to have UML characteristics. Translate OCL operations and constraints into lisp.
;;;  The file created is output-uml-new.lisp. Compare it to output-uml.lisp (merging, probably).
;;;
(in-package :mofi)

(defun cmof-short-name (long-name)
  "Split the name (suffix) off the qualified LONG-NAME."
  (last1 (split (string long-name) #\-)))

(defun cmof-packages (long-name)
  "Split the packages (#\- delimited prefix from the qualified LONG-NAME."
  (butlast (split (string long-name) #\-)))

(defgeneric parse-u4s (elem-type dself &key model &allow-other-keys))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-parse-cmof (&rest args)
    `(pod::def-parse parse-cmof package ,@args)))

;;; More for diagnostics...
(defvar *mmm* nil "diagnostic")
(setf tr::*trie-db* (find :cmof2clos tr::*the-databases* :key #'tr::name))


;;; (xmlp:document-parser #P"expo:data;sysml;uml4sysml-merged.cmof")
;;; (xmlp:document-parser #P"expo:data;uml;l3-merged.cmof")
;;; (xmlp:document-parser #P"expo:data;uml;l3-merged-orig.cmof") <=== before switch to 2.1.1
;;; (process-cmof :model :uml)
(defun process-cmof (&key model uml-xqdm generate-clos)
  "Toplevel function to produce the M2 meta-model file (e.g. models/uml.lisp)."
  (let* ((input-file #P"lisplib:pod-utils;uml-utils;data;2-2;l3-merged.xmi")
	 (doc (or uml-xqdm (xmlp:document-parser input-file)))
	 (package (xml-find-child "Package" (xqdm:children (car (xqdm:children doc)))))
	 (*model* (find-model :name model))
	 (*package* (find-package :mofi)))
    (pushnew :cmof *features*)
    (warn "Pushing CMOF onto features.")
    (setf *mmm* doc) ; for future execution, while debugging.
    (ensure-trie-db :cmof2clos) ; this does clear-tries too. 
    (with-trie-db (:cmof2clos)
      (parse-cmof :package package)
      (when generate-clos 
	(pprint-mm :model :model-name :uml :trie-db :cmof2clos  
		   :input-file input-file
		   :output-file #P"lisplib:pod-utils;uml-utils;models;uml22-new.lisp"))
      ;(show-db)
      ;(clear-tries)
      )))

(defun cmof-other-type-attr (elem)
  "Find a attribute of ELEM named 'type' in the package whose name is a null string.
 (All this extra work because there is also an xmi:type attribute.)"
   (when-bind (type-attr (find-if #'(lambda (x) 
				      (and (typep x 'xqdm:string-attr-node)
					   (when-bind (name (slot-value x 'xqdm::name))
					     (and (equal (string name) "type")
						  (eql (find-package "") (symbol-package name))))))
				  (xqdm:attributes elem)))
	      (intern (car (xqdm:children type-attr))))) ; ppp

(def-parse-cmof (:package)
  ("OwnedMember"))

(def-parse-cmof (:owned-member "type")
  (:self (parse-cmof type dself))) ; Specializes on an attribute!

(def-parse-cmof ('|cmof:Class| "id" "superClass" "isAbstract")
  (:self
   (trie-add `(class ,id))
   (when (eql is-abstract '|true|) (trie-add `(class.is-abstract ,id)))
   (loop for super in (separate-attr-args super-class)
	 do (trie-add `(class.superclass ,id ,super))))
  ("ownedAttribute" :class-id id)
  ("ownedOperation" :class-id id)
  ("ownedRule" :class-id id)
  ("ownedComment" :id id))

(def-parse-cmof ('|cmof:Association| "id" "general" "memberEnd")
  (:self
   (trie-add `(association ,id))
   (loop for gen in (separate-attr-args general)
	 do (trie-add `(association.general ,id ,gen)))
   (loop for mem in (separate-attr-args member-end)
	 do (trie-add `(association.member-end ,id ,mem)))))
;  ("ownedEnd" :assoc-id id))
;  ("ownedComment" :id id))

(def-parse-cmof ('|cmof:Enumeration| "id")
  (:self 
   (trie-add `(enumeration ,id)))
  ("ownedLiteral" :enum-id id)
  ("ownedComment" :id id))

(def-parse-cmof ('|cmof:PrimitiveType| "id")
  (:self
   (trie-add `(primitive-type ,id)))
  ("ownedComment" :id id))

(def-parse-cmof (:owned-attribute "id" "upper" "lower" "name" "association"
		"isDerivedUnion" "isReadOnly" "isComposite" "isOrdered" "isDerived"
                "subsettedProperty" "redefinedProperty" "default" &key class-id)
  (:self
   (trie-add `(class.attribute ,class-id ,id))
   (trie-add `(class.attribute.name ,class-id ,id ,name))
   (if lower 
       (trie-add `(class.attribute.lower ,class-id ,id ,lower))
     (trie-add `(class.attribute.lower ,class-id ,id 1)))
   (if upper 
       (trie-add `(class.attribute.upper ,class-id ,id ,(if (eql upper '*) -1 upper)))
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
   (when-bind (type (cmof-other-type-attr dself))                                     
      (trie-add `(class.attribute.type ,class-id ,id ,type))))
  ("ownedComment" :id id))

(def-parse-cmof (:owned-comment &key id)
  ("body" :comment-id id))

(def-parse-cmof (:body &key comment-id rule-id)
  (:self
   (if comment-id
       (trie-add ; Swap #\' for #\" for easier printing later
	`(comment ,comment-id ,(substitute #\' #\" (car (xqdm:children dself)))))
     (trie-add
      `(rule.body ,rule-id ,(car (xqdm:children dself)))))))

;;; POD Nope Still not using it!
;(def-parse-cmof (:owned-end "redefinedProperty" &key assoc-id)
;  (:self 
;   (trie-add `(owned-end ,assoc-id ,id))
;   (when redefined-property
;     (trie-add `(owned-end.redefines ,assoc-id ,id ,redefined-property)))))
;   (when subsetted-property
;     (trie-add `(association.end.subsets ,assoc-id ,id ,subsetted-property)))))

(def-parse-cmof (:owned-literal "id" "name" &key enum-id)
  (:self (trie-add `(enumeration.literal ,enum-id ,id ,name))) ; need catkey to match comment
  ("ownedComment" :id id))

;;; 2008-08-18 Whether it is a constraint or a operation depends on 
;;; class.rule versus operation.rule, according to ppclos. At owned-rule either passing
;;; a :operation-id (as below) or a :class-id to produce class.rule versus operation.rule.
;;; OwnedRule is what contains the body, regardless of whether it is the body of a constraint
;;; or an operation. Either the Class owns the rule (constraint) or an Operation owned by 
;;; the class owns it (operation). OwnedRule xmi:type=cmof:Constraint, regardless of 
;;; whether it is a constraint or an operation. 
(def-parse-cmof (:owned-operation "id" "name" "isQuery" "redefinedOperation" "bodyCondition" "preCondition" &key class-id)
  (:self 
   (let ((owned-rules (remove-if (complement #'(lambda (x) (xml-typep x "ownedRule"))) (xqdm:children dself))))
     (when (cdr owned-rules)
       (warn "~A.~A has ~A owned rules." class-id name (length owned-rules))))
   (trie-add `(class.operation ,class-id ,id))
   (trie-add `(class.operation.name ,class-id ,id ,name))
   (when (eql '|true| is-query) (trie-add `(class.operation.is-query ,class-id ,id)))
   (when redefined-operation 
     (trie-add `(class.operation.redefines ,class-id ,id ,redefined-operation)))
     ;; Only the body-condition is the rule! (See warn above). 
   (when pre-condition (trie-add `(operation-is-precondition ,pre-condition)))
   (when body-condition
     (trie-add `(class.operation.body-condition ,class-id ,id ,body-condition)))
   ;; Slight problem, need parameter positions...
   (loop for p in (xml-find-children "ownedParameter" dself) for i from 1 do
	 (trie-add `(operation.parameter.position ,id 
		     ,(intern (xml-get-attr p "id")) ,i)))) ; ppp
  ("ownedRule" :operation-id id)
  ("ownedParameter" :operation-id id)
  ("ownedComment" :id id))

(def-parse-cmof (:owned-parameter "id" "direction" &key operation-id)
  (:self 
   (trie-add `(operation.parameter ,operation-id ,id))
   (when direction 
     (trie-add `(operation.parameter.direction ,operation-id ,id ,direction)))
   (when-bind (type (cmof-other-type-attr dself))
     (trie-add `(operation.parameter.type ,operation-id ,id ,type)))))

#| Pop Tutorial: What does the next form do?
  A: It defines a method parse-cmof that should be called with an XML element 
     named "OwnedRule" (see where it is called above -- the method name 
     is made lispy by c-name2lisp). The method binds name to the "name" attribute,
     xmi:id to the "id" attribute of the element, etc.. The values bound are 
     interned symbols if they were strings not representing numbers, 
     and numbers otherwise. It then executes the body defined in (:self ...) 
     with these bindings, plus the element itself bound to the name "self". 
     After that, it loops through the children of this element and calls the 
     method parse-cmof specialized by :specification on subelements named 
     "specification" This method is called with the keywords arguments 
     :rule-id (similar for :owned-comment) |#
(def-parse-cmof (:owned-rule "id"  "name" "constrainedElement" &key class-id operation-id)
  (:self 
   (trie-add `(rule ,(or class-id operation-id) ,id))
   (when name (trie-add `(rule.name ,(or class-id operation-id) ,id ,name)))
   ;; 2008-08-18 this determines whether it is a constraint or an operation. 
   (if class-id
       (trie-add `(class.rule ,class-id ,id))
     (trie-add `(operation.rule ,operation-id ,id)))
   ;; POD is this next one really useful, given that I have class.rule and operation.rule?
   (trie-add `(rule.constrained-element ,(or class-id operation-id) ,id ,constrained-element)))
  ("specification" :rule-id id) ;(or class-id operation-id)
  ("ownedComment" :id id))

(def-parse-cmof (:specification &key rule-id)
  ("language" :rule-id rule-id)
  ("body" :rule-id rule-id))

(def-parse-cmof (:language &key rule-id)
  (:self
   (unless (equal "OCL" (string-trim '(#\Space) (car (xqdm:children dself))))
     (warn "Language is not OCL: ~A" rule-id))))

;;; END OF PARSE CODE ===============

;;; This is done after the model has been navigated by parse-cmof.
#|
(defun assert-assoc-end-domain () ; POD hope they are binary!
  "For each association-end, assert a trie defining it domain, and the other end."
  (loop for end in (mapcar #'second (trie-query-all '(association-end ?end)))
	for domain = (third (trie-query `(association-end.participant ,end ?x))) do
	(trie-add `(association-end.domain ,(assoc-other-end end) ,domain))
	(trie-add `(association-end.other-end ,end ,(assoc-other-end end)))))
|#

