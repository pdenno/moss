

(defun process-package-membership (model-elem)
  "This is a 'first pass' though the Model xmi element.
   It collects information on package membership."
  (with-trie-db (:uml2clos)
    (let ((package-elems (make-hash-table :test #'equal)))
      (setf (gethash (xml-get-attr model-elem "name") package-elems) model-elem)
      (depth-first-search 
       model-elem
       #'fail
       #'xqdm:children 
       :do #'(lambda (n)
	       (when (and (xml-typep n "packagedElement") ; POD :ns not needed (yet). 
			  (string= (xml-get-attr n "type" :ns "xmi") "uml:Package"))
		 (when (xml-get-attr n "name") ; Then it isn't an href (profile etc).
		   (setf (gethash (xml-get-attr n "id" :ns "xmi") package-elems) n)))))
      ;; Add facts on one-step enclosed packages.
      (loop for p being the hash-value of package-elems 
	    with p.id = (xml-get-attr p "id" :ns "xmi") do
	    (loop for c in (xqdm:children p)
		  when (and (xml-typep c "packagedElement")
			    (string= (xml-get-attr c "type" :ns "xmi") "uml:Package"))
		  do (trie-add `(uml-package-encloses-package ,p.id ,(xml-get-attr c "id" :ns "xmi")))))
      ;; Add members to the package. 
      (maphash #'(lambda (key node) 
		   (trie-add `(uml-package ,key))
		   (depth-first-search
		    node
		    #'fail
		    #'xqdm:children
		    :do #'(lambda (n) 
			    (unless (eql n node) ; it's the package
			      (when (xml-typep n "packagedElement")
				(when-bind (name (xml-get-attr n "name")) ; not an href
				  (trie-add `(uml-package-member ,key ,(xml-get-attr n "type" :ns "xmi") ,name))))))))
	       package-elems))))



(defmethod load-model :after ((m profile))
  "Iterate through extended-metaclasses slot, which currently contains symbols and either:
     (1) Replace the symbol values in extended-metaclasses with classes programmatically made.
         (if the stereotype-p values are regular classes); or, 
     (2) Redefine the stereotype as inheriting from another stereotype
         (if the stereotype-p values are stereotypes)."
  (with-slots (types) m
    (loop for type being the hash-value of types
	  for stereotypes = (stereotype-p type) 
	  when (symbolp (car stereotypes)) 
	  if (some #'(lambda (s) (stereotype-p (find-class s))) stereotypes)
   	     do (unless (every #'(lambda (s) (stereotype-p (find-class s))) stereotypes)
  	          (warn "Not all of ~A's ancestors are stereotypes!" type))
	     (warn "Updating inheritance of ~A" type)
	     (setf (closer-mop:class-direct-superclasses type)
		   (mapcar #'find-class stereotypes))
	     (mapcar #'(lambda (sup) 
			 (setf (closer-mop:class-direct-subclasses sup)
			       (cons type (closer-mop:class-direct-subclasses sup))))
		     (mapcar #'find-class stereotypes))
	     (class-finalize-slots type)
	     (setf (slot-value type 'stereotype-p) (mapcar #'find-class (stereotype-p type)))
	     else do 
	     (setf (slot-value type 'stereotype-p)
		   (mapcar #'find-programmatic-class
			   (mapcar #'(lambda (c) (cons c (class-name type)))
				   (stereotype-p type)))))))





;;; In this one, the things in the superclass slot are each supertypes individually
;;; It appears that there is no way to make a stereotype multiply-inherit ???
(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-mm-stereotype (name lisp-package extends-metaclasses doc-string slots)
    `(progn 
      ,@(loop for super in extends-metaclasses ; actually these could be stereotypes themselves!
	      collect `(def-mm-etc :class ,name ,lisp-package (,super) ,doc-string ,slots nil)))))




#|  <packagedElement xmi:type="uml:Stereotype" xmi:id="Rate" name="Rate">
    <ownedAttribute xmi:type="uml:Property" xmi:id="Rate-base_Parameter" 
                    name="base_Parameter" association="Parameter_Rate">
      <type href="http://schema.omg.org/spec/SysML/1.0/UML4SysML.xml#Parameter"/>|#
;;; pod7 consider whether you really want to stick with this design, since these things
;;; can be manufactured at [profile].lisp-generation time, if necessary.
;;; pod8 When this is run, the slot stereotype-p aready contains objects, not base class names,
;;;      thus the (third (cpl stuff.
(defmethod init-base_-names ((m abstract-model))
  "Collect associations of profile class names to ownedAttributes that are the supertypes of a class
   (We iterate through all classes of the model.) Other ownedAttributes, not named 'base_<some UML base type>',
   are actual properties added to the instance of extended class). The associations collected here are lists 
   of the form (<class-name> . <xml-attr-name>) where the xml-attr-name is t xmi:id of the ownedAttribute"
  (when-bind (uml (find-model :name :uml :error-p nil))
    (with-slots (profile-base-names types) m
      (setf profile-base-names
	    (loop for c being the hash-value of types 
		  append (loop for base in (stereotype-p c)
			       do 
			       (VARS base)
			       (when (eql  base (find-class '|SysML|:|Discrete|))
				    (format t "~% cpl = ~A" (closer-mop:class-precedence-list base)))
			       collect (cons (string (class-name c)) ; pod8 -- stop using strings!!! (both places)  
					     (format nil "base_~A" 
						     (loop for b in (closer-mop:class-precedence-list base)
							   unless (stereotype-p b) return (class-name b)))))))
;						     (class-name
;						      (third (closer-mop:class-precedence-list base))))))))
      profile-base-names))) ; return for debugging


#| Screw profile-base-names
(defun pp-resolve-profile-objs ()
  "Search through DOC, the xml document, for objects stereotyped by the SysML profile 
   (they are outside the uml:Model) and specialize (by change-class, etc.) 
   the corresponding proxy object in uml:Model with the information from the 
   profile stereotyped object."
  (format t "~% starting on profile objs")
  (with-slots (xmiid2obj-ht profile-elems) *results*
    (with-slots (profile-base-names) *model*
      (loop for elem across profile-elems
	    for stereo-obj = (parse-elem elem nil :store-p nil :warn-p nil) ; pod8 :store-p, warn-p new for mickael.xmi
	    for base-obj-id = (when-bind (attr-name (cdr (find (string (class-name (class-of stereo-obj)))
							       profile-base-names :key #'car :test #'string=)))
				(xml-get-attr elem attr-name)) do
  	      (if-bind (base-obj (gethash base-obj-id xmiid2obj-ht))
		   (update-object-for-stereotype base-obj stereo-obj base-obj-id)
		   (progn
		     (VARS stereo-obj base-obj-id)
		     (setf *zippy* stereo-obj)
		     ;(setf *zippy* (string (class-name (class-of stereo-obj))))
		     ;(break "here")
		     (warn 'mof-no-metaclass-for-stereotyping :elem elem :object stereo-obj)))))))
|#





#|
;;; Return the sterotype mixin for the list (class-name . stereotype-name)
(defmemo-equal stereo-mixin (class/stereo)
  (dbind (base-name . stereo-name) class/stereo
      (make-instance 'mm-stereotyped-class-mixin
		     :stereo-base base-name
		     :stereo-stereo stereo-name)))
|#
 



	    ;(mixin (stereo-mixin class/stereo))




       ;; pod7 As above, I don't know, so I being cautious.
       ;;(unless (or (member mixin (safe-class-precedence-list stereo-class))
       ;;(member mixin (safe-class-precedence-list base-class)))
       ;; (setf directs (cons mixin directs)))

#| Brain-dead idea ... I'd need *classes* not these, and that's not easy.
(def-mm-class mm-stereotyped-class-mixin :mof (:none)
  "This is mixed in to programmatically created sterotype classes."
  ((|stereo-base|   :range T :multiplicity (1 1) :xmi-hidden T :initarg :stereo-base)
   (|stereo-stereo| :range T :multiplicity (1 1) :xmi-hidden T :initarg :stereo-stereo)))

(class-make-accessors (find-class 'mm-stereotyped-class-mixin))
|#

#|
(defmethod %of-model ((obj mm-root-supertype))
  (slot-value obj '|of-model|))

(defmethod %defined-at ((obj mm-root-supertype))
  (slot-value obj '|defined-at|))

(defmethod %token-position ((obj mm-root-supertype))
  (slot-value obj '|token-position|))

(defmethod %token-position ((obj mm-root-supertype))
  (slot-value obj '|source-elem|))

(defmethod %debug-id ((obj mm-root-supertype))
  (slot-value obj '|source-elem|))
|#




#|
(break "before Element")


(defun tryme ()
  (FORMAT T "~%Doing Element mof::|Element| = ~A" (FIND-CLASS 'MOF::|Element| NIL))
  (LET* ((*MODEL* (FIND-MODEL :NAME :UML))
         (*PACKAGE* (FIND-PACKAGE :UML))
         (G22006 (INTERN (STRING '|Element|) *PACKAGE*))
         (G22005 (IF (EQL *PACKAGE* (SYMBOL-PACKAGE G22006))
		       G22006
		       (PROGN
			 (unintern g22006 *package*)
			 (break "doing the unintern")
			 (WARN "Shadowing package ~A's symbol ~S in model ~A."
			       (PACKAGE-NAME (SYMBOL-PACKAGE G22006))
			       '|Element|
			       (NAME *MODEL*))
			 ;(SHADOW (LIST (STRING '|Element|)) *PACKAGE*)
			 (INTERN (STRING '|Element|) *PACKAGE*))))
	 (G22007 NIL))
    (VARS g22005)
    (break "diag 1")
    (SETF MOFi::*MM-CURRENT-CLASS-NAME* G22005)
    (SETF G22007
          (CLOS:ENSURE-CLASS-USING-CLASS
	   nil
	   G22005
	   :METACLASS
	   (FIND-CLASS 'MM-TYPE-MO)
	   :DIRECT-SUPERCLASSES
	   '(MM-ROOT-SUPERTYPE)
	   :DIRECT-SLOTS
	   (LIST (LIST :NAME '|ownedComment| :SOURCE G22005
		       :INITFORM NIL :INITFUNCTION #'(LAMBDA () NIL)
		       :RANGE '|Comment|
		       :MULTIPLICITY '(0 -1)
		       :IS-COMPOSITE-P 'T
		       :SUBSETTED-PROPERTIES '((|Element| |ownedElement|))
		       :DOCUMENTATION '"  The Comments owned by this element.")
		 (LIST :NAME '|ownedElement| :SOURCE G22005
		       :INITFORM NIL :INITFUNCTION #'(LAMBDA () NIL)
		       :RANGE '|Element| :MULTIPLICITY '(0 -1)
		       :IS-DERIVED-UNION-P 'T :IS-READONLY-P 'T
		       :IS-COMPOSITE-P 'T :IS-DERIVED-P 'T
		       :OPPOSITE '(|Element| |owner|)
		       :DOCUMENTATION  '"  The Elements owned by this element.")
		 (LIST :NAME '|owner| :SOURCE G22005
		       :INITFORM NIL :INITFUNCTION #'(LAMBDA () NIL)
		       :RANGE '|Element|  :MULTIPLICITY '(0 1)
		       :IS-DERIVED-UNION-P 'T :IS-READONLY-P 'T
		       :IS-DERIVED-P 'T :OPPOSITE '(|Element| |ownedElement|)
		       :DOCUMENTATION '"  The Element that owns this element."))
	   :DOCUMENTATION
	   "  An element is a constituent of a model. As such, it has the capability"))
    (break "diag 2")
    (SETF (SLOT-VALUE G22007 'CLASS-P) T)
    (SETF (OF-MODEL G22007) *MODEL*)
    (WITH-SLOTS (TYPES TYPE-STRINGS) *MODEL*
      (PUSHNEW (STRING G22005) TYPE-STRINGS :TEST #'STRING=)
      (SETF (GETHASH G22005 TYPES) G22007)
      (SETF (MODEL-PACKAGE G22007) 'NIL)
      G22007)))
|#



(defmacro defmodel (model-name &body args)
  "Do make-instance 'model and add to session-vo models. This is just for 'my' models,
   thing read in from XMI need special attention to model name (lisp-package, particularly)."
 `(progn
   (with-vo (models)
     (setf models (remove ,model-name models :key #'name :test #'equal))
     ,(unless (member (string model-name) '(:ocl :mexico) :test #'string= :key #'string)
	      `(delete-package ,model-name))
     (let ((package (or (find-package ,model-name)
			(make-package ,model-name 
				      :use (mapcar #'find-package '(:cl :pod :ocl :mof))))))
       (shadowing-import '(mofi:of-model mofi:defined-at mofi:token-position 
			   mofi:source-elem mofi:debug-id)
			 package)
     (push
	(make-instance 'model :name ,model-name :lisp-package package ,@args)
	models)))))



(def-mm-class mm-root-supertype :mof ()
  "Every MOF-based object (class, primitive, datatype, enumeration) has this a superclass."  
  ;; The Model object ot which this class belongs."
  ((|of-model| :reader %of-model :initform nil
   :range T :multiplicity (1 1) :source mm-root-supertype :xmi-hidden T
   :initarg :of-model)
   ;; line number tracking, from parsing
   (|defined-at| :accessor %defined-at :initform nil 
     :range T :multiplicity (1 1) :source mm-root-supertype :xmi-hidden T
     :initarg :defined-at)
   ;; file-position tracking, from parsing
   (|token-position| :accessor %token-position :initform nil ; file-position tracking
	      :range T :multiplicity (1 1) :source mm-root-supertype :xmi-hidden T
	      :initarg :token-position)
   ;; xmi XML element, from XML parsing
   (|source-elem| :reader %source-elem :initform nil
    :range T :multiplicity (1 1) :source mm-root-supertype :xmi-hidden T
    :initarg :source-elem)
   ;; integer incremented with each object initialized.
   (|debug-id| :reader %debug-id :initform nil
    :range T :multiplicity (1 1) :source mm-root-supertype :xmi-hidden T
    :initarg :source-elem)))


;;; POD If I replaced the defclass mm-root-supertype with def-mm-class, 
;;; couldn't I get rid of this terrible thing? ... I should never be calling it.
#+LispWorks
(defmethod clos::canonicalize-defclass-slot ((class mm-type-mo) slot)
  "This is called with the defclass SLOT e.g. (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   Just to clean it up so it can be evaled. Returned looks like:
   (LIST :NAME '|position| :RANGE '|Integer| :MULTIPLICITY '(1 1))"
  (let ((slot-name (first slot)))
    (mvb (std-slot mm-slot)
	 (do ((item (pop slot) (pop slot))
	      (std-slot nil)
	      (mm-slot nil))
	     ((null item) (values (nreverse std-slot) (nreverse mm-slot)))
	   (when (find item '(:initarg :reader :writer :accessor :documentation :initform))
	     (push item std-slot)
	     (push (pop slot) std-slot))
	   (when (find item '(:range :multiplicity :source :is-derived-union-p :is-readonly-p 
			      :is-composite-p :is-ordered-p :is-derived-p :subsetted-properties
			      :redefined-property :specializes :opposite :default :xmi-hidden))
	     (push item mm-slot)                   ;; stylistic choice:
	     (push `(quote ,(pop slot)) mm-slot))) ;; don't want these evaluated.
      (push slot-name std-slot)
      (append
       (clos::canonicalize-defclass-slot
	(find-class 'standard-class)
	std-slot) ;; ...essentially call-next-method
       mm-slot))))





(defmacro def-mm-etc (type name lisp-package superclasses doc-string slots model-package)
  (with-gensyms (temp-name temp-class)
   `(progn
     (format t ,(format nil "~~%Doing ~A mof::|Element| = ~~A" name) (find-class 'mof::|Element| nil))
     (intern ,(symbol-name name) (find-package ,lisp-package))
     (let* ((*model* (find-model :name ,lisp-package))
	    (*package* (find-package ,lisp-package))
	    ;; POD 2007-12-08 probably can get rid of shadow above and replace next with
	    ;; (,temp-name (progn (shadow ',name (find-package ,lisp-package))
	    ;;                    (find-symbol (string ,name) ,lisp-package)))
	    (,temp-name (intern ,(symbol-name name) (find-package ,lisp-package)))
	    ,temp-class)
       (setf *mm-current-class-name* ',name) 
       (setf ,temp-class
	     (defclass ,(gensym)
		 ,(or superclasses (list 'mm-root-supertype))
	       ,(mapcar #'(lambda (s)
			    (let ((lisp-name (c-name2lisp (symbol-name (car s)))))
			      (append s `(:initarg ,(kintern lisp-name)
					  :initform ,(when (eql '|Boolean| (second (member :range s))) :false)
					  :source ,(find-symbol name (find-package lisp-package))))))
			slots)
	       (:metaclass mm-type-mo)
	       (:documentation ,doc-string)))
       (setf (clos:class-name ,temp-class) ,temp-name)
       (setf (find-class ,temp-name) ,temp-class)
       ,(case type
	      (:datatype `(setf (slot-value (find-class ,temp-name) 'datatype-p) t))
	      (:class    `(setf (slot-value (find-class ,temp-name) 'class-p) t)))
       (setf (of-model ,temp-class) *model*)
       (with-slots (types type-strings) *model* 
	 (pushnew ,(string name) type-strings :test #'string=)
	 (setf (gethash ,temp-name types) ,temp-class)
	 (setf (model-package ,temp-class) ',model-package)
	 ,temp-class)))))




(DEF-MM-CLASS-OR-DATATYPE (
			   :CLASS

                           |Element|

                           :MOF

                           NIL

                           "Experimental : This doesn't contain all of Element. "

                           ((|owner|
                             :RANGE
                             |Element|
                             :MULTIPLICITY
                             (1 1)
                             :DOCUMENTATION
                             "The owner of this object.")
                            (|ownedElement|
                             :RANGE
                             |Element|
                             :MULTIPLICITY
                             (0 -1)
                             :DOCUMENTATION
                             "Objects owned by this object."))))

(defmethod initialize-instance :after ((obj mof-session-vo) &key)
  "Add reference to the essential models that everyone will need."
  (setf (models obj) 
	(list  (find-model :name :mof)
	       (find-model :name :ocl))))

(defmacro def-mm-class (name model-package superclasses doc-string slots)
  (shadow (list (string name)) (find-package model-package))
  (let ((c (gensym))
	(class-name (intern (string name) (find-package model-package))))
   `(progn
     (let* ((*model* (find-model :name ,model-package))
	    (*package* (find-package ,model-package)))
       (setf *mm-current-class-name* ',class-name)
       (let ((,c
	      (defclass ,class-name 
		  ,(or superclasses (list 'mm-root-supertype))
		,(mapcar #'(lambda (s)
			     (let ((lisp-name (c-name2lisp (symbol-name (car s)))))
			       (append s `(:initarg ,(kintern lisp-name)
					   :initform ,(when (eql '|Boolean| (second (member :range s))) :false)
					   ;; reader created by d-slot init. Write problem ... never used anyway?
					   :source ,class-name))))
			 slots)
		(:metaclass mm-class-mo)
		(:documentation ,doc-string))))
	 (with-slots (classes type-strings) *model* 
	   (pushnew ,(string name) type-strings :test #'string=)
	   (setf (gethash (class-name ,c) classes) ,c))
	 (setf (model-package ,c) ,model-package)
	 ,c)))))


(def-parse-uml (:owned-attribute "name" "upper" "lower" "name" "association"
		"isDerivedUnion" "isReadOnly" "isComposite" "isOrdered" "isDerived"
                "subsettedProperty" "redefinedProperty" "default" &key class-id)
  (:self
   (trie-add `(class.attribute ,class-id ,name))
   (trie-add `(class.attribute.name ,class-id ,name ,name))
   (if lower 
       (trie-add `(class.attribute.lower ,class-id ,name ,lower))
     (trie-add `(class.attribute.lower ,class-id ,name 1)))
   (if upper 
       (trie-add `(class.attribute.upper ,class-id ,name ,(if (eql upper '*) -1 upper)))
     (trie-add `(class.attribute.upper ,class-id ,name 1)))
   (when association
       (trie-add `(class.attribute.association ,class-id ,name ,association)))
   (when (and is-derived-union (string-equal is-derived-union "true"))
     (trie-add `(class.attribute.is-derived-union ,class-id ,name)))
   (when (and is-read-only (string-equal is-read-only "true"))
     (trie-add `(class.attribute.is-readonly ,class-id ,name)))
   (when (and is-composite (string-equal is-composite "true"))
     (trie-add `(class.attribute.is-composite ,class-id ,name)))
   (when (and is-ordered (string-equal is-ordered "true"))
     (trie-add `(class.attribute.is-ordered ,class-id ,name)))
   (when (and is-derived (string-equal is-derived "true"))
     (trie-add `(class.attribute.is-derived ,class-id ,name)))
   (when subsetted-property 
     (let* ((props (split (string-trim '(#\Space) (string subsetted-property)) #\Space))
	    (class/attrs (mapcar #'(lambda (p) (list (intern (car p)) ; ppp
						     (intern (cadr p)))) ; ppp
				 (mapcar #'(lambda (x) (split x #\-)) props))))
       ; trie problem!
       ;(trie-add `(class.attribute.subsetted-properties ,class-id ,name ,class/attrs))
       (loop for c/a in class/attrs do
	     (trie-add `(class.attribute.subsetted-properties ,class-id ,name ,c/a)))))
   (when redefined-property 
     (let ((class/attr (split (string redefined-property) #\-)))
       (trie-add `(class.attribute.redefined-property ,class-id ,name 
		   ,(list (intern (car class/attr)) ; ppp
			  (intern (second class/attr))))))) ; ppp 
   (when default
       (trie-add `(class.attribute.default ,class-id ,name ,default)))
   (when-bind (type (other-type-attr dself))                                     
      (trie-add `(class.attribute.type ,class-id ,name ,type))))
  ("ownedComment" :id name))
