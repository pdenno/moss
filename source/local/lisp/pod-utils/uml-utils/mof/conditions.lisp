
;;; Purpose: Defines conditions raised by XMI parsing, UML Validation and model-diff. 

(in-package :mofi)

#-:iface-http(defun mofb:url-object-browser (obj) obj)
#-:iface-http(defun mofb:url-class-browser (obj) obj)
#-:iface-http(defun mofb:url-ocl-operator (obj) obj)

(defgeneric unique-errors (type conditions))
(defgeneric url-xmi-example (type keys))
(defgeneric condition-details (type unique-ht &key &allow-other-keys))

(defmethod condition-details (type conditions &key)  
  "")

(defmethod unique-errors ((type T) conditions)
  "This one is probably just used during development."
  (let ((unique-ht (make-hash-table :test #'equal)))
    (loop for c across conditions
	  when (typep c type) do 
	  (setf (gethash (list c) unique-ht) (list c)))
    unique-ht))

;;; pod7 These might belong in the application.
(defmethod validation-details ((warning-type (eql 'mof-warning)) conditions)
  "Generate the detailed html string for the condition type, WARNING-TYPE."
  (if-bind (errs (remove-if (complement #'(lambda (c) (typep c 'mof-warning))) conditions))
    (apply 
     #'concatenate 'string 
     (mapcar #'(lambda (ctype) 
		 (let ((type (class-name ctype)))
		   (condition-details type (unique-errors type errs))))
	     (closer-mop:class-direct-subclasses (find-class warning-type))))
    ""))

(defmethod validation-details ((warning-type t) conditions)
  "Generate the detailed html string for miscellaneous condition types."
  (if-bind (errs (remove-if (complement #'(lambda (c) (typep c warning-type))) conditions))
	   "<strong>No report available (it is under construction).</strong>"
	   ""))

;;; The idea of the unique-errors macro is that it arranges to store hashtable values
;;; on a tbnl:session-value named by the type-name. The hash-table is keyed
;;; by unique errors (however 'unique' is defined for the type of error). 
#+:iface-http
(defmacro def-unique-errors (type-name keys &body body)
  (let ((slot-converters (mapcar #'(lambda (k) (if (atom k) k (car k))) keys))
	(key-converters (mapcar #'(lambda (k) (if (atom k) k (cadr k))) keys)))
    `(progn
      (defmethod unique-errors ((type (eql ',type-name)) conditions)
	"Populate a ht with errors where each ht value is a list of errors for a given key."
	(let ((unique-ht (make-hash-table :test #'equal)))
	  (loop for c across conditions
		when (typep c ',type-name) do 
		(with-slots ,slot-converters  c
		  (push c (gethash (list ,@key-converters) unique-ht))))
	  (setf (tbnl:session-value ',type-name) unique-ht)
	unique-ht))
      (defmethod url-xmi-example ((type (eql ',type-name)) keys)
	"Return a URL to xmi-example. URL parameters are keys and type."
	(strcat
	 (format nil "<a href='~A/validator/xmi-example?key=~{~A~^|~}&type=~A'>"  
		 *application-url-prefix*
		 (mapcar #'encode-for-url keys)
		 ',type-name)
	 (format nil "View Instance 1</a>")))
      (defmethod condition-details ((type (eql ',type-name)) unique-ht &key)
	(if (> (hash-table-count unique-ht) 0)
	    (cl-who:with-html-output-to-string (stream)
	      (cl-who:htm 
	       (:h3 (format stream "~A (~A)" (get :title ',type-name)
			    (loop for v being the hash-value of unique-ht sum (length v))))
	       (:strong  (if (= 1 (hash-table-count unique-ht))
			     (format stream "There is only one form of this error:")
			     (format stream "There are ~A variations of this error:" 
				     (hash-table-count unique-ht))))
	       (:br)
	       (loop for key being the hash-key of unique-ht using (hash-value errs)
		     do (dbind ,slot-converters  key 
			  (format stream "<p/>~A instances of this:<br/>" (length errs))
			  (format stream "~A" (strcat ,@body))
			  (format stream "<br/>~A" (url-xmi-example type key)))
		     finally (return ""))))
	    "")))))

#+:iface-http
(defmacro def-combine-errors (type-name &body body)
  `(progn
     (defmethod unique-errors ((type (eql ',type-name)) conditions)
       "Populate a ht with errors where each ht value is a list of errors for a given key."
       (let ((unique-ht (make-hash-table :test #'equal)))
	 (loop for c across conditions
	       when (typep c ',type-name) do 
	       (push c (gethash :one-key unique-ht)))
	 (setf (tbnl:session-value ',type-name) unique-ht)
	 unique-ht))
    (defmethod url-xmi-example ((type (eql ',type-name)) keys)
      "Return a URL to xmi-example. URL parameters are keys and type."
      (declare (ignore keys))
       (strcat
	(format nil "<a href='~A/validator/xmi-example?one-key=true&type=~A'>" 
		*application-url-prefix*
		',type-name)
	"View Instance 1</a>"))
    (defmethod condition-details ((type (eql ',type-name)) unique-ht &key)
      (if (> (hash-table-count unique-ht) 0)
	(cl-who:with-html-output-to-string (stream)
	 (cl-who:htm 
	  (:h3 (format stream "~A (~A)" (get :title ',type-name)
			    (loop for v being the hash-value of unique-ht sum (length v))))
	  (:strong (format stream "There is only one form of this error."))
	  (:br)
	  (format stream "<p/>~A instances of this:<br/>" (length (gethash :one-key unique-ht)))
	  (format stream "~A" (strcat ,@body))
	  (format stream "<br/>~A" (url-xmi-example type nil))))
	""))))


;;;==========================================
;;; Conditions
;;;==========================================
;;; POD May want to expand this so that it can do things without use of clos. 
;;; (LW uses clos for conditions, but it isn't required.)
(defmacro defcondition (name superclasses slots &rest options)
  `(progn
     (define-condition ,name ,superclasses ,slots
       (:documentation ,(cadr (assoc :documentation options)))
       (:report ,(cadr (assoc :report options))))
     (setf (get :title ',name) ,(cadr (assoc :title options)))
     (setf (get :id-num ',name) ,(or (cadr (assoc :id-num options)) 1000))
     (setf (get :explanation ',name) ,(cadr (assoc :explanation options)))
     (export ',name)))

(defcondition mof-error (error) 
  ()
  (:documentation "Abstract condition. Superclass of others here."))

(defcondition mof-warning (simple-warning) 
  ((object :initarg :object :initform nil)
   (elem :initarg :elem :initform nil))
  (:documentation "Abstract condition. Superclass of others here."))

(defcondition tool-limitation (simple-warning) 
  ()
  (:documentation "Abstract condition. Reports on a limitation 
   of this validation tool's capabilities."))

;;;====================
;;; mof-warnings types
;;;====================
;;;---- id-num 1 ----------------------
(defcondition mof-object-ref-not-found (mof-warning)
  ((xmi-idref :initarg :xmi-idref)
   (class :initarg :class)
   (slot :initarg :slot))
  (:id-num 1)
  (:title "Referent not found")
  (:documentation "A object referenced (as xmi:idref) was not found in the file.")
  (:explanation
   "An object, in reference to one of its properties, names a referent
    that was not provided in the exchange file. The referent should have been 
    identified in the XMI by an xmi:id (the xmi:id named in the property of the
    object). <p/>This error is reported in post-processing of the Model.")
  (:report
   (lambda (c stream)
     (with-slots (xmi-idref object slot) c
	(format stream "Object ~A property  ~A.~A references a non-existent xmi:id <tt>~A</tt>" 
		(mofb:url-object-browser object)
		(cl-who:escape-string (string (class-name (class-of object))))
		(cl-who:escape-string (string (closer-mop:slot-definition-name slot)))
		xmi-idref)))))

(def-combine-errors mof-object-ref-not-found
  (format nil "Object detail is provided through an unresolved xmi:id reference."))


;;;---- id-num 1.12 ----------------------

(defcondition mof-unresolvable-uri (mof-warning)
  ((xmi-href :initarg :xmi-href :initform nil))
  (:id-num 1.12)
  (:title "Unresolved URI used for object identification")
  (:documentation "The XMI uses a URI the Validator cannot resolve")
  (:explanation 
   "XMI allows reference to objects defined in external files. Reference to these
    objects is provided by URIs. This method of reference is typically 
    used to refer to the standard UML Stereotypes, objects in a Profile, 
    or in the case that the test data is a meta-model, UML itself. 
    Standard URIs are associated with the aforementioned specifications. The URI used
    in the case where this error was signaled was not a standard URI known to
    the Validator. 
    Currently allowed are:
    <ul>
     <li>http://schema.omg.org/spec/UML/2.1.1/StandardProfileL2.xml#whatever</li>
     <li>http://schema.omg.org/spec/UML/2.1.1/StandardProfileL3.xml#whatever</li>
     <li>http://schema.omg.org/spec/UML/2.1/StandardProfileL2.xml#whatever</li>
     <li>http://schema.omg.org/spec/UML/2.1/StandardProfileL3.xml#whatever</li>
     <li>http://schema.omg.org/spec/UML/2.1.1/uml.xml#whatever</li>
     <li>http://schema.omg.org/spec/UML/2.1/uml.xml#whatever</li>
    </ul>
    Where <em>whatever</em> names some object in the model referenced by the URI.")
  (:report
   (lambda (c stream)
     (with-slots (object xmi-href) c
	(format stream "Object detail of ~A is provided through unresolved URI: ~A."
		(mofb:url-object-browser object) xmi-href)))))

#+iface-http
(def-combine-errors mof-unresolvable-uri
  (format nil "Object detail is provided through an unresolved URI reference."))


;;;---- id-num 2 ----------------------
(defcondition mof-set-values-not-unique (mof-warning)
  ((set :initarg :set :initform nil)
   (class :initarg :class :initform nil)
   (slot  :initarg :slot :initform nil))
  (:id-num 2)
  (:title "Set members not unique")
  (:documentation "The members of a Set are not unique.")
  (:explanation
   "The Model, or some OCL that was executed against it, created an ocl:Collection of
    type ocl:Set that has at least two identical members.")
  (:report
   (lambda (c stream)
     (with-slots (object class slot set) c
	(format stream "The Collection ~A, declared to be a Set, and found in ~A.~A (object ~A), has non-unique members."
		(mofb:url-object-browser set)
		(class-name class) 
		(closer-mop:slot-definition-name slot)
		(mofb:url-object-browser object))))))

#+iface-http
(def-unique-errors mof-set-values-not-unique (class slot) ()
  (declare-ignore class)
  (format nil "The member of the declared Set ~A are not unique."
	  (mofb:url-class-browser slot)))

;;;---- id-num 3 ----------------------
(defcondition mof-missing-mandatory (mof-warning)
  ((class :initarg :class)
   (slot :initarg :slot))
  (:id-num 3)
  (:title "Missing mandatory value")
  (:documentation "A property of the object doesn't specify a value where one is required.")
  (:explanation 
   "The property of the object doesn't specify a value where, because of the defined 
    multiplicity of the property, one is required. Where this error is reported, the 
    'lower' multiplicity is 1 or more. This error report is also produced when a value was 
    provided as a reference to an xmi:id, but the file did not contain the referent. 
    There will be an additional error report to this effect if there was no referent 
    ('Referenced object not found'). 
    <p/>This error is identified during structural validation of the Model.")
  (:report
   (lambda (c stream)
     (with-slots (object class slot) c
	(format stream "Object ~A, value not specified for mandatory attribute ~A.~A"
		(mofb:url-object-browser object) 
		(class-name class) 
		(closer-mop:slot-definition-name slot))))))

#+iface-http
(def-unique-errors mof-missing-mandatory (class slot) 
  (progn (declare-ignore class) "")
  (format nil "~A" (mofb:url-class-browser slot))
  (format nil " requires a value be specified. None was."))

#| This is probably useless. If there is no derivation, it will throw.
;;;---- id-num 3.5 ----------------------
(defcondition mof-missing-mandatory-but-derived (mof-warning)
  ((class :initarg :class)
   (slot :initarg :slot))
  (:id-num 3.5)
  (:title "Missing mandatory value (spec does not provide derivation)")
  (:documentation "A property of the object doesn't specify a value where one is required.")
  (:explanation 
   "The property of the object doesn't specify a value where, because of the defined 
    multiplicity of the property, one is required. <strong>However</strong>, the 
    specification declares that this value is to be derived, but doesn't provide
    the derivation. So it is not your fault (unless you helped to write the spec ;^).
    <p/>This error is identified during structural validation of the Model.")
  (:report
   (lambda (c stream)
     (with-slots (object class slot) c
	(format stream "Object ~A, value not specified for mandatory, but derived, attribute ~A.~A"
		(mofb:url-object-browser object) 
		(class-name class) 
		(closer-mop:slot-definition-name slot))))))

#+iface-http
(def-unique-errors mof-missing-mandatory-but-derived (class slot) 
  (progn (declare-ignore class) "")
  (format nil "~A" (mofb:url-class-browser slot))
  (format nil " requires a value be specified. None was."))
|#


;;;---- id-num 4 ----------------------
(defcondition mof-class-not-found (mof-warning)
  ((class-name :initarg :class-name))
  (:id-num 4)
  (:title "No class with name specified")
  (:documentation "No Class with the name specified was found in the model.")
  (:explanation
   "The read XMI file identified a class (either by xmi:type, or the name of the XML element)
    that does not name a class in any model within scope.
    <p/>This error is identified while the XMI file is being read.")
  (:report 
   (lambda (c stream) 
     (with-slots (class-name) c
	(format stream "~A is not a class in any model within scope." class-name)))))

#+iface-http
(def-unique-errors mof-class-not-found (class-name) 
  (format nil "Class <tt>~A</tt> not found." class-name))

;;;---- id-num 5 ----------------------
(defcondition mof-no-such-attr (mof-warning)
  ((class :initarg :class)
   (slot-name :initarg :slot-name)
   (useless))
  (:id-num 5)
  (:title "Property not found")
  (:documentation "The class of the object does not define the property specified.")
  (:explanation
   "The XMI defining an object appears to be naming a property of the object, that name
    appears as either the name of an XML attribute or the name of a child element. 
    But the class of this object does not define a property by that name. 
    <p/>This error is identified during instantiation of objects from the XMI exchange file.")
  (:report
   (lambda (c stream)
     (with-slots (class slot-name) c
       (format stream "~A does not have a property ~A." 
	       (mofb:url-class-browser class) slot-name)))))

#+iface-http
(def-unique-errors mof-no-such-attr (class slot-name) ()
  (format nil "~A does not have a property ~A." 
	  (mofb:url-class-browser class) slot-name))

;;;---- id-num 6 ----------------------
(defcondition mof-cannot-infer-type (mof-warning)
  ((class :initarg :class)
   (slot  :initarg :slot))
  (:id-num 6)
  (:title "Cannot infer class of object")
  (:documentation "The processor cannot infer the type implied.")
  (:explanation 
   "The XMI specification, clause 6.4.2, section 2g, states <em>If the class of the object cannot
    be determined unambiguously from the model, you must specify the class using the</em> 
    <tt>type</tt><em> attribute.</em> 
    In the situation being reported, <tt>xmi:type</tt> was not specified, so some inference
    of what is intended is required. 
    However, the spec doesn't elaborate on how one should determine the class. The approach 
    taken by the Validator is to consider the declared type of the property of the object 
    (the object triggering the error report). If that type has subtypes, then there is apparently
    no straightforward way to know which of those subtypes was intended. Thus the error report.
    <p/>The error is identified during instantiation of objects from the XMI. 
    The error might be better classified as an XMI error, but it is not so classified now.")
  (:report
   (lambda (c stream)
     (with-slots (class slot) c
	(format stream "Cannot infer type (XMI rule 2g) in ~A.~A" 
		(class-name class)
		(closer-mop:slot-definition-name slot))))))

#+iface-http
(def-unique-errors mof-cannot-infer-type (class slot) ()
  (progn (declare-ignore class) "") ;; POD!!!
  (format nil "The type of property ~A allows subclasses.<br/>"
	  (mofb:url-class-browser slot))
  (format nil "The intended class should have been specified."))

;;;---- id-num 7 ----------------------
(defcondition mof-violates-multiplicity (mof-warning)
  ((class :initarg :class)
   (slot :initarg :slot))
  (:id-num 7)
  (:title "Multiplicity violation")
  (:documentation "The value of a property violates the multiplicity constraint 
   of the property.")
  (:explanation  "The value of a property violates the multiplicity constraint 
   of the property. The required multiplicity (i.e. cardinality) is declared in 
   the UML metamodel. This error report is also produced when a value was 
   provided as a reference to an xmi:id, but the file did not contain the referent. 
   There will be an additional error report to this effect if there was no referent 
   ('Referenced object not found'). <p/>This error is reported in post-processing 
   of the Model.")
  (:report
   (lambda (c stream)
     (with-slots (object class slot) c
	 (format stream "The cardinality of property ~A is in violation of
                        the multiplicity constraint of this property in object. ~A"
		 (mofb:url-class-browser slot)
		 (mofb:url-object-browser object)
		 (if-bind (model (of-model class))
			  (if (member slot (derived-slots-no-fn model))
			      "<br/><strong>The spec does not provide a function to compute  
                                 this derived property!</strong>"
				"")
			  ""))))))

#+iface-http
(def-unique-errors mof-violates-multiplicity (class slot) 
  (progn (declare-ignore class) "") ;; POD!!!
  (format nil "The value of ~A violates the multiplicity of this property." 
	  (mofb:url-class-browser slot)))

;;;---- id-num 8 ----------------------
(defcondition mof-violates-type (mof-warning)
  ((class :initarg :class)
   (slot  :initarg :slot)
   (slot-range :initarg :slot-range)
   (value :initarg :value)
   (value-type :initarg :value-type))
  (:id-num 8)
  (:title "Type violation")
  (:documentation "The type of an object providing a property violates 
   the type constraint declared by the class having the property.")
  (:explanation 
   "The type of an object providing a property violates the type constraint  
    declared by the class having the property. That is, the value provided in 
    not of the type required. The required type is declared in the UML metamodel. 
    <p/>This error is reported in post-processing of the Model.")
  (:report
   (lambda (c stream)
     (with-slots (object class slot value slot-range) c
	(format stream "Object ~A, property ~A.~A value ~A is not a ~A."
		(mofb:url-object-browser object) 
		(class-name class)
		(closer-mop:slot-definition-name slot)
		value 
		slot-range)))))

;;; errs is a list of conditions for a given key value. 
;;; This is the key: (class-name attr-name attr-range value-type) 
;;; slot-range is a symbol
;;; The arguments to def-unique-errors are of 2 form 
;;;   1 - symbol which is both the slot on condition and the key component
;;;   2- (slot-on-condition form-on-slots-of-condition) where the slot-on-condition
;;;      is used in (with-slots (s-o-c) c just as in (1), but where the key value
;;;      in the hash-table attached to the session-value (e.g. 'mof-violates-type)
;;;      is the form provided by form-on-slots-on-condition. 
;;;      Thus below there is a slot 'class' and a key component associated is
;;;      (class-name class). 
#+iface-http
(def-unique-errors mof-violates-type (class           ;; This...
				      slot            ;; ...is..
				      slot-range      ;; ...a.. 
				      value-type)     ;; ...key. (cdr if applicable).
  (progn (declare-ignore value-type) (declare-ignore class) "") ;; POD!!!
  (format nil "Property ~A (declared type ~A) has value ~A."
	  ;; Confusing, but as it shows above, the value is the slot name, now we need the slot...
	  (mofb:url-class-browser slot)
	  (mofb:url-class-browser slot-range)
	  (mofb:pretty-html (slot-value (car errs) 'value)))
  ;; pod7 this really ought to be enum-p
  (if-bind (e-vals (enum-values slot-range))
      (format nil "<br/>~A is an enumeration with values ~{~A~^, ~}." 
	      (closer-mop:slot-definition-name slot-range) 
	      e-vals)
      ""))

(defmethod print-object ((obj mof-no-such-attr) stream)
  (with-slots (class slot-name) obj
     (format stream "#<mof-no-such-attr ~A.~A>" (class-name class) slot-name)))

;;;---- id-num 8.5 ----------------------
(defcondition mof-no-object-for-stereotyping (mof-warning)
  ()
  (:id-num 8.5)
  (:title "No object for stereotyping")
  (:documentation "The object to be extended by the stereotype, referenced by its xmi:id could not be found.")
  (:explanation
   "This error is reported when the system failed to find the object being extended
    by a stereotype included in the XMI. The object referenced through the 'base_ XMI attribute' 
    does not exist.")
  (:report
   (lambda (c stream)
     (declare (ignorable c))
     (format stream "The XMI element references a non-existent metaclass through the 'base_' attribute."))))

#+iface-http
(def-combine-errors mof-no-metaclass-for-stereotyping
  (format nil "No metaclass for stereotyping object."))


;;;---- id-num 8.6 ----------------------
(defcondition mof-invalid-sterotype-application (mof-warning)
  ((stereo-object :initarg :stereo-object))
  (:id-num 8.5)
  (:title "Invalid stereotype application")
  (:documentation "The object to be extended by the stereotype is not of a type that can be
   extended by the stereotype.")
  (:explanation
   "This error is reported when the a stereotype is applied to an object that is not of a type
    declared by the profile as valid for application of the stereotype.")
  (:report
   (lambda (c stream)
     (with-slots (object stereo-object) c
       (format stream "The stereotype ~A is not valid for type ~A."
	       (class-of stereo-object) (class-of object))))))

#+iface-http
(def-combine-errors mof-invalid-sterotype-application
  (format nil "Invalid stereotype application"))


;;;---- id-num 9 ----------------------
(defcondition mof-creates-abstract-class (mof-warning)
  ((class :initarg :class))
  (:id-num 9)
  (:title "Creation of abstract class")
  (:documentation "The XMI implies the creation of instances of an abstract class.")
  (:explanation
   "This error is reported when the XMI names a class, for instantiation, that is
    defined in the metamodel as abstract. <p/>This error is identified during instantiation
    of objects from the XMI exchange file.")
  (:report
   (lambda (c stream)
     (with-slots (class) c
	(format stream "The class ~A is abstract." (class-name class))))))

#+iface-http
(def-unique-errors mof-creates-abstract-class (class) ()
  (format nil "The class ~A is abstract." (mofb:url-class-browser class)))

;;;---- id-num 10 ----------------------
(defcondition ocl-violation (mof-warning)
  ((constraint :initarg :constraint :initform nil))
  (:id-num 10)
  (:title "OCL constraint violation")
  (:documentation "The evaluation of an OCL constraint against the object returned ocl:False.")
  (:explanation
   "The evaluation of an OCL constraint against the object identified returned ocl:False. 
    This is the error correctly reported when the OCL is valid but, in the manner defined
    by that OCL code, your model isn't. Identifying what it is about your exchange file
    that the the OCL is objecting to is a typical debugging exercise, and due to the 
    lack of debugging tools, can be hard to grasp. If you can't see the problem, and you 
    are part of the PlugFest, send a note to se-interop@nist.gov.
    <p/>
    Whether or not processors will behave 
    properly when faced with OCL constraint violations depends on the details of the constraint. 
    <p/>
    <strong>Note:</strong> Unfortunately, many of the constraints described in the 
    text of the specifications (particularly in SysML and UML Activities) have not been 
    coded in OCL. If we find it useful, we will write the relevant OCL.")
  (:report
   (lambda (c stream)
     (with-slots (object constraint) c
       (format stream "Evaluation of OCL Constraint ~A on object ~A returned ocl:False."
	       (mofb:url-ocl-operator constraint)
	       (mofb:url-object-browser object))))))

#+iface-http
(def-unique-errors ocl-violation (constraint) ()
  (format nil "The constraint ~A was violated."  
	  (mofb:url-ocl-operator constraint)))


;;;---- id-num 11 ----------------------
;;; This is a wrapper for more specific errors (of type ocl-error) found in ocl/conditions.
(defcondition ocl-execution-error (mof-warning)
  ((constraint :initarg :constraint :initform nil)
   (lisp-error :initarg :lisp-error :initform nil))
  (:id-num 11)
  (:title "OCL execution errors")
  (:documentation "There was an error while executing OCL code.")
  (:explanation 
   "There was an 'exceptional situation' (e.g. program exception) while evaluating OCL code.
    The source of this error may be a bug with the Validator, but it might also be due to a 
    bug in the metamodel's (or profile's) OCL code. It might even be due to a fault in the
    XMI exchange file being processed. (Every effort has been made to eliminate this last source.)
    Detailed explanation of these errors in not yet provided because the explanations are so various
    and can be complex. If you are really interested, ask se-interop@nist.gov.")
  (:report
   (lambda (c stream)
     (with-slots (object constraint lisp-error) c
	(format stream "Evaluation of OCL Constraint ~A:~A on object ~A produced exception ~A."
		(operation-class constraint) (operation-name constraint) object
		(cl-who:escape-string (format nil "~A" lisp-error)))))))

;;; pod7 new
;;;---- id-num 11.5 ----------------------
(defcondition ocl-error-calculating-derived (mof-warning)
  ((class-name :initarg :class-name :initform nil)
   (reader-name :initarg :reader-name :initform nil)
   (lisp-error :initarg :lisp-error :initform nil))
  (:id-num 11.5)
  (:title "OCL errors while evaluating derived attribute")
  (:documentation "There was an error while executing OCL that provides the value of a derived attribute.")
  (:explanation 
   "There was an 'exceptional situation' (e.g. program exception) while evaluating OCL code.
    The source of this error may be a bug with the Validator, but it might also be due to a 
    bug in the metamodel's (or profile's) OCL code. It might even be due to a fault in the
    XMI exchange file being processed. (Every effort has been made to eliminate this last source.)
    Detailed explanation of these errors in not yet provided because the explanations are so various
    and can be complex. If you are really interested, ask se-interop@nist.gov.")
  (:report
   (lambda (c stream)
     (with-slots (object class-name reader-name lisp-error) c
	(format stream "Evaluation of OCL derived attribute ~A.~A on object ~A produced exception ~A."
		class-name reader-name object
		(cl-who:escape-string (format nil "~A" lisp-error)))))))

;;; pod7 new
;;;---- id-num 11.6 ----------------------
(defcondition ocl-attempts-executing-absent-derived (mof-warning)
  ((class-name :initarg :class-name :initform nil)
   (attribute-name :initarg :attribute-name :initform nil))
  (:id-num 11.6)
  (:title "OCL errors due to missing derived attribute specifications")
  (:documentation "OCL code tried to evaluate a declared derived attribute for which derivation is absent.")
  (:explanation 
   "This is a bug in the spec (whatever spec defines the subject attribute). 
    The spec declared that the subject attribute is derived
    but didn't provide the OCL code whereby we could derive values.
    See the ChangeLog entry for 2006-12-09 
    <a href='/se-interop/plugfest/tools/changelog/'>here</a>.")
  (:report
   (lambda (c stream)
     (with-slots (#|podTT object|# class-name attribute-name) c
	(format stream "Evaluation of OCL code ~A.~A on object tilde-A: Derived attibute derivation is missing."
		class-name attribute-name #|object|#)))))

;;;---- id-num 13 ----------------------
(defcondition mof-duplicate-xmi-id (mof-warning)
  ((original :initarg :original)
   (xmi-id :initarg :xmi-id))
  (:id-num 13)
  (:title "Identical XMI attribute xmi:id used by multiple XML elements")
  (:documentation "The file contains two or more XML elements with identical xmi:id.")
  (:explanation "This error is reported when the file defines two or more XML elements 
    with identical xmi:id attributes. 
    <p/>The error is identified during instantiation  of objects from the XMI exchange file.")
  (:report
   (lambda (c stream)
     (with-slots (object original) c
	(format stream 
		"Identical XMI attribute xmi:id used by multiple XML elements. Original object: ~A, Duplicate: ~A"
		(mofb:url-object-browser original)
		(mofb:url-object-browser object))))))

#+iface-http
(def-unique-errors mof-duplicate-xmi-id (xmi-id) ()
  (format nil "At least two elements have XMI:id  '~A'" xmi-id))

;;;---- id-num 14 ----------------------
(defcondition mof-expected-primitive (mof-warning)
  ((expected :initarg :expected)
   (got :initarg :got))
  (:id-num 14)
  (:title "Expected a uml:PrimitiveType")
  (:documentation "The file contains two or more XML elements with identical xmi:id.")
  (:explanation "This error is reported when a uml:PrimitiveType was anticipated but not found.
    <p/>The error is identified during reading of the XMI.")
  (:report
   (lambda (c stream)
     (with-slots (expected got) c
	(format stream "Expected type ~A but got ~A" expected got)))))

#+iface-http
(def-combine-errors mof-expected-primitive
  (format nil "Expected a primitive type."))

;;;---- id-num 100 ----------------------
(defcondition xmi-excess-space (mof-warning)
  ((string :initarg :string))
  (:id-num 100)
  (:title "XMI attribute xmi:id references excessive space chars")
  (:documentation "A list of references specified by XMI encoding rule 2j uses 
   more than one space between references.")
  (:explanation "This error is reported when a list of references specified by XMI 
    encoding rule 2j uses more than one space between references.
    <p/>The error is identified during reading of the XMI.")
  (:report
   (lambda (c stream)
     (with-slots (string) c
	(format stream "Excess space between object references encoded by rule 2j: ~A" string)))))

;;;====================
;;; mof-errors
;;;====================
(defcondition mof-no-model (mof-error)
  ()
  (:title "No uml:Model element found")
  (:documentation "No uml:Model element can be found in the XMI file.")
  (:report
   (lambda (c stream)
     (declare (ignorable c))
     (format stream "No uml:Model element found in the file."))))

;;;====================
;;; tool-limitations
;;;====================


;;;====================
;;; Utilities
;;;====================

;;; POD I don't know where the definition of this is.
(defun escape-for-html (str) 
  (cl-who:escape-string str))