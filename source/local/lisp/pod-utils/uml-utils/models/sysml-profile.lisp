;;; Automatically generated from the SYSML MM by Sysmlo on 2008-03-14 20:48:22
;;; Do not edit.
(in-package "SysML")

;;; POD Added, UML Standard Stereotype.
;2008-04-04 moved to UML (def-mm-stereotype |Trace| "SysML" nil (|Abstraction|) "" ())

(def-mm-enum |VerdictKind|
 "SysML" () (|error| |fail| |inconclusive| |pass| ))

(def-mm-enum |FlowDirection|
 "SysML" () (|in| |inout| |out| ))


(def-mm-stereotype |Allocate| "SysML" NIL (UML:|Abstraction|)
 ""
 ())


(def-mm-stereotype |AllocateActivityPartition| "SysML" NIL (UML:|ActivityPartition|)
 ""
 ())


(def-mm-stereotype |Allocated| "SysML" NIL (UML:|NamedElement|)
 ""
 (
  (|AllocatedFrom| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|AllocatedTo| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |BindingConnector| "SysML" NIL (UML:|Connector|)
 ""
 ())


(def-mm-stereotype |Block| "SysML" NIL (UML:|Class|)
 ""
 (
  (|isEncapsulated| :range ocl:|Boolean| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Conform| "SysML" NIL (UML:|Dependency|)
 ""
 ())


(def-mm-stereotype |ConnectorProperty| "SysML" NIL (UML:|Property|)
 ""
 (
  (|connector| :range UML:|Connector| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |ConstraintBlock| "SysML" (|Block|) NIL
 ""
 ())


(def-mm-stereotype |ConstraintProperty| "SysML" NIL (UML:|Property|)
 ""
 ())


(def-mm-stereotype |Continuous| "SysML" (|Rate|) NIL
 ""
 ())


(def-mm-stereotype |ControlOperator| "SysML" NIL (UML:|Operation| UML:|Behavior|)
 ""
 ())


(def-mm-stereotype |Copy| "SysML" (|Trace|) NIL
 ""
 ())


(def-mm-stereotype |DeriveReqt| "SysML" (|Trace|) NIL
 ""
 ())


(def-mm-stereotype |Dimension| "SysML" NIL (UML:|InstanceSpecification|)
 ""
 ())


(def-mm-stereotype |Discrete| "SysML" (|Rate|) NIL
 ""
 ())


(def-mm-stereotype |DistributedProperty| "SysML" NIL (UML:|Property|)
 ""
 ())


(def-mm-stereotype |FlowPort| "SysML" NIL (UML:|Port|)
 ""
 (
  (|direction| :range |FlowDirection| :multiplicity (0 1)
   :documentation
   "")
  (|isAtomic| :range ocl:|Boolean| :multiplicity (0 1)
   :documentation
   "")
  (|isConjugated| :range ocl:|Boolean| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |FlowProperty| "SysML" NIL (UML:|Property|)
 ""
 (
  (|direction| :range |FlowDirection| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |FlowSpecification| "SysML" NIL (UML:|Interface|)
 ""
 ())


(def-mm-stereotype |ItemFlow| "SysML" NIL (UML:|InformationFlow|)
 ""
 (
  (|ItemProperty| :range UML:|Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |NestedConnectorEnd| "SysML" NIL (UML:|ConnectorEnd|)
 ""
 (
  (|propertyPath| :range UML:|Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |NoBuffer| "SysML" NIL (UML:|ObjectNode|)
 ""
 ())


(def-mm-stereotype |Optional| "SysML" NIL (UML:|Parameter|)
 ""
 ())


(def-mm-stereotype |Overwrite| "SysML" NIL (UML:|ObjectNode|)
 ""
 ())


(def-mm-stereotype |ParticipantProperty| "SysML" NIL (UML:|Property|)
 ""
 (
  (|end| :range UML:|Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Probability| "SysML" NIL (UML:|ActivityEdge| UML:|ParameterSet|)
 ""
 (
  (|probability| :range UML:|ValueSpecification| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Problem| "SysML" NIL (UML:|Comment|)
 ""
 ())


(def-mm-stereotype |Rate| "SysML" NIL (UML:|ActivityEdge| UML:|Parameter|)
 ""
 (
  (|rate| :range UML:|InstanceSpecification| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Rationale| "SysML" NIL (UML:|Comment|)
 ""
 ())


(def-mm-stereotype |Requirement| "SysML" NIL (UML:|Class|)
 ""
 (
  (|Derived| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|DerivedFrom| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|Id| :range ocl:|String| :multiplicity (0 1)
   :documentation
   "")
  (|Master| :range |Requirement| :multiplicity (0 1)
   :documentation
   "")
  (|RefinedBy| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|SatisfiedBy| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|Text| :range ocl:|String| :multiplicity (0 1)
   :documentation
   "")
  (|TracedTo| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|VerifiedBy| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |RequirementRelated| "SysML" NIL (UML:|NamedElement|)
 ""
 (
  (|Refines| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|Satisfies| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|TracedFrom| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |Satisfy| "SysML" NIL (UML:|Realization|)
 ""
 ())


(def-mm-stereotype |TestCase| "SysML" NIL (UML:|Operation| UML:|Behavior|)
 ""
 (
  (|Verifies| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |TestContext| "SysML" NIL (UML:|Class|)
 ""
 ())


(def-mm-stereotype |Unit| "SysML" NIL (UML:|InstanceSpecification|)
 ""
 (
  (|dimension| :range |Dimension| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |ValueType| "SysML" NIL (UML:|DataType|)
 ""
 (
  (|dimension| :range |Dimension| :multiplicity (0 1)
   :documentation
   "")
  (|unit| :range |Unit| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Verify| "SysML" (|Trace|) NIL
 ""
 ())


(def-mm-stereotype |View| "SysML" NIL (UML:|Package|)
 ""
 (
  (|viewpoint| :range |Viewpoint| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Viewpoint| "SysML" NIL (UML:|Class|)
 ""
 (
  (|concerns| :range ocl:|String| :multiplicity (0 -1)
   :documentation
   "")
  (|languages| :range ocl:|String| :multiplicity (0 -1)
   :documentation
   "")
  (|methods| :range ocl:|String| :multiplicity (0 -1)
   :documentation
   "")
  (|purpose| :range ocl:|String| :multiplicity (0 1)
   :documentation
   "")
  (|stakeholders| :range ocl:|String| :multiplicity (0 -1)
   :documentation
   "")))

;;; End of Output