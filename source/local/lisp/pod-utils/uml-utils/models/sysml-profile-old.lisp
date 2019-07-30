;;; Automatically generated from the SYSML MM by Sysmlo on 2008-02-18 17:53:19
;;; Do not edit.

(in-package "SysML")

(def-mm-enum |VerdictKind|
 "SysML" () (|error| |fail| |inconclusive| |pass| ))

(def-mm-enum |FlowDirection|
 "SysML" () (|in| |inout| |out| ))

;;; POD Added this UML Standard Stereotype:
;2008-04-04 (def-mm-stereotype |Trace| "SysML" (|Abstraction|) "" ())


(def-mm-stereotype |Allocate| "SysML" (UML:|Abstraction|)  ""  ())


(def-mm-stereotype |AllocateActivityPartition| "SysML" (UML:|ActivityPartition|)
 ""
 ())


(def-mm-stereotype |Allocated| "SysML" (UML:|NamedElement|)
 ""
 (
  (|AllocatedFrom| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|AllocatedTo| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |BindingConnector| "SysML" (UML:|Connector|)
 ""
 ())


(def-mm-stereotype |Block| "SysML" (UML:|Class|)
 ""
 (
  (|isEncapsulated| :range UML:|Boolean| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Conform| "SysML" (UML:|Dependency|)
 ""
 ())


(def-mm-stereotype |ConnectorProperty| "SysML" (UML:|Property|)
 ""
 (
  (|connector| :range UML:|Connector| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |ConstraintBlock| "SysML" (|Block|)
 ""
 ())


(def-mm-stereotype |ConstraintProperty| "SysML" (UML:|Property|)
 ""
 ())


(def-mm-stereotype |Continuous| "SysML" (|Rate|)
 ""
 ())


(def-mm-stereotype |ControlOperator| "SysML" (UML:|Operation| UML:|Behavior|)
 ""
 ())


(def-mm-stereotype |Copy| "SysML" (|Trace|)
 ""
 ())


(def-mm-stereotype |DeriveReqt| "SysML" (|Trace|)
 ""
 ())


(def-mm-stereotype |Dimension| "SysML" (UML:|InstanceSpecification|)
 ""
 ())


(def-mm-stereotype |Discrete| "SysML" (|Rate|)
 ""
 ())


(def-mm-stereotype |DistributedProperty| "SysML" (UML:|Property|)
 ""
 ())


(def-mm-stereotype |FlowPort| "SysML" (UML:|Port|)
 ""
 (
  (|direction| :range |FlowDirection| :multiplicity (0 1)
   :documentation
   "")
  (|isAtomic| :range UML:|Boolean| :multiplicity (0 1)
   :documentation
   "")
  (|isConjugated| :range UML:|Boolean| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |FlowProperty| "SysML" (UML:|Property|)
 ""
 (
  (|direction| :range |FlowDirection| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |FlowSpecification| "SysML" (UML:|Interface|)
 ""
 ())


(def-mm-stereotype |ItemFlow| "SysML" (UML:|InformationFlow|)
 ""
 (
  (|ItemProperty| :range UML:|Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |NestedConnectorEnd| "SysML" (UML:|ConnectorEnd|)
 ""
 (
  (|propertyPath| :range UML:|Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |NoBuffer| "SysML" (UML:|ObjectNode|)
 ""
 ())


(def-mm-stereotype |Optional| "SysML" (UML:|Parameter|)
 ""
 ())


(def-mm-stereotype |Overwrite| "SysML" (UML:|ObjectNode|)
 ""
 ())


(def-mm-stereotype |ParticipantProperty| "SysML" (UML:|Property|)
 ""
 (
  (|end| :range UML:|Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Probability| "SysML" (UML:|ActivityEdge| UML:|ParameterSet|)
 ""
 (
  (|probability| :range UML:|ValueSpecification| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Problem| "SysML" (UML:|Comment|)
 ""
 ())


(def-mm-stereotype |Rate| "SysML" (UML:|ActivityEdge| UML:|Parameter|)
 ""
 (
  (|rate| :range UML:|InstanceSpecification| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Rationale| "SysML" (UML:|Comment|)
 ""
 ())


(def-mm-stereotype |Requirement| "SysML" (UML:|Class|)
 ""
 (
  (|Derived| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|DerivedFrom| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|Id| :range UML:|String| :multiplicity (0 1)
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
  (|Text| :range UML:|String| :multiplicity (0 1)
   :documentation
   "")
  (|TracedTo| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|VerifiedBy| :range UML:|NamedElement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |RequirementRelated| "SysML" (UML:|NamedElement|)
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


(def-mm-stereotype |Satisfy| "SysML" (UML:|Realization|)
 ""
 ())


(def-mm-stereotype |TestCase| "SysML" (UML:|Operation| UML:|Behavior|)
 ""
 (
  (|Verifies| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |TestContext| "SysML" (UML:|Class|)
 ""
 ())


(def-mm-stereotype |Unit| "SysML" (UML:|InstanceSpecification|)
 ""
 (
  (|dimension| :range |Dimension| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |ValueType| "SysML" (UML:|DataType|)
 ""
 (
  (|dimension| :range |Dimension| :multiplicity (0 1)
   :documentation
   "")
  (|unit| :range |Unit| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Verify| "SysML" (|Trace|)
 ""
 ())


(def-mm-stereotype |View| "SysML" (UML:|Package|)
 ""
 (
  (|viewpoint| :range |Viewpoint| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Viewpoint| "SysML" (UML:|Class|)
 ""
 (
  (|concerns| :range UML:|String| :multiplicity (0 -1)
   :documentation
   "")
  (|languages| :range UML:|String| :multiplicity (0 -1)
   :documentation
   "")
  (|methods| :range UML:|String| :multiplicity (0 -1)
   :documentation
   "")
  (|purpose| :range UML:|String| :multiplicity (0 1)
   :documentation
   "")
  (|stakeholders| :range UML:|String| :multiplicity (0 -1)
   :documentation
   "")))

;;; End of Output