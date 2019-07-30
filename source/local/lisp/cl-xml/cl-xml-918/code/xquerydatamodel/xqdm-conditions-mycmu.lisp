;;; -*- Mode: lisp; Syntax: ansi-common-lisp; Base: 10; Package: xml-query-data-model; -*-

#|
<DOCUMENTATION>
 <DESCRIPTION>
  this file declares the conditions which denote deviation from the
  well-formedness, validity, and namespace constraints descirbed in the
  respective specification.
  <p>
  the conditions are defined here together with check-methods. the checks are
  triggered during class instantiation via :after methods which are also
  defined here. checks during model operations and parsing are triggered
  elsewhere.</p>
  </DESCRIPTION>
 <COPYRIGHT YEAR='2001' AUTHOR='james adam anderson' MARK='(C)'
            href='file://xml/sysdcl.lisp' />
 <CHRONOLOGY>
  <DELTA DATE='20010318' AUTHOR='JAA'>
   factoer out as a distinct file.</DELTA>
  <DELTA DATE='20010623'>WFC: Version Match</DELTA>
  <DELTA DATE='20010918'>report and properties corrected  for |WFC: Parsed Entity|
   and |VC: Name Token|.</DELTA>
  <DELTA DATE='20020115'>reorganized conditions to use an explicit report function
   in order to allow call-next-method (cf. LispWorks)</DELTA>
  </CHRONOLOGY>
 </DOCUMENTATION>
|#

(in-package "XQDM")

#+:CMU(export '(cmu-make-condition))

