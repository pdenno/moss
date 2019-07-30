
;;; Purpose:  - Read MOF XMI 2.1, producing instances of MOF/MOP classes (an M2 model such as UML MM). 
;;;             Thus this could read XMI files produces by UML modeling tools INTO INSTANCES.
;;;             It is used by the Plugfest Validator, for example. 

(in-package :mofi)

(defvar +xmi+ (find-package :xmi)) 
(defvar +xmi-str+ "http://schema.omg.org/spec/XMI/2.1")

(defstruct xmi-idref (-name nil :type string))
(defstruct xmi-href  (-name nil :type string))

(defun xintern (str) (intern (string str) +xmi+))

#+nil
(defun tryme ()
  (xmi2model-instance
   :file 
   "/home/pdenno/projects/expresso/source/data/uml/resource/org-eclipse-uml2-uml/model/intrastructure.uml" 
   :validate-p nil))

#+nil
(defun tryme ()
  (xmi2model-instance
   :file 
   "/home/pdenno/projects/expresso/source/data/demo/RIF1.1-XMIExport.xml"
   :model-n+1 (find-model :name "SysML")))

#+nil
(defun tryme ()
  (xmi2model-instance
   :file 
   "/home/pdenno/projects/moss/source/data/edbark/DELJIT.xmi" 
   :model-n+1 (find-model :name "mmm")
   :instance-xqdm *mmm*))

(defun tryme ()
  (xmi2model-instance
   :file 
   "/home/pdenno/projects/expresso/source/data/demo/Figure7-3-v1-0.xmi" 
   :model-n+1 (find-model :name :UML)))


#+nil
(defun tryme ()
  (xmi2model-instance
   :file 
   "/home/pdenno/projects/moss/source/data/edbark/EDIFACT-deljit.xmi" 
   :model-n+1 (find-model :name "mmm")
   :instance-xqdm *mmm*))

(defvar *mmm* nil "for debugging")
(defvar *debug-population* nil "for debugging")

