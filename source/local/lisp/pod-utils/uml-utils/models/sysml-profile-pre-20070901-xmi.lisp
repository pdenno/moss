;;; Automatically generated from the SYSML MM by Sysmlo on 2007-05-06 12:06:19
;;; Do not edit.

(in-package "SysML")

(def-mm-enum |VerdictKind|
 "SysML" () (|error| |fail| |inconclusive| |pass| ))

(def-mm-enum |FlowDirection|
 "SysML" () (|in| |inout| |out| ))

;;; POD Added, UML Standard Stereotype. 
(def-mm-stereotype |Trace| "SysML" (|Abstraction|)
 ""
 ())


(def-mm-stereotype |Allocate| "SysML" (|Abstraction|)
 ""
 ())


(def-mm-stereotype |AllocateActivityPartition| "SysML" (|ActivityPartition|)
 ""
 ())


(def-mm-stereotype |Allocated| "SysML" (|NamedElement|)
 ""
 (
  (|AllocatedFrom| :range |NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|AllocatedTo| :range |NamedElement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |Block| "SysML" (|Class|)
 ""
 (
  (|isEncapsulated| :range |Boolean| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |BlockProperty| "SysML" (|Property|)
 ""
 ())


(def-mm-stereotype |Conform| "SysML" (|Dependency|)
 ""
 ())


(def-mm-stereotype |ConstraintBlock| "SysML" (|Block|)
 ""
 ())


(def-mm-stereotype |ConstraintProperty| "SysML" (|BlockProperty|)
 ""
 ())


(def-mm-stereotype |Continuous| "SysML" (|Rate|)
 ""
 ())


(def-mm-stereotype |ControlOperator| "SysML" (|Operation| |Behavior|)
 ""
 ())


(def-mm-stereotype |Copy| "SysML" (|Trace|)
 ""
 ())


(def-mm-stereotype |DeriveReqt| "SysML" (|Trace|)
 ""
 ())


(def-mm-stereotype |Dimension| "SysML" (|ValueType|)
 ""
 ())


(def-mm-stereotype |Discrete| "SysML" (|Rate|)
 ""
 ())


(def-mm-stereotype |DistributedProperty| "SysML" (|BlockProperty|)
 ""
 ())


(def-mm-stereotype |FlowPort| "SysML" (|Port|)
 ""
 (
  (|direction| :range |FlowDirection| :multiplicity (0 1)
   :documentation
   "")
  (|isAtomic| :range |Boolean| :multiplicity (0 1)
   :documentation
   "")
  (|isConjugated| :range |Boolean| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |FlowProperty| "SysML" (|Property|)
 ""
 (
  (|direction| :range |FlowDirection| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |FlowSpecification| "SysML" (|Interface|)
 ""
 ())


(def-mm-stereotype |ItemFlow| "SysML" (|InformationFlow|)
 ""
 (
  (|ItemProperty| :range |BlockProperty| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |NestedConnectorEnd| "SysML" (|ConnectorEnd|)
 ""
 (
  (|propertyPath| :range |Property| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |NoBuffer| "SysML" (|ObjectNode|)
 ""
 ())


(def-mm-stereotype |Optional| "SysML" (|Parameter|)
 ""
 ())


(def-mm-stereotype |Overwrite| "SysML" (|ObjectNode|)
 ""
 ())


(def-mm-stereotype |Probability| "SysML" (|ActivityEdge| |ParameterSet|)
 ""
 (
  (|probability| :range |ValueSpecification| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Problem| "SysML" (|Comment|)
 ""
 ())


(def-mm-stereotype |Rate| "SysML" (|ActivityEdge| |Parameter|)
 ""
 (
  (|rate| :range |InstanceSpecification| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |Rationale| "SysML" (|Comment|)
 ""
 ())


(def-mm-stereotype |Requirement| "SysML" (|Class|)
 ""
 (
  (|Derived| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|DerivedFrom| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")
  (|Id| :range |String| :multiplicity (0 1)
   :documentation
   "")
  (|Master| :range |Requirement| :multiplicity (0 1)
   :documentation
   "")
  (|RefinedBy| :range |NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|SatisfiedBy| :range |NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|Text| :range |String| :multiplicity (0 1)
   :documentation
   "")
  (|TracedTo| :range |NamedElement| :multiplicity (0 -1)
   :documentation
   "")
  (|VerifiedBy| :range |NamedElement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |RequirementRelated| "SysML" (|NamedElement|)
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
   "")
  (|Verifies| :range |Requirement| :multiplicity (0 -1)
   :documentation
   "")))


(def-mm-stereotype |Satisfy| "SysML" (|Realization|)
 ""
 ())


(def-mm-stereotype |TestCase| "SysML" (|Operation| |Behavior|)
 ""
 ())


(def-mm-stereotype |Unit| "SysML" (|ValueType|)
 ""
 (
  (|dimension| :range |Dimension| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype |ValueType| "SysML" (|DataType|)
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


(def-mm-stereotype |View| "SysML" (|Package|)
 ""
 (
  (|viewpoint| :range |Viewpoint| :multiplicity (0 1)
   :documentation
   "")))


(def-mm-stereotype   |Viewpoint| "SysML" (|Class|)
 ""
 (
  (|concerns| :range |String| :multiplicity (0 -1)
   :documentation
   "")
  (|languages| :range |String| :multiplicity (0 -1)
   :documentation
   "")
  (|methods| :range |String| :multiplicity (0 -1)
   :documentation
   "")
  (|purpose| :range |String| :multiplicity (0 1)
   :documentation
   "")
  (|stakeholders| :range |String| :multiplicity (0 -1)
   :documentation
   "")))

;;; End of Output