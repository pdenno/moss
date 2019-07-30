

;;; 8.8.2 If one or more component data elements at the end of a composite data element are omitted, 
;;; the component data element separators which would normally follow them shall also be omitted.
;;; GEFEG gets this wrong!
(defun iso-9735-string-aux (elems)
  "Write the |content| of a SegmentContainer in ISO 9735 form."
    (let ((salone-cursor 10) 
	  (comp-cursor 1))
      (with-output-to-string (s)
	(loop for elem in elems
	      for ctr = (%ctr-ref elem) do
	      ;; skip over to whatever element we are now on.
	      ;;(format s "~%  salone-cursor = ~A, pos-in-seg = ~A " salone-cursor (readers:pos-in-seg ctr))
	      (loop for pos from salone-cursor to (readers:pos-in-seg ctr) by 10
		    do (write-char #\+ s) 
		    finally (setf salone-cursor (+ 10 (readers:pos-in-seg ctr))))
	      (etypecase ctr
		(readers::de-ctr
		 (format s "~A" (%value elem)))
		(readers:comp-ctr
		 (setf comp-cursor 1)
		 (loop for elem in (ocl:value (mof:%owned-element elem))
		       for ctr = (%ctr-ref elem) do
		       ;(VARS comp-cursor elem)
		       ;(format t "~% pos-in-celem = ~A" (1- (readers:pos-in-celem ctr)))
		       ;; minus 1, unlike element separators, suppress first.
		       (loop for pos from comp-cursor to (1- (readers:pos-in-celem ctr)) do
			     (write-char #\: s)
			     finally (setf comp-cursor (readers:pos-in-celem ctr)))
		       (format s "~A" (%value elem)))))))))

(defun x12-string-aux (elems)
  "Write the |content| of a SegmentContainer in X12 form."
    (let ((salone-cursor 1) 
	  (comp-cursor 1))
      (with-output-to-string (s)
	(loop for elem in elems
	      for ctr = (%ctr-ref elem) do
	      ;; skip over to whatever element we are now on.
	      (format s "~%  salone-cursor = ~A, pos-in-seg = ~A " salone-cursor (readers:pos-in-seg ctr))
	      (loop for pos from salone-cursor to (readers:pos-in-seg ctr) by 1
		    do (write-char #\* s) 
		    finally (setf salone-cursor (1+ (readers:pos-in-seg ctr))))
	      (etypecase ctr
		(readers::de-ctr
		 (format s "~A" (%value elem)))
		(readers:comp-ctr
		 (setf comp-cursor 1)
		 (loop for elem in (ocl:value (mof:%owned-element elem))
		       for ctr = (%ctr-ref elem) do
		       ;(VARS comp-cursor elem)
		       ;(format t "~% pos-in-celem = ~A" (1- (readers:pos-in-celem ctr)))
		       ;; minus 1, unlike element separators, suppress first.
		       (loop for pos from comp-cursor to (1- (readers:pos-in-celem ctr)) do
			     (write-char #\: s)
			     finally (setf comp-cursor (readers:pos-in-celem ctr)))
		       (format s "~A" (%value elem)))))))))


(PROGN
  (LET* ((*MODEL* (FIND-MODEL :NAME :MEXICO))
         (*PACKAGE* (FIND-PACKAGE :MEXICO))
         (#:G89376 (INTERN (STRING '|Scope|) *PACKAGE*))
         (#:G89375
          (IF (OR (EQL *PACKAGE* (SYMBOL-PACKAGE #:G89376))
                  (STRING-EQUAL (STRING '|Scope|) "MM-ROOT-SUPERTYPE"))
              #:G89376
	      (PROGN
		(WARN "Shadowing package ~A's symbol ~S in model ~A."
		      (PACKAGE-NAME (SYMBOL-PACKAGE #:G89376))
		      '|Scope|
		      (MODEL-NAME *MODEL*))
		(UNINTERN '|Scope|)
		(SHADOW '|Scope| *PACKAGE*)
		(FIND-SYMBOL (STRING '|Scope|) *PACKAGE*))))
         (#:G89377 NIL))
    (UNLESS (FIND-CLASS (FIND-SYMBOL (STRING '|Scope|)) NIL)
      (SETF (FIND-CLASS (FIND-SYMBOL (STRING '|Scope|)))
            (MAKE-INSTANCE 'HARLEQUIN-COMMON-LISP:FORWARD-REFERENCED-CLASS
                           :NAME
                           (FIND-SYMBOL (STRING '|Scope|)))))
    (SETF #:G89377
          (CLOS:ENSURE-CLASS (FIND-SYMBOL (STRING '|Scope|))
                             :METACLASS
                             (FIND-CLASS 'MM-TYPE-MO)
                             :DIRECT-SUPERCLASSES
                             '(MM-ROOT-SUPERTYPE)
                             :DIRECT-SLOTS
                             (LIST (LIST :NAME
                                         '|includes-remarks|
                                         :SOURCE
                                         #:G89375
                                         :INITARGS
                                         '(:INCLUDES-REMARKS)
                                         :INITFORM
                                         NIL
                                         :INITFUNCTION
                                         #'(LAMBDA () NIL)
                                         :RANGE
                                         '|Remark|
                                         :MULTIPLICITY
                                         '(1 -1)
                                         :DOCUMENTATION
                                         '"  represents the relationship between a Schema and the Remarks that appear
  in it.<note>See 7.1.6 of ISO 10303-11:2004.</note>")
                                   (LIST :NAME
                                         '|named-elements|
                                         :SOURCE
                                         #:G89375
                                         :INITARGS
                                         '(:NAMED-ELEMENTS)
                                         :INITFORM
                                         NIL
                                         :INITFUNCTION
                                         #'(LAMBDA () NIL)
                                         :RANGE
                                         '|NamedElement|
                                         :MULTIPLICITY
                                         '(1 -1)
                                         :DOCUMENTATION
                                         '"  represents the relationship between a Scope and the NamedElements that
  are defined in it.<note>This relationship is very much conceptual.
   Not every kind of NamedElement can be defined in every kind of Scope.</note><note>See
  clause 10 of ISO 10303-11:2004.</note>")
                                   (LIST :NAME
                                         '|%parent|
                                         :SOURCE
                                         #:G89375
                                         :INITARGS
                                         '(:%%PARENT)
                                         :INITFORM
                                         NIL
                                         :INITFUNCTION
                                         #'(LAMBDA () NIL)
                                         :RANGE
                                         '|Scope|
                                         :XMI-HIDDEN
                                         'T
                                         :MULTIPLICITY
                                         '(1 1))
                                   (LIST :NAME
                                         '|%children|
                                         :SOURCE
                                         #:G89375
                                         :INITARGS
                                         '(:%CHILDREN)
                                         :INITFORM
                                         NIL
                                         :INITFUNCTION
                                         #'(LAMBDA () NIL)
                                         :RANGE
                                         '|Scope|
                                         :XMI-HIDDEN
                                         'T
                                         :MULTIPLICITY
                                         '(0 -1))
                                   (LIST :NAME
                                         '|%ids|
                                         :SOURCE
                                         #:G89375
                                         :INITARGS
                                         '(:%IDS)
                                         :INITFORM
                                         NIL
                                         :INITFUNCTION
                                         #'(LAMBDA () NIL)
                                         :RANGE
                                         'T
                                         :XMI-HIDDEN
                                         'T
                                         :MULTIPLICITY
                                         '(1 1))
                                   (LIST :NAME
                                         '|%inherited-objects|
                                         :SOURCE
                                         #:G89375
                                         :INITARGS
                                         '(:%INHERITED-OBJECTS)
                                         :INITFORM
                                         NIL
                                         :INITFUNCTION
                                         #'(LAMBDA () NIL)
                                         :RANGE
                                         '|NamedType|
                                         :XMI-HIDDEN
                                         'T
                                         :MULTIPLICITY
                                         '(0 -1)))
                             :DOCUMENTATION
                             "  any EXPRESS object that defines a namespace for the interpretation of
  identifiers.<note>See clause 10 of ISO 10303-11:2004.</note>"))
    (SETF (SLOT-VALUE #:G89377 'CLASS-P) T)
    (SETF (OF-MODEL #:G89377) *MODEL*)
    (WITH-SLOTS (TYPES) *MODEL*
      (VECTOR-PUSH-EXTEND #:G89377 TYPES)
      (SETF (MODEL-PACKAGE #:G89377) 'NIL)
      #:G89377)))



(in-package :mofi)

(defun tryme ()
 (PROGN
  (LET* ((*MODEL* (FIND-MODEL :NAME :UML))
         (*PACKAGE* (FIND-PACKAGE :UML))
         (G38216 (INTERN (STRING '|Integer|) *PACKAGE*))
         (G38215
          (IF (OR (EQL *PACKAGE* (SYMBOL-PACKAGE G38216))
                  (STRING-EQUAL (STRING '|Integer|)
                                "MM-ROOT-SUPERTYPE"))
              G38216
	      (PROGN
		(WARN "Shadowing package ~A's symbol ~S in model ~A."
		      (PACKAGE-NAME (SYMBOL-PACKAGE G38216))
		      '|Integer|
		      (MODEL-NAME *MODEL*))
		(SHADOWING-IMPORT '|Integer| *PACKAGE*)
		(find-symbol '|Integer| *PACKAGE*))))
         (G38217 NIL))
    (UNLESS (FIND-CLASS G38215 NIL)
      (SETF (FIND-CLASS G38215)
            (MAKE-INSTANCE 'HARLEQUIN-COMMON-LISP:FORWARD-REFERENCED-CLASS
                           :NAME
                           G38215)))
    (SETF G38217
          (CLOS:ENSURE-CLASS G38215
                             :METACLASS
                             (FIND-CLASS 'MM-TYPE-MO)
                             :DIRECT-SUPERCLASSES
                             '(|PrimitiveType|)
                             :DIRECT-SLOTS
                             (LIST)
                             :DOCUMENTATION
                             "An integer is a primitive type representing integer values."))
    (SETF (SLOT-VALUE G38217 'CLASS-P) T)
    (SETF (OF-MODEL G38217) *MODEL*)
    (WITH-SLOTS (TYPES) *MODEL*
      (VECTOR-PUSH-EXTEND G38217 TYPES)
      (SETF (MODEL-PACKAGE G38217) 'NIL)
      G38217))))