;;; This is similar to the project-validation-vo of plugfest, but this package does
;;; not depend on that one. It collects information from the validation.
(defclass processing-results ()
  ;; conditions are collected by validation.
  ((conditions :reader conditions :initform (make-array '(1000) :adjustable t :fill-pointer 0))
   ;; diffs are collected by model-diff
   (diffs :reader diffs :initform (make-array '(1000) :adjustable t :fill-pointer 0))
   ;; keyed by xmi:id, value is uml object
   (xmiid2obj-ht :initform (make-hash-table :test #'equal) :reader xmiid2obj-ht)
   ;; A list of profile xml elements found outside the Model element
   (profile-elems :initform nil)
   ;; Hash table of pointers to Model XML element, and Profile XML elements.
   (model-and-profiles :initform (make-hash-table :test #'equal))
   ;; The xmi:Model element (POD See above!)
   (xml-model-elem :accessor xml-model-elem :initform nil)))

(defmethod print-object ((obj processing-results) stream)
  (with-slots (conditions) obj
    (print-unreadable-object (obj stream)
      (format stream "Processing-results conditions:~A" 
	      (fill-pointer conditions)))))

(defvar *suppress-install* nil "Dynamically bound to T while reading stereotyped elements
         (they are outside the Model element) so that they don't get installed.")

(defun sysml-population-install-fn (obj)
  "A function called by initialize-instance :after -- this one installs OBJ
   in Population.members slot."
  (unless *suppress-install*
    (vector-push-extend obj (members *population*))))


;;; Might also try :external-format '(:utf-8 :eol-style :crlf) http://weitz.de/flexi-streams/#example
;;; POD this requires (require "twoway-stream") in delivery!
;;; THIS is how conditions are collected for reporting!
(defmacro results-handler-bind ((return-tag &key no-overflow-p no-simple-p) &body body)
  "Used in a few places to collect errors."
  `(let ((*error-output* *null-stream*))
    ;; Next two were for MOSS ?
    ;;(mofi:*results* (make-instance 'mofi:processing-results))
    ;;(with-vo (processing-results) (setf processing-results mofi:*results*))
    (handler-bind
	(,@(unless no-simple-p
		   `((error #'(lambda (c)
				(with-slots (mofi::conditions) mofi:*results*
				  (vector-push-extend c mofi::conditions))
				(return-from ,return-tag mofi:*results*)))))
	 (simple-warning #'(lambda (c) 
			     (with-slots (mofi::conditions) mofi:*results*
			       (vector-push-extend c mofi::conditions))
			     (muffle-warning)))
	 #+lispworks
	 ,@(unless no-overflow-p
	   `((conditions:stack-overflow 
	     #'(lambda (c)
		 (with-slots (mofi::conditions) mofi:*results*
		   (vector-push-extend c mofi::conditions))
		 (return-from ,return-tag mofi:*results*))))))
    ,@body)))

;(process-m1-xmi :file "/home/pdenno/projects/expresso/source/data/demo/fred.xml" :validate-p nil)
;(process-m1-xmi :file "/home/pdenno/projects/expresso/source/data/demo/aasysml.xml" :validate-p t)
;(process-m1-xmi :file "/home/pdenno/projects/expresso/source/data/updm/UPDM-L0 model.xmi" :validate-p nil)
;(process-m1-xmi :file "/home/pdenno/projects/expresso/source/data/uml/resource/org-eclipse-uml2-uml/model/superstructure.uml" :validate-p nil)
;;;(process-m1-xmi :file #P"expo:data;sparx;hsu.xmi" :validate-p t)
;;;(process-m1-xmi :file #P"expo:data;magicdraw;rich-class-model-elem.xml")
;;;(process-m1-xmi :file #P"expo:data;magicdraw;sysml.xml" :validate-p nil)
;;;(xmlp:document-parser #P"expo:data;magicdraw;rich-class-diagram.mdxml")
;;;(with-open-file (s "~/projects/expresso/source/data/magicdraw/rich-class-model-elem.xml" 
;;;			:direction :output :if-exists :supersede)
;;;       (xmlp:write-node mmm s))
;;; Formerly known as process-uml-xmi.
(defun xmi2model-instance (&key model-n+1 instance-xqdm file (force nil) model-n)
  "Toplevel function to parse XMI 2.1 and instantiate a Mn+1 Model (MODEL-N+1) with 
   the population defined in FILE, returning the Mn Model object. The function expects
   a uml:Model instance in the XMI, which is what is processed."
  (dbg-message :time 1 "~%Start process: ~A" (now))
  (let* ((doc (or instance-xqdm (xmlp:document-parser file)))
	 (models-governing (cons model-n+1 (depends-on-models model-n+1)))
	 model-elem)
    (setf *results* (make-instance 'processing-results))
    (setf *mmm* doc) ; for future execution, while debugging.
    (dbg-message :time 1 "~%XML Read complete: ~A" (now))
    ;; Get the Model element, and every profile by searching entire file.
    (with-slots (conditions xmiid2obj-ht xml-model-elem profile-elems model-and-profiles) *results*
      (breadth-first-search 
       doc 
       #'fail
       #'xqdm:children
       :do  #'(lambda (n)
		(when (xqdm:element-p n)
		  (let ((name (xml-elem-name n))) ; RepositorySet for edbark MMM
		    (cond ((or (string= name "Model") (string= name "RepositorySet"))
			   (setf (gethash "Model" model-and-profiles) n))
			  ((string= name "Profile")
			   (setf (gethash (xml-get-attr n "name") model-and-profiles) n)))))))
      (setf model-elem (gethash "Model" model-and-profiles))
      (unless model-elem (error 'mof-no-model))
      (setf (fill-pointer conditions) 0)
      (setf model-n
	    (or model-n ; ...it came in through ensure-model
		(ensure-model (pathname-name file) :force force
			      :model-class 'population
			      :source-file file
			      :processing-results *results*
			      :instance-install-fn #'sysml-population-install-fn
			      :documentation (format nil "Read from ~A on ~A" file (now))
			      :model-n+1 model-n+1
			      :depends-on-models models-governing)))
      (setf *mm-debug-id* 0)
      (let ((*model* model-n+1)
	    (*population* model-n))
	;; Set of (model-under-test *spare-session-vo*) is to allow ocl:allInstances to function...but its IFFY!
	(setf (model-under-test *spare-session-vo*) *population*)
	(setf *debug-population* *population*)
	(with-slots (mofi:members) *population*
	  (setf (fill-pointer mofi:members) 0)
	  (setf xml-model-elem model-elem)
	  (setf profile-elems (pp-find-profile-objs doc))
	  (setf (gethash "+The-Model+" xmiid2obj-ht) (parse-elem model-elem nil))
	  (loop for profile being the hash-value of model-and-profiles using (hash-key key)
		unless (string= key "Model")
		do (setf (gethash (xml-get-attr profile "id") xmiid2obj-ht)
			 (parse-elem profile nil)))
	  (dbg-message :time 1 "~%Created ~A Elements: ~A" (fill-pointer mofi:members) (now))
	  (pp-resolve-profile-objs)
	  (pp-resolve-xmi-idrefs-hrefs)
	  ;; before here, nothing is an ocl:Collection.
	  (pp-fix-multiplicity)
	  ;; Odd looking, but don't use OR or won't get the second one
	  (let ((progress t)) 
	    (loop for i from 1 to 7 while progress do
		  (dbg-message :time 1 "~%Start Propagate: ~A" (now))
		  (setf progress nil)
		  (when (pp-propagate-opposites) (setf progress t))
		  (when (pp-propagate-derived-unions) (setf progress t))))))
      (dbg-message :time 1 "~%Post-processing completed: ~A" (now))
      model-n)))
	    
(defun mm-find-instance (&key predicate type id (error-p nil) (model *debug-population*))
  "Search through the model looking for an instance satisfying PREDICATE, 
   or of type TYPE, or having id ID (depending on which one of these was provided.)"
  (with-slots (members) model
     (cond (predicate
	    (or 
	     (loop for obj across members
		   when (funcall predicate obj) return obj)
	     (when error-p (error "No instance found satisfying predicate."))))
	   (type 
	    (or 
	     (loop for obj across members
		   when (typep obj type) return obj)
	     (when error-p (error "No instance of ~A found." type))))
	   (id 
	    (or 
	     (loop for obj across members
		   when (= (mof:%debug-id obj) id) return obj)
	     (when error-p (error "No instance found with id ~A." id)))))))

(declaim (inline m1-find-slot-named))
(defun m1-find-slot-named (class name)
  "Return the slot-definition object of CLASS that has name NAME, a string designator."
  (and class 
       (find name
	     (mapped-slots class) 
	     :key #'closer-mop:slot-definition-name
	     :test #'string=)))

(defmemo-equal attr-is-slot-p (class/attr)
  "Returns slot if ATTR (an xqdm:string-attr-node) refers to a slot in CLASS.
   Uses m1-find-slot-named, above."
  (dbind (class attr) class/attr
    (let* ((name (xqdm:name attr))
	   (prefix (xqdm:prefix name)))
      (and (or (string= "" prefix) (string-equal "uml" prefix)) ; pod7 use of "uml"
	   (m1-find-slot-named class (xqdm:local-part name))))))

(defun class-of-elem (elem parent-class &key warn-p)
  "If the xml element ELEM defines a class, return the class object.
   Tries 3 approaches to identify class. Returns the class object."
  (let (type slot)
    (with-slots (lisp-package) *model*
    (cond ((setf type (xml-get-attr elem "type" :ns "xmi")) ;(1) Type is specified by xmi:type=
	   (let ((class-name (intern
			      (if-bind (pos (position #\: type))
				       (subseq type (1+ pos)) type)
			      lisp-package)))
	     (dbg-message :readers 5 "class-of-elem: class-name = ~A" class-name)
	     (or (find-class class-name nil) 
		 (if warn-p
		     (warn 'mof-class-not-found :class-name class-name :elem elem)
		     (return-from class-of-elem nil)))))
	  ((setf slot (m1-find-slot-named parent-class (xqdm:name elem))) ;(2) Use XMI rule 2g to infer type
	   (when-bind (range (slot-definition-range slot))
	     (unless (null (closer-mop:class-direct-subclasses range))
	       (warn 'mof-cannot-infer-type :elem elem :class parent-class :slot (slot-direct-slot slot)))
	     range))
	  (t ;;(3) Element name defines type. Perhaps this is only used with uml:Model and Stereotyped objs.
	     ;; where the element name is the stereotype name. 
	     ;; 2008-03-10 In this case, we need to find the base_<type> and programmatically 
	     ;; create the instance. Otherwise while parsing we may encounter slots (from the base type)
	     ;; that we can't handle. 
	   (let* ((name (xqdm:name elem))
		  (local-name (xqdm:local-part name))
		  (class (find-class (intern local-name (lisp-package *model*)) nil)))
	     (or class 
		 (if warn-p
		     (warn 'mof-class-not-found :class-name name :elem elem)
		     (return-from class-of-elem nil)))))))))

#+nil
(defun tryme (doc &key (id "_3ADC7B74022D395CFBA30150"))
  "Diagnostic to find a node."
  (when-bind (found 
	      (depth-first-search 
	       doc
	       #'(lambda (n) 
		   (when (typep n 'xqdm:elem-node)
		     (when-bind (attr (xml-get-attr n "id"))
		       (string-equal id attr))))
	       #'xqdm:children))
    (let ((*print-pretty* t))
      (xmlp:write-node found *standard-output*))))

(defun parse-primitive-elem (elem class)
  "Return a string, number etc, or warn if the xml element doesn't have 
   such as it one child (and return nil)."
  (let ((child (car (xqdm:children elem)))
	(class-name (class-name class)))
    (cond ((or (eql class-name 'ocl:|String|)
	       (eql class-name 'uml:|String|))
	   (cond ((stringp child) (basic-ascii-string child #\Space))
		 ((null child) "")))
	  ((or (eql class-name 'ocl:|Integer|)
	       (eql class-name 'uml:|Integer|))
	   (let ((v (read-from-string child))) (when (numberp v) v)))
	  ((or (eql class-name 'ocl:|Boolean|) 
	       (eql class-name 'uml:|Boolean|))
	   (let ((v (string-trim '(#\Space) child)))
	     (cond ((string-equal v "TRUE") :true)
		   ((string-equal v "FALSE") :false))))
	  ((or (eql class-name 'ocl:|UnlimitedNatural|)
	       (eql class-name 'uml:|UnlimitedNatural|))
	   (when (string-equal (string-trim '(#\Space) child) "*") :*))
	  (t (warn 'mof-expected-primitive :elem elem :expected (class-name class) :got child)))))

(defun parse-elem (elem parent-class &key (store-p t) (warn-p t))
  "Create an instance of the MM class corresponding to the 'top-level' OBJ. Set its attributes.
   We only report 'reading errors' here. Post-processing is done to set scalar slots to scalar values,
   because otherwise a mistake such a setting a value twice could be missed. Will return nil on error."
  (let ((*suppress-install* (not store-p)))
    (when-bind (name (xml-get-attr elem "idref" :ns "xmi"))
      (dbg-message :readers 5 "~%Parse-elem: make-xmi-id-ref")
      (return-from parse-elem (make-xmi-idref :-name name))) ; POD could check for additional garbage
    (when-bind (name (xml-get-attr elem "href"))
      (dbg-message :readers 5 "~%Parse-elem: href")
      (return-from parse-elem (make-xmi-href :-name name)))
    ;; pod7 could check for primitive-type-p like in parse-attr (need to fix the schema too). 
    (when-bind (class (class-of-elem elem parent-class :warn-p warn-p))
      (when (member (class-name class) 
		    '(ocl:|String| ocl:|Integer| ocl:|Boolean| ocl:|UnlimitedNatural|
		      uml:|String| uml:|Integer| uml:|Boolean| uml:|UnlimitedNatural|))
	(dbg-message :readers 5 "~%Parse-elem: primitive")
	(return-from parse-elem (parse-primitive-elem elem class)))
      (with-slots (xmiid2obj-ht) *results*
	;; Because *population* is bound, this will get pushed onto Population.members,
	;; unless *suppress-install* is true. 
	(dbg-message :readers 5 "~%Parse-elem: class = ~A" class)
	(let ((obj (make-instance (class-name class) :source-elem elem)))
	  (when (abstract-p class) 
	    (warn 'mof-creates-abstract-class :elem elem :class class))
	  (when-bind (id (xml-get-attr elem "id" :ns "xmi"))
	    (when-bind (orig (gethash id xmiid2obj-ht))
	      (warn 'mof-duplicate-xmi-id :object obj :original orig :xmi-id (intern id (lisp-package *model*))))
	    ;; Do this even with store-p = nil, so that the object can be used to resolve stereotype stuff.
	    (setf (gethash id xmiid2obj-ht) obj))
	  ;; Parse properties ... pod8 GC wasteful remove, should just skip non element-p
	  (loop for child in (remove-if #'stringp (xqdm:children elem)) ; POD should check for non-whitespace!
		for m1-attr = (xml-elem-name child)
		for slot = (m1-find-slot-named class m1-attr)
		;; POD 2008-06-02 push-last below was push. OrderedSets MMM were backward.
		if slot do (when-bind (c (parse-elem child class))
			     (push-last c (slot-value obj (closer-mop:slot-definition-name slot))))
		else do 
		(let* ((name (xqdm:name child))
		       (prefix (xqdm:prefix name))
		       (local (xqdm:local-part name)))
		  (unless (or (and (string-equal "xmi" prefix) (string-equal "extension" local))
			      (member local (stereotype-base-names class) :test #'string=))
		    (warn 'mof-no-such-attr :class class :slot-name m1-attr :elem elem))))
	  (loop for attr in (xqdm:attributes elem)
		for m1-attr = (xqdm:local-part (xqdm:name attr)) do
		(if-bind (slot (attr-is-slot-p (list class attr))) ; POD should be uniquify.
			 (setf (slot-value obj (closer-mop:slot-definition-name slot))
			       (parse-attr (xqdm:value attr) class m1-attr))
			 ;; Check for attr being from a profile, which we process later.
			 (let ((prefix (xqdm:prefix (xqdm:name attr))))
			   (unless ; don't warn for things with xmi prefix, base_-names
			       (or (string-equal "xmi" prefix)
				   (string-equal "xsi" prefix) ; pod this whole namespace checking thing is bogus. 
				   (member (string m1-attr) (stereotype-base-names class) :test #'string=))
			     (warn 'mof-no-such-attr :class class :slot-name m1-attr :elem elem)))))
	  obj)))))

(defun parse-attr (string class m1-attr)
  "Return a value (atom or list of xmi-idref) from the parse of STRING,
   checking CLASS.M1-ATTR for info of type to return. Only report 'reading errors'."
  (let* ((slot (m1-find-slot-named class m1-attr))
	 (range-class (slot-definition-range slot))
	 (range (class-name range-class)))
    (cond ((or (eql range 'ocl:|Boolean|)
	       (eql range 'uml:|Boolean|))
	   (cond ((string-equal string "true") :true)
		 ((string-equal string "false") :false)
		 (t string)))
	  ((or (eql range 'ocl:|String|) 
	       (eql range 'uml:|String|))
	   (basic-ascii-string string #\Space)) ; mmm
	  ((member range '(ocl:|Integer| ocl:|UnlimitedNatural| uml:|Integer| uml:|UnlimitedNatural|)) ; mmm
	   (read-from-string string))
	  ((mofi:primitive-type-p range-class) (read-from-string string))
	  ((mofi:enum-p range-class) (kintern string))
	  ;; POD Rule 2j: "Use this production to serialize references whose values are objects 
	  ;; that are serialized in the document. The value...separated by a space." -- I'm 
	  ;; assuming that |Element| is what is meant by "object" here. 
	  (t
	   (let ((refs (split string #\Space)))
	     (loop for r in refs 
		   if (string= r "")
		   do (warn 'xmi-excess-space :string string) ; pod bug! relevant-xmi needs :elem or :object.
		   else collect (make-xmi-idref :-name r)))))))

;;;=========================================
;;; SysML stereotyped objects
;;;=========================================
#|
Example XMI. This part is outside the uml:Model:

<SysML:Discrete xmi:id="_5LtTLtvkEdy4obw7eYvbew" 
                base_Parameter="_5LjibtvkEdy4obw7eYvbew"  -- An instance of Parameter in the uml:Model.
                rate="_5LjikdvkEdy4obw7eYvbew"/>          -- points to uml:InstanceSpecification *here*

InstanceSpecification is the type of the rate value. This part is inside:

<packagedElement xmi:type="uml:InstanceSpecification" 
                 xmi:id="_5LjikdvkEdy4obw7eYvbew"    -- *here*
                 name="actionblock_3.prm_4RateValue" 
                 classifier="_5LjjddvkEdy4obw7eYvbew">
        <slot xmi:type="uml:Slot" 
              xmi:id="_5LjiktvkEdy4obw7eYvbew" 
              definingFeature="_5LjjdtvkEdy4obw7eYvbew" 
              owningInstance="_5LjikdvkEdy4obw7eYvbew"> -- same as xmi:id of uml:Instance
          <value xmi:type="uml:InstanceValue" 
                 xmi:id="_5Ljik9vkEdy4obw7eYvbew" 
                 instance="_5LjjcdvkEdy4obw7eYvbew"/>
        </slot>
      </packagedElement>
|#
(defun pp-resolve-profile-objs ()
  "Search through DOC, the xml document, for objects stereotyped by the SysML profile 
   (they are outside the uml:Model) and specialize (by change-class, etc.) 
   the corresponding proxy object in uml:Model with the information from the 
   profile stereotyped object."
  (with-slots (xmiid2obj-ht profile-elems) *results*
    (loop for elem across profile-elems do
	  ;; pod8 :store-p, warn-p new for mickael.xmi
	  (when-bind (stereo-obj (parse-elem elem nil :store-p nil :warn-p nil))
	    (loop for attr-name in (stereotype-base-names (class-of stereo-obj)) do 
		  (when-bind (base-obj-id (xml-get-attr elem attr-name))
		    (if-bind (base-obj (gethash base-obj-id xmiid2obj-ht))
			     (update-object-for-stereotype base-obj stereo-obj base-obj-id)
			     (warn 'mof-no-object-for-stereotyping :elem elem :object stereo-obj))))))))

(defun valid-base-class-p (base-class stereo-class)
  "Returns T if STEREO-CLASS can stereotype BASE-CLASS."
  (loop for mc in (extended-metaclasses stereo-class)
	when (member mc (closer-mop:class-precedence-list base-class))
	return t))

(defun update-object-for-stereotype (base-obj stereo-obj xmiid)
  "Change-class of BASE-OBJ to add the STEREO-OBJ mixin. Add values from 
   STEREO-OBJ into BASE-OBJ."
  (declare (ignore xmiid))
  (unless (valid-base-class-p (class-of base-obj) (class-of stereo-obj))
    (warn 'mof-invalid-sterotype-application :object base-obj :stereo-object stereo-obj))
  (let* ((*suppress-install* t)
	 (new-class (find-programmatic-class 
		     (cons (class-name (class-of base-obj))
			   (class-name (class-of stereo-obj))))))
    (change-class base-obj new-class)
    ;; Copy slot values to new object, values can come from either object.
    (loop for slot in (closer-mop:class-slots (class-of stereo-obj))
	  for slot-name = (closer-mop:slot-definition-name slot) 
	  for val = (and (slot-boundp stereo-obj slot-name)
			 (slot-value stereo-obj slot-name))
	  do (setf (slot-value base-obj slot-name) val))
    (values)))

#|
;;; pod8 I think there was a time that this used change-class 
(defun update-object-for-stereotype (base-obj stereo-obj xmiid)
  (unless (valid-base-class-p (class-of base-obj) (class-of stereo-obj))
    (warn 'mof-invalid-sterotype-application :object base-obj :stereo-object stereo-obj))
  (with-slots (xmiid2obj-ht) *results* 
    (with-slots (members) *population*
      (let* ((*suppress-install* t)
	     (new-obj (make-instance (find-programmatic-class 
				      (cons (class-name (class-of base-obj))
					    (class-name (class-of stereo-obj)))))))
	;; Copy slot values to new object, values can come from either object.
	(loop for slot in (closer-mop:class-slots (class-of new-obj))
	      for slot-name = (closer-mop:slot-definition-name slot) 
	      for val = (or (and (slot-exists-p base-obj slot-name)
				 (slot-boundp base-obj slot-name)
				 (slot-value base-obj slot-name))
			    (and (slot-exists-p stereo-obj slot-name)
				 (slot-boundp stereo-obj slot-name)
				 (slot-value stereo-obj slot-name)))
	      do (setf (slot-value new-obj slot-name) val))
	;; Replace base-obj with new-obj in the members.
	(nsubstitute new-obj base-obj members)
	;; Replace every reference to base-obj with a reference to new-obj
	;; POD WOW This is really inefficient! Why not update-object-for-new-class?
	(loop for obj across members do
	      (loop for slot in (mapped-slots (class-of obj))
		    for slot-name = (closer-mop:slot-definition-name slot)
		    for val = (slot-value obj slot-name)
		    if (eql val base-obj) 
		    do (setf (slot-value obj slot-name) new-obj)
		    else if (and (listp val) (member base-obj val))
		    do (nsubstitute new-obj base-obj val)))
	(setf (gethash xmiid xmiid2obj-ht) new-obj)))
    (values)))
|#

;;; pod8 when you change types from HT to sequence, change this to use find with :key
(defun pp-find-profile-objs (doc)
  "Search for xqdm:elems defined by SysML stereotypes. They are outside of the uml:Model"
  (flet ((profile-search-children (node)
	  "Return children of the XML elem NODE, except when NODE is uml:Model or xmi:Extension."
	  (unless (or (xml-typep-2 node "uml" "Model")
		      (xml-typep-2 node "xmi" "Extension"))
	    (xqdm:children node))))
    (let ((profile-elems (make-array 100 :adjustable t :fill-pointer 0))
	  (profile-type-names (loop for type across (types *model*)
				    when (stereotype-p type) collect (string (class-name type)))))
	(depth-first-search 
	 doc 
	 #'fail 
	 #'profile-search-children 
	 :do #'(lambda (node) 
		 (when (member (xqdm:local-part (xqdm:name node)) profile-type-names
			       :test #'string=)
		   (vector-push-extend node profile-elems))))
	profile-elems)))

;;;=========================================
;;; Post-processing of read models
;;;=========================================
(defun pp-resolve-xmi-idrefs-hrefs ()
  "Looping through all objects in the members, lookup and replace the value of 
   those whose value is now an xmi-idref. Warn where lookup fails."
  (with-slots (xmiid2obj-ht) *results*
    (with-slots (members) *population*
      (flet ((resolve-one (v o s)
	       (typecase v
		 (xmi-idref
		  (or (gethash (xmi-idref--name v) xmiid2obj-ht)
		      (warn 'mof-object-ref-not-found :object o 
			    :slot (slot-direct-slot s) :xmi-idref (xmi-idref--name v))))
		 (xmi-href
		  (or (lookup-href (xmi-href--name v))
		      (warn 'mof-unresolvable-uri :object o :xmi-href (xmi-href--name v))))
		 (otherwise v))))
	(loop for obj across members do
	      (loop for slot in (mapped-slots (class-of obj))
		    for slot-name = (closer-mop:slot-definition-name slot)
		    unless (slot-definition-xmi-hidden slot) do
		    (setf (slot-value obj slot-name)
			  (let ((val (slot-value obj slot-name)))
			    (if (consp val)
				(loop for v in val 
				      for sub-obj = (resolve-one v obj slot) with result = nil 
				      when sub-obj do (push sub-obj result)
				      finally (return (nreverse result)))
				(resolve-one val obj slot))))))))))
 
(declaim (inline pp-fix-multiplicty-aux)) ; separated for easy debug, inline for speed. 
(defun pp-fix-multiplicity-aux (object class slot)
  (let* ((class-name (class-name class))
	 (slot-name (closer-mop:slot-definition-name slot))
	 (val (slot-value object slot-name))
	 (-typ (slot-typ (list class-name slot-name))))
;    (when (and (= 136 (slot-value object 'mof::|debug-id|))
;	       (eql slot-name 'uml:|ownedEnd|))
;      (VARS -typ slot-name)
;      (setf *zippy* (list object class slot))
;      (break "136"))
    (cond ((not -typ) ; declared scalar slot
	   (when (single-p val) ; when read, everything was a list.
	     (setf (slot-value object slot-name) (car val)))) ;unnest
	  ((typep val 'ocl:|Collection|) nil) ; they still get through this way ???
	  (t 
	   (catch 'bad-set
	     (handler-bind 
		 ((ocl:ocl-set-values-not-unique
		   #'(lambda (c) 
		       (warn 'mof-set-values-not-unique
			     :object object
			     :class class
			     :slot (slot-direct-slot slot)
			     :set (slot-value c 'ocl::set))
		       (setf (slot-value object slot-name) ; -typ bound to a collection -typ object
			     (make-instance 'ocl:|Bag| :typ-d -typ :value val))
		       (throw 'bad-set nil))))
	       (setf (slot-value object slot-name) ; -typ bound to a collection -typ object
		     (make-instance (ocl:appropriate-collection-type -typ)
				    :typ-d -typ
				    :value (mklist val)))))))))

(defun pp-fix-multiplicity ()
  "When single-p slot value, and multiplicity.upper is 1, set to a scalar. 
   If multiplicity.upper is 1 and there are too many values, leave it. It will be reported later.
   If multiplicity.upper > 1 create the appropriate Collection."
  (with-slots (members) *population*
    (loop for object across members 
	  for class = (class-of object) do 
	  (loop for slot in (mapped-slots class) do
		(pp-fix-multiplicity-aux object class slot)))))

(defun pp-insert-value (class/slot object val)
  "Like (pushnew object (slot-value val slot-name)) except for ocl:Collection slots too.
   OBJECT is an instance. CLASS/SLOT is a list of form (class-name slot-name). 
   If the class/slot is declared an ocl:Collection, then VAL is appended, otherwise 
   the slot is set to VAL. Returns T unless VAL already in object.slot."
  (dbind (class-name slot-name) class/slot 
;    (when (eql object (mm-find-instance :id 136))
;      (VARS class-name slot-name object val)
;      (break "here"))
    (let ((slot (find slot-name (mapped-slots (find-class class-name)) :key #'closer-mop:slot-definition-name))
	  (changed nil))
      (unless (and (slot-definition-is-derived-p slot)
		   (not (slot-definition-is-derived-union-p slot)))
	(if-bind (typ (slot-typ class/slot)) ; declared a Collection...
	   (let* ((slot-val (slot-value object slot-name))
		  (slot-set (if (typep slot-val 'ocl:|Collection|) 
				slot-val
				(setf (slot-value object slot-name) 
				      (make-instance 'ocl:|Set| 
						     :typ-d typ 
						     :value (mklist slot-val)))))
		  (slot-set-val (ocl:value slot-set))
		  (val-collect-p (typep val 'ocl:|Collection|)))
	     (unless (or (and val-collect-p
			      (every #'(lambda (v) (member v slot-set-val :test #'equal)) (ocl:value val)))
			 (and (not val-collect-p)
			      (member val slot-set-val :test #'equal)))
	       (setf (ocl:value slot-set)
		     (append slot-set-val
			     (if val-collect-p (ocl:value val) (list val))))
	       (setf changed t)))
	   ;; Here VAL ought not to be a Collection, but this will be caught later...
	   (unless (equal (slot-value object slot-name) val)
	     (setf (slot-value object slot-name) val)
	     (unless (typep val 'ocl:|Collection|) (setf changed t)))))
      changed)))

;;; POD look all around here to eliminate recreating (class-name slot-name) lists.
;;; 2008-04-05 this is taking 5% of compute time!!!
(defun pp-propagate-derived-unions (&optional debug-vector)
  "Propagate attribute values to derived unions.
   2007-03-25: this is done on 'non-raw' slots, so that it can use derived properies.
   Returns T if this call did anything."
  (let (changed)
    (with-slots (members) *population*
      (loop for object across (or debug-vector members)
	    for class = (class-of object) 
	    for mapped-slots = (mapped-slots class) do
	    (loop for slot in mapped-slots do
		  (when-bind (val (funcall (mm-accessor-fn-name slot) object))
		    (unless (and (typep val 'ocl:|Collection|) (null (ocl:value val)))
		      (when-bind (subsetted (slot-definition-subsetted-properties slot))
			(loop for s in subsetted do 
;;; 2007-05-13: See changelog. It looks like this modification was erroneous. There are instances
;;; where the subsetted property isn't a derived union (Class.ownedAttribute is one) and the 
;;; UML Infrastructure spec doesn't say that the subsetting only acts on derived unions. 
;;; BTW the spec doesn't define 'derived union'.
;;;			    (when (slot-definition-is-derived-union-p 
;;;				   (find (second s) mapped-slots :key #'closer-mop:slot-definition-name))
			      (when (copy-downward object val s nil) (setf changed t)))))))))
    changed))

;COPY-DOWNWARD (<uml:Model EA_Model, id=1> (<uml:Package HSUVStructure, id=2>) (|Namespace| |ownedMember|))
;;; pod :test #'equal in insert here should be 'ocl-equal' ??? Nested Collections???
(defun copy-downward (object val class/slot some-change)
  "Push the value VAL into OBJECT's slot. Call recursively if that slot 
   is subsetting something else and that something else is a derived union.
   2007-03-25: This now occurs on 'non-raw' slots. Returns T unless val already in Object.slot."
  (dbind (class-name slot-name) class/slot
    (let ((changed some-change))
      (when (pp-insert-value class/slot object val) (setf changed t))
      (let* ((class (find-class class-name)) ; pod7 was mm-find-class
	     (mapped-slots (mapped-slots class))
	     (slot (find slot-name mapped-slots :key #'closer-mop:slot-definition-name)))
	(when-bind (subsetted (slot-definition-subsetted-properties slot))
	  (loop for s in subsetted do 
		(when (slot-definition-is-derived-union-p 
		       (find (second s) mapped-slots :key #'closer-mop:slot-definition-name))
		  (when (copy-downward object val s changed) (setf changed t))))))
      changed)))


(defun pp-propagate-opposites (&optional debug-vector)
  "Propagate attribute values to inverse properties (called 'opposites').
   2007-03-25: this is done on 'non-raw' slots, so that it can use derived properies.
   Returns T if this call did anything."
  (let (changed)
    (with-slots (members) *population*
      (loop for object across (or debug-vector members)
	    for class = (class-of object) 
	    for mapped-slots = (mapped-slots class) do
	    (loop for slot in mapped-slots do
		  (when-bind (opp (slot-definition-opposite slot))
;		    (VARS object slot opp)
		    (when-bind (val (funcall (mm-accessor-fn-name slot) object))
		      (if (typep val 'ocl:|Collection|)
			  (loop for v in (ocl:value val) do 
				(when (pp-insert-value opp v object) (setf changed t)))
			  (when (pp-insert-value opp val object) (setf changed t))))))))
    changed))

;;;=========================================
;;; Resource model management
;;;=========================================
;;; Purpose: AFAIK, the practice in referencing external elements is restricted to 
;;;          referencing only uml:Class and uml:PrimitiveType objects. So here I read 
;;;          with the process-m1-xmi reader, any reference model (generally from Eclipse) 
;;;          they wish to use, and throw out everything but the xmiid of uml:Class and
;;;          uml:Primitive objects, which I associate to the corresponding objects of 
;;;          uml.lisp (my implementation of the UML metamodel). 
;;;
;;;          A usage might look like this: href='Infrastructure.uml#_3ADC7B74022D3CA010AC0090' or
;;;          href="platform:/resource/org.eclipse.uml2.uml/model/Superstructure.uml#_3ADC7B74022D327D9E410186"
;;;          To lookup the corresponding lisp MM object, we split off the part before the '#'
;;;          to find the model it is referring to and index into its table with the part after the '#'.

;;; Note: There are multiple elements of the Class having the same name. I don't know what that's about. 
;;; Same element used in different packages ???

(defvar *resource-models* nil "A list of resource-model objects.")

(defclass resource-model (profile) ; pod7 now it is a MOF:model
  ((uri-list :initarg :uri-list :initform nil :reader uri-list) ; referencing code might use any of these.
   (short-name :initarg :short-name :initform nil :reader short-name)
   (xmiid2mmobj-ht :initform (make-hash-table :test #'equal) :reader xmiid2mmobj-ht)))  ; the whole point, this xref.

(defmethod print-object ((obj resource-model) stream)
  (format stream "#<resource-model ~A>" (short-name obj)))

(defun lookup-href (href-string)
  "Evaluates to the corresponding object in a resource-model referenced by HREF-STRING."
  (dbind (model-ref &optional index) (split href-string #\#)
    (when (cl-ppcre:scan 
	   "^http://schema.omg.org/spec/UML/2.1(.1|.2)?/(StandardProfile(L2|L3)?|uml)\.(xml|xmi)"
	   model-ref)
      (if (or (null index) (string= index "_0"))
	  ;; POD Would it be possible to put this in uml-postload.lisp ???
	  (make-instance (intern "Profile" :uml) :name "StandardProfileUML")
	  (cond ((search "StandardProfile" href-string)
		 (find-class (intern index (lisp-package (find-model :name :|UML Standard Profile|))) nil))
		((or (search "uml" href-string) (search "UML" href-string))
		 (find-class (intern index (lisp-package (find-model :name :uml))) nil)))))))

;;;=======================
;;; Stuff for reporting
;;;=======================
#+debug
(defmethod vd-show ((obj xqdm:elem-node) &key (stream *standard-output*))
  (let ((xqdm:*default-namespaces* 
	 (append xqdm:*default-namespaces*
		 `(("uml" . ,(xqdm:find-namespace "http://schema.omg.org/spec/UML/2.1.1"))
		   ("xmi" . ,(xqdm:find-namespace "http://schema.omg.org/spec/XMI/2.1"))))))
    (xml-parser:write-node obj stream)))

#+debug
(defun whats-not-an-element? ()
  (loop for c across (types :uml)  with elem = (find-class 'uml:|Element|)
	unless (member elem (closer-mop:class-precedence-list c))
	collect c))
  