#-:CMU
(defmacro with-condition-slots (slot-names object &body body)
  `(with-slots ,slot-names ,object ,@body))

(defGeneric report-xml-condition (condition stream)
  (:method ((condition error) (stream t))
    (format stream "xml error: ~a.~%" (type-of condition))))

;;
;;
;; abstract conditions

(define-condition xml-error (error) ()
  (:report report-xml-condition :initarg :report))

(defMethod report-xml-condition
           ((condition xml-error) stream)
  (call-next-method)
  (let ((string (condition-format-string condition)))
    (when  (boundp 'bnfp::*atn-input)
      (fresh-line stream)
      (format stream "while processing xml stream ~s."
              (parse-state bnfp::*atn-input)))
    (when string
      (fresh-line stream)
      (apply #'format stream string
             (condition-format-arguments condition)))))

(define-condition simple-xml-error (xml-error terminal-parse-error)
  ((format-string :initform nil :initarg :format-string :reader cond-format-string)
   (format-arguments :initform nil :initarg :format-arguments :reader cond-format-arguments)))

(define-condition wellformedness-error (xml-error terminal-parse-error) () )

(define-condition wellformedness-cerror (xml-error continuable-parse-error) () )

(define-condition namespace-error (xml-error continuable-parse-error)
  ((name :initform nil :initarg :name :reader cond-name)))

(define-condition validity-error (xml-error continuable-parse-error) ())

(define-condition internal-xml-error (simple-xml-error) ())

(define-condition document-model-error (simple-xml-error) ())

(define-condition xml-eof-error (simple-xml-error parse-eof-error) ())

(define-condition production-error (wellformedness-error)
  ((name :reader cond-name)))
(defMethod report-xml-condition
           ((condition production-error) stream)
  (with-condition-slots (cond-name) condition
    (let ((production (get cond-name :production)))
      (call-next-method)
      (fresh-line stream)
      (print-xml-error-message condition stream
                               "production failed~@[: ~s~]."
                               production cond-name))))

;;; POD condition-result and condition-document are not used anyway...
(define-condition incomplete-parse (wellformedness-error)
  ((result :initarg :result :initform nil :reader cond-result)
   (document :initarg :document :initform nil :reader cond-document)))

(defMethod report-xml-condition
           ((condition incomplete-parse) stream)
  (format t "...original problem ~%")
  (with-condition-slots (cond-result) condition ; pod original problem
    (call-next-method)
    (print-xml-error-message condition stream
                             "incomplete parse~@[: result ~s~]."
                             cond-result)))

(defMethod print-xml-error-message :around ((condition xml-error) stream format &rest args)
  (declare (ignore args))
  (call-next-method))

(defMethod print-xml-error-message ((condition xml-error) stream format &rest args)
  (fresh-line stream)
  (format stream "[~a] : " (type-of condition))
  (apply #'format stream format args))

(defGeneric xml-error (condition &rest args)
  (:documentation
   "distinguish error handling for terminal/continuable/validity error.
    allow as specification<ul>
    <li>a symbol with args, which generates the respective condition instance,</li>
    <li>a condition with args, which initializes the condition</li>
    <li>a condition, which uses it as is</li>
    </ul>")
  (:method ((condition null) &key &allow-other-keys)
           ; error is ignored
           nil)
  (:method ((condition symbol) &rest args)
           (declare (dynamic-extent args))
           (apply #'xml-error
                  #-:CMU(allocate-instance (find-class condition))
                  #+:CMU(cmu-make-condition condition args)
                  args))
  (:method ((condition error)  &rest args)
           (when args (setf condition (apply #'initialize-instance condition args)))
           (error condition))
  (:method ((condition terminal-parse-error) &rest args)
           (when args (setf condition (apply #'initialize-instance condition args)))
           (setf user::*zippy* condition)
           (error condition)
           )
  (:method ((condition continuable-parse-error) &rest args)
           (when args (setf condition (apply #'initialize-instance condition args)))
           (apply #'cerror (condition-continue-format-string condition)
                  condition (condition-continue-format-arguments condition)))
  (:method ((condition validity-error) &rest args)
           (when (validate? *document*) (apply #'call-next-method condition args)))
  (:method ((message string) &rest args)
           (xml-error 'internal-xml-error
                      :format-string message :format-arguments args)))

#+:CMU
(defun cmu-make-condition (type &optional args) ; pod I have no idea why &optional is necessary, but it is.
  (apply #'initialize-instance (make-condition type) args))
  
(defun xml-eof-error (&rest args)
  (apply #'xml-error 'xml-eof-error args))

(defGeneric xml-warn (datum &rest args)
  (:method ((format-string string) &rest args)
           (apply #'warn format-string args)
           (when (boundp 'bnfp::*atn-input)
             (fresh-line *error-output*)
             (format *error-output* "while processing xml stream ~a."
                     (parse-state bnfp::*atn-input)))))

;;
;;
;; condition definition macros

(defMacro defException
          ((name kind) super slots &rest options
           &aux (checks (remove :check options :test-not #'eq :key #'first))
           (report (find :report options :key #'first))
           (c-name (intern (concatenate 'string (string kind) ": " (string name))))
           (f-name (intern (concatenate 'string "XML-ERROR-" (string c-name)))))
  (when report (setf options (remove report options)
                     report (rest (second report))))
  (when checks (setf options (set-difference options checks)))
  `(progn (eval-when (:compile-toplevel :load-toplevel :execute)
            (export '(,c-name ,f-name)))
          (define-condition ,c-name ,super ,slots
            ,@options)
          (defParameter ,c-name ',c-name)
          (defun ,f-name (&rest args)
            (apply #'xml-error ,c-name args))
          ,@(when report
              (destructuring-bind ((name stream &rest parms) &rest body)
                                  report
                `((defMethod report-xml-condition ((,name ,c-name) ,stream ,@parms)
                    (format t "report-xml-condition (~S (macro))...~%" ,c-name)
                    ,@body))))
          ,@(mapcar #'(lambda (check)
                        (destructuring-bind ((condition instance
                                                        &rest parameter-list)
                                             &rest body)
                                            (rest (second check))
                          `(defMethod check-constraint
                                      (,(if (symbolp condition)
                                          `(,condition ,c-name)
                                          condition)
                                       ,instance
                                       ,@parameter-list)
                             ,@body)))
                    checks)))

(defMacro defWFC (name &optional super slots &rest options)
  `(defException (,name "WFC") ,(or super '(wellformedness-error))
     ,slots
     ,@options))

(defMacro defWFCProduction (name &optional super slots &rest options)
  `(defException (,(format nil "[~a]" name) "WFC") ,(or super '(production-error))
     ((name :initform ',(intern name) :allocation :class :reader cond-name)
      ,@slots)
     ,@options))

(defMacro defNSC (name &optional super slots &rest options)
  `(defException (,name "NSC") ,(or super '(namespace-error))
     ,slots
     ,@options))
  
(defMacro defVC (name &optional super slots &rest options)
  `(defException (,name "VC") ,(or super '(validity-error))
     ,slots
     ,@options))

(defMacro defDMC (name &optional super slots &rest options)
  `(defException (,name "DMC") ,(or super '(document-model-error))
     ,slots
     ,@options))


#+CCL
(progn
  (pushnew '(defWFC . 2) *FRED-SPECIAL-INDENT-ALIST* :key #'first)
  (pushnew '(defNSC . 2) *FRED-SPECIAL-INDENT-ALIST* :key #'first)
  (pushnew '(defVC . 2) *FRED-SPECIAL-INDENT-ALIST* :key #'first)
  nil)
;(setf (rest (assoc 'define-condition  *FRED-SPECIAL-INDENT-ALIST*)) 2)


;;
;;
;; 

(defGeneric check-constraint (constraint-condition instance)
  (:method ((constraint null) (instance t)) nil)
  (:method ((constraint symbol) (instance t))
           ;; generate an instance for a constraint name
           (check-constraint (allocate-instance (find-class constraint)) instance))
  (:method ((constraint t) (instance t))
           (warn "constraint does not apply to instance: ~s: ~s."
                 constraint instance))
  (:documentation
   "collects the condition/instance related constraints in a single function.
    implementations are provided for the initial values for the respective conditions.
    a method for the <code>NULL</code> case serves, where a condition has been rebound
    to <code>NIL</code>, to disable the constraint."))

;;
;;
;; concrete conditions

(define-condition parse-context-error (wellformedness-error)
  ((context :initarg :context :initform nil :reader cond-context)))


(defVC "Attribute Default Legal" )

(defVC "Attribute Value Type" )

(defVC "Attribute Declared" )

(defWFC "Byte Order Mark" ()
  ((data :initarg :data :initform nil :reader cond-data))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-data) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "illegal byte order mark: ~s." cond-data)))))

(defNSC "CDATA Required for Namespace Node" )

(defWFC "Character Reference" ()
  ((format-string :initform "invalid character reference syntax: ~s." :reader cond-format-string)
   (format-arguments :initform '(nil) :reader cond-format-arguments)))

(defWFC "Character Context" (parse-context-error)
  ((character :initarg :character :initform nil :reader cond-character))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-character) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "character not permitted in this context: ~s."
                cond-character)))))

(defWFCProduction "CharRef" ())

(defWFCProduction "Comment" ())

(defWFC "Element Type Match" ()
  ((start-name :initform nil :initarg :start-name :reader cond-start-name)
   (end-name :initform nil :initarg :end-name :reader cond-end-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-start-name cond-end-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "start tag identifier does not match end: ~s: ~s."
                cond-start-name cond-end-name)))))

(defNSC "Element Type Match" ()
  ((start-name :initform nil :initarg :start-name :reader cond-start-name)
   (end-name :initform nil :initarg :end-name :reader cond-end-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-start-name cond-end-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "start tag identifier does not match end: ~s: ~s."
                cond-start-name cond-end-name)))))

(defVC "Element Valid" ()
  ((name :initform nil :initarg :name :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "there must be a definition where the name matches: ~s."
                cond-name)))))

(defVC "Element Content" ()
  ((model :initform nil :initarg :model :reader cond-model)
   (content :initform nil :initarg :content :reader cond-content))
  (:report (lambda (condition stream &aux (*print-length* 7))
             (with-condition-slots (cond-content cond-model) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "content must match the element model: ~s: ~a."
                cond-content (with-output-to-string (stream) (pprint cond-model stream)))))))

(defVC "Entity Declared" ()
  ((name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "entity not defined prior to use: ~a." cond-name)))))

(defWFC "Entity Declared" ()
  ((name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "entity not defined prior to use: ~a." cond-name)))))

(defVC "Entity Name" ()
  ((name :initarg :name :initform nil :reader cond-name)
   (context :initarg :context :initform nil :reader cond-context)
   (detail :initarg :detail :initform nil :reader cond-detail))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-context cond-name cond-detail) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "erroneous entity name: ~s : ~s~@[ (~a)~]."
                cond-context cond-name cond-detail)))))

(defWFCProduction "EntityRef" ())

(defVC "Enumeration" ()
  ((name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "all enumeration values must be be declared: ~s." cond-name)))))

(defWFC "External Subset" ()
  ((system-id :initarg :system-id :initform nil :reader cond-system-id)
   (public-id :initarg :public-id :initform nil :reader cond-public-id)
   (datum :initarg :datum :initform nil :reader cond-datum))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-system-id cond-public-id cond-datum) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "entity identified as (SYSTEM ~s PUBLIC ~s) does not have the form of an external subset:~%~a"
                cond-system-id cond-public-id cond-datum)))))

(defWFC "External Parsed Entity" ()
  ((system-id :initarg :system-id :initform nil :reader cond-system-id)
   (public-id :initarg :public-id :initform nil :reader cond-public-id)
   (datum :initarg :datum :initform nil :reader cond-datum))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-system-id cond-public-id cond-datum) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "entity identified as (SYSTEM ~s PUBLIC ~s) does not have the form of an external parsed entity:~%~a"
                cond-system-id cond-public-id cond-datum)))))

        

(defVC "Fixed Attribute Default" ()
  ((name :initarg :name :initform nil :reader cond-name)
   (default :initarg :default :initform nil :reader cond-default)
   (encoded :initarg :encoded :initform nil :reader cond-encoded))
  (:report (lambda (condition stream) (break)
             (with-condition-slots (cond-name cond-default cond-encoded) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "attribute value does not match default: ~a: ~s: ~s:"
                cond-name cond-default cond-encoded)))))

