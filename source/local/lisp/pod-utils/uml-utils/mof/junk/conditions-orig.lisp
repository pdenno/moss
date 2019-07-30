
;;; Purpose: Defines conditions raised by XMI parsing, UML Validation and model-diff. 

(in-package :mofi)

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

;(defcondition xmi-warning (simple-warning) 
;  ()
;  (:documentation "Abstract condition. Superclass of others here."))

(defcondition tool-limitation (simple-warning) 
  ()
  (:documentation "Abstract condition. Reports on a limitation 
   of this validation tool's capabilities."))

#+iface-http
(defparameter *application-url-prefix* nil 
  "Set by the application to the prefix used in dispatching.")

#+iface-http
(defparameter *application-url-key-fn* nil
  "A function called to define (and possibly record) the parameter to the URL
   tracking an object")

#+iface-http
(defmacro def-unique-errors (type-name keys &body body)
  (let ((slots (mapcar #'(lambda (k) (if (atom k) k (car k))) keys))
	(key-converters (mapcar #'(lambda (k) (if (atom k) k (cadr k))) keys)))
    `(progn
      (defmethod unique-errors ((type (eql ',type-name)) conditions)
	"Populate a ht with errors where each ht value is a list of errors for a given key."
	(let ((unique-ht (make-hash-table :test #'equal)))
	  (loop for c across conditions
		when (typep c ',type-name) do 
		(with-slots ,slots  c
		  (push c (gethash (list ,@key-converters) unique-ht))))
	  (setf (tbnl:session-value ',type-name) unique-ht)
	unique-ht))
      (defmethod url-xmi-example ((type (eql ',type-name)) keys)
	"Return a URL to xmi-example. URL parameters are keys and type."
	(strcat
	 (format nil "<a href='~A/validator/xmi-example?key=~{~A~^|~}&type=~A'>"  
		 *application-url-prefix*
		 keys
		 ',type-name)
	 (format nil "View Instance 1</a>")))
      (defmethod condition-details ((type (eql ',type-name)) unique-ht &key)
	(if (> (hash-table-count unique-ht) 0)
	    (cl-who:with-html-output-to-string (stream)
	      (cl-who:htm 
	       (:h3 (format stream "~A (~A)" (get :title ',type-name)
			    (loop for v being the hash-value of unique-ht sum (length v))))
	       (:strong (format stream "There are ~A variations of this error:" 
				(hash-table-count unique-ht)))
	       (:br)
	       (loop for key being the hash-key of unique-ht using (hash-value errs)
		     do (dbind ,slots  key 
			  (format stream "<p/>~A instances of this:<br/>" (length errs))
			  (format stream "~A" (strcat ,@body))
			  (format stream "<br/>~A" (url-xmi-example type key)))
		     finally (return ""))))
	    "")))))

#+iface-http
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

(defgeneric pretty-html (obj)
  (:documentation "Return the object in htm printable form.")
  (:method ((obj string)) obj)
  (:method ((obj symbol)) (string obj))
  (:method ((obj mofi:mm-root-supertype)) 
	   (format nil "'...an instance of ~A'" 
		   (url-class-browser (class-name (class-of obj)))))
  (:method ((obj t)) obj))

;;;====================
;;; URLs
;;;====================
#+iface-http
(defun url-class-browser (class &key slot-name force-text)
  "Provide href anchored text for CLASS/CNAME or CLASS/CNAME.SLOT reference. CLASS/CNAME is
   either a standard-class or a symbol naming a class. 
   Don't send the symbol if it has angle brackets in it!"
  (let* ((cname (if (symbolp class) (string class) (class-name class)))
	 (mname (string (mofi:model-name (mofi:of-model (if (symbolp class) (find-class class) class)))))
	 (short-name (if-bind (cons-name (get 'mofi::cons-name cname)) (cdr cons-name) cname)))
    (if slot-name ; a class.slot, with location #slot (used in Validator, for example)
	(format nil "<a href='~A/class-view?class=~A&model=~A&open-slots=~A#~A'>~A.~A</a>"
		*application-url-prefix* short-name mname slot-name slot-name
		(cl-who:escape-string (or force-text (string cname)))
		slot-name)
	(format nil "<a href='~A/class-view?class=~A&model=~A'>~A</a>"
		*application-url-prefix*
		short-name mname (cl-who:escape-string (or force-text (string cname)))))))

#+iface-http
(defun url-property-button (class slot &key open-slots image object)
  "Provide an anchored image to open/close the property details.
    CLASS-NAME - a string or symbol naming the class.
    SLOT-NAME - a string or symbol naming the slot
    OPEN-SLOTS - a list of strings of other open slots
    IMAGE - either :open or :close
    OBJECT - a 'VOBJ' object key.
    -- Note that image html doesn't look like xml. (Works on firefox, but not IE)."
  (let ((img (case image 
	       (:open  (format nil "<img src='~A/image/down-arrow.png'>" *application-url-prefix*))
	       (:close (format nil "<img src='~A/image/right-arrow.png'>" *application-url-prefix*))))
	(class-name (class-name class))
	(slot-name (closer-mop:slot-definition-name slot))
	(model-name (mofi:model-name (mofi:of-model class))))
    (if object 
	(format nil "<a href='~A/object-view?obj-key=~A&model=~A&open-slots=~{~A~^|~}#~A' name='~A'>~A</a>" 
		*application-url-prefix* object model-name open-slots slot-name slot-name img)
	(format nil "<a href='~A/class-view?class=~A&model=~A&open-slots=~{~A~^|~}#~A' name='~A'>~A</a>" 
		*application-url-prefix* class-name model-name open-slots slot-name slot-name img))))

#+iface-http
(defun url-object-browser (object)
  "Register the OBJECT with the session-vo, and return a URL (string) to the object viewer."
  (format nil "<a href='~A'>~A</a>"
	  (format nil "~A/object-view?obj-key=~A" *application-url-prefix* 
		  (funcall *application-url-key-fn* object))
	  (cl-who:escape-string (format nil "~A" object))))

#+iface-http
(defun url-ocl-operator (class-name op-name)
  "Return anchored text for a CLASS.OPERATOR() reference."
  (format nil "<a href='~A/class-view?class=~A&operator=~A#~A'>~A.~A()</a>" 
	  *application-url-prefix* class-name op-name op-name class-name op-name))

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

(defgeneric relevant-xmi (condition))

(defmethod relevant-xmi ((c t))
  "Return the chunk of html describing the xmi implicated in condition C.
   The condition must specify a value for either elem or obj."
  (with-slots ((elem mofi::elem) (obj mofi::object)) c
     (let ((xqdm:*default-namespaces* 
	    (append xqdm:*default-namespaces*
		    `(("uml" . ,(xqdm:find-namespace "http://schema.omg.org/spec/UML/2.0"))
		      ("xmi" . ,(xqdm:find-namespace "http://schema.omg.org/spec/XMI/2.1")))))
	   (textlen (if-bind (len (safe-get-parameter "text-length"))
			     (read-from-string len) 
			     512)))
       (if-bind (elem (or elem (mofi:%source-elem obj)))
	 (let ((my-out (make-string-output-stream))
	       (*print-pretty* t))
	     (xmlp:write-node elem my-out)
	     (let* ((str (get-output-stream-string my-out))
		    (len (length str)))
	       (pretty-xmi
		(if (> len textlen) 
		    (strcat (escape-for-html (subseq str 0 textlen))
			    (url-relevant-xmi (* textlen 4)))
		    (escape-for-html str)))))
	 ""))))


;;;====================
;;; mof-warnings
;;;====================
;;;---- id-num 1 ----------------------
(defcondition mof-object-ref-not-found (mof-warning)
  ((xmi-idref :initarg :xmi-idref)
   (class-name :initarg :class-name)
   (attr-name :initarg :attr-name))
  (:id-num 1)
  (:title "Referenced object not found")
  (:documentation "A object referenced (as xmi:idref) was not found in the file.")
  (:explanation
   "An object, in reference to one of its properties, names a referent
    that was not provided in the exchange file. The referent should have been 
    identified in the XMI by an xmi:id (the xmi:id named in the property of the
    object). <p/>This error is reported in post-processing of the Model.")
  (:report
   (lambda (c stream)
     (with-slots (xmi-idref class-name attr-name) c
	(format stream "~A.~A references a non-existent xmi:id ~A" 
		class-name attr-name xmi-idref)))))


;;;---- id-num 1.12 ----------------------
(defcondition mof-unresolvable-uri (mof-warning)
  ((xmi-href :initarg :xmi-href :initform nil))
  (:id-num 1.12)
  (:title "Unresolved URI used for object identification")
  (:documentation "The XMI uses a URI the Validator cannot resolve")
  (:explanation 
   "XMI allows reference to objects defined in external files. Reference to these
    objects is provided by URIs. This method of reference would typically be
    used to refer to the standard UML Stereotypes, objects in a Profile, 
    or in the case that the test data is a meta-model, UML itself. 
    Standard URIs are associated with the aforementioned specifications. The URI used
    in the case where this error was signaled was not a standard URI known to
    the Validator. In fact, in a concession to get things rolling, the Validator
    handles some external references from Eclipse. But the URI reference was not one of those either. 
    Currently allowed are:
    <ul>
     <li>Infrastructure.uml#whatever</li>
     <li>Superstructure.uml#whatever</li>
     <li>platform:/resource/org.eclipse.uml2.uml/model/Superstructure.uml#whatever</li>
     <li>platform:/resource/org.eclipse.uml2.uml/model/Infrastructure.uml#whatever</li>
    </ul>
    Where <em>whatever</em> is the xmi:id of some object in the model referenced by the URI.
    <p/> 
    In the future we will allow the exchange to 'bundle' files. The bundle
    may include additional files that could be referenced by non-standard URIs. 
    A best practice for referencing using XMI hrefs is actively being defined in 
    the PlugFest. Soon, you'll be able to check the <em>Best Practices for SysML Interoperability</em> 
    document for further information.")
  (:report
   (lambda (c stream)
     (with-slots (object xmi-href) c
       (declare (ignorable object))
	(format stream "Object detail of ~A is provided through unresolved URI: ~A."
		(url-object-browser object) xmi-href)))))

#+iface-http
(def-combine-errors mof-unresolvable-uri
  (format nil "Object detail is provided through an unresolved URI reference."))

;;;---- id-num 2 ----------------------
(defcondition mof-set-values-not-unique (mof-warning)
  ((set :initarg :set :initform nil)
   (class-name :initarg :class-name :initform nil)
   (attr-name :initarg :attr-name :initform nil))
  (:id-num 2)
  (:title "Set members not unique")
  (:documentation "The members of a Set are not unique.")
  (:explanation
   "The Model, or some OCL that was executed against it, created an ocl:Collection of
    type ocl:Set that has at least two identical members.")
  (:report
   (lambda (c stream)
     (with-slots (object class-name attr-name set) c
       (declare (ignorable set object))
	(format stream "The Collection ~A, declared to be a Set, and found in ~A.~A (object ~A), has non-unique members."
		(url-object-browser set)
		class-name attr-name
		(url-object-browser object))))))

#+iface-http
(def-unique-errors mof-set-values-not-unique (class-name attr-name) ()
  (format nil "The member of the declared Set ~A are not unique."
	  (url-class-browser class-name :slot-name attr-name)))

;;;---- id-num 3 ----------------------
(defcondition mof-missing-mandatory (mof-warning)
  ((class-name :initarg :class-name)
   (attr-name :initarg :attr-name))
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
     (with-slots (object class-name attr-name) c
       (declare (ignorable object))
	(format stream "Object ~A, value not specified for mandatory attribute ~A.~A"
		(url-object-browser object) class-name attr-name)))))

#+iface-http
(def-unique-errors mof-missing-mandatory (class-name attr-name) 
  (format nil "~A" (url-class-browser class-name :slot-name attr-name))
  (format nil " requires a value be specified. None was."))

;;;---- id-num 4 ----------------------
(defcondition mof-class-not-found (mof-warning)
  ((class :initarg :class))
  (:id-num 4)
  (:title "No class with name specified")
  (:documentation "No UML L3 class exists with the name specified.")
  (:explanation
   "The read XMI file identified a class (either by xmi:type, or the name of the XML element)
    that does not name a class in the UML metamodel nor in the SysML profile. 
    <p/>This error is identified while the XMI file is being read.")
  (:report 
   (lambda (c stream) 
     (with-slots (class) c
	(format stream "~A is not a UML L3 class." class)))))

#+iface-http
(def-unique-errors mof-class-not-found (class) 
  (format nil "Class <tt>~A</tt> not found." class))

;;;---- id-num 5 ----------------------
(defcondition mof-no-such-attr (mof-warning)
  ((class :initarg :class)
   (attr :initarg :attr)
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
     (with-slots (class attr) c
       (declare (ignorable class))
	(format stream "~A does not have a property ~A." 
		 (url-class-browser class) attr)))))

#+iface-http
(def-unique-errors mof-no-such-attr ((class (class-name class)) attr) ()
  (format nil "~A does not have a property ~A." 
	  (url-class-browser class) attr))

;;;---- id-num 6 ----------------------
(defcondition mof-cannot-infer-type (mof-warning)
  ((class-name :initarg :class-name)
   (attr-name :initarg :attr-name))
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
     (with-slots (class-name attr-name) c
	(format stream "Cannot infer type (XMI rule 2g) in ~A.~A" class-name attr-name)))))

#+iface-http
(def-unique-errors mof-cannot-infer-type (class-name attr-name) ()
  (format nil "The type of property ~A allows subclasses.<br/>"
	  (url-class-browser class-name :slot-name attr-name))
  (format nil "The intended class should have been specified."))

;;;---- id-num 7 ----------------------
(defcondition mof-violates-multiplicity (mof-warning)
  ((class-name :initarg :class-name)
   (attr-name :initarg :attr-name))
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
     (with-slots (object class-name attr-name) c
       (declare (ignorable object))
	 (format stream "The cardinality of property ~A is in violation of
                        the multiplicity constraint of this property in object. ~A"
		 (url-class-browser class-name :slot-name attr-name)
		 (url-object-browser object)
		 (if (symbolp class-name)
		   (if-bind (model (find-model :name (package-name (symbol-package class-name))))
			    (if (member (list class-name attr-name)						      
					(derived-slots-with-absent-derivations model)
					:test #'equal)
				"<br/><strong>The spec does not provide a function to compute  
                                 this derived property!</strong>"
				"")
			    "")
		   ""))))))

#+iface-http
(def-unique-errors mof-violates-multiplicity (class-name attr-name) 
  (format nil "The value of ~A violates the multiplicity of this property." 
	  (url-class-browser class-name :slot-name attr-name)))

;;;---- id-num 8 ----------------------
(defcondition mof-violates-type (mof-warning)
  ((class-name :initarg :class-name)
   (attr-name :initarg :attr-name)
   (attr-range :initarg :attr-range)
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
     (with-slots (object class-name attr-name value attr-range) c
       (declare (ignorable object))
	(format stream "Object ~A, slot ~A.~A value ~A is not a ~A."
		(url-object-browser object) class-name attr-name value attr-range)))))

;;; errs is a list of conditions for a given key value. 
;;; This is the key: (class-name attr-name attr-range value-type) 
#+iface-http
(def-unique-errors mof-violates-type (class-name attr-name attr-range value-type) 
  (progn (identity value-type) "") ;; POD!!!
  (format nil "Property ~A (declared type ~A) has value ~A."
	  (url-class-browser class-name :slot-name attr-name) 
	  (url-class-browser attr-range)
	  (pretty-html (slot-value (car errs) 'value)))
  (if-bind (e-vals (enum-values (find-class attr-range)))
      (format nil "<br/>~A is an enumeration with values ~{~A~^, ~}." attr-range e-vals)
      ""))

(defmethod print-object ((obj mof-no-such-attr) stream)
  (with-slots (class attr) obj
     (format stream "#<mof-no-such-attr ~A.~A>" (class-name class) attr)))

;;;---- id-num 8.5 ----------------------
(defcondition mof-no-proxy-for-stereotyping (mof-warning)
  ((class-name :initarg :class-name))
  (:id-num 8.5)
  (:title "No proxy for stereotyping")
  (:documentation "The 'base_' object to be sterotyped could not be found in the XMI.")
  (:explanation
   "This error is reported when the XMI includes an element stereotyping another object
    (the 'proxy') but this other object, referenced through the 'base_ attribute', does
    not exist. There should have been an object with an xmi:id the same as the value of
    the base_ attribute.")
  (:report
   (lambda (c stream)
     (declare (ignorable c))
     (format stream "The XMI element references a non-existent proxy through the 'base_' attribute."))))

;;;---- id-num 9 ----------------------
(defcondition mof-creates-abstract-class (mof-warning)
  ((class-name :initarg :class-name))
  (:id-num 9)
  (:title "Creation of abstract class")
  (:documentation "The XMI implies the creation of instances of an abstract class.")
  (:explanation
   "This error is reported when the XMI names a class, for instantiation, that is
    defined in the metamodel as abstract. <p/>This error is identified during instantiation
    of objects from the XMI exchange file.")
  (:report
   (lambda (c stream)
     (with-slots (class-name) c
	(format stream "The class ~A is abstract." class-name)))))

#+iface-http
(def-unique-errors mof-creates-abstract-class (class-name) ()
  (format nil "The class ~A is abstract." (url-class-browser class-name)))

;;;---- id-num 10 ----------------------
(defcondition ocl-violation (mof-warning)
  ((class-name :initarg :class-name :initform nil)
   (constraint-name :initarg :constraint-name :initform nil))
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
    <strong>A note about interoperability:</strong> Whether or not processors will behave 
    properly when faced with OCL constraint violations depends on the details of the constraint. 
    <p/>
    <strong>Note:</strong> Unfortunately, many of the constraints called out in the 
    text of the specifications (particularly in SysML and UML Activities) have not been 
    coded in OCL. If we find it useful, we will write the relevant OCL.")
  (:report
   (lambda (c stream)
     (with-slots (object class-name constraint-name) c
       (declare (ignorable class-name constraint-name object))
	(format stream "Evaluation of OCL Constraint ~A on object ~A returned ocl:False."
		;; POD 2007-03-16 I don't know why the string-downcase stuff became necessary.
		;; (and its not a good thing). 
		(url-ocl-operator class-name (string-downcase (string constraint-name)))
		(url-object-browser object)
		)))))

#+iface-http
(def-unique-errors ocl-violation (class-name constraint-name) ()
  (format nil "The constraint ~A was violated."  ;; POD 2007-03016 string crap became necessary. Why???
	  (url-ocl-operator class-name (string-downcase (string constraint-name)))))


;;;---- id-num 11 ----------------------
;;; This is a wrapper for more specific errors (of type ocl-error) found in ocl/conditions.
(defcondition ocl-execution-error (mof-warning)
  ((class-name :initarg :class-name :initform nil)
   (constraint-name :initarg :constraint-name :initform nil)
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
     (with-slots (object class-name constraint-name lisp-error) c
	(format stream "Evaluation of OCL Constraint ~A:~A on object ~A produced exception ~A."
		class-name constraint-name object
		(cl-who:escape-string (format nil "~A" lisp-error)))))))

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
       (declare (ignorable object original))
	(format stream 
		"Identical XMI attribute xmi:id used by multiple XML elements. Original object: ~A, Duplicate: ~A"
		(url-object-browser original)
		(url-object-browser object))))))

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




   








   