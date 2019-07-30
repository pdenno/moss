
;;; Automatically generated from /local/lisp/pod-utils/uml-utils/models/fuml.lisp by UML Testbed tools on 2008-08-18 15:27:54
;;; Load this file with ensure-model and load-model, not load.
;;; Before editing, consider whether edits belong in the generator rather than here.

(in-package :FUML)

(def-mm-primitive |Boolean|
 (:FUML "fUML") NIL 
   "  Boolean is an instance of PrimitiveType. In the metamodel, Boolean defines
  an enumeration that denotes a logical condition. Its enumeration literals
  are:  - true: The Boolean condition is satisfied.  - false: The Boolean
  condition is not satisfied.It is used for Boolean attribute and Boolean
  expressions in the metamodel, such as OCL expression.")

(def-mm-primitive |Integer|
 (:FUML "fUML") NIL 
   "  An instance of Integer is an element in the (infinite) set of integers
  (...-2, -1, 0, 1, 2...). It is used for integer attributes and integer
  expressions in the metamodel.")

(def-mm-primitive |String|
 (:FUML "fUML") NIL 
   "  An instance of String defines a piece of text. The semantics of the string
  itself depends on its purpose, it can be a comment, computational language
  expression, OCL expression, etc. It is used for String attributes and String
  expressions in the metamodel.")

(def-mm-primitive "UnlimitedNatural"
 (:FUML "fUML") NIL 
   "  An instance of UnlimitedNatural is an element in the (infinite) set of
  naturals (0, 1, 2...). The value of infinity is shown using an asterisk
  ('*').")

(def-mm-enum |AggregationKind|
 (:FUML "fUML") () (|composite| |none| |shared| )
    "  AggregationKind is an enumeration of the following literal values: none
  Indicates that the property has no aggregation. shared Indicates that the
  property has a shared aggregation. composite Indicates that the property
  is aggregated compositely, i.e., the composite object hasresponsibility
  for the existence and storage of the composed objects (parts).")

(def-mm-enum |CallConcurrencyKind|
 (:FUML "fUML") () (|sequential| )
    "")

(def-mm-enum |ExpansionKind|
 (:FUML "fUML") () (|iterative| |parallel| |stream| )
    "  ExpansionKind is an enumeration type used to specify how multiple executions
  of an expansion region interact.")

(def-mm-enum |ObjectNodeOrderingKind|
 (:FUML "fUML") () (FIFO )
    "")

(def-mm-enum |ParameterDirectionKind|
 (:FUML "fUML") () (|in| |inout| |out| |return_| )
    "  ParameterDirectionKind is an enumeration of the following literal values:
  in Indicates that parameter values are passed into the behavioral element
  by the caller. inout Indicates that parameter values are passed into a
  behavioral element by the caller and then back out to the caller from the
  behavioral element. out Indicates that parameter values are passed from
  a behavioral element out to the caller. return Indicates that parameter
  values are passed as return values from a behavioral element back to the
  caller.")

(def-mm-enum |ParameterEffectKind|
 (:FUML "fUML") () ()
    "")

(def-mm-enum |VisibilityKind|
 (:FUML "fUML") () (|package_| |private_| |protected_| |public_| )
    "")



(def-mm-class |AcceptEventAction| (:FUML "fUML") (|Action|)
   ""
  ((|isUnmarshall| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Indicates whether there is a single output pin for the event, or multiple
  output pins for attributes of the event.")
   (|result| :range |OutputPin| :multiplicity (1 * )
    :documentation
   "  Pins holding the received event objects or their attributes. Event objects
  may be copied in transmission, so identity might not be preserved.")
   (|trigger| :range |Trigger| :multiplicity (1 * )
    :documentation
   "  The type of events accepted by the action, as specified by triggers. For
  triggers with signal events, a signal of the specified type or any subtype
  of the specified signal type is accepted.")))

(def-mm-constraint "fUML_receive_all_triggering_signals" |AcceptEventAction| 
    ""
    :operation-body "let cls:uml::Class = self.activity.getContext().oclAsType(uml::Class) in
let classes:Bag(uml::Class) = cls.allParents()->select(oclIsKindOf(uml::Class))->collect(oclAsType(uml::Class))->union(cls->asBag()) in
classes.ownedReception.signal->includesAll(self.trigger.event->collect(oclAsType(SignalEvent)).signal)")

(def-mm-constraint "fUML_only_signal_event_triggers" |AcceptEventAction| 
    ""
    :operation-body "self.trigger.event->forAll(oclIsKindOf(SignalEvent))")

(def-mm-constraint "fUML_active_context" |AcceptEventAction| 
    ""
    :operation-body "self.activity.getContext().oclAsType(Class).isActive")


(def-mm-class |Action| (:FUML "fUML") (|ExecutableNode|)
"  An action may have sets of incoming and outgoing activity edges that specify
  control flow and data flow from and to other nodes. An action will not
  begin execution until all of its input conditions are satisfied. The completion
  of the execution of an action may enable the execution of a set of successor
  nodes and actions that take their inputs from the outputs of the action.
  In CompleteActivities, action is extended to have pre- and postconditions."
  ((|context| :range |Classifier| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The classifier that owns the behavior of which this action is a part.")
   (|input| :range |InputPin| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-ordered-p t :is-derived-p t )
   (|output| :range |OutputPin| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-ordered-p t :is-derived-p t 
    :documentation
   "  The ordered set of output pins connected to the Action. The action places
  its results onto pins in this set.")))


(def-mm-class |Activity| (:FUML "fUML") (|Behavior|)
   ""
  ((|edge| :range |ActivityEdge| :multiplicity (1 * )
    :documentation
   "  Edges expressing flow between nodes of the activity.")
   (|isReadOnly| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, this activity must not make any changes to variables outside the
  activity or to objects. (This is an assertion, not an executable property.
  It may be used by an execution engine to optimize model execution. If the
  assertion is violated by the action, then the model is ill-formed.) The
  default is false (an activity may make nonlocal changes).")
   (|isSingleExecution| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, all invocations of the activity are handled by the same execution.")
   (|node| :range |ActivityNode| :multiplicity (1 * )
    :documentation
   "  Nodes coordinated by the activity.")
   (|structuredNode| :range |StructuredActivityNode| :multiplicity (1 * ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Top-level structured nodes in the activity.")))

(def-mm-constraint "fUML_no_classifier_behavior" |Activity| 
    ""
    :operation-body "self.classifierBehavior->isEmpty()")

(def-mm-constraint "fUML_single_execution" |Activity| 
    ""
    :operation-body "not self.isSingleExecution")


(def-mm-class |ActivityEdge| (:FUML "fUML") (|NamedElement|)
   ""
  ((|activity| :range |Activity| :multiplicity (1 1 )
    :documentation
   "  Activity containing the edge.")
   (|guard| :range |ValueSpecification| :multiplicity (1 1 )
    :documentation
   "  Specification evaluated at runtime to determine if the edge can be traversed.")
   (|inStructuredNode| :range |StructuredActivityNode| :multiplicity (1 1 )
    :documentation
   "  Structured activity node containing the edge.")
   (|source| :range |ActivityNode| :multiplicity (1 1 )
    :documentation
   "  Node from which tokens are taken when they traverse the edge.")
   (|target| :range |ActivityNode| :multiplicity (1 1 )
    :documentation
   "  Node to which tokens are put when they traverse the edge.")))

(def-mm-constraint "fUML_allowed_guards" |ActivityEdge| 
    ""
    :operation-body "self.guard->notEmpty() implies self.source.oclIsKindOf(DecisionNode)")


(def-mm-class |ActivityFinalNode| (:FUML "fUML") (|FinalNode|)
   ""
  ())


(def-mm-class |ActivityNode| (:FUML "fUML") (|NamedElement|)
   ""
  ((|activity| :range |Activity| :multiplicity (1 1 )
    :documentation
   "  Activity containing the node.")
   (|inStructuredNode| :range |StructuredActivityNode| :multiplicity (1 1 )
    :documentation
   "  Structured activity node containing the node.")
   (|incoming| :range |ActivityEdge| :multiplicity (1 * )
    :documentation
   "  Edges that have the node as target.")
   (|outgoing| :range |ActivityEdge| :multiplicity (1 * )
    :documentation
   "  Edges that have the node as source.")))


(def-mm-class |ActivityParameterNode| (:FUML "fUML") (|ObjectNode|)
"  Activity parameter nodes are object nodes at the beginning and end of flows
  that provide a means to accept inputs to an activity and provide outputs
  from the activity, through the activity parameters."
  ((|parameter| :range |Parameter| :multiplicity (1 1 )
    :documentation
   "  The parameter the object node will be accepting or providing values for.")))

(def-mm-constraint "no_outgoing_edges" |ActivityParameterNode| 
    ""
    :operation-body "true")

(def-mm-constraint "no_incoming_edges" |ActivityParameterNode| 
    ""
    :operation-body "true")

(def-mm-constraint "no_edges" |ActivityParameterNode| 
    ""
    :operation-body "true")

(def-mm-constraint "same_type" |ActivityParameterNode| 
    ""
    :operation-body "true")

(def-mm-constraint "has_parameters" |ActivityParameterNode| 
    ""
    :operation-body "true")


(def-mm-class |AddStructuralFeatureValueAction| (:FUML "fUML") (|WriteStructuralFeatureAction|)
"  Structural Features are potentially multi-valued and ordered, so the action
  supports specification of insertion points for new values. It also supports
  the removal of existing values of the structural feature before the new
  value is added.The object to access is specified dynamically, by referring
  to an input pin on which the object will be placed at runtime. The type
  of the value of this pin is the classifier that owns the specified structural
  feature, and the value's multiplicity is 1..1."
  ((|insertAt| :range |InputPin| :multiplicity (1 1 ))
   (|isReplaceAll| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether existing values of the structural feature of the object
  should be removed before adding the new value.")))

(def-mm-constraint "unlimited_natural_and_multiplicity" |AddStructuralFeatureValueAction| 
    ""
    :operation-body "let insertAtPins : Collection = self.insertAt in
if self.structuralFeature.isOrdered = #false
then insertAtPins->size() = 0
else let insertAtPin : InputPin= insertAt->asSequence()->first() in
insertAtPins->size() = 1
and insertAtPin.type = UnlimitedNatural
and insertAtPin.multiplicity.is(1,1))
endif
")


(def-mm-class |Association| (:FUML "fUML") (|Classifier|)
"  An association specifies a semantic relationship that can occur between
  typed instances. It has at least two ends represented by properties, each
  of which is connected to the type of the end. More than one end of an association
  may have the same type.An end property of an association that is owned
  by an end class or that is a navigable owned end of the association indicates
  that the association is navigable from the opposite ends, otherwise the
  association is not navigable from the opposite ends."
  ((|association| :range |Type| :multiplicity (1 * ) :is-readonly-p t 
  :is-ordered-p t :is-derived-p t 
    :documentation
   "  References the classifiers that are used as types of the ends of the association.")
   (|isDerived| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether the association is derived from other model elements
  such as other associations or constraints.")
   (|memberEnd| :range |Property| :multiplicity (2 * )
  :is-ordered-p t 
    :documentation
   "  Each end represents participation of instances of the classifier connected
  to the end in links of the association.")
   (|navigableOwnedEnd| :range |Property| :multiplicity (1 * )
    :documentation
   "  The navigable ends that are owned by the association itself.")
   (|ownedEnd| :range |Property| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The ends that are owned by the association itself.")))

(def-mm-constraint "no_derivation" |Association| 
    ""
    :operation-body "not self.isDerived")

(def-mm-constraint "owns_memberEnds" |Association| 
    ""
    :operation-body "self.memberEnd->symmetricDifference(self.ownedEnd)->isEmpty()")


(def-mm-class |Behavior| (:FUML "fUML") (|Class|)
"  The concept of Behavior is extended to own ParameterSets."
  ((|context| :range |BehavioredClassifier| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The classifier that is the context for the execution of the behavior. If
  the behavior is owned by a BehavioredClassifier, that classifier is the
  context. Otherwise, the context is the first BehavioredClassifier reached
  by following the chain of owner relationships. For example, following this
  algorithm, the context of an entry action in a state machine is the classifier
  that owns the state machine. The features of the context classifier as
  well as the elements visible to the context classifier are visible to the
  behavior.")
   (|isReentrant| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether the behavior can be invoked while it is still executing from
  a previous invocation.")
   (|ownedParameter| :range |Parameter| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  References a list of parameters to the behavior which describes the order
  and type of arguments that can be given when the behavior is invoked and
  of the values which will be returned when the behavior completes its execution.")
   (|specification| :range |BehavioralFeature| :multiplicity (1 1 )
    :documentation
   "  Designates a behavioral feature that the behavior implements. The behavioral
  feature must be owned by the classifier that owns the behavior or be inherited
  by it. The parameters of the behavioral feature and the implementing behavior
  must match. If a behavior does not have a specification, it is directly
  associated with a classifier (i.e., it is the behavior of the classifier
  as a whole).")))

(def-mm-constraint "reentrant_behavior" |Behavior| 
    ""
    :operation-body "self.isReentrant")


(def-mm-class |BehavioralFeature| (:FUML "fUML") (|Feature|)
   ""
  ((|concurrency| :range |CallConcurrencyKind| :multiplicity (1 1 )
    :documentation
   "  Specifies the semantics of concurrent calls to the same passive instance
  (i.e., an instance originating from a class with isActive being false).
  Active instances control access to their own behavioral features.")
   (|isAbstract| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, then the behavioral feature does not have an implementation, and
  one must be supplied by a more specific element. If false, the behavioral
  feature must have an implementation in the classifier or one must be inherited
  from a more general element.")
   (|method| :range |Behavior| :multiplicity (1 * )
    :documentation
   "  A behavioral description that implements the behavioral feature. There
  may be at most one behavior for a particular pairing of a classifier (as
  owner of the behavior) and a behavioral feature (as specification of the
  behavior).")
   (|owedParameter| :range |Parameter| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  Specifies the ordered set of formal parameters owned by this BehavioralFeature.
  The parameter direction can be 'in', 'inout', 'out', pr 'return' to specify
  input, output, or return parameters.")))

(def-mm-constraint "sequentiality" |BehavioralFeature| 
    ""
    :operation-body "self.concurrency = CallConcurrencyKind::sequential")


(def-mm-class |BehavioredClassifier| (:FUML "fUML") (|Classifier|)
"  A classifier can have behavior specifications defined in its namespace.
  One of these may specify the behavior of the classifier itself."
  ((|classifierBehavior| :range |Behavior| :multiplicity (1 1 )
    :documentation
   "  A behavior specification that specifies the behavior of the classifier
  itself.")
   (|ownedBehavior| :range |Behavior| :multiplicity (1 * )
    :documentation
   "  References behavior specifications owned by a classifier.")))

(def-mm-constraint "allowed_owned_behaviors" |BehavioredClassifier| 
    ""
    :operation-body "self.ownedBehavior->forAll(b:Behavior|b = self.classifierBehavior xor self.allFeatures()->includes(b.specification))")


(def-mm-class |CallAction| (:FUML "fUML") (|InvocationAction|)
"  CallAction is an abstract class for actions that invoke behavior and receive
  return values."
  ((|callAction| :range |OutputPin| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  A list of output pins where the results of performing the invocation are
  placed.")
   (|isSynchronous| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, the call is synchronous and the caller waits for completion of
  the invoked behavior.If false, the call is asynchronous and the caller
  proceeds immediately and does not expect a return values.")))

(def-mm-constraint "type_ordering_multiplicity" |CallAction| 
    ""
    :operation-body "true")

(def-mm-constraint "number_and_order" |CallAction| 
    ""
    :operation-body "true")

(def-mm-constraint "synchronous_call" |CallAction| 
    ""
    :operation-body "true")


(def-mm-class |CallBehaviorAction| (:FUML "fUML") (|CallAction|)
"  CallBehaviorAction is a call action that invokes a behavior directly rather
  than invoking a behavioral feature that, in turn, results in the invocation
  of that behavior. The argument values of the action are available to the
  execution of the invoked behavior. For synchronous calls the execution
  of the call behavior action waits until the execution of the invoked behavior
  completes and a result is returned on its output pin. The action completes
  immediately without a result, if the call is asynchronous. In particular,
  the invoked behavior may be an activity."
  ((|behavior| :range |Behavior| :multiplicity (1 1 )
    :documentation
   "  The invoked behavior. It must be capable of accepting and returning control.")))

(def-mm-constraint "proper_context" |CallBehaviorAction| 
    ""
    :operation-body "self.context->notEmpty() implies self.activity.")

(def-mm-constraint "inactive_behavior" |CallBehaviorAction| 
    ""
    :operation-body "not self.behavior.isActive")

(def-mm-constraint "is_synchronous" |CallBehaviorAction| 
    ""
    :operation-body "self.isSynchronous")


(def-mm-class |CallOperationAction| (:FUML "fUML") (|CallAction|)
"  CallOperationAction is an action that transmits an operation call request
  to the target object, where it may cause the invocation of associated behavior.
  The argument values of the action are available to the execution of the
  invoked behavior. If the action is marked synchronous, the execution of
  the call operation action waits until the execution of the invoked behavior
  completes and a reply transmission is returned to the caller; otherwise
  execution of the action is complete when the invocation of the operation
  is established and the execution of the invoked operation proceeds concurrently
  with the execution of the calling behavior. Any values returned as part
  of the reply transmission are put on the result output pins of the call
  operation action. Upon receipt of the reply transmission, execution of
  the call operation action is complete."
  ((|operation| :range |Operation| :multiplicity (1 1 )
    :documentation
   "  The operation to be invoked by the action execution.")
   (|target| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  The target object to which the request is sent. The classifier of the target
  object is used to dynamically determine a behavior to invoke. This object
  constitutes the context of the execution of the operation.")))

(def-mm-constraint "is_synchronous" |CallOperationAction| 
    ""
    :operation-body "self.isSynchronous")


(def-mm-class |Class| (:FUML "fUML") (|BehavioredClassifier|)
   ""
  ((|isAbstract| :range |Boolean| :multiplicity (1 1 )
  :redefined-property (|_yjlKlWzXEd2MSMFSK8y2XA| NIL) 
    :documentation
   "  If true, the Classifier does not provide a complete declaration and can
  typically not be instantiated. An abstract classifier is intended to be
  used by other classifiers e.g. as the target of general metarelationships
  or generalization relationships.")
   (|isActive| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Determines whether an object specified by this class is active or not.
  If true, then the owning class is referred to as an active class. If false,
  then such a class is referred to as a passive class.")
   (|ownedAttribute| :range |Property| :multiplicity (1 * ))
   (|ownedOperation| :range |Operation| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The operations owned by the class.")
   (|ownedReception| :range |Reception| :multiplicity (1 * )
    :documentation
   "  Receptions that objects of this class are willing to accept.")
   (|superClass| :range |Class| :multiplicity (1 * )
  :is-derived-p t 
    :documentation
   "  This gives the superclasses of a class.")))

(def-mm-constraint "active_class" |Class| 
    ""
    :operation-body "self.isActive implies (self.oclIsKindOf(uml::Behavior) xor self.classifierBehavior->notEmpty())")


(def-mm-class |Classifier| (:FUML "fUML") (|Type|)
   ""
  ((|attribute| :range |Property| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Refers to all of the Properties that are direct (i.e. not inherited or
  import fUML.Syntax.d) attributes of the classifier.")
   (|feature| :range |Feature| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Specifies each feature defined in the classifier.")
   (|general| :range |Classifier| :multiplicity (1 * )
  :is-derived-p t )
   (|generalization| :range |Generalization| :multiplicity (1 * )
    :documentation
   "  Specifies the Generalization relationships for this Classifier. These Generalizations
  navigaten to more general classifiers in the generalization hierarchy.")
   (|inheritedMember| :range |NamedElement| :multiplicity (1 * ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Specifies all elements inherited by this classifier from the general classifiers.")
   (|isAbstract| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, the Classifier does not provide a complete declaration and can
  typically not be instantiated. An abstract classifier is intended to be
  used by other classifiers e.g. as the target of general metarelationships
  or generalization relationships.")))


(def-mm-class |Clause| (:FUML "fUML") (|Element|)
"  A clause is an element that represents a single branch of a conditional
  construct, including a test and a body section. The body section is executed
  only if (but not necessarily if) the test section evaluates true."
  ((|body| :range |ExecutableNode| :multiplicity (1 * )
    :documentation
   "  A nested activity fragment that is executed if the test evaluates to true
  and the clause is chosen over any concurrent clauses that also evaluate
  to true.")
   (|bodyOutput| :range |OutputPin| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  A list of output pins within the body fragment whose values are moved to
  the result pins of the containing conditional node after execution of the
  clause body.")
   (|decider| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  An output pin within the test fragment the value of which is examined after
  execution of the test to determine whether the body should be executed.")
   (|predecessorClause| :range |Clause| :multiplicity (1 * )
    :documentation
   "  A set of clauses whose tests must all evaluate false before the current
  clause can be tested.")
   (|successorClause| :range |Clause| :multiplicity (1 * )
    :documentation
   "  A set of clauses which may not be tested unless the current clause tests
  false.")
   (|test| :range |ExecutableNode| :multiplicity (1 * )
    :documentation
   "  A nested activity fragment with a designated output pin that specifies
  the result of the test.")))

(def-mm-constraint "body_output_pins" |Clause| 
    ""
    :operation-body "true")

(def-mm-constraint "decider_output" |Clause| 
    ""
    :operation-body "true")


(def-mm-class |ClearAssociationAction| (:FUML "fUML") (|Action|)
"  This action destroys all links of an association that have a particular
  object at one end."
  ((|association| :range |Association| :multiplicity (1 1 )
    :documentation
   "  Association to be cleared.")
   (|object| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the input pin from which is obtained the object whose participation
  in the association is to be cleared.")))

(def-mm-constraint "multiplicity" |ClearAssociationAction| 
    ""
    :operation-body "self.object.multiplicity.is(1,1)")

(def-mm-constraint "same_type" |ClearAssociationAction| 
    ""
    :operation-body "self.association->exists(end.type = self.object.type)")


(def-mm-class |ClearStructuralFeatureAction| (:FUML "fUML") (|StructuralFeatureAction|)
"  This action removes all values of a structural feature."
  ((|result| :range |OutputPin| :multiplicity (1 1 ))))


(def-mm-class |Comment| (:FUML "fUML") NIL
   ""
  ((|annotatedElement| :range |Element| :multiplicity (1 * ))
   (|body| :range |String| :multiplicity (1 1 ))))


(def-mm-class |ConditionalNode| (:FUML "fUML") (|StructuredActivityNode|)
"  A conditional node consists of one or more clauses. Each clause consists
  of a test section and a body section. When the conditional node begins
  execution, the test sections of the clauses are executed. If one or more
  test sections yield a true value, one of the corresponding body sections
  will be executed. If more than one test section yields a true value, only
  one body section will be executed. The choice is nondeterministic unless
  the test sequence of clauses is specified. If no test section yields a
  true value, then no body section is executed; this may be a semantic error
  if output values are expected from the conditional node.In general, test
  section may be executed in any order, including simultaneously (if the
  underlying execution architecture supports it). The result may therefore
  be nondeterministic if more than one test section can be true concurrently.
  To enforce ordering of evaluation, sequencing constraints may be specified
  among clauses. One frequent case is a total ordering of clauses, in which
  case the clause execution order is determinate. If it is impossible for
  more than one test section to evaluate true simultaneously, the result
  is deterministic and it is unnecessary to order the clauses, as ordering
  may impose undesirable and unnecessary restrictions on implementation.
  Note that, although evaluation of test sections may be specified as concurrent,
  this does not require that the implementation evaluate them in parallel;
  it merely means that the model does not impose any order on evaluation.An
  'else' clause is a clause that is a successor to all other clauses in the
  conditional and whose test part always returns true.Output values created
  in the test or body section of a clause are potentially available for use
  outside the conditional. However, any value used outside the conditional
  must be created in every clause, otherwise an undefined value would be
  accessed if a clause not defining the value were executed."
  ((|clause| :range |Clause| :multiplicity (1 * )
    :documentation
   "  Set of clauses composing the conditional.")
   (|isAssured| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, the modeler asserts that at least one test will succeed.")
   (|isDeterminate| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, the modeler asserts that at most one test will succeed.")
   (|result| :range |OutputPin| :multiplicity (1 * )
  :is-ordered-p t :subsetted-properties ((|_yjlI8GzXEd2MSMFSK8y2XA| NIL)) 
    :documentation
   "  A list of output pins that constitute the data flow outputs of the conditional.")))

(def-mm-constraint "result_no_incoming" |ConditionalNode| 
    ""
    :operation-body "true")


(def-mm-class |ControlFlow| (:FUML "fUML") (|ActivityEdge|)
"  Objects and data cannot pass along a control flow edge."
  ())

(def-mm-constraint "object_nodes" |ControlFlow| 
    ""
    :operation-body "true")


(def-mm-class |ControlNode| (:FUML "fUML") (|ActivityNode|)
"  A control node is an activity node used to coordinate the flows between
  other nodes. It covers initial node, final node and its children, fork
  node, join node, decision node, and merge node."
  ())


(def-mm-class |CreateLinkAction| (:FUML "fUML") (|WriteLinkAction|)
"  This action can be used to create links and link objects. There is no return
  value in either case. This is so that no change of the action is required
  if the association is changed to an association class or vice versa. CreateLinkAction
  uses a specialization of LinkEndData called LinkEndCreationData, to support
  ordered associations. The insertion point is specified at runtime by an
  additional input pin, which is required for ordered association ends and
  omitted for unordered ends. The insertion point is a positive integer giving
  the position to insert the link, or unlimited, to insert at the end. Reinserting
  an existing end at a new position in an ordered unique structural feature
  moves the end to that position. CreateLinkAction also uses LinkEndCreationData
  to support the destruction of existing links of the association that connect
  any of the objects of the new link. When the link is created, this option
  is available on an end-by-end basis, and causes all links of the association
  emanating from the specified ends to be destroyed before the new link is
  created."
  ((|endData| :range |LinkEndCreationData| :multiplicity (2 * )
  :redefined-property (|_yjlM0mzXEd2MSMFSK8y2XA| NIL) 
    :documentation
   "  Specifies ends of association and inputs.")))

(def-mm-constraint "association_not_abstract" |CreateLinkAction| 
    ""
    :operation-body "self.association().isAbstract = #false")


(def-mm-class |CreateObjectAction| (:FUML "fUML") (|Action|)
"  CreateObjectAction is an action that creates an object that conforms to
  a statically specified classifier and puts it on an output pin at runtime."
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
    :documentation
   "  Classifier to be instantiated.")
   (|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "fUML_is_class" |CreateObjectAction| 
    ""
    :operation-body "self.classifier.oclIsKindOf(Class)")

(def-mm-constraint "multiplicity" |CreateObjectAction| 
    ""
    :operation-body "self.result.multiplicity.is(1,1)")

(def-mm-constraint "same_type" |CreateObjectAction| 
    ""
    :operation-body "self.result.type = self.classifier")

(def-mm-constraint "classifier_not_association_class" |CreateObjectAction| 
    ""
    :operation-body "not self.classifier.oclIsKindOf(AssociationClass)")

(def-mm-constraint "classifier_not_abstract" |CreateObjectAction| 
    ""
    :operation-body "not (self.classifier.isAbstract = #true)")


(def-mm-class |DataType| (:FUML "fUML") (|Classifier|)
"  A data type is a type whose instances are identified only by their value.
  A DataType may contain attributes to support the modeling of structured
  data types.A typical use of data types would be to represent programming
  language primitive types or CORBA basic types. For example, integer and
  string types are often treated as data types."
  ((|ownedAttribute| :range |Property| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The Attributes owned by the DataType.")
   (|ownedOperation| :range |Operation| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The Operations owned by the DataType.")))


(def-mm-class |DecisionNode| (:FUML "fUML") (|ControlNode|)
"  A decision node has one incoming edge and multiple outgoing activity edges."
  ((|decisionInput| :range |Behavior| :multiplicity (1 1 )
    :documentation
   "  Provides input to guard specifications on edges outgoing from the decision
  node.")
   (|decisionInputFlow| :range |ObjectFlow| :multiplicity (1 1 ))))

(def-mm-constraint "edges" |DecisionNode| 
    ""
    :operation-body "true")

(def-mm-constraint "input_parameter" |DecisionNode| 
    ""
    :operation-body "true")

(def-mm-constraint "one_incoming_edge" |DecisionNode| 
    ""
    :operation-body "true")


(def-mm-class |DestroyLinkAction| (:FUML "fUML") (|WriteLinkAction|)
"  This action destroys a link or a link object. Link objects can also be
  destroyed with DestroyObjectAction. The link is specified in the same way
  as link creation, even for link objects. This allows actions to remain
  unchanged when their associations are transformed from ordinary ones to
  association classes and vice versa.DestroyLinkAction uses a specialization
  of LinkEndData, called LinkEndDestructionData, to support ordered nonunique
  associations. The position of the link to be destroyed is specified at
  runtime by an additional input pin, which is required for ordered nonunique
  association ends and omitted for other kinds of ends. This is a positive
  integer giving the position of the link to destroy.DestroyLinkAction also
  uses LinkEndDestructionData to support the destruction of duplicate links
  of the association on ends that are nonunique. This option is available
  on an end-by-end basis, and causes all duplicate links of the association
  emanating from the specified ends to be destroyed."
  ((|endData| :range |LinkEndDestructionData| :multiplicity (2 * )
  :redefined-property (|_yjlM0mzXEd2MSMFSK8y2XA| NIL) 
    :documentation
   "  Specifies ends of association and inputs.")))


(def-mm-class |DestroyObjectAction| (:FUML "fUML") (|Action|)
"  This action destroys the object on its input pin at runtime. The object
  may be a link object, in which case the semantics of DestroyLinkAction
  also applies."
  ((|isDestroyLinks| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether links in which the object participates are destroyed
  along with the object.")
   (|isDestroyOwnedObjects| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether objects owned by the object are destroyed along with
  the object.")
   (|target| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  The input pin providing the object to be destroyed.")))

(def-mm-constraint "no_type" |DestroyObjectAction| 
    ""
    :operation-body "self.target.type->size() = 0")

(def-mm-constraint "multiplicity" |DestroyObjectAction| 
    ""
    :operation-body "self.target.multiplicity.is(1,1)")


(def-mm-class |Element| (:FUML "fUML") NIL
"  An element is a constituent of a model. An element can own comments."
  ((|ownedComment| :range |Comment| :multiplicity (1 * ))
   (|ownedElement| :range |Element| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The Elements owned by this element.")
   (|owner| :range |Element| :multiplicity (1 1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The Element that owns this element.")))


(def-mm-class |Enumeration| (:FUML "fUML") (|DataType|)
"  Enumeration is a kind of data type, whose instances may be any of a number
  of user-defined enumeration literals.It is possible to extend the set of
  applicable enumeration literals in other packages or profiles."
  ((|ownedLiteral| :range |EnumerationLiteral| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The ordered set of literals for this Enumeration.")))


(def-mm-class |EnumerationLiteral| (:FUML "fUML") (|InstanceSpecification|)
"  An enumeration literal is a user-defined data value for an enumeration."
  ((|enumeration| :range |Enumeration| :multiplicity (1 1 )
    :documentation
   "  The Enumeration that this EnumerationLiteral is a member of.")))


(def-mm-class |Event| (:FUML "fUML") NIL
"  An event is the specification of some occurrence that may potentially trigger
  effects by an object."
  ())


(def-mm-class |ExecutableNode| (:FUML "fUML") (|ActivityNode|)
"  An executable node is an abstract class for activity nodes that may be
  executed. It is used as an attachment point for exception handlers."
  ())


(def-mm-class |ExpansionNode| (:FUML "fUML") (|ObjectNode|)
"  An expansion node is an object node used to indicate a flow across the
  boundary of an expansion region. A flow into a region contains a collection
  that is broken into its individual elements inside the region, which is
  executed once per element. A flow out of a region combines individual elements
  into a collection for use outside the region."
  ((|regionAsInput| :range |ExpansionRegion| :multiplicity (1 1 )
    :documentation
   "  The expansion region for which the node is an input.")
   (|regionAsOutput| :range |ExpansionRegion| :multiplicity (1 1 )
    :documentation
   "  The expansion region for which the node is an output.")))


(def-mm-class |ExpansionRegion| (:FUML "fUML") (|StructuredActivityNode|)
   ""
  ((|inputElement| :range |ExpansionNode| :multiplicity (1 * )
    :documentation
   "  An object node that holds a separate element of the input collection during
  each of the multiple executions of the region.")
   (|mode| :range |ExpansionKind| :multiplicity (1 1 )
    :documentation
   "  The way in which the executions interact:parallel: all interactions are
  independentiterative: the interactions occur in order of the elementsstream:
  a stream of values flows into a single execution")
   (|outputElement| :range |ExpansionNode| :multiplicity (1 * )
    :documentation
   "  An object node that accepts a separate element of the output collection
  during each of the multiple executions of the region. The values are formed
  into a collection that is available when the execution of the region is
  complete.")))

(def-mm-constraint "fUML_no_output_pins" |ExpansionRegion| 
    ""
    :operation-body "self.output->isEmpty()")

(def-mm-constraint "fUML_mode_cannot_be_stream" |ExpansionRegion| 
    ""
    :operation-body "self.mode != ExpansionKind::stream")

(def-mm-constraint "fUML_no_crossing_edges" |ExpansionRegion| 
    ""
    :operation-body "self.edge->forAll(self.node->includes(source) and self.node->includes(target))")


(def-mm-class |Feature| (:FUML "fUML") (|RedefinableElement|)
"  A feature declares a behavioral or structural characteristic of instances
  of classifiers. Feature is an abstract metaclass."
  ((|featuringClassifier| :range |Classifier| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The Classifiers that have this Feature as a feature.")
   (|isStatic| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether this feature characterizes individual instances classified
  by the classifier (false) or the classifier itself (true).")))

(def-mm-constraint "non_static" |Feature| 
    ""
    :operation-body "not self.isStatic")


(def-mm-class |FinalNode| (:FUML "fUML") (|ControlNode|)
"  A final node is an abstract control node at which a flow in an activity
  stops."
  ())

(def-mm-constraint "no_outgoing_edges" |FinalNode| 
    ""
    :operation-body "true")


(def-mm-class |ForkNode| (:FUML "fUML") (|ControlNode|)
"  A fork node has one incoming edge and multiple outgoing edges."
  ())

(def-mm-constraint "edges" |ForkNode| 
    ""
    :operation-body "true")

(def-mm-constraint "one_incoming_edge" |ForkNode| 
    ""
    :operation-body "true")


(def-mm-class |FunctionBehavior| (:FUML "fUML") (|OpaqueBehavior|)
"  A function behavior is an opaque behavior that does not access or modify
  any objects or other external data."
  ())

(def-mm-constraint "types_of_parameters" |FunctionBehavior| 
    ""
    :operation-body "def: hasAllDataTypeAttributes(d : DataType) : Boolean =

  d.ownedAttribute->forAll(a |

    a.type.oclIsTypeOf(DataType) and

      hasAllDataTypeAttributes(a.type))

self.ownedParameters->forAll(p | p.type.notEmpty() and

  p.oclIsTypeOf(DataType) and hasAllDataTypeAttributes(p))")

(def-mm-constraint "one_output_parameter" |FunctionBehavior| 
    ""
    :operation-body "self.ownedParameters->

  select(p | p.direction=#out or p.direction=#inout or p.direction=#return)->size() >= 1")


(def-mm-class |Generalization| (:FUML "fUML") (|Element|)
"  A generalization relates a specific classifier to a more general classifier,
  and is owned by the specific classifier."
  ((|generalization| :range |Classifier| :multiplicity (1 1 )
    :documentation
   "  References the general classifier in the Generalization relationship.")
   (|isSubstitutable| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Indicates whether the specific classifier can be used wherever the general
  classifier can be used. If true, the execution traces of the specific classifier
  will be a superset of the execution traces of the general classifier.")
   (|specific| :range |Classifier| :multiplicity (1 1 )
    :documentation
   "  References the specializing classifier in the Generalization relationship.")))

(def-mm-constraint "generalization_same_classifier" |Generalization| 
    ""
    :operation-body "true")


(def-mm-class |InitialNode| (:FUML "fUML") (|ControlNode|)
"  An activity may have more than one initial node."
  ())

(def-mm-constraint "control_edges" |InitialNode| 
    ""
    :operation-body "true")

(def-mm-constraint "no_incoming_edges" |InitialNode| 
    ""
    :operation-body "true")


(def-mm-class |InputPin| (:FUML "fUML") (|Pin|)
"  An input pin is a pin that holds input values to be consumed by an action."
  ())


(def-mm-class |InstanceSpecification| (:FUML "fUML") (|NamedElement|)
"  An instance specification specifies existence of an entity in a modeled
  system and completely or partially describes the entity.The description
  may include:- Classification of the entity by one or more classifiers of
  which the entity is an instance. If the only classifier specified is abstract,
  then the instance specification only partially describes the entity.- The
  kind of instance, based on its classifier or classifiers -- for example,
  an instance specification whose classifier is a class describes an object
  of that class, while an instance specification whose classifier is an association
  describes a link of that association.- Specification of values of structural
  features of the entity. Not all structural features of all classifiers
  of the instance specification need be represented by slots, in which case
  the instance specification is a partial description.- Specification of
  how to compute, derive or construct the instance (optional).InstanceSpecification
  is a concrete class."
  ((|classifier| :range |Classifier| :multiplicity (1 * )
    :documentation
   "  The classifier or classifiers of the represented instance. If multiple
  classifiers are specified, the instance is classified by all of them.")
   (|slot| :range |Slot| :multiplicity (1 * )
  :subsetted-properties ((|_yjlL2GzXEd2MSMFSK8y2XA| NIL)) 
    :documentation
   "  A slot giving the value or values of a structural feature of the instance.
  An instance specification can have one slot per structural feature of its
  classifiers, including inherited features. It is not necessary to model
  a slot for each structural feature, in which case the instance specification
  is a partial description.")))

(def-mm-constraint "possible_classifiers" |InstanceSpecification| 
    ""
    :operation-body "self.classifier->forAll(oclIsKindOf(uml::Class)) xor
(self.classifier->size() = 1 and 
 (self.classifier->forAll(oclIsKindOf(uml::DataType) 
  or oclIsKindOf(uml::Enumeration))))")


(def-mm-class |InstanceValue| (:FUML "fUML") (|ValueSpecification|)
"  An instance value specifies the value modeled by an instance specification."
  ((|instance| :range |InstanceSpecification| :multiplicity (1 1 )
    :documentation
   "  The instance that is the specified value.")))

(def-mm-constraint "allowedClassifiers" |InstanceValue| 
    ""
    :operation-body "let cls : Set(Classifier) = self.instance.classifier in
(cls->size() = 1 implies cls->forAll(oclIsKindOf(uml::DataType))) or
(cls->size() > 0 implies cls->forAll(oclIsKindOf(uml::Class)))")


(def-mm-class |InvocationAction| (:FUML "fUML") (|Action|)
"  In addition to targeting an object, invocation actions can also invoke
  behavioral features on ports from where the invocation requests are routed
  onwards on links deriving from attached connectors. Invocation actions
  may also be sent to a target via a given port, either on the sending object
  or on another object."
  ())

(def-mm-constraint "on_port_receiver" |InvocationAction| 
    ""
    :operation-body "true")


(def-mm-class |JoinNode| (:FUML "fUML") (|ControlNode|)
"  A join node has multiple incoming edges and one outgoing edge. In CompleteActivities,
  Join nodes have a Boolean value specification using the names of the incoming
  edges to specify the conditions under which the join will emit a token."
  ((|isCombineDuplicate| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether tokens having objects with the same identity are combined
  into one by the join.")))

(def-mm-constraint "incoming_object_flow" |JoinNode| 
    ""
    :operation-body "(self.incoming.select(e | e.isTypeOf(ObjectFlow)->notEmpty() implies

  self.outgoing.isTypeOf(ObjectFlow)) and

    (self.incoming.select(e | e.isTypeOf(ObjectFlow)->empty() implies

      self.outgoing.isTypeOf(ControlFlow))")

(def-mm-constraint "one_outgoing_edge" |JoinNode| 
    ""
    :operation-body "self.outgoing->size() = 1")


(def-mm-class |LinkAction| (:FUML "fUML") (|Action|)
"  A link action creates, destroys, or reads links, identifying a link by
  its end objects and qualifier values, if any."
  ((|endData| :range |LinkEndData| :multiplicity (2 * )
    :documentation
   "  Data identifying one end of a link by the objects on its ends and qualifiers.")))

(def-mm-constraint "same_pins" |LinkAction| 
    ""
    :operation-body "self.input->asSet() =
let ledpins : Set = self.endData->collect(value) in
if self.oclIsKindOf(LinkEndCreationData)
then ledpins->union(self.endData.oclAsType(LinkEndCreationData).insertAt)
else ledpins
")

(def-mm-constraint "not_static" |LinkAction| 
    ""
    :operation-body "self.endData->forall(end.oclisKindOf(NavigableEnd) implies end.isStatic = #false")

(def-mm-constraint "same_association" |LinkAction| 
    ""
    :operation-body "self.endData->collect(end) = self.association()->collect(connection))")


(def-mm-class |LinkEndCreationData| (:FUML "fUML") (|LinkEndData|)
"  This class is required when using CreateLinkAction, to specify insertion
  points for ordered ends and for replacing all links at end. A link cannot
  be passed as a runtime value to or from an action. Instead, a link is identified
  by its end objects and qualifier values, as required. This requires more
  than one piece of data, namely, the statically-specified end in the user
  model, the object on the end, and the qualifier values for that end. These
  pieces are brought together around LinkEndData. Each association end is
  identified separately with an instance of the LinkEndData class.Qualifier
  values are used in CompleteActions to identify links to create."
  ((|insertAt| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Specifies where the new link should be inserted for ordered association
  ends, or where an existing link should be moved to. The type of the input
  is UnlimitedNatural, but the input cannot be zero. This pin is omitted
  for association ends that are not ordered.")
   (|isReplaceAll| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether the existing links emanating from the object on this
  end should be destroyed before creating a new link.")))

(def-mm-constraint "single_input_pin" |LinkEndCreationData| 
    ""
    :operation-body "let insertAtPins : Collection = self.insertAt in
if self.end.ordering = #unordered
then insertAtPins->size() = 0
else let insertAtPin : InputPin = insertAts->asSequence()->first() in
insertAtPins->size() = 1
and insertAtPin.type = UnlimitedNatural
and insertAtPin.multiplicity.is(1,1))
endif
")

(def-mm-constraint "create_link_action" |LinkEndCreationData| 
    ""
    :operation-body "self.LinkAction.oclIsKindOf(CreateLinkAction)")


(def-mm-class |LinkEndData| (:FUML "fUML") (|Element|)
"  LinkEndData is not an action. It is an element that identifies links. It
  identifies one end of a link to be read or written by the children of LinkAction.
  A link cannot be passed as a runtime value to or from an action. Instead,
  a link is identified by its end objects and qualifier values, if any. This
  requires more than one piece of data, namely, the staticallyspecified end
  in the user model, the object on the end, and the qualifier values for
  that end, if any. These pieces are brought together around LinkEndData.
  Each association end is identified separately with an instance of the LinkEndData
  class."
  ((|end| :range |Property| :multiplicity (1 1 )
    :documentation
   "  Association end for which this link-end data specifies values.")
   (|value| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Input pin that provides the specified object for the given end. This pin
  is omitted if the link-end data specifies an 'open' end for reading.")))

(def-mm-constraint "end_object_input_pin" |LinkEndData| 
    ""
    :operation-body "self.value->excludesAll(self.qualifier.value)")

(def-mm-constraint "qualifiers" |LinkEndData| 
    ""
    :operation-body "self.qualifier->collect(qualifier) = self.end.qualifier")

(def-mm-constraint "multiplicity" |LinkEndData| 
    ""
    :operation-body "self.value.multiplicity.is(1,1)")

(def-mm-constraint "same_type" |LinkEndData| 
    ""
    :operation-body "self.value.type = self.end.type")

(def-mm-constraint "property_is_association_end" |LinkEndData| 
    ""
    :operation-body "self.end.association->size() = 1")


(def-mm-class |LinkEndDestructionData| (:FUML "fUML") (|LinkEndData|)
"  This class is required when using DestroyLinkAction, to specify links to
  destroy for nonunique ordered ends. A link cannot be passed as a runtime
  value to or from an action.Qualifier values are used in CompleteActions
  to identify links to destroy."
  ((|destroyAt| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Specifies the position of an existing link to be destroyed in ordered nonunique
  association ends. The type of the pin is UnlimitedNatural, but the value
  cannot be zero or unlimited.")
   (|isDestroyDuplicates| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether to destroy duplicates of the value in nonunique association
  ends.")))

(def-mm-constraint "unlimited_natural_and_multiplicity" |LinkEndDestructionData| 
    ""
    :operation-body "true")

(def-mm-constraint "destroy_link_action" |LinkEndDestructionData| 
    ""
    :operation-body "true")


(def-mm-class |LiteralBoolean| (:FUML "fUML") (|LiteralSpecification|)
"  A literal boolean contains a Boolean-valued attribute."
  ((|value| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  The specified Boolean value.")))


(def-mm-class |LiteralInteger| (:FUML "fUML") (|LiteralSpecification|)
"  A literal integer contains an Integer-valued attribute."
  ((|value| :range |Integer| :multiplicity (1 1 )
    :documentation
   "  The specified Integer value.")))


(def-mm-class |LiteralNull| (:FUML "fUML") (|LiteralSpecification|)
"  A literal null is used to represent null, i.e., the absence of a value."
  ())


(def-mm-class |LiteralSpecification| (:FUML "fUML") (|ValueSpecification|)
"  A literal specification is an abstract specialization of ValueSpecification
  that identifies a literal constant being modeled."
  ())


(def-mm-class |LiteralString| (:FUML "fUML") (|LiteralSpecification|)
"  A literal string contains a String-valued attribute."
  ((|value| :range |String| :multiplicity (1 1 )
    :documentation
   "  The specified String value.")))


(def-mm-class |LiteralUnlimitedNatural| (:FUML "fUML") (|LiteralSpecification|)
"  A literal unlimited natural contains a UnlimitedNatural-valued attribute."
  ((|value| :range |UnlimitedNatural| :multiplicity (1 1 )
    :documentation
   "  The specified UnlimitedNatural value.")))


(def-mm-class |LoopNode| (:FUML "fUML") (|StructuredActivityNode|)
   ""
  ((|bodyOutput| :range |OutputPin| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  A list of output pins within the body fragment the values of which are
  moved to the loop variable pins after completion of execution of the body,
  before the next iteration of the loop begins or before the loop exits.")
   (|bodyPart| :range |ExecutableNode| :multiplicity (1 * ))
   (|decider| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  An output pin within the test fragment the value of which is examined after
  execution of the test to determine whether to execute the loop body.")
   (|isTestedFirst| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, the test is performed before the first execution of the body.If
  false, the body is executed once before the test is performed.")
   (|loopVariable| :range |OutputPin| :multiplicity (1 * ))
   (|loopVariableInput| :range |InputPin| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  A list of values that are moved into the loop variable pins before the
  first iteration of the loop.")
   (|result| :range |OutputPin| :multiplicity (1 * ))
   (|setupPart| :range |ExecutableNode| :multiplicity (1 * ))
   (|test| :range |ExecutableNode| :multiplicity (1 * )
    :documentation
   "  The set of nodes, edges, and designated value that compute a Boolean value
  to determine if another execution of the body will be performed.")))

(def-mm-constraint "noSetupParts_in_fUML" |LoopNode| 
    ""
    :operation-body "self.setupPart->isEmpty()")


(def-mm-class |MergeNode| (:FUML "fUML") (|ControlNode|)
"  A merge node has multiple incoming edges and a single outgoing edge."
  ())

(def-mm-constraint "edges" |MergeNode| 
    ""
    :operation-body "true")

(def-mm-constraint "one_outgoing_edge" |MergeNode| 
    ""
    :operation-body "true")


(def-mm-class |MessageEvent| (:FUML "fUML") (|Event|)
"  A message event specifies the receipt by an object of either a call or
  a signal. MessageEvent is an abstract metaclass."
  ())


(def-mm-class |MultiplicityElement| (:FUML "fUML") (|Element|)
"  [Should be abstract.]"
  ((|isOrdered| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  For a multivalued multiplicity, this attribute specifies whether the values
  in an instantiation of this element are sequentially ordered.")
   (|isUnique| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  For a multivalued multiplicity, this attributes specifies whether the values
  in an instantiation of this element are unique.")
   (|lower| :range |Integer| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies the lower bound of the multiplicity interval, if it is expressed
  as an integer.")
   (|lowerValue| :range |ValueSpecification| :multiplicity (1 1 )
    :documentation
   "  The specification of the lower bound for this multiplicity.")
   (|upper| :range |UnlimitedNatural| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies the upper bound of the multiplicity interval, if it is expressed
  as an unlimited natural.")
   (|upperValue| :range |ValueSpecification| :multiplicity (1 1 )
    :documentation
   "  The specification of the upper bound for this multiplicity.")))

(def-mm-constraint "required_lower_and_upper_for_fUML" |MultiplicityElement| 
    ""
    :operation-body "self.upperValue->notEmpty() and
self.upperValue->asSequence()->first().oclIsKindOf(LiteralUnlimitedNatural) and
self.lowerValue->notEmpty() and
self.lowerValue->asSequence()->first().oclIsKindOf(LiteralInteger) ")

(def-mm-constraint "value_specification_constant" |MultiplicityElement| 
    ""
    :operation-body "true")

(def-mm-constraint "value_specification_no_side_effects" |MultiplicityElement| 
    ""
    :operation-body "true")

(def-mm-constraint "upper_ge_lower" |MultiplicityElement| 
    ""
    :operation-body "(upperBound()->notEmpty() and lowerBound()->notEmpty()) implies upperBound() >= lowerBound()")

(def-mm-constraint "lower_ge_0" |MultiplicityElement| 
    ""
    :operation-body "lowerBound()->notEmpty() implies lowerBound() >= 0")

(def-mm-constraint "upper_gt_0" |MultiplicityElement| 
    ""
    :operation-body "upperBound()->notEmpty() implies upperBound() > 0")


(def-mm-class |NamedElement| (:FUML "fUML") (|Element|)
"  NamedElement specializes Kernel::NamedElement and adds a composition association
  to Expression."
  ((|name| :range |String| :multiplicity (1 1 )
    :documentation
   "  The name of the NamedElement.")
   (|namespace| :range |Namespace| :multiplicity (1 1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t )
   (|qualifiedName| :range |String| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  A name which allows the NamedElement to be identified within a hierarchy
  of nested Namespaces. It is constructed from the names of the containing
  namespaces starting at the root of the hierarchy and ending with the name
  of the NamedElement itself.")
   (|visibility| :range |VisibilityKind| :multiplicity (1 1 )
    :documentation
   "  Determines where the NamedElement appears within different Namespaces within
  the overall model, and its accessibility.")))

(def-mm-constraint "visibility_needs_ownership" |NamedElement| 
    ""
    :operation-body "namespace->isEmpty() implies visibility->isEmpty()")

(def-mm-constraint "has_qualified_name" |NamedElement| 
    ""
    :operation-body "(self.name->notEmpty() and self.allNamespaces()->select(ns | ns.name->isEmpty())->isEmpty()) implies
  self.qualifiedName = self.allNamespaces()->iterate( ns : Namespace; result: String = self.name | ns.name->union(self.separator())->union(result))")

(def-mm-constraint "has_no_qualified_name" |NamedElement| 
    ""
    :operation-body "(self.name->isEmpty() or self.allNamespaces()->select(ns | ns.name->isEmpty())->notEmpty())

  implies self.qualifiedName->isEmpty()")


(def-mm-class |Namespace| (:FUML "fUML") (|PackageableElement|)
   ""
  ((|member| :range |NamedElement| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t )
   (|ownedMember| :range |NamedElement| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t )))


(def-mm-class |ObjectFlow| (:FUML "fUML") (|ActivityEdge|)
"  An object flow models the flow of values to or from object nodes."
  ((|isMulticast| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether the objects in the flow are passed by multicasting.")
   (|isMultireceive| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether the objects in the flow are gathered from respondents to
  multicasting.")))

(def-mm-constraint "selection_behaviour" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "target" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "transformation_behaviour" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "same_upper_bounds" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "no_multicast_or_receive" |ObjectFlow| 
    ""
    :operation-body "not (self.isMulticast or self.isMultireceive)")

(def-mm-constraint "compatible_types" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "is_multicast_or_is_multireceive" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "no_actions" |ObjectFlow| 
    ""
    :operation-body "true")

(def-mm-constraint "input_and_output_parameter" |ObjectFlow| 
    ""
    :operation-body "true")


(def-mm-class |ObjectNode| (:FUML "fUML") (|ActivityNode|)
"  An object node is an activity node that indicates an instance of a particular
  classifier, possibly in a particular state, may be available at a particular
  point in the activity. Object nodes can be used in a variety of ways, depending
  on where objects are flowing from and to, as described in the semantics
  section.Complete object nodes add support for token selection, limitation
  on the number of tokens, specifying the state required for tokens, and
  carrying control values."
  ((|isControlType| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether the type of the object node is to be treated as control.")
   (|ordering| :range |ObjectNodeOrderingKind| :multiplicity (1 1 )
    :documentation
   "  Tells whether and how the tokens in the object node are ordered for selection
  to traverse edges outgoing from the object node.")
   (|typedElement| :range |TypedElement| :multiplicity (1 1 ))))

(def-mm-constraint "fifo_ordering_no_control" |ObjectNode| 
    ""
    :operation-body "self.ordering = ObjectNodeOrderingKind::FIFO and not self.isControlType")

(def-mm-constraint "input_output_parameter" |ObjectNode| 
    ""
    :operation-body "true")

(def-mm-constraint "selection_behavior" |ObjectNode| 
    ""
    :operation-body "true")

(def-mm-constraint "not_unique" |ObjectNode| 
    ""
    :operation-body "isUnique = false")

(def-mm-constraint "object_flow_edges" |ObjectNode| 
    ""
    :operation-body "true")


(def-mm-class |OpaqueBehavior| (:FUML "fUML") (|Behavior|)
"  An behavior with implementation-specific semantics."
  ((|body| :range |String| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  Specifies the behavior in one or more languages.")
   (|opaqueBehavior| :range |String| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  Languages the body strings use in the same order as the body strings.")))

(def-mm-constraint "inactive" |OpaqueBehavior| 
    ""
    :operation-body "not self.isActive")

(def-mm-constraint "empty_body_and_language" |OpaqueBehavior| 
    ""
    :operation-body "self.opaqueBehavior->isEmpty() and self.body->isEmpty()")


(def-mm-class |Operation| (:FUML "fUML") (|BehavioralFeature|)
   ""
  ((|class| :range |Class| :multiplicity (1 1 )
    :documentation
   "  The class that owns this operation.")
   (|datatype| :range |DataType| :multiplicity (1 1 )
    :documentation
   "  The DataType that owns this Property.")
   (|isOrdered| :range |Boolean| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies whether the return parameter is ordered or not, if present.")
   (|isQuery| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether an execution of the BehavioralFeature leaves the state
  of the system unchanged (isQuery=true) or whether side effects may occur
  (isQuery=false).")
   (|isUnique| :range |Boolean| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies whether the return parameter is unique or not, if present.")
   (|lower| :range |Integer| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies the lower multiplicity of the return parameter, if present.")
   (|owedParameter| :range |Parameter| :multiplicity (1 * )
  :is-ordered-p t :redefined-property (|_yjlJ42zXEd2MSMFSK8y2XA| NIL) )
   (|redefinedOperation| :range |Operation| :multiplicity (1 * )
    :documentation
   "  References the Operations that are redefined by this Operation.")
   (|type| :range |Type| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies the return result of the operation, if present.")
   (|upper| :range |UnlimitedNatural| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  Specifies the upper multiplicity of the return parameter, if present.")))

(def-mm-constraint "zero_or_one_method" |Operation| 
    ""
    :operation-body "(self.isAbstract and self.method->isEmpty()) xor (not self.isAbstract and self.method->size() = 1)")


(def-mm-class |OutputPin| (:FUML "fUML") (|Pin|)
"  An output pin is a pin that holds output values produced by an action."
  ())


(def-mm-class |Package| (:FUML "fUML") (|Namespace|)
   ""
  ((|packageElement| :range |PackageableElement| :multiplicity (1 * ))))


(def-mm-class |PackageableElement| (:FUML "fUML") (|NamedElement|)
   ""
  ())


(def-mm-class |Parameter| (:FUML "fUML") (|MultiplicityElement| |TypedElement|)
"  Parameters are extended in complete activities to add support for streaming,
  exceptions, and parameter sets."
  ((|direction| :range |ParameterDirectionKind| :multiplicity (1 1 )
    :documentation
   "  Indicates whether a parameter is being sent into or out of a behavioral
  element.")
   (|effect| :range |ParameterEffectKind| :multiplicity (1 1 )
    :documentation
   "  Specifies the effect that the owner of the parameter has on values passed
  in or out of the parameter.")
   (|isException| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether an output parameter may emit a value to the exclusion of
  the other outputs.")
   (|isStream| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether an input parameter may accept values while its behavior is
  executing, or whether an output parameter post values while the behavior
  is executing.")
   (|multiplicityElement| :range |MultiplicityElement| :multiplicity (1 1 ))
   (|operation| :range |Operation| :multiplicity (1 1 )
    :documentation
   "  References the Operation owning this parameter.")))

(def-mm-constraint "no_exceptions_no_streaming_in_fUML" |Parameter| 
    ""
    :operation-body "not self.isException and
not self.isStream and
self.effect->isEmpty()")

(def-mm-constraint "in_and_out" |Parameter| 
    ""
    :operation-body "true")

(def-mm-constraint "reentrant_behaviors" |Parameter| 
    ""
    :operation-body "true")

(def-mm-constraint "not_exception" |Parameter| 
    ""
    :operation-body "true")

(def-mm-constraint "stream_and_exception" |Parameter| 
    ""
    :operation-body "true")

(def-mm-constraint "connector_end" |Parameter| 
    ""
    :operation-body "self.end.notEmpty() implies self.collaboration.notEmpty()")


(def-mm-class |Pin| (:FUML "fUML") (|MultiplicityElement| |ObjectNode|)
"  A pin is an object node for inputs and outputs to actions."
  ((|isControl| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether the pins provide data to the actions, or just controls when
  it executes it.")
   (|multiplicityElement| :range |MultiplicityElement| :multiplicity (1 1 ))))

(def-mm-constraint "isControl_fUML" |Pin| 
    ""
    :operation-body "not self.isControl")

(def-mm-constraint "control_pins" |Pin| 
    ""
    :operation-body "isControl implies isControlType")


(def-mm-class |PrimitiveType| (:FUML "fUML") (|DataType|)
"  A primitive type defines a predefined data type, without any relevant substructure
  (i.e. it has no parts in the context of the UML). A primitive datatype
  may have an algebra and operations defined out of UML, for example, mathematically."
  ())


(def-mm-class |Property| (:FUML "fUML") (|StructuralFeature|)
"  Property represents a declared state of one or more instances in terms
  of a named relationship to a value or values. When a property is an attribute
  of a classifier, the value or values are related to the instance of the
  classifier by being held in slots of the instance. When a property is an
  association end, the value or values are related to the instance or instances
  at the other end(s) of the association. Property is indirectly a subclass
  of Constructs::TypedElement. The range of valid values represented by the
  property can be controlled by setting the property's type."
  ((|aggregation| :range |AggregationKind| :multiplicity (1 1 )
    :documentation
   "  Specifies the kind of aggregation that applies to the Property.")
   (|association| :range |Association| :multiplicity (1 1 )
    :documentation
   "  References the association of which this property is a member, if any.")
   (|class| :range |Class| :multiplicity (1 1 ))
   (|datatype| :range |DataType| :multiplicity (1 1 )
    :documentation
   "  The DataType that owns this Property.")
   (|isComposite| :range |Boolean| :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  This is a derived value, indicating whether the aggregation of the Property
  is composite or not.")
   (|isDerived| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether the Property is derived, i.e., whether its value or values
  can be computed from other information.")
   (|isDerivedUnion| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether the property is derived as the union of all of the properties
  that are constrained to subset it.")
   (|isReadOnly| :range |Boolean| :multiplicity (1 1 )
  :redefined-property (|_yjuKD2zXEd2MSMFSK8y2XA| NIL) 
    :documentation
   "  If true, the attribute may only be read, and not written.")
   (|opposite| :range |Property| :multiplicity (1 1 )
  :is-derived-p t )
   (|owningAssociation| :range |Association| :multiplicity (1 1 )
    :documentation
   "  References the owning association of this property.")))

(def-mm-constraint "no_derivation" |Property| 
    ""
    :operation-body "not self.isDerived and not self.isDerivedUnion")


(def-mm-class |ReadExtentAction| (:FUML "fUML") (|Action|)
   ""
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
    :documentation
   "  The classifier whose instances are to be retrieved.")
   (|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  The runtime instances of the classifier.")))

(def-mm-constraint "fUML_is_class" |ReadExtentAction| 
    ""
    :operation-body "self.classifier.oclIsKindOf(uml::Class)")


(def-mm-class |ReadIsClassifiedObjectAction| (:FUML "fUML") (|Action|)
"  This action tests the classification of an object against a given class.
  It can be restricted to testing direct instances."
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
    :documentation
   "  The classifier against which the classification of the input object is
  tested.")
   (|isDirect| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Indicates whether the classifier must directly classify the input object.")
   (|object| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Holds the object whose classification is to be tested.")
   (|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  After termination of the action, will hold the result of the test.")))

(def-mm-constraint "boolean_result" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body "self.result.type = Boolean")

(def-mm-constraint "multiplicity_of_output" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body "self.result.multiplicity.is(1,1)")

(def-mm-constraint "no_type" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body "self.object.type->isEmpty()")

(def-mm-constraint "multiplicity_of_input" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body "self.object.multiplicity.is(1,1)")


(def-mm-class |ReadLinkAction| (:FUML "fUML") (|LinkAction|)
"  This action navigates an association towards one end, which is the end
  that does not have an input pin to take its object (the open end). The
  objects put on the result output pin are the ones participating in the
  association at the open end, conforming to the specified qualifiers, in
  order if the end is ordered. The semantics is undefined for reading a link
  that violates the navigability or visibility of the open end."
  ((|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  The pin on which are put the objects participating in the association at
  the end not specified by the inputs.")))

(def-mm-constraint "visibility" |ReadLinkAction| 
    ""
    :operation-body "let host : Classifier = self.context in
let openend : AssociationEnd = self.endData->select(ed | ed.value->size() = 0)->asSequence()->first().end in
openend.visibility = #public
or self.endData->exists(oed | not oed.end = openend
and (host = oed.end.participant
or (openend.visibility = #protected
and host.allSupertypes->includes(oed.end.participant))))
")

(def-mm-constraint "navigable_open_end" |ReadLinkAction| 
    ""
    :operation-body "let openend : AssociationEnd = self.endData->select(ed | ed.value->size() = 0)->asSequence()->first().end in
openend.isNavigable()
")

(def-mm-constraint "compatible_multiplicity" |ReadLinkAction| 
    ""
    :operation-body "let openend : AssociationEnd = self.endData->select(ed | ed.value->size() = 0)->asSequence()->first().end in
openend.multiplicity.compatibleWith(self.result.multiplicity)
")

(def-mm-constraint "type_and_ordering" |ReadLinkAction| 
    ""
    :operation-body "let openend : AssociationEnd = self.endData->select(ed | ed.value->size() = 0)->asSequence()->first().end in
self.result.type = openend.type
and self.result.ordering = openend.ordering
")

(def-mm-constraint "one_open_end" |ReadLinkAction| 
    ""
    :operation-body "self.endData->select(ed | ed.value->size() = 0)->size() = 1")


(def-mm-class |ReadSelfAction| (:FUML "fUML") (|Action|)
"  Every action is ultimately a part of some behavior, which is in turn optionally
  attached in some way to the specification of a classifier; for example
  as the body of a method or as part of a state machine. When the behavior
  executes, it does so in the context of some specific host instance of that
  classifier. This action produces this host instance, if any, on its output
  pin. The type of the output pin is the classifier to which the behavior
  is associated in the user model."
  ((|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the output pin on which the hosting object is placed.")))

(def-mm-constraint "multiplicity" |ReadSelfAction| 
    ""
    :operation-body "self.result.multiplicity.is(1,1)")

(def-mm-constraint "type" |ReadSelfAction| 
    ""
    :operation-body "self.result.type = self.context")

(def-mm-constraint "not_static" |ReadSelfAction| 
    ""
    :operation-body "true")

(def-mm-constraint "contained" |ReadSelfAction| 
    ""
    :operation-body "self.context->size() = 1")


(def-mm-class |ReadStructuralFeatureAction| (:FUML "fUML") (|StructuralFeatureAction|)
"  This action reads the values of a structural feature, in order if the structural
  feature is ordered."
  ((|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "multiplicity" |ReadStructuralFeatureAction| 
    ""
    :operation-body "self.structuralFeature.multiplicity.compatibleWith(self.result.multiplicity)")

(def-mm-constraint "type_and_ordering" |ReadStructuralFeatureAction| 
    ""
    :operation-body "self.result.type = self.structuralFeature.type
and self.result.ordering = self.structuralFeature.ordering
")


(def-mm-class |Reception| (:FUML "fUML") (|BehavioralFeature|)
"  A reception is a declaration stating that a classifier is prepared to react
  to the receipt of a signal. A reception designates a signal and specifies
  the expected behavioral response. The details of handling a signal are
  specified by the behavior associated with the reception or the classifier
  itself."
  ((|signal| :range |Signal| :multiplicity (1 1 )
    :documentation
   "  The signal that this reception handles.")))

(def-mm-constraint "a_signal_but_no_method" |Reception| 
    ""
    :operation-body "self.method->isEmpty() and self.signal->notEmpty()")


(def-mm-class |ReclassifyObjectAction| (:FUML "fUML") (|Action|)
   ""
  ((|isReplaceAll| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether existing classifiers should be removed before adding
  the new classifiers.")
   (|newClassifier| :range |Classifier| :multiplicity (1 * ))
   (|object| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Holds the object to be reclassified.")
   (|oldClassifier| :range |Classifier| :multiplicity (1 * )
    :documentation
   "  A set of classifiers to be removed from the classifiers of the object.")))

(def-mm-constraint "fUML_old_new_classes" |ReclassifyObjectAction| 
    ""
    :operation-body "self.oldClassifier->forAll(oclIsKindOf(uml::Class)) and self.newClassifier->forAll(oclIsKindOf(uml::Class))")


(def-mm-class |RedefinableElement| (:FUML "fUML") (|NamedElement|)
"  A redefinable element is a named element that can be redefined in the context
  of a generalization. RedefinableElement is an abstract metaclass."
  ((|isLeaf| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Indicates whether it is possible to further specialize a RedefinableElement.
  If the value is true, then it is not possible to further specialize the
  RedefinableElement.")
   (|redefinableElement| :range |RedefinableElement| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The redefinable element that is being redefined by this element.")
   (|redefinitionContext| :range |Classifier| :multiplicity (1 * ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  References the contexts that this element may be redefined from.")))

(def-mm-constraint "redefinition_consistent" |RedefinableElement| 
    ""
    :operation-body "self.redefinedElement->forAll(re | re.isConsistentWith(self))")

(def-mm-constraint "redefinition_context_valid" |RedefinableElement| 
    ""
    :operation-body "self.redefinedElement->forAll(e | self.isRedefinitionContextValid(e))")


(def-mm-class |ReduceAction| (:FUML "fUML") (|Action|)
"  This action takes a collection as input and produces an output by applying
  a behavior with two inputs pairwise to the elements of the collection."
  ((|collection| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  The collection to be reduced.")
   (|isOrdered| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Tells whether the order of the input collection should determine the order
  in which the behavior is applied to its elements.")
   (|reducer| :range |Behavior| :multiplicity (1 1 )
    :documentation
   "  Behavior that is applied to two elements of the input collection to produce
  a value that is the same type as elements of the collection.")
   (|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "reducer_inputs_output" |ReduceAction| 
    ""
    :operation-body "true")

(def-mm-constraint "output_types_are_compatible" |ReduceAction| 
    ""
    :operation-body "true")

(def-mm-constraint "input_type_is_collection" |ReduceAction| 
    ""
    :operation-body "true")


(def-mm-class |RemoveStructuralFeatureValueAction| (:FUML "fUML") (|WriteStructuralFeatureAction|)
"  The object to access is specified dynamically, by referring to an input
  pin on which the object will be placed at runtime. The type of the value
  of this pin is the classifier that owns the specified structural feature,
  and the value's multiplicity is 1..1.Structural features are potentially
  multi-valued and ordered, and may support duplicates, so the action supports
  specification of removal points for new values. It also supports the removal
  of all duplicate values."
  ((|isRemoveDuplicates| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  Specifies whether to remove duplicates of the value in nonunique structural
  features.")
   (|removeAt| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Specifies the position of an existing value to remove in ordered nonunique
  structural features. The type of the pin is UnlimitedNatural, but the value
  cannot be zero or unlimited.")))

(def-mm-constraint "non_unique_removal" |RemoveStructuralFeatureValueAction| 
    ""
    :operation-body "true")


(def-mm-class |SendSignalAction| (:FUML "fUML") (|InvocationAction|)
"  SendSignalAction is an action that creates a signal instance from its inputs,
  and transmits it to the target object, where it may cause the firing of
  a state machine transition or the execution of an activity. The argument
  values are available to the execution of associated behaviors. The requestor
  continues execution immediately. Any reply message is ignored and is not
  transmitted to the requestor. If the input is already a signal instance,
  use SendObjectAction."
  ((|signal| :range |Signal| :multiplicity (1 1 )
    :documentation
   "  The type of signal transmitted to the target object.")
   (|target| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  The target object to which the signal is sent.")))

(def-mm-constraint "target_signal_reception" |SendSignalAction| 
    ""
    :operation-body "self.target.activity.allFeatures()->select(oclIsKindOf(Reception))->collect(oclAsType(Reception).signal)->includes(self.signal)")


(def-mm-class |Signal| (:FUML "fUML") (|Classifier|)
"  A signal is a specification of send request instances communicated between
  objects. The receiving object handles the received request instances as
  specified by its receptions. The data carried by a send request (which
  was passed to it by the send invocation occurrence that caused that request)
  are represented as attributes of the signal. A signal is defined independently
  of the classifiers handling the signal occurrence."
  ((|ownedAttribute| :range |Property| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The attributes owned by the signal.")))


(def-mm-class |SignalEvent| (:FUML "fUML") (|MessageEvent|)
"  A signal event represents the receipt of an asynchronous signal. A signal
  event may cause a response, such as a state machine transition as specified
  in the classifier behavior of the classifier that specified the receiver
  object, if the signal referenced by the send request is mentioned in a
  reception owned or inherited by the classifier that specified the receiver
  object."
  ((|signal| :range |Signal| :multiplicity (1 1 )
    :documentation
   "  The specific signal that is associated with this event.")))


(def-mm-class |Slot| (:FUML "fUML") (|Element|)
"  A slot is owned by an instance specification. It specifies the value or
  values for its defining feature, which must be a structural feature of
  a classifier of the instance specification owning the slot."
  ((|definingFeature| :range |StructuralFeature| :multiplicity (1 1 )
    :documentation
   "  The structural feature that specifies the values that may be held by the
  slot.")
   (|owningInstance| :range |InstanceSpecification| :multiplicity (1 1 )
    :documentation
   "  The instance specification that owns this slot.")
   (|value| :range |ValueSpecification| :multiplicity (1 * )
  :is-ordered-p t 
    :documentation
   "  The value or values corresponding to the defining feature for the owning
  instance specification.")))


(def-mm-class |StartClassifierBehaviorAction| (:FUML "fUML") (|Action|)
"  StartClassifierBehaviorAction is an action that starts the classifier behavior
  of the input."
  ((|object| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Holds the object on which to start the owned behavior.")))

(def-mm-constraint "type_has_classifier" |StartClassifierBehaviorAction| 
    ""
    :operation-body "true")

(def-mm-constraint "multiplicity" |StartClassifierBehaviorAction| 
    ""
    :operation-body "true")


(def-mm-class |StartObjectBehaviorAction| (:FUML "fUML") (|CallAction|)
   ""
  ((|object| :range |InputPin| :multiplicity (1 1 ))))

(def-mm-constraint "fUML_is_asynchronous" |StartObjectBehaviorAction| 
    ""
    :operation-body "not self.isSynchronous")


(def-mm-class |StructuralFeature| (:FUML "fUML") (|MultiplicityElement| |TypedElement| |Feature|)
"  A structural feature is a typed feature of a classifier that specify the
  structure of instances of the classifier. Structural feature is an abstract
  metaclass.By specializing multiplicity element, it supports a multiplicity
  that specifies valid cardinalities for the collection of values associated
  with an instantiation of the structural feature."
  ((|isReadOnly| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  States whether the feature's value may be modified by a client.")
   (|multiplicityElement| :range |MultiplicityElement| :multiplicity (1 1 ))
   (|typedElement| :range |TypedElement| :multiplicity (1 1 ))))


(def-mm-class |StructuralFeatureAction| (:FUML "fUML") (|Action|)
"  This abstract action class statically specifies the structural feature
  being accessed. The object to access is specified dynamically, by referring
  to an input pin on which the object will be placed at runtime. The type
  of the value of this pin is the classifier that owns the specified structural
  feature, and the value's multiplicity is 1..1."
  ((|object| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the input pin from which the object whose structural feature is to
  be read or written is obtained.")
   (|structuralFeatureAction| :range |StructuralFeature| :multiplicity (1 1 )
    :documentation
   "  Structural feature to be read.")))

(def-mm-constraint "one_featuring_classifier" |StructuralFeatureAction| 
    ""
    :operation-body "self.structuralFeature.featuringClassifier->size() = 1")

(def-mm-constraint "visibility" |StructuralFeatureAction| 
    ""
    :operation-body "let host : Classifier = self.context in
self.structuralFeature.visibility = #public
or host = self.structuralFeature.featuringClassifier.type
or (self.structuralFeature.visibility = #protected and host.allSupertypes
->includes(self.structuralFeature.featuringClassifier.type)))
")

(def-mm-constraint "multiplicity" |StructuralFeatureAction| 
    ""
    :operation-body "self.object.multiplicity.is(1,1)")

(def-mm-constraint "same_type" |StructuralFeatureAction| 
    ""
    :operation-body "true")

(def-mm-constraint "not_static" |StructuralFeatureAction| 
    ""
    :operation-body "self.structuralFeature.isStatic = #false")


(def-mm-class |StructuredActivityNode| (:FUML "fUML") (|Action|)
"  A structured activity node represents a structured portion of the activity
  that is not shared with any other structured node, except for nesting.
  It may have control edges connected to it, and pins in CompleteStructuredActivities.
  The execution of any embedded actions may not begin until the structured
  activity node has received its object and control tokens. The availability
  of output tokens from the structured activity node does not occur until
  all embedded actions have completed execution.Because of the concurrent
  nature of the execution of actions within and across activities, it can
  be difficult to guarantee the consistent access and modification of object
  memory. In order to avoid race conditions or other concurrency-related
  problems, it is sometimes necessary to isolate the effects of a group of
  actions from the effects of actions outside the group. This may be indicated
  by setting the mustIsolate attribute to true on a structured activity node.
  If a structured activity node is 'isolated,' then any object used by an
  action within the node cannot be accessed by any action outside the node
  until the structured activity node as a whole completes. Any concurrent
  actions that would result in accessing such objects are required to have
  their execution deferred until the completion of the node.Note - Any required
  isolation may be achieved using a locking mechanisms, or it may simply
  sequentialize execution to avoid concurrency conflicts. Isolation is different
  from the property of 'atomicity', which is the guarantee that a group of
  actions either all complete successfully or have no effect at all. Atomicity
  generally requires a rollback mechanism to prevent committing partial results."
  ((|activity| :range |Activity| :multiplicity (1 1 )
  :redefined-property (|_yjlJWGzXEd2MSMFSK8y2XA| NIL) 
    :documentation
   "  Activity immediately containing the node.")
   (|edge| :range |ActivityEdge| :multiplicity (1 * )
    :documentation
   "  Edges immediately contained in the structured node.")
   (|mustIsolate| :range |Boolean| :multiplicity (1 1 )
    :documentation
   "  If true, then the actions in the node execute in isolation from actions
  outside the node.")
   (|node| :range |ActivityNode| :multiplicity (1 * )
    :documentation
   "  Nodes immediately contained in the group.")))

(def-mm-constraint "edges" |StructuredActivityNode| 
    ""
    :operation-body "true")


(def-mm-class |TestIdentityAction| (:FUML "fUML") (|Action|)
"  This action returns true if the two input values are the same identity,
  false if they are not."
  ((|first| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the pin on which an object is placed.")
   (|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  Tells whether the two input objects are identical.")
   (|second| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the pin on which an object is placed.")))

(def-mm-constraint "result_is_boolean" |TestIdentityAction| 
    ""
    :operation-body "self.result.type.oclIsTypeOf(Boolean)")

(def-mm-constraint "multiplicity" |TestIdentityAction| 
    ""
    :operation-body "self.first.multiplicity.is(1,1)
and self.second.multiplicity.is(1,1)
")

(def-mm-constraint "no_type" |TestIdentityAction| 
    ""
    :operation-body "self.first.type->size() = 0
and self.second.type->size() = 0
")


(def-mm-class |Trigger| (:FUML "fUML") (|NamedElement|)
"  A trigger specification may be qualified by the port on which the event
  occurred."
  ((|event| :range |Event| :multiplicity (1 1 )
    :documentation
   "  The event that causes the trigger.")))


(def-mm-class |Type| (:FUML "fUML") (|Namespace|)
"  A type serves as a constraint on the range of values represented by a typed
  element. Type is an abstract metaclass."
  ())


(def-mm-class |TypedElement| (:FUML "fUML") (|NamedElement|)
"  A typed element is an element that has a type that serves as a constraint
  on the range of values the element can represent.Typed element is an abstract
  metaclass."
  ((|type| :range |Type| :multiplicity (1 1 )
    :documentation
   "  The type of the TypedElement.")))


(def-mm-class |UnlimitedNatural| (:FUML "fUML") NIL
   ""
  ((|naturalValue| :range |Integer| :multiplicity (1 1 ))))


(def-mm-class |ValueSpecification| (:FUML "fUML") (|TypedElement|)
"  ValueSpecification specializes ParameterableElement to specify that a value
  specification can be exposed as a formal template parameter, and provided
  as an actual parameter in a binding of a template."
  ())


(def-mm-class |ValueSpecificationAction| (:FUML "fUML") (|Action|)
"  The action returns the result of evaluating a value specification."
  ((|result| :range |OutputPin| :multiplicity (1 1 )
    :documentation
   "  Gives the output pin on which the result is put.")
   (|value| :range |ValueSpecification| :multiplicity (1 1 )
    :documentation
   "  Value specification to be evaluated.")))

(def-mm-constraint "multiplicity" |ValueSpecificationAction| 
    ""
    :operation-body "true")

(def-mm-constraint "compatible_type" |ValueSpecificationAction| 
    ""
    :operation-body "true")


(def-mm-class |WriteLinkAction| (:FUML "fUML") (|LinkAction|)
"  A write link action takes a complete identification of a link and creates
  or destroys it."
  ())

(def-mm-constraint "allow_access" |WriteLinkAction| 
    ""
    :operation-body "true")


(def-mm-class |WriteStructuralFeatureAction| (:FUML "fUML") (|StructuralFeatureAction|)
"  A write structural feature action operates on a structural feature of an
  object to modify its values. It has an input pin on which the value that
  will be added or removed is put. Other aspects of write structural feature
  actions are inherited from StructuralFeatureAction."
  ((|result| :range |OutputPin| :multiplicity (1 1 ))
   (|value| :range |InputPin| :multiplicity (1 1 )
    :documentation
   "  Value to be added or removed from the structural feature.")))

(def-mm-constraint "multiplicity" |WriteStructuralFeatureAction| 
    ""
    :operation-body "self.value.multiplicity.is(1,1)")

(def-mm-constraint "input_pin" |WriteStructuralFeatureAction| 
    ""
    :operation-body "self.value.type = self.structuralFeature.featuringClassifier")

(with-slots (mofi::abstract-classes) *model*
    (setf mofi::abstract-classes '(|MultiplicityElement| |Event| |WriteStructuralFeatureAction| |PackageableElement| |ControlNode| |RedefinableElement| |Classifier| |LiteralSpecification| |Namespace| |ActivityNode| |ExecutableNode| |BehavioralFeature| |ValueSpecification| |InvocationAction| |Action| |StructuralFeature| |CallAction| |Behavior| |StructuralFeatureAction| |Type| |WriteLinkAction| |ObjectNode| |Feature| |BehavioredClassifier| |Element| |MessageEvent| |LinkAction| |FinalNode| |ActivityEdge| |NamedElement|))) 

;;; End of Output