(defVC "ID" ()
  ((name :initarg :name :initform nil :reader cond-name)
   (value :initarg :value :initform nil :reader cond-value)
   (detail :initarg :detail :initform nil :reader cond-detail))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-value cond-detail) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "ID values must match the Name production and be unique: ~s: ~s~@[ (~a)~]."
                cond-name cond-value cond-detail)))))

(defVC "ID Attribute Default" ()
  ((name :initform nil :initarg :name :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "ID attributes must have a declared default of #IMPLIED or #REQUIRED: ~s."
                cond-name)))))

(defVC "IDRef" ()
  ((name :initform nil :initarg :name :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "IDREF values must match the Name production: ~s."
                cond-name)))))

(defVC "IDRef Target" ()
  ((name :initform nil :initarg :name :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
               "IDREF values must match the value of an ID attribute on some element in the document: ~s."
               cond-name)))))
           

(defWFC "In DTD" )

(defNSC "Leading XML" ()
  ()
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "'xml' prefix precluded in attribute name: ~s." cond-name)))))

(defWFC "Legal Character" ()
  ((code :initarg :code :initform nil :reader cond-code)
   (name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-code cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "character name/code error: ~s/#x~x (~a)."
                cond-name cond-code 
                (if (<-char-code-limit cond-code) "not permitted" "not supported"))))))

(defWFC "Name" () )

(defVC "Name Token" ()
  ((name :initarg :name :initform nil :reader cond-name)
   (value :initarg :value :initform nil :reader cond-value)
   (detail :initarg :detail :initform nil :reader cond-detail))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-value cond-detail) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "NMTOKEN values must match the Nmtoken production: ~s: ~s~@[ (~a)~]."
                cond-name cond-value cond-detail)))))

(defDMC "NCName Required" ()
  ((node :initform nil :initarg :node :reader cond-node))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-node) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "nc-name required for node: ~s." cond-node))))
  (:check (lambda (constraint (instance ncnamed-node))
            #-CMU(with-condition-slots (cond-name) instance
                                       (unless (or (typep cond-name 'name) (typep cond-name 'string))
                                         (xml-error |DMC: NCName Required| :node instance)))
            #+CMU nil)))


(defMethod initialize-instance :after
           ((instance ncnamed-node) &rest initargs &key)
  (declare (ignore initargs))
  (check-constraint |DMC: NCName Required| instance))

(defVC "No Duplicate Tokens" ()
  ((name :initarg :name :initform nil :reader cond-name)
   (context :initarg :context :initform nil :reader cond-context))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-context) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "The names in a single declaration must all be distinct."
                cond-context cond-name )))))

(defVC "No Duplicate Types" ()
  ((name :initarg :name :initform nil :reader cond-name)
   (context :initarg :context :initform nil :reader cond-context))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-context) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "The same name must not appear more than once in a single mixed-content declaration: ~s: ~s."
                cond-context cond-name )))))

(defWFC "No External Entity References" )

(defWFC "No Recursion" ()
  ((entity :initarg :entity :initform nil :reader cond-entity))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-entity) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "no entity recursion permitted: ~s" cond-entity)))))

(defWFC "No < in Attribute Values" )

(defNSC "No Null Namespace Bindings" ()
  ((continue-format-string :initform "permit the binding." :allocation :class :reader cond-continue-format-string))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "no null namespace binding permitted: ~s." cond-name)))))

