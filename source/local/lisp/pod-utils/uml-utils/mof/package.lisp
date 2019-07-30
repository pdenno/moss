
(in-package :cl-user)

(defpackage mofi
  (:use :cl :pod :tr :closer-mop)
  (:nicknames :mof-implementation)
  (:shadowing-import-from :closer-mop #:standard-class #:ensure-generic-function
			  #:defgeneric #:standard-generic-function #:defclass #:defmethod)
  (:export #:abstract-model
           #:abstract-p
	   #:class-p
	   #:compiled-model
	   #:condition-details
	   #:constant-strings
	   #:constraint-hit-ht
	   #:datatype-p
	   #:decode-for-url
	   #:defcondition
	   #:def-combine-errors
	   #:def-mm-class
	   #:def-mm-class-e
	   #:def-mm-constraint
	   #:def-mm-datatype
	   #:def-mm-enum
	   #:def-mm-operation
	   #:def-mm-primitive
	   #:def-mm-stereotype
	   #:def-unique-errors
	   #:depends-on-models
	   #:derived-slots-no-fn
	   #:diffs
	   #:diff-models
	   #:editor-note
	   #:encode-for-url
	   #:enum-p
	   #:enum-values
	   #:ensure-model
	   #:essential-compiled-model
	   #:essential-lexical-model
	   #:*essential-models*
	   #:extended-metaclasses
	   #:find-class-by-symbol
	   #:find-class-in-model
	   #:find-model
	   #:inherited-types
	   #:lexical-model-mixin
	   #:lisp-package
	   #:load-model
	   #:mapped-slots
	   #:members
	   #:*mm-debug-id*
	   #:mm-accessor-fn-name
	   #:mm-class-mo
	   #:mm-find-instance
	   #:model-name
	   #:model-n+1
	   #:model-package
	   #:models
	   #:*models*
	   #:*model*
	   #:mm-root-supertype
	   #:mm-type-mo
	   #:mof-type-proxy
	   #:name
	   #:nickname
	   #:of-class
           #:of-model
	   #:object-extents
	   #:object-vector
	   #:ocl-constraint
	   #:ocl-parameter
	   #:ocl-operations
	   #:ocl-type-proxy
	   #:operation-name
	   #:operation-class
	   #:operation-comment
	   #:operation-body
	   #:operation-lisp
	   #:operation-parameters
	   #:operation-status
	   #:operator-strings
	   #:original-body
	   #:parameter-name
	   #:parameter-type
	   #:parameter-return-p
	   #:population
	   #:*population*
	   #:pp-propagate-derived-unions
	   #:pp-propagate-opposites
	   #:primitive-type-p
	   #:process-uml
	   #:processing-results
;	   #:profile
	   #:reserved-words
	   #:*results*
	   #:results-handler-bind
	   #:set-slot-derived-op
	   #:slot-definition-range
	   #:slot-definition-multiplicity
	   #:slot-definition-source
	   #:slot-definition-effective-source
	   #:slot-definition-is-derived-union-p
	   #:slot-definition-is-readonly-p
	   #:slot-definition-is-composite-p
	   #:slot-definition-is-ordered-p
	   #:slot-definition-is-derived-p
	   #:slot-definition-subsetted-properties
	   #:slot-definition-redefined-property
	   #:slot-definition-specializes
	   #:slot-definition-default
	   #:slot-definition-opposite
	   #:slot-definition-xmi-hidden
	   #:slot-direct-slot
	   #:slot-typ
	   #:stereotype-p
	   #:types
	   #:type-constraints
	   #:type-operations
	   #:unique-errors
	   #:validate-mof
	   #:validation-details
	   #:with-instance
	   #:with-model
	   #:xmi2model-instance
	   #:xmiid2obj-ht))

;;; The package where the MOF model objects are defined.
(defpackage :mof 
  (:use :cl :pod :mofi)
  (:export
   #:|Class|
   #:|Element|
   #:|NamedElement|
   #:|Operation|
   #:|Package|
   #:|Property|
   #:%debug-id   ; Yes it is!!!
   #:|debug-id|
   #:%defined-at
   #:|defined-at| 
   #:%mapped-slots
   #:|mapped-slots|
   #:%of-model
   #:|of-model| 
   #:%source-elem
   #:|source-elem| 
   #:%token-position
   #:|token-position|))


(defpackage "http://schema.omg.org/spec/XMI/2.1"  (:nicknames :xmi))
(defpackage "http://schema.omg.org/spec/UML/2.0")





	   


