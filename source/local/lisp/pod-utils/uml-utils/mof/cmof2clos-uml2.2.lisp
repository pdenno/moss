
;;; PURPOSE: Read a CMOF model (L3 or uml4sysml typically) into tries. 
;;;  (Essentially, read a hierarchical model and generate a relational one.)
;;;  Then use the relational model to pprint a CLOS-based model specialized by 
;;;  MOP to have UML characteristics. Translate OCL operations and constraints into lisp.
;;;  The file created is output-uml-new.lisp. Compare it to output-uml.lisp (merging, probably).
;;;
(in-package :mofi)

(defgeneric parse-cmof (elem-type dself &key model &allow-other-keys))
(defgeneric parse-cmof-package-scan (elem-type dself &key model &allow-other-keys))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-parse-cmof (&rest args)
    `(pod::def-parse parse-cmof package ,@args))
  (defmacro def-parse-cmof-package-scan (&rest args)
    `(pod::def-parse parse-cmof-package-scan package ,@args)))

(defvar *mmm* nil "diagnostic")

;;; POD C2008 -- I probably ought to run through the model twice: 
;;;   The first time, just collect package import and merge information. 


;;; More for diagnostics...
(setf tr::*trie-db* (find :cmof2clos tr::*the-databases* :key #'tr::name))

;;; (xmlp:document-parser #P"expo:data;sysml;uml4sysml-merged.cmof")
;;; (xmlp:document-parser #P"expo:data;uml;l3-merged.cmof")
;;; (xmlp:document-parser #P"expo:data;uml;l3-merged-orig.cmof") <=== before switch to 2.1.1
(defun process-cmof (&key model uml-xqdm generate-clos)
  "Toplevel function to produce the M2 meta-model file (e.g. models/uml.lisp).
     MODEL - typically :uml
     UML-XQDM - typically (on second usage) *mmm*...saves time parsing xml again
     GENERATE-CLOS - If T then write the file" 
  (let* ((input-file #P"lisplib:pod-utils;uml-utils;data;2-2;l3-merged.xmi")
	 (doc (or uml-xqdm (xmlp:document-parser input-file)))
	 (package (xml-find-child "Package" (xqdm:children (car (xqdm:children doc)))))
	 (*model* (find-model :name model))
	 (*package* (find-package :mofi)))
    (format t "~% Processing file ~A" (truename input-file))
    (setf *mmm* doc) ; for future execution, while debugging.
    (clrhash *unique-names*)
    (ensure-trie-db :cmof2clos) ; this does clear-tries too. 
    (with-trie-db (:cmof2clos)
      (parse-cmof-package-scan :package package)
      (parse-cmof :package package)
      (when generate-clos (pprint-mm :model :model-name :uml :trie-db :cmof2clos  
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
	      (intern (just-class (car (xqdm:children type-attr)))))) ; ppp

(def-parse-cmof (:package)
  ("ownedMember")) ;c2008 lowercase

;;;=========================================================================
;;; This is the first implementation to use the PackageImport and PackageMerge 
;;; objects to find unique names.
;;;=========================================================================
;;; Package-scan 
(def-parse-cmof-package-scan (:package)
  ("ownedMember")) 

(def-parse-cmof (:owned-member "type")
  (:self (parse-cmof type dself))) ; Specializes on an attribute!

(def-parse-cmof-package-scan (:owned-member)
  ("packageImport")
  ("packageMerge")
  ("ownedMember"))

(def-parse-cmof-package-scan (:package-import  "importedPackage" "importingNamespace")
    (:self
     (let ((importing (split (string importing-namespace) #\-))
	   (imported (split (string imported-package) #\-)))
       (trie-add `(package-imports-package ,importing ,imported)))))

;;; Note that that uml-2-dot-2-08-05-12.xmi repeats one of these needlessly.
(def-parse-cmof-package-scan (:package-merge  "mergedPackage" "receivingPackage")
    (:self
     (trie-add `(package-merges-package ,merged-package ,receiving-package))))
;;;====================================================================

(declaim (inline cmof-package-name))
(defun cmof-package-name (elem)
  "Return the package names (list of strings) of an ELEM that has both 'name' and 'id' attributes."
    (let ((qualified-name (xml-get-attr elem "id")))
      (split 
       (subseq 
	qualified-name 
	0 
	(1- (- (length qualified-name) (length (xml-get-attr elem "name")))))
       #\-)))

;;; a-b-c-d, w-x-y-z:
;;; a includes w, a includes w-x, a includes w-x-y, a includes w-x-y-z
;;; a-b includes w, a-b include w-x, a-b includes w-x-y....
;;; ...
(defun package-includes-package-p (pack pack-used)
   "Return T if PACK includes USED-PACK (both are lists of strings). 
    PACK includes USED-PACK if PACK or any of its superpackages imports or merges USED-PACK
    or any of its superpackages. By 'superpackages of w::x::y::z'  I mean w::x::y, w::x, and w"
   (loop for add in pack
	 for p = (list add) then (append p (list add)) do
	 (loop for uadd in pack-used
	       for pu = (list uadd) then (append pu (list uadd))
	       when (or (trie-query `(package-imports-package ,p ,pu))
			(trie-query `(package-merges-package ,p ,pu)))
	       do (return-from package-includes-package-p t))))

(defparameter *unique-names* (make-hash-table :test #'equal))

;;; This implementation might be OK. The problem is the metamodel!
;;; It creates (among many examples) IntermediateActions::LinkEndData because there is a "LinkEndData"
;;; in ("Actions" "IntermediateActions") and in ("Actions" "CompleteActions")
;;; There are know merges or imports that would resolve this. 
#+nil
(defun cmof-unique-name (elem)
    "Considering PackageImports and PackageMerges, return the name attribute of ELEM
     if it is 'thus far' unique, otherwise a unique name (interned symbol) generated 
     by adding package prefixes."
    (let* ((simple-name (xml-get-attr elem "name"))
	   (pack (cmof-package-name elem))
	   (rpack (reverse pack)))
      (loop for name = simple-name then (progn 
					  (warn "long name= ~A pack = ~S used-pack = ~S" 
						(format nil "~A::~A" (car rpack) name)
						pack
						(gethash name *unique-names*))
					  ;(break "here")
					  (format nil "~A::~A" (pop rpack) name))
	    for used-pack = (gethash name *unique-names*)
	    when (equal pack used-pack) return name
	    when (not used-pack) do (setf (gethash name *unique-names*) pack) (return name)
	    when (or (package-includes-package-p pack used-pack)
		     (package-includes-package-p used-pack pack))
	    return name
	    when (null pack) do (error "Is this name unique: ~A ?" (xml-get-attr elem "id")))))

#+nil
(defun cmof-unique-name (elem)
  "This is a work-around since packaging isn't correct in the XMI!
   It returns a 'simple' name and caches the packages associated. Which may be overwritten!"
    (let ((simple-name (xml-get-attr elem "name"))
	  (pack (mapcar #'intern (cmof-package-name elem))))    ; I don't intern in the above (useful to ppclos)
      (setf (gethash (intern simple-name) *unique-names*) pack) ; I don't intern in the above (useful to ppclos)
      simple-name))

(defun cmof-unique-name (elem)
  (declare (ignore elem))
  (error "comf-unique-name is not used anymore."))

(def-parse-cmof ('|cmof:Package|)
  ("ownedMember")) ;c2008 lowercase

(defun just-class (package-qualified)
  "Return values class-name, package names given a package-qualified name."
  (let ((result (split package-qualified #\-)))
    (values (last1 result)
	    (butlast result))))

(defun cmof-separate-attr-args (str) ; actually a symbol, but want its symbol-name
  "Return a list of symbols that are the #\Space separated components of STR."
  (when str
    (loop for sub in (split (string str) #\Space)
	  unless (zerop (length sub))
	  collect (intern (just-class sub))))) ; ppp

(def-parse-cmof ('|cmof:Class| "id" "superClass" "isAbstract")
  (:self
   ;(setf id (intern (cmof-unique-name dself)))
   (trie-add `(class ,id))
   (when (eql is-abstract '|true|) (trie-add `(class.is-abstract ,id)))
   (loop for super in (cmof-separate-attr-args super-class)
	 do (trie-add `(class.superclass ,id ,super))))
  ("ownedAttribute" :class-id id)
  ("ownedOperation" :class-id id)
  ("ownedRule" :class-id id)
  ("ownedComment" :id id))

(def-parse-cmof ('|cmof:Association| "id" "general" "memberEnd")
  (:self
   (trie-add `(association ,id))
   (loop for gen in (cmof-separate-attr-args general)
	 do (trie-add `(association.general ,id ,gen)))
   (loop for mem in (cmof-separate-attr-args member-end)
	 do (trie-add `(association.member-end ,id ,mem)))))
;  ("ownedEnd" :assoc-id id))
;  ("ownedComment" :id id))

(def-parse-cmof ('|cmof:Enumeration| "id")
  (:self 
   ;(setf id (intern (cmof-unique-name dself)))
   (trie-add `(enumeration ,id)))
  ("ownedLiteral" :enum-id id)
  ("ownedComment" :id id))

;;; POD888 = (2008-08-10) This one probably needs work
(def-parse-cmof ('|cmof:PrimitiveType| "id")
  (:self
   ;(setf id (intern (cmof-unique-name dself)))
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

(def-parse-cmof (:owned-operation "id" "name" "isQuery" "redefinedOperation" "bodyCondition" &key class-id)
  (:self 
   ;(setf name (cmof-unique-name dself))
   (trie-add `(class.operation ,class-id ,id))
   (trie-add `(class.operation.name ,class-id ,id ,name))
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
   ;(setf name (cmof-unique-name dself))
   (trie-add `(rule ,(or class-id operation-id) ,id))
   (when name (trie-add `(rule.name ,(or class-id operation-id) ,id ,name)))
   (if class-id
       (trie-add `(class.rule ,class-id ,name))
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