(defVC "Notation Attributes" ()
  ((name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "all notation names must be declared: ~s." cond-name)))))

(defVC "One ID per Element Type" ()
  ((name :initform nil :initarg :name :reader cond-name)
   (attribute-names :initform nil :initarg :attribute-names :reader cond-attribute-names))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-attribute-names) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "no element type may have more than one ID attribute specified: ~s: ~s."
                cond-name cond-attribute-names))))
   (:check (lambda (condition (node def-elem-type))
             (check-constraint condition (properties node))))
   (:check (lambda (condition (declarations list))
             (when (> (count-if #'is-id-attr-node declarations :key #'prototype) 1)
               (xml-error condition
                          :name (name (parent (first declarations)))
                          :attribute-names (mapcar #'name declarations))))))

(defMethod initialize-instance :after ((instance def-elem-type) &rest initargs &key)
  (declare (ignore initargs))
  (dolist (def (properties instance)) (setf (parent def) instance))
  (check-constraint |VC: One ID per Element Type| instance))

(defMethod (setf properties) :before (new-value (instance def-elem-type))
  (dolist (def new-value) (setf (parent def) instance))
  (check-constraint |VC: One ID per Element Type| new-value))
  

(defWFC "Parsed Entity" (wellformedness-cerror)
  ((name :initform nil :initarg :name :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "An entity reference must not contain the name of an unparsed entity: ~s."
                cond-name)))))

(defWFC "PE Between Declarations" )

(defWFC "PEs in Internal Subset" (wellformedness-cerror)
  ((name :initform nil :initarg :name :reader cond-name)
   (continue-format-string :initform "permit the reference" :allocation :class :reader cond-continue-format-string))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "In the internal DTD subset, parameter-entity references can occur only where markup declarations can occur: ~a."
                cond-name)))))
        

(defNSC "Prefix Declared" ()
  ((continue-format-string :initform "ascribe name to null namespace." :allocation :class :reader cond-continue-format-string))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "no visible binding for prefix: ~s." cond-name)))))

(defWFC "Predefined Entity" (wellformedness-cerror)
  ((name :initform nil :initarg :name :reader cond-name)
   (type :initform nil :initarg :type :reader cond-type)
   (continue-format-string :initform "ignore new definition" :allocation :class :reader cond-continue-format-string))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-type) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "duplicate ~@[~a ~]entity definition precluded: ~a."
                cond-type cond-name))))
  (:check (lambda (condition (instance def-parameter-entity)
                             &aux old-def (name (name instance)))
            (declare (ftype (function (t t) t) find-def-parameter-entity))
            (cond ((and (setf old-def
                              (find-def-parameter-entity name (document instance)
                                                         :if-does-not-exist nil))
                        (eq (extent old-def) :static)
                        (not (equalp (children old-def) (children instance))))
                   (xml-error |WFC: Predefined Entity|
                              :name name :type (type-of instance))
                   nil)
                  (t t))))
  (:check (lambda (condition (instance def-general-entity)
                             &aux old-def (name (name instance)))
            (declare (ftype (function (t t) t) find-def-general-entity))
            (cond ((and (setf old-def (find-def-general-entity name (document instance)
                                                               :if-does-not-exist nil))
                        (eq (extent old-def) :static)
                        (not (equalp (children old-def) (children instance)))
                        #| 20010506 no longer necessary, as entity value is normalized upon instantiation
                        ;; special case for &amp;  &lt, ... which have varying definitions
                        ;; permit redefinition where a single byte is replaced with "#&..."
                        (or (not (eql (first (children instance)) 38))
                            (not (eql (second (children instance)) 35))
                            (not (= (length (children old-def)) 1)))|#
                        )
                   (xml-error |WFC: Predefined Entity|
                              :name name :type (type-of instance))
                   nil)
                  (t t)))))

(defWFC "Proper Declaration/PE Nesting" )

(defVC "Proper Group/PE Nesting" )

(defWFC "Replacement Text Integrity" (wellformedness-error)
  ((name :initform nil :initarg :name :reader cond-name)
   (text :initform nil :initarg :text :reader cond-text))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name cond-text) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "incomplete entity reference(s) in replacement text: ~a: ~s."
                cond-name cond-text)))))

