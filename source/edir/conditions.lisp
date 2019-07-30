
;;; Purpose: Condition definitions (in the form of the uml-utils/conditions) 

(in-package :edir)


(defcondition edi-error (error) 
  ()
  (:documentation "Abstract condition. Superclass of others here."))

(defcondition edi-warning (simple-warning) 
  ((object :initarg :object :initform nil)
   (elem :initarg :elem :initform nil))
  (:documentation "Abstract condition. Superclass of others here."))

(defmethod print-object ((obj edi-warning) stream)
  (with-slots (object) obj
    (if (typep object 'mn-segment)
	(format stream "#<~A (~A)>" 
		(class-name (class-of obj))
		(line-number object))
	(call-next-method))))

;;; POD only because of 'mof-warning --> edi-warning is this 
(defmethod validation-details ((warning-type (eql 'edi-warning)) conditions)
  "Generate the detailed html string for the condition type, WARNING-TYPE."
  (if-bind (errs (remove-if (complement #'(lambda (c) (typep c 'edi-warning))) conditions))
    (apply 
     #'concatenate 'string 
     (mapcar #'(lambda (ctype) 
		 (let ((type (class-name ctype)))
		   (condition-details type (unique-errors type errs))))
	     (closer-mop:class-direct-subclasses (find-class warning-type))))
    ""))


;;;========================
;;; edi-warnings types
;;;========================
;;;---- id-num 1 ----------------------   
(defcondition edi-no-match-on-qualifications (edi-warning)
  ((considered :initarg :considered :initform nil))
  (:id-num 1)
  (:title "Segment does not match a MOSS role")
  (:documentation "The processor could not match the segment with a MOSS role.")
  (:explanation
   "While reading the message, the processor could not match the reported segment to
    any MOSS role. 
    <p/>Segments are matched to MOSS roles (<em>Column B</em> of the <em>MOSS Data Matrix</em>)
    by qualifications constraining their interpretation. For example, a NAD segment with a 3035 
    element value of 'BY' qualifies for playing the 'Buyer' role and nothing else. The roles
    and corresponding values required for the segment being reported are described in the 
    <em>MOSS Data Matrix</em>, columns <em>Segment Group Qualifiers</em> and <em>Instance Qualifiers</em>.
    <p/>
    It may be the case that an earlier error placed the processor into a segment group of 
    the MIG that does not contain a segment such as the one being reported. 
    <p/>This condition is not necessarily severe. It may be the case that the 
    message simply contains information beyond what is specified by MOSS.
    <p/>The warning is generated during message post-processing.")
  (:report
   (lambda (c stream)
     (with-slots (object considered) c
	(format stream "While reading the ~A segment, the segment does not qualify for any MOSS role.<br/>
                        Roles considered were: <ul>~{<li>~A</li>~}</ul>"
		(ordinal (line-number object))
		(if considered 
		    (mapcar #'readers::object-name considered)
		    '("None -- Nothing was applicable.")))))))

(def-combine-errors edi-no-match-on-qualifications
  (format nil "The segment does not qualify for any MOSS role."))

;;;---- id-num 2 ----------------------   
(defcondition edi-no-mapping-for-value (edi-warning)
  ((mn-de :initarg :mn-de :initform nil))
  (:id-num 2)
  (:title "Data value does not match a MOSS Property")
  (:documentation "The processor could not match a MOSS Property.")
  (:explanation
   "While reading the message, the processor could not match the reported data value
    with a property of the segment it was mapping.
    <p/>
    It may simply be the case that the message carries additional data, not corresponding
    to any MOSS Property. This, of course, is not a serious problem. However, if instead the
    subject data value was intended to provide a MOSS Property, then it was not encoded
    into the segment correctly.")
  (:report
   (lambda (c stream)
     (with-slots (object mn-de) c
	(format stream "While reading the ~A segment, ~A,<br/>position ~A (the value <tt>'~A'</tt>) 
                        does not map to a MOSS Property."
		(ordinal (line-number object))
		(mn-segment-string object)
		(with-slots (pos-in-seg pos-in-celem) mn-de
		  (if (typep mn-de 'cp-mn-de)
		      (format nil "(~A:~A)" pos-in-seg pos-in-celem)
		      (format nil "(~A)" pos-in-seg)))
		(mn-de-val mn-de))))))

(def-combine-errors edi-no-mapping-for-value
  (format nil "A data value of the segment is not a MOSS Property."))

;;;---- id-num 3 ----------------------   
(defcondition edi-exceed-field-length (edi-warning)
  ((property :initarg :property)
   (max-allowed :initarg :max-allowed)
   (elem-name :initarg :elem-name)
   (object :initarg :object))
  (:id-num 3)
  (:title "String length exceeds that allowed by the TDED element")
  (:documentation "Data value exceeds TDED element maximum length.")
  (:explanation
   "During conformance checking, the text field of the reported MOSS property
    was longer than the maximum length allowed for the UNTDED element.")
  (:report
   (lambda (c stream)
     (with-slots (property max-allowed elem-name) c
	(format stream "The value specified for MOSS Property ~A <br/>(value <tt>'~A'</tt>)<br/> exceeds the 
                        maximum field length allowed for the TDED element ~A (max length ~A)."
		(class-name (class-of property))
		(edi:%value property)
		(views:url-tded-elem elem-name)
		max-allowed)))))

(def-combine-errors edi-exceed-field-length
  "The field length of the property exceeds the maximum allowed.")

;;;---- id-num 4 ----------------------   
(defcondition edi-numeric-expected (edi-warning)
  ((property :initarg :property)
   (elem-name :initarg :elem-name)
   (object :initarg :object))
  (:id-num 4)
  (:title "Value provided for TDED element is not numeric")
  (:documentation "The TDED element encoding the MOSS Property must be a numeric.")
  (:explanation
   "During conformance checking, the UNTDED element encoding this MOSS Property requires a numeric value.
    The string provided could not be interpreted as a numeric value.")
  (:report
   (lambda (c stream)
     (with-slots (property elem-name) c
	(format stream "The value specified for MOSS Property ~A <br/>(value <tt>'~A'</tt>)<br/> is 
                        not numeric, as required by the TDED element ~A."
		(class-name (class-of property))
		(edi:%value property)
		(views:url-tded-elem elem-name))))))

(def-combine-errors edi-numeric-expected
  "Expected a numeric value.")


;;;---- id-num 5 ----------------------
(defcondition edi-no-match-on-tag (edi-warning)
  ((tag :initarg :tag))
  (:id-num 5)
  (:title "No match on segment tag")
  (:documentation "The processor could not find a MIG segment matching the tag read.")
  (:explanation
   "While reading the message, the processor could not find a MOSS property
    that uses the segment tag of the segment being reported. It may be the case that this 
    segment tag is not used in the MIG at all, or it may be that an earlier error
    placed the processor into a segment group of the MIG that does not contain
    a segment with this tag. 
    <p/>This condition is not necessarily severe. It may be the case that the 
    message simply contains information beyond what is specified by MOSS.
    <p/>The warning is generated during message post-processing.")
  (:report
   (lambda (c stream)
     (with-slots (object) c
	(format stream "While reading at segment ~A, tag ~A does not match any expected."
		(line-number object)  (mn-tag object))))))

;(def-combine-errors edi-no-match-on-tag
;  (format nil "Tag does not match any expected."))

(def-unique-errors edi-no-match-on-tag (tag) 
  (format nil "Tag ~A does not match any expected." tag))

;;;---- id-num 20 ----------------------   
;;; This is IFDEFed out because it only occurs when the DM has a bug.
#-:mexico.exe
(defcondition edi-ambiguity-in-instance-qualification (edi-warning)
  ((considered :initarg :considered :initform nil))
  (:id-num 20)
  (:title "Segment matches more than one MOSS role")
  (:documentation "The processor could not uniquely match the segment with a MOSS role.")
  (:explanation
   "While reading the message, the processor could not uniquely match the reported segment to
    any MOSS role. No MOSS property was instantiated by the segment. 
    <p/>Segments are matched to MOSS roles (<em>Column B</em> of the <em>MOSS Data Matrix</em>)
    by qualifications constraining their interpretation. For example, an RFF segment with a 1153
    element value of 'ON' qualifies as the 'Order Reference Number' and nothing else. The roles
    and corresponding values required for the segment being reported are described in the 
    <em>MOSS Data Matrix</em>, columns <em>Segment Group Qualifiers</em> and <em>Instance Qualifiers</em>.
    <p/>
    The condition may be due to an error in the MOSS Data Matrix.
    <p/>
    It may be the case that an earlier error placed the processor into a segment group of 
    the MIG that does not contain a segment such as the one being reported. 
    <p/>This condition is not necessarily severe. It may be the case that the 
    message simply contains information beyond what is specified by MOSS.
    <p/>The warning is generated during message post-processing.")
  (:report
   (lambda (c stream)
     (with-slots (object considered) c
	(format stream "While reading the ~A segment, the segment matched qualifications of 
                        multiple MOSS roles:<br/>
                        Roles matching the reported segment are: <ul>~{<li>~A</li>~}</ul>"
		(ordinal (line-number object))
		(mapcar #'readers::object-name considered))))))

#-:mexico.exe
(def-combine-errors edi-ambiguity-in-instance-qualification
  (format nil "The segment matches muliple MOSS roles."))








