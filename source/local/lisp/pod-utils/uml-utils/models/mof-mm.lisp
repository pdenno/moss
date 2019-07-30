
;;; Purpose: MOF types, minimal at the moment. 

(in-package :mof)

#|
;;; POD Note use of :mof here. I'm forcing everything here to be in MOF not MOFI.
(def-mm-class mofi:mm-root-supertype :mof (:none)
  "Every MOF-based object (class, primitive, datatype, enumeration) has this a superclass."  
  ;; The Model object ot which this class belongs."
  ((mof:|of-model| :range T :multiplicity (1 1) :xmi-hidden T :initarg :of-model)
   ;; line number tracking, from parsing
   (mof:|defined-at| :range T :multiplicity (1 1) :xmi-hidden T :initarg :defined-at)
   ;; file-position tracking, from parsing
   (mof:|token-position| :range T :multiplicity (1 1) :xmi-hidden T :initarg :token-position)
   ;; xmi XML element, from XML parsing
   (mof:|source-elem| :range T :multiplicity (1 1) :xmi-hidden T :initarg :source-elem)
   ;; integer incremented with each object initialized.
   (mof:|debug-id| :range T :multiplicity (1 1) :xmi-hidden T :initarg :source-elem)))
|#

(def-mm-class |Element| :mof ()
  "Experimental : This doesn't contain all of Element. "
   ((|owner| :range |Element| :multiplicity (1 1) :initform nil :initarg :owner
     :documentation "The owner of this object.")
    (|ownedElement| :range |Element| :multiplicity (0 -1)
     :documentation "Objects owned by this object.")))

(def-mm-class |NamedElement| :mof (|Element|)
  "A Element that may have a name."
   ((|name| :range ocl:|String| :multiplicity (0 1) :initarg :name
    :documentation "The name of this object.")))

(def-mm-class |Operation| :mof (|NamedElement|)
  "An Operation"
   ((|ownedParameter| :range ocl::|Variable| :multiplicity (0 -1) :is-ordered-p t
     :documentation "Specifies the parameters owned by this operation.
     Note that I specify as type the implementational oclp::VariableDeclaration, 
     not UML:Parameter.")
    (|type| :range ocl:|Type| :multiplicity (0 1))))

(def-mm-class |Class| :mof (|NamedElement|)
  "A class."
   ())

(def-mm-class |Property| :mof (|NamedElement|)
  "A property."
   ())

(def-mm-class |Package| :mof (|NamedElement|)
  "A package."
   ())