(defDMC "QName Required" ()
  ((node :initform nil :initarg :node :reader cond-node))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-node) condition
               (call-next-method)
               (typecase cond-node
                 (named-node
                  (print-xml-error-message
                   condition stream
                   "q-name required for node: ~s." cond-node))
                 (t
                  (print-xml-error-message
                   condition stream
                   "cannot generate q-name: ~a." cond-node))))))
  (:check (lambda (constraint (instance unamed-node))
            #-:CMU(with-condition-slots (cond-name) instance
                                        (unless (or (typep cond-name 'name) (typep cond-name 'string))
                                          (xml-error |DMC: QName Required| :node instance)))
            #+:CMU nil)))

(defMethod initialize-instance :after
           ((instance unamed-node) &rest initargs &key)
  (declare (ignore initargs))
  (check-constraint |DMC: QName Required| instance))

(defVC "Required Attribute" ()
  ((names :initarg :names :initform nil :reader cond-names))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-names) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "~r attribute~:P missing: ~s."
                (length names) cond-names)))))

(defVC "Root Element Type" ()
  ((root-name :initarg :root-name :reader cond-root-name)
   (document-name :initarg :document-name :reader cond-document-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-root-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "document and root element names do not match: ~s: ~s."
                document-name cond-root-name)))))

(defVC "Standalone Document Declaration" () ()
       (:documentation "this is here, but senseless to enforce."))

(defWFCProduction "SystemLiteral" ()
  ((datum :initarg :datum :initform nil :reader cond-datum))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-datum) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "no fragment identifier permitted: ~s." cond-datum)))))

#-CMU
(defWFC "Unique Att Spec" (wellformedness-cerror)
  ((attributes :initform nil :initarg :attributes :reader cond-attributes)
   (continue-format-string :initform "permit duplication." :allocation :class :reader cond-continue-format-string))
  (:report (lambda (condition stream)
             (with-slots (attributes) condition
               (call-next-method)
               (print-xml-error-message
                condition stream "duplicate attribute~p precluded: ~{~s~^ ~}."
                (length cond-attributes) (mapcar #'name attributes)))))
  (:check (lambda (condition (node elem-node) &aux duplicates)
            (VARS node)
            (setf *zippy* node)
            (with-slots (attributes namespaces) node
              (flet ((check-node (node list &aux (name (name node)))
                       (map nil #'(lambda (test)
                                    (when (and (not (eq test node))
                                               (uname-equal (name test) name))
                                      (push test duplicates)))
                            list)))
                (mapl #'(lambda (nodes) (check-node (first nodes) (rest nodes)))
                      attributes)
                (mapl #'(lambda (nodes) (check-node (first nodes) (rest nodes)))
                     namespaces))
              (when duplicates
                (xml-error |WFC: Unique Att Spec| :attributes duplicates))))))

#+CMU
(defWFC "Unique Att Spec" (wellformedness-cerror)
  ((attributes :initform nil :initarg :attributes :reader cond-attributes)
   (continue-format-string :initform "permit duplication." :allocation :class :reader cond-continue-format-string))
  (:report (lambda (condition stream) nil))
  (:check (lambda (condition (node elem-node) &aux duplicates) nil)))


#|
20010907.jaa removed as the parser sets the properties rather than providing them for
initialization.

(defMethod initialize-instance :after ((instance elem-node) &key)
  (inspect instance)
  (break)
  (check-constraint |WFC: Unique Att Spec| instance))
|#

(defVC "Unique Element Type Declaration" ()
  ((name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "No element type may be declared more than once: ~s."
                cond-name)))))
       

(defDMC "Unique Root Element Required" ()
  ()
  (:check (lambda (constraint (instance doc-node))
            (with-slots (children root) instance
              (unless (and root
                           (find root children)
                           (= (count-if #'is-abstract-elem-node children) 1))
                (xml-error |DMC: Unique Root Element Required|
                           :format-string "root node required: ~s."
                           :format-arguments (list instance)))))))

(defMethod (setf children) :after
           ((new-value t) (doc doc-node))
  (check-constraint |DMC: Unique Root Element Required| doc))

(defWFC "Version Match" ()
  ((name :initarg :name :initform nil :reader cond-name))
  (:report (lambda (condition stream)
             (with-condition-slots (cond-name) condition
               (call-next-method)
               (print-xml-error-message
                condition stream
                "XML version not supported: ~s."
                cond-name)))))

#|
 don't enforce the constraint during instantiation, that would prevent
 instantiating provisional documents
(defMethod initialize-instance :after
           ((instance doc-node) &key)
  (check-constraint |DMC: Unique Root Element Required| instance))
|#

:EOF