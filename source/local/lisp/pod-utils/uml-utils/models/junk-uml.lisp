
;;; Automatically generated from /local/lisp/pod-utils/uml-utils/models/junk-uml.lisp by UML Testbed tools on 2008-08-10 16:50:14
;;; Load this file with ensure-model and load-model, not load.
;;; Before editing, consider whether edits belong in the generator rather than here.

(in-package :UML)

(def-mm-enum |AggregationKind|
 (:UML "Classes" "Kernel") () (|composite| |none| |shared| )
    "  AggregationKind is an enumeration type that specifies the literals for
  defining the kind of aggregation of a property.")

(def-mm-enum |CallConcurrencyKind|
 (:UML "CommonBehaviors" "Communications") () (|concurrent| |guarded| |sequential| )
    "  CallConcurrencyKind is an enumeration type.")

(def-mm-enum |ConnectorKind|
 (:UML "Components" "BasicComponents") () (|assembly| |delegation| )
    "  ConnectorKind is an enumeration type.")

(def-mm-enum |ExpansionKind|
 (:UML "Activities" "ExtraStructuredActivities") () (|iterative| |parallel| |stream| )
    "  ExpansionKind is an enumeration type used to specify how multiple executions
  of an expansion region interact.")

(def-mm-enum |InteractionOperatorKind|
 (:UML "Interactions" "Fragments") () (|alt| |assert| |break| |consider| 
   |critical| |ignore| |loop| |neg| |opt| 
   |par| |seq| |strict| )
    "  InteractionOperatorKind is an enumeration designating the different kinds
  of operators of combined fragments. The interaction operand defines the
  type of operator of a combined fragment.")

(def-mm-enum |MessageKind|
 (:UML "Interactions" "BasicInteractions") () (|complete| |found| |lost| |unknown| )
    "  This is an enumerated type that identifies the type of message.")

(def-mm-enum |MessageSort|
 (:UML "Interactions" "BasicInteractions") () (|asynchCall| |asynchSignal| |createMessage| |deleteMessage| 
   |reply| |synchCall| )
    "  This is an enumerated type that identifies the type of communication action
  that was used to generate the message.")

(def-mm-enum |ObjectNodeOrderingKind|
 (:UML "Activities" "CompleteActivities") () (FIFO LIFO |ordered| |unordered| )
    "  ObjectNodeOrderingKind is an enumeration indicating queuing order within
  a node.")

(def-mm-enum |ParameterDirectionKind|
 (:UML "Classes" "Kernel") () (|in| |inout| |out| |return| )
    "  Parameter direction kind is an enumeration type that defines literals used
  to specify direction of parameters.")

(def-mm-enum |ParameterEffectKind|
 (:UML "Activities" "CompleteActivities") () (|create| |delete| |read| |update| )
    "  The datatype ParameterEffectKind is an enumeration that indicates the effect
  of a behavior on values passed in or out of its parameters.")

(def-mm-enum |PseudostateKind|
 (:UML "StateMachines" "BehaviorStateMachines") () (|choice| |deepHistory| |entryPoint| |exitPoint| 
   |fork| |initial| |join| |junction| |shallowHistory| 
   |terminate| )
    "  PseudostateKind is an enumeration type.")

(def-mm-enum |TransitionKind|
 (:UML "StateMachines" "BehaviorStateMachines") () (|external| |internal| |local| )
    "  TransitionKind is an enumeration type.")

(def-mm-enum |VisibilityKind|
 (:UML "Classes" "Kernel") () (|package| |private| |protected| |public| )
    "  VisibilityKind is an enumeration type that defines literals to determine
  the visibility of elements in a model.")



(def-mm-CLASS |Abstraction| (:UML "Classes" "Dependencies") (|Dependency|)
"  An abstraction is a relationship that relates two elements or sets of elements
  that represent the same concept at different levels of abstraction or from
  different viewpoints."
  ((|mapping| :range |OpaqueExpression| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An composition of an Expression that states the abstraction relationship
  between the supplier and the client. In some cases, such as Derivation,
  it is usually formal and unidirectional; in other cases, such as Trace,
  it is usually informal and bidirectional. The mapping expression is optional
  and may be omitted if the precise relationship between the elements is
  not specified.")))


(def-mm-CLASS |AcceptCallAction| (:UML "Actions" "CompleteActions") (|AcceptEventAction|)
"  An accept call action is an accept event action representing the receipt
  of a synchronous call request. In addition to the normal operation parameters,
  the action produces an output that is needed later to supply the information
  to the reply action necessary to return control to the caller. This action
  is for synchronous calls. If it is used to handle an asynchronous call,
  execution of the subsequent reply action will complete immediately with
  no effects."
  ((|returnInformation| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Pin where a value is placed containing sufficient information to perform
  a subsequent reply and return control to the caller. The contents of this
  value are opaque. It can be passed and copied but it cannot be manipulated
  by the model.")))

(def-mm-constraint "Actions-CompleteActions-AcceptCallAction-unmarshall" |AcceptCallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-AcceptCallAction-trigger_call_event" |AcceptCallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-AcceptCallAction-result_pins" |AcceptCallAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |AcceptEventAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A accept event action is an action that waits for the occurrence of an
  event meeting specified conditions."
  ((|isUnmarshall| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Indicates whether there is a single output pin for the event, or multiple
  output pins for attributes of the event.")
   (|result| :range |OutputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Pins holding the received event objects or their attributes. Event objects
  may be copied in transmission, so identity might not be preserved.")
   (|trigger| :range |Trigger| :multiplicity (1 -1 ) :is-composite-p t 
  
    :documentation
   "  The type of events accepted by the action, as specified by triggers. For
  triggers with signal events, a signal of the specified type or any subtype
  of the specified signal type is accepted.")))

(def-mm-constraint "Actions-CompleteActions-AcceptEventAction-unmarshall_signal_events" |AcceptEventAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-AcceptEventAction-trigger_events" |AcceptEventAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-AcceptEventAction-no_output_pins" |AcceptEventAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-AcceptEventAction-no_input_pins" |AcceptEventAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Action" (:UML "Activities" "FundamentalActivities") (|ActivityNode| |ExecutableNode| |NamedElement|)
"  An action represents a single step within an activity, that is, one that
  is not further decomposed within the activity."
  ((|localPostcondition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Constraint that must be satisfied when executed is completed.")
   (|localPrecondition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Constraint that must be satisfied when execution is started.")))


(def-mm-CLASS |Action| (:UML "Actions" "BasicActions") (|NamedElement|)
"  An action is a named element that is the fundamental unit of executable
  functionality. The execution of an action represents some transformation
  or processing in the modeled system, be it a computer system or otherwise."
  ((|context| :range |Classifier| :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The classifier that owns the behavior of which this action is a part.")
   (|input| :range |InputPin| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t  :is-composite-p t 
  :is-ordered-p t :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ordered set of input pins connected to the Action. These are among
  the total set of inputs.")
   (|output| :range |OutputPin| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t  :is-composite-p t 
  :is-ordered-p t :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ordered set of output pins connected to the Action. The action places
  its results onto pins in this set.")))


(def-mm-CLASS |ActionExecutionSpecification| (:UML "Interactions" "BasicInteractions") (|ExecutionSpecification|)
"  An action execution specification is a kind of execution specification
  representing the execution of an action."
  ((|action| :range |Action| :multiplicity (1 1 )
  
    :documentation
   "  Action whose execution is occurring.")))

(def-mm-constraint "Interactions-BasicInteractions-ActionExecutionSpecification-action_referenced" |ActionExecutionSpecification| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ActionInputPin| (:UML "Actions" "StructuredActions") (|InputPin|)
"  An action input pin is a kind of pin that executes an action to determine
  the values to input to another."
  ((|fromAction| :range |Action| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The action used to provide values.")))

(def-mm-constraint "Actions-StructuredActions-ActionInputPin-no_control_or_data_flow" |ActionInputPin| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-StructuredActions-ActionInputPin-input_pin" |ActionInputPin| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-StructuredActions-ActionInputPin-one_output_pin" |ActionInputPin| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Activity" (:UML "Activities" "FundamentalActivities") (|Behavior|)
"  An activity is the specification of parameterized behavior as the coordinated
  sequencing of subordinate units whose individual elements are actions."
  ((|group| :range |ActivityGroup| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Top-level groups in the activity.")
   (|group| :range |ActivityGroup| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Top-level groups in the activity.")
   (|group| :range |ActivityGroup| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Top-level groups in the activity.")
   (|isSingleExecution| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, all invocations of the activity are handled by the same execution.")
   (|node| :range |ActivityNode| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Nodes coordinated by the activity.")
   (|node| :range |ActivityNode| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Nodes coordinated by the activity.")
   (|partition| :range |ActivityPartition| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |IntermediateActivities|)) 
    :documentation
   "  Top-level partitions in the activity.")
   (|structuredNode| :range |StructuredActivityNode| :multiplicity (0 -1 ) :is-readonly-p t  :is-composite-p t 
  :is-derived-p t :subsetted-properties ((|Activities| |StructuredActivities|)) 
    :documentation
   "  Top-level structured nodes in the activity.")
   (|variable| :range |Variable| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Top-level variables in the activity.")))

(def-mm-constraint "Activities-FundamentalActivities-Activity-no_supergroups" "Activity" 
    ""
    :operation-body NIL)


(def-mm-CLASS |Activity| (:UML "Activities" "BasicActivities") (|Behavior|)
   ""
  ((|edge| :range |ActivityEdge| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Edges expressing flow between nodes of the activity.")
   (|isReadOnly| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, this activity must not make any changes to variables outside the
  activity or to objects. (This is an assertion, not an executable property.
  It may be used by an execution engine to optimize model execution. If the
  assertion is violated by the action, then the model is ill-formed.) The
  default is false (an activity may make nonlocal changes).")))

(def-mm-constraint "Activities-BasicActivities-Activity-autonomous" |Activity| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-Activity-activity_parameter_node" |Activity| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ActivityEdge| (:UML "Activities" "BasicActivities") (|RedefinableElement|)
"  An activity edge is an abstract class for directed connections between
  two activity nodes."
  ((|activity| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Activity containing the edge.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the edge.")
   (|redefinedEdge| :range |ActivityEdge| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Inherited edges replaced by this edge in a specialization of the activity.")
   (|source| :range |ActivityNode| :multiplicity (1 1 )
  
    :documentation
   "  Node from which tokens are taken when they traverse the edge.")
   (|target| :range |ActivityNode| :multiplicity (1 1 )
  
    :documentation
   "  Node to which tokens are put when they traverse the edge.")))

(def-mm-constraint "Activities-BasicActivities-ActivityEdge-owned" |ActivityEdge| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityEdge-source_and_target" |ActivityEdge| 
    ""
    :operation-body NIL)


(def-mm-CLASS "ActivityEdge" (:UML "Activities" "CompleteStructuredActivities") (|RedefinableElement|)
"  Activity edges can be contained in interruptible regions."
  ((|guard| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specification evaluated at runtime to determine if the edge can be traversed.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the edge.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the edge.")
   (|inPartition| :range |ActivityPartition| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |IntermediateActivities|)) 
    :documentation
   "  Partitions containing the edge.")
   (|inStructuredNode| :range |StructuredActivityNode| :multiplicity (0 1 )
  :subsetted-properties ((|Activities| |CompleteStructuredActivities|)) 
    :documentation
   "  Structured activity node containing the edge.")
   (|interrupts| :range |InterruptibleActivityRegion| :multiplicity (0 1 )
  
    :documentation
   "  Region that the edge can interrupt.")
   (|weight| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The minimum number of tokens that must traverse the edge at the same time.")))

(def-mm-constraint "Activities-CompleteStructuredActivities-ActivityEdge-structured_node" "ActivityEdge" 
    ""
    :operation-body NIL)


(def-mm-CLASS |ActivityFinalNode| (:UML "Activities" "BasicActivities") (|ControlNode|)
"  An activity final node is a final node that stops all flows in an activity."
  ())


(def-mm-CLASS "ActivityFinalNode" (:UML "Activities" "IntermediateActivities") (|FinalNode|)
   ""
  ())


(def-mm-CLASS "ActivityGroup" (:UML "Activities" "FundamentalActivities") (|Element|)
"  ActivityGroup is an abstract class for defining sets of nodes and edges
  in an activity."
  ((|containedEdge| :range |ActivityEdge| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Edges immediately contained in the group.")
   (|containedEdge| :range |ActivityEdge| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Edges immediately contained in the group.")
   (|containedNode| :range |ActivityNode| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Nodes immediately contained in the group.")
   (|containedNode| :range |ActivityNode| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Nodes immediately contained in the group.")
   (|containedNode| :range |ActivityNode| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Nodes immediately contained in the group.")
   (|containedNode| :range |ActivityNode| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Nodes immediately contained in the group.")
   (|inActivity| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Activity containing the group.")
   (|inActivity| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Activity containing the group.")
   (|inActivity| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Activity containing the group.")
   (|subgroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t  :is-composite-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Groups immediately contained in the group.")
   (|superGroup| :range |ActivityGroup| :multiplicity (0 1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Group immediately containing the group.")))


(def-mm-CLASS |ActivityGroup| (:UML "Activities" "BasicActivities") NIL
   ""
  ((|containedEdge| :range |ActivityEdge| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Edges immediately contained in the group.")))

(def-mm-constraint "Activities-BasicActivities-ActivityGroup-group_owned" |ActivityGroup| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityGroup-not_contained" |ActivityGroup| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityGroup-nodes_and_edges" |ActivityGroup| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ActivityNode| (:UML "Activities" "BasicActivities") (|RedefinableElement|)
   ""
  ((|incoming| :range |ActivityEdge| :multiplicity (0 -1 )
  
    :documentation
   "  Edges that have the node as target.")
   (|outgoing| :range |ActivityEdge| :multiplicity (0 -1 )
  
    :documentation
   "  Edges that have the node as source.")
   (|redefinedNode| :range |ActivityNode| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Inherited nodes replaced by this node in a specialization of the activity.")))

(def-mm-constraint "Activities-BasicActivities-ActivityNode-owned" |ActivityNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS "ActivityNode" (:UML "Activities" "FundamentalActivities") (|NamedElement| |RedefinableElement|)
"  ActivityNode is an abstract class for points in the flow of an activity
  connected by edges."
  ((|activity| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Activity containing the node.")
   (|activity| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Activity containing the node.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the node.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the node.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the node.")
   (|inGroup| :range |ActivityGroup| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Groups containing the node.")
   (|inInterruptibleRegion| :range |InterruptibleActivityRegion| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |CompleteActivities|)) 
    :documentation
   "  Interruptible regions containing the node.")
   (|inPartition| :range |ActivityPartition| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |IntermediateActivities|)) 
    :documentation
   "  Partitions containing the node.")
   (|inStructuredNode| :range |StructuredActivityNode| :multiplicity (0 1 )
  :subsetted-properties ((|Activities| |StructuredActivities|)) 
    :documentation
   "  Structured activity node containing the node.")))

(def-mm-constraint "Activities-StructuredActivities-ActivityNode-owned_structured_node" "ActivityNode" 
    ""
    :operation-body NIL)


(def-mm-CLASS |ActivityParameterNode| (:UML "Activities" "BasicActivities") (|ObjectNode|)
"  An activity parameter node is an object node for inputs and outputs to
  activities."
  ((|parameter| :range |Parameter| :multiplicity (1 1 )
  
    :documentation
   "  The parameter the object node will be accepting or providing values for.")))

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-no_edges" |ActivityParameterNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-maximum_two_parameter_nodes" |ActivityParameterNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-no_outgoing_edges" |ActivityParameterNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-same_type" |ActivityParameterNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-no_incoming_edges" |ActivityParameterNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-maximum_one_parameter_node" |ActivityParameterNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ActivityParameterNode-has_parameters" |ActivityParameterNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ActivityPartition| (:UML "Activities" "IntermediateActivities") (|ActivityGroup| |NamedElement|)
"  An activity partition is a kind of activity group for identifying actions
  that have some characteristic in common."
  ((|edge| :range |ActivityEdge| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |IntermediateActivities|)) 
    :documentation
   "  Edges immediately contained in the group.")
   (|isDimension| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the partition groups other partitions along a dimension.")
   (|isExternal| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the partition represents an entity to which the partitioning
  structure does not apply.")
   (|node| :range |ActivityNode| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |IntermediateActivities|)) 
    :documentation
   "  Nodes immediately contained in the group.")
   (|represents| :range |Element| :multiplicity (0 1 )
  
    :documentation
   "  An element constraining behaviors invoked by nodes in the partition.")
   (|subpartition| :range |ActivityPartition| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Activities| |FundamentalActivities|)) 
    :documentation
   "  Partitions immediately contained in the partition.")
   (|superPartition| :range |ActivityPartition| :multiplicity (0 1 )
  :subsetted-properties ((|Activities| |FundamentalActivities|)) 
    :documentation
   "  Partition immediately containing the partition.")))

(def-mm-constraint "Activities-IntermediateActivities-ActivityPartition-represents_part_and_is_contained" |ActivityPartition| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-ActivityPartition-represents_classifier" |ActivityPartition| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-ActivityPartition-represents_part" |ActivityPartition| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-ActivityPartition-dimension_not_contained" |ActivityPartition| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Actor| (:UML "UseCases") (|BehavioredClassifier|)
"  An actor specifies a role played by a user or any other system that interacts
  with the subject."
  ())

(def-mm-constraint "UseCases-Actor-must_have_name" |Actor| 
    ""
    :operation-body NIL)

(def-mm-constraint "UseCases-Actor-associations" |Actor| 
    ""
    :operation-body NIL)


(def-mm-CLASS |AddStructuralFeatureValueAction| (:UML "Actions" "IntermediateActions") (|WriteStructuralFeatureAction|)
"  An add structural feature value action is a write structural feature action
  for adding values to a structural feature."
  ((|insertAt| :range |InputPin| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the position at which to insert a new value or move an existing value
  in ordered structural features. The type of the pin is UnlimitedNatural,
  but the value cannot be zero. This pin is omitted for unordered structural
  features.")
   (|isReplaceAll| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether existing values of the structural feature of the object
  should be removed before adding the new value.")))

(def-mm-constraint "Actions-IntermediateActions-AddStructuralFeatureValueAction-unlimited_natural_and_multiplicity" |AddStructuralFeatureValueAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |AddVariableValueAction| (:UML "Actions" "StructuredActions") (|WriteVariableAction|)
"  An add variable value action is a write variable action for adding values
  to a variable."
  ((|insertAt| :range |InputPin| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the position at which to insert a new value or move an existing value
  in ordered variables. The types is UnlimitedINatural, but the value cannot
  be zero. This pin is omitted for unordered variables.")
   (|isReplaceAll| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether existing values of the variable should be removed before
  adding the new value.")))

(def-mm-constraint "Actions-StructuredActions-AddVariableValueAction-single_input_pin" |AddVariableValueAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |AnyReceiveEvent| (:UML "CommonBehaviors" "Communications") (|MessageEvent|)
"  A transition trigger associated with an any receive event specifies that
  the transition is to be triggered by the receipt of any message that is
  not explicitly referenced in another transition from the same vertex."
  ())


(def-mm-CLASS "Artifact" (:UML "Deployments" "Artifacts") (|NamedElement| |Classifier|)
"  An artifact is the specification of a physical piece of information that
  is used or produced by a software development process, or by deployment
  and operation of a system. Examples of artifacts include model files, source
  files, scripts, and binary executable files, a table in a database system,
  a development deliverable, or a word-processing document, a mail message."
  ((|fileName| :range NIL :multiplicity (0 1 )
    :documentation
   "  A concrete name that is used to refer to the Artifact in a physical context.
  Example: file system name, universal resource locator.")
   (|manifestation| :range |Manifestation| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|) (|Classes| |Dependencies|)) 
    :documentation
   "  The set of model elements that are manifested in the Artifact. That is,
  these model elements are utilized in the construction (or generation) of
  the artifact.")
   (|nestedArtifact| :range |Artifact| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Artifacts that are defined (nested) within the Artifact.  The association
  is a specialization of the ownedMember association from Namespace to NamedElement.")
   (|ownedAttribute| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The attributes or association ends defined for the Artifact.  The association
  is a specialization of the ownedMember association.")
   (|ownedOperation| :range |Operation| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Operations defined for the Artifact. The association is a specialization
  of the ownedMember association.")))


(def-mm-CLASS |Artifact| (:UML "Deployments" "Nodes") (|DeployedArtifact|)
"  An artifact is the source of a deployment to a node."
  ())


(def-mm-CLASS |Association| (:UML "Classes" "Kernel") (|Classifier| |Relationship|)
"  An association describes a set of tuples whose values refer to typed instances.
  An instance of an association is called a link."
  ((|endType| :range |Type| :multiplicity (1 -1 ) :is-readonly-p t 
  :is-ordered-p t :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the classifiers that are used as types of the ends of the association.")
   (|isDerived| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether the association is derived from other model elements
  such as other associations or constraints.")
   (|memberEnd| :range |Property| :multiplicity (2 -1 )
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Each end represents participation of instances of the classifier connected
  to the end in links of the association.")
   (|navigableOwnedEnd| :range |Property| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The navigable ends that are owned by the association itself.")
   (|ownedEnd| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ends that are owned by the association itself.")))

(def-mm-constraint "Classes-Kernel-Association-association_ends" |Association| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Association-binary_associations" |Association| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Association-specialized_end_types" |Association| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Association-specialized_end_number" |Association| 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" |Association| 
    "endType is derived from the types of the member ends."
    :body "result = self.memberEnd->collect(e | e.type)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Type| :return-p T))
  )


(def-mm-CLASS |AssociationClass| (:UML "Classes" "AssociationClasses") (|Class| |Association|)
"  A model element that has both association and class properties. An AssociationClass
  can be seen as an association that also has class properties, or as a class
  that also has association properties. It not only connects a set of classifiers
  but also defines a set of features that belong to the relationship itself
  and not to any of the classifiers."
  ())

(def-mm-constraint "Classes-AssociationClasses-AssociationClass-cannot_be_defined" |AssociationClass| 
    ""
    :operation-body NIL)

(def-mm-operation "AssociationClasses" |AssociationClass| 
    "The operation allConnections results in the set of all AssociationEnds of the Association."
    :body "result = memberEnd->union ( self.parents ()->collect (p | p.allConnections () )"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Property| :return-p T))
  )


(def-mm-CLASS "Behavior" (:UML "CommonBehaviors" "BasicBehaviors") (|Class|)
"  Behavior is a specification of how its context classifier changes state
  over time. This specification may be either a definition of possible behavior
  execution or emergent behavior, or a selective illustration of an interesting
  subset of possible executions. The latter form is typically used for capturing
  examples, such as a trace of a particular execution."
  ((|context| :range |BehavioredClassifier| :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The classifier that is the context for the execution of the behavior. If
  the behavior is owned by a BehavioredClassifier, that classifier is the
  context. Otherwise, the context is the first BehavioredClassifier reached
  by following the chain of owner relationships. For example, following this
  algorithm, the context of an entry action in a state machine is the classifier
  that owns the state machine. The features of the context classifier as
  well as the elements visible to the context classifier are visible to the
  behavior.")
   (|isReentrant| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the behavior can be invoked while it is still executing from
  a previous invocation.")
   (|ownedParameter| :range |Parameter| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References a list of parameters to the behavior which describes the order
  and type of arguments that can be given when the behavior is invoked and
  of the values which will be returned when the behavior completes its execution.")
   (|postcondition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional set of Constraints specifying what is fulfilled after the execution
  of the behavior is completed, if its precondition was fulfilled before
  its invocation.")
   (|precondition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional set of Constraints specifying what must be fulfilled when the
  behavior is invoked.")
   (|redefinedBehavior| :range |Behavior| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References a behavior that this behavior redefines. A subtype of Behavior
  may redefine any other subtype of Behavior. If the behavior implements
  a behavioral feature, it replaces the redefined behavior. If the behavior
  is a classifier behavior, it extends the redefined behavior.")
   (|specification| :range |BehavioralFeature| :multiplicity (0 1 )
  
    :documentation
   "  Designates a behavioral feature that the behavior implements. The behavioral
  feature must be owned by the classifier that owns the behavior or be inherited
  by it. The parameters of the behavioral feature and the implementing behavior
  must match. A behavior does not need to have a specification, in which
  case it either is the classifer behavior of a BehavioredClassifier or it
  can only be invoked by another behavior of the classifier.")))

(def-mm-constraint "CommonBehaviors-BasicBehaviors-Behavior-most_one_behaviour" "Behavior" 
    ""
    :operation-body NIL)

(def-mm-constraint "CommonBehaviors-BasicBehaviors-Behavior-must_realize" "Behavior" 
    ""
    :operation-body NIL)

(def-mm-constraint "CommonBehaviors-BasicBehaviors-Behavior-feature_of_context_classifier" "Behavior" 
    ""
    :operation-body NIL)

(def-mm-constraint "CommonBehaviors-BasicBehaviors-Behavior-parameters_match" "Behavior" 
    ""
    :operation-body NIL)


(def-mm-CLASS |Behavior| (:UML "Activities" "CompleteActivities") (|Class|)
"  A behavior owns zero or more parameter sets."
  ((|ownedParameterSet| :range |ParameterSet| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ParameterSets owned by this Behavior.")))


(def-mm-CLASS |BehaviorExecutionSpecification| (:UML "Interactions" "BasicInteractions") (|ExecutionSpecification|)
"  A behavior execution specification is a kind of execution specification
  representing the execution of a behavior."
  ((|behavior| :range |Behavior| :multiplicity (0 1 )
  
    :documentation
   "  Behavior whose execution is occurring.")))


(def-mm-CLASS "BehavioralFeature" (:UML "CommonBehaviors" "BasicBehaviors") (|Namespace| |Feature|)
"  A behavioral feature is implemented (realized) by a behavior. A behavioral
  feature specifies that a classifier will respond to a designated request
  by invoking its implementing method."
  ((|concurrency| :range |CallConcurrencyKind| :multiplicity (1 1 )
  :default :SEQUENTIAL 
    :documentation
   "  Specifies the semantics of concurrent calls to the same passive instance
  (i.e., an instance originating from a class with isActive being false).
  Active instances control access to their own behavioral features.")
   (|isAbstract| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, then the behavioral feature does not have an implementation, and
  one must be supplied by a more specific element. If false, the behavioral
  feature must have an implementation in the classifier or one must be inherited
  from a more general element.")
   (|method| :range |Behavior| :multiplicity (0 -1 )
  
    :documentation
   "  A behavioral description that implements the behavioral feature. There
  may be at most one behavior for a particular pairing of a classifier (as
  owner of the behavior) and a behavioral feature (as specification of the
  behavior).")
   (|ownedParameter| :range |Parameter| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the ordered set of formal parameters of this BehavioralFeature.")
   (|raisedException| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  The signals that the behavioral feature raises as exceptions.")
   (|raisedException| :range |Type| :multiplicity (0 -1 )
  
    :documentation
   "  References the Types representing exceptions that may be raised during
  an invocation of this feature.")))

(def-mm-operation "Kernel" "BehavioralFeature" 
    "The query isDistinguishableFrom() determines whether two BehavioralFeatures may coexist in the same Namespace. It specifies that they have to have different signatures."
    :body "result = if n.oclIsKindOf(BehavioralFeature)
then
  if ns.getNamesOfMember(self)->intersection(ns.getNamesOfMember(n))->notEmpty()
  then Set{}->including(self)->including(n)->isUnique(bf | bf.ownedParameter->collect(type))
  else true
  endif
else true
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|n| :ptype '|NamedElement| :return-p NIL)
                      (make-instance 'parameter :pname '|ns| :ptype '|Namespace| :return-p NIL))
  )


(def-mm-CLASS |BehavioralFeature| (:UML "Activities" "CompleteActivities") (|Namespace| |Feature|)
"  A behavioral feature owns zero or more parameter sets."
  ((|ownedParameterSet| :range |ParameterSet| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ParameterSets owned by this BehavioralFeature.")))


(def-mm-CLASS |BehavioredClassifier| (:UML "Classes" "Interfaces") (|Classifier| |NamedElement|)
"  A behaviored classifier may have an interface realization."
  ((|interfaceRealization| :range |InterfaceRealization| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Dependencies|) (|Classes| |Kernel|)) 
    :documentation
   "  The set of InterfaceRealizations owned by the BehavioredClassifier. Interface
  realizations reference the Interfaces of which the BehavioredClassifier
  is an implementation.")))


(def-mm-CLASS "BehavioredClassifier" (:UML "CommonBehaviors" "BasicBehaviors") (|Classifier|)
"  A classifier can have behavior specifications defined in its namespace.
  One of these may specify the behavior of the classifier itself."
  ((|classifierBehavior| :range |Behavior| :multiplicity (0 1 )
  :subsetted-properties ((|CommonBehaviors| |BasicBehaviors|)) 
    :documentation
   "  A behavior specification that specifies the behavior of the classifier
  itself.")
   (|ownedBehavior| :range |Behavior| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References behavior specifications owned by a classifier.")
   (|ownedTrigger| :range |Trigger| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References Trigger descriptions owned by a Classifier.")))

(def-mm-constraint "CommonBehaviors-BasicBehaviors-BehavioredClassifier-class_behavior" "BehavioredClassifier" 
    ""
    :operation-body NIL)


(def-mm-CLASS |BroadcastSignalAction| (:UML "Actions" "IntermediateActions") (|InvocationAction|)
"  A broadcast signal action is an action that transmits a signal instance
  to all the potential target objects in the system, which may cause the
  firing of a state machine transitions or the execution of associated activities
  of a target object. The argument values are available to the execution
  of associated behaviors. The requestor continues execution immediately
  after the signals are sent out. It does not wait for receipt. Any reply
  messages are ignored and are not transmitted to the requestor."
  ((|signal| :range |Signal| :multiplicity (1 1 )
  
    :documentation
   "  The specification of signal object transmitted to the target objects.")))

(def-mm-constraint "Actions-IntermediateActions-BroadcastSignalAction-type_ordering_multiplicity" |BroadcastSignalAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-BroadcastSignalAction-number_and_order" |BroadcastSignalAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CallAction| (:UML "Actions" "BasicActions") (|InvocationAction|)
"  CallAction is an abstract class for actions that invoke behavior and receive
  return values."
  ((|isSynchronous| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  If true, the call is synchronous and the caller waits for completion of
  the invoked behavior.  If false, the call is asynchronous and the caller
  proceeds immediately and does not expect a return values.")
   (|result| :range |OutputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  A list of output pins where the results of performing the invocation are
  placed.")))

(def-mm-constraint "Actions-BasicActions-CallAction-type_ordering_multiplicity" |CallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallAction-number_and_order" |CallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallAction-synchronous_call" |CallAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CallBehaviorAction| (:UML "Actions" "BasicActions") (|CallAction|)
"  A call behavior action is a call action that invokes a behavior directly
  rather than invoking a behavioral feature that, in turn, results in the
  invocation of that behavior. The argument values of the action are available
  to the execution of the invoked behavior. For synchronous calls the execution
  of the call behavior action waits until the execution of the invoked behavior
  completes and a result is returned on its output pin. The action completes
  immediately without a result, if the call is asynchronous. In particular,
  the invoked behavior may be an activity."
  ((|behavior| :range |Behavior| :multiplicity (1 1 )
  
    :documentation
   "  The invoked behavior. It must be capable of accepting and returning control.")))

(def-mm-constraint "Actions-BasicActions-CallBehaviorAction-type_ordering_multiplicity" |CallBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallBehaviorAction-result_pin_equal_parameter" |CallBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallBehaviorAction-argument_pin_equal_parameter" |CallBehaviorAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CallEvent| (:UML "CommonBehaviors" "Communications") (|MessageEvent|)
"  A call event models the receipt by an object of a message invoking a call
  of an operation."
  ((|operation| :range |Operation| :multiplicity (1 1 )
  
    :documentation
   "  Designates the operation whose invocation raised the call event.")))


(def-mm-CLASS |CallOperationAction| (:UML "Actions" "BasicActions") (|CallAction|)
"  A call operation action is an action that transmits an operation call request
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
   (|target| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The target object to which the request is sent. The classifier of the target
  object is used to dynamically determine a behavior to invoke. This object
  constitutes the context of the execution of the operation.")))

(def-mm-constraint "Actions-BasicActions-CallOperationAction-type_target_pin" |CallOperationAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallOperationAction-type_ordering_multiplicity" |CallOperationAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallOperationAction-result_pin_equal_parameter" |CallOperationAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-CallOperationAction-argument_pin_equal_parameter" |CallOperationAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CentralBufferNode| (:UML "Activities" "IntermediateActivities") (|ObjectNode|)
"  A central buffer node is an object node for managing flows from multiple
  sources and destinations."
  ())


(def-mm-CLASS |ChangeEvent| (:UML "CommonBehaviors" "Communications") (|Event|)
"  A change event models a change in the system configuration that makes a
  condition true."
  ((|changeExpression| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A Boolean-valued expression that will result in a change event whenever
  its value changes from false to true.")))


(def-mm-CLASS |Class| (:UML "Classes" "Kernel") (|Classifier|)
"  A class describes a set of objects that share the same specifications of
  features, constraints, and semantics."
  ((|isAbstract| :range NIL :multiplicity (1 1 )
  :redefined-property (|Classes| |Kernel|) :default :FALSE 
    :documentation
   "  If true, the Classifier does not provide a complete declaration and can
  typically not be instantiated. An abstract classifier is intended to be
  used by other classifiers e.g. as the target of general metarelationships
  or generalization relationships.")
   (|nestedClassifier| :range |Classifier| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References all the Classifiers that are defined (nested) within the Class.")
   (|ownedAttribute| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The attributes (i.e. the properties) owned by the class.")
   (|ownedOperation| :range |Operation| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The operations owned by the class.")
   (|superClass| :range |Class| :multiplicity (0 -1 )
  :is-derived-p t :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  This gives the superclasses of a class.")))

(def-mm-operation "Kernel" |Class| 
    "The inherit operation is overridden to exclude redefined properties."
    :body "result = inhs->excluding(inh | ownedMember->select(oclIsKindOf(RedefinableElement))->select(redefinedElement->includes(inh)))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|NamedElement| :return-p T)
                      (make-instance 'parameter :pname '|inhs| :ptype '|NamedElement| :return-p NIL))
  )


(def-mm-CLASS "Class" (:UML "CompositeStructures" "StructuredClasses") (|EncapsulatedClassifier| |BehavioredClassifier|)
"  A class has the capability to have an internal structure and ports."
  ((|isActive| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Determines whether an object specified by this class is active or not.
  If true, then the owning class is referred to as an active class. If false,
  then such a class is referred to as a passive class.")
   (|ownedReception| :range |Reception| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Receptions that objects of this class are willing to accept.")))

(def-mm-constraint "CommonBehaviors-Communications-Class-passive_class" "Class" 
    ""
    :operation-body NIL)


(def-mm-CLASS "Classifier" (:UML "UseCases") (|NamedElement| |Type| |Namespace| |RedefinableElement|)
"  A classifier has the capability to own use cases. Although the owning classifier
  typically represents the subject to which the owned use cases apply, this
  is not necessarily the case. In principle, the same use case can be applied
  to multiple subjects, as identified by the subject association role of
  a use case."
  ((|attribute| :range |Property| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Refers to all of the Properties that are direct (i.e. not inherited or
  imported) attributes of the classifier.")
   (|attribute| :range |Property| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Refers to all of the Properties that are direct (i.e. not inherited or
  imported) attributes of the classifier.")
   (|collaborationUse| :range |CollaborationUse| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the collaboration uses owned by the classifier.")
   (|feature| :range |Feature| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Specifies each feature defined in the classifier.")
   (|general| :range |Classifier| :multiplicity (0 -1 )
  :is-derived-p t 
    :documentation
   "  Specifies the general Classifiers for this Classifier.")
   (|generalization| :range |Generalization| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the Generalization relationships for this Classifier. These Generalizations
  navigaten to more general classifiers in the generalization hierarchy.")
   (|inheritedMember| :range |NamedElement| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies all elements inherited by this classifier from the general classifiers.")
   (|isAbstract| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, the Classifier does not provide a complete declaration and can
  typically not be instantiated. An abstract classifier is intended to be
  used by other classifiers e.g. as the target of general metarelationships
  or generalization relationships.")
   (|ownedUseCase| :range |UseCase| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the use cases owned by this classifier.")
   (|powertypeExtent| :range |GeneralizationSet| :multiplicity (0 -1 )
  
    :documentation
   "  Designates the GeneralizationSet of which the associated Classifier is
  a power type.")
   (|redefinedClassifier| :range |Classifier| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Classifiers that are redefined by this Classifier.")
   (|representation| :range |CollaborationUse| :multiplicity (0 1 )
  :subsetted-properties ((|CompositeStructures| |Collaborations|)) 
    :documentation
   "  References a collaboration use which indicates the collaboration that represents
  this classifier.")
   (|substitution| :range |Substitution| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Dependencies|) (|Classes| |Kernel|)) 
    :documentation
   "  References the substitutions that are owned by this Classifier.")
   (|useCase| :range |UseCase| :multiplicity (0 -1 )
  
    :documentation
   "  The set of use cases for which this Classifier is the subject.")))

(def-mm-constraint "Classes-PowerTypes-Classifier-maps_to_generalization_set" "Classifier" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Classifier-specialize_type" "Classifier" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Classifier-generalization_hierarchies" "Classifier" 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" "Classifier" 
    "The query hasVisibilityOf() determines whether a named element is visible in the classifier. By default all are visible. It is only called when the argument is something owned by a parent."
    :body "result = if (self.inheritedMember->includes(n)) then (n.visibility <> #private) else true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|n| :ptype '|NamedElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query hasVisibilityOf() determines whether a named element is visible in the classifier. By default all are visible. It is only called when the argument is something owned by a parent."
    :body "self.allParents()->collect(c | c.member)->includes(n)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|n| :ptype '|NamedElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query inherit() defines how to inherit a set of elements. Here the operation is defined to inherit them all. It is intended to be redefined in circumstances where inheritance is affected by redefinition."
    :body "result = inhs"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|NamedElement| :return-p T)
                      (make-instance 'parameter :pname '|inhs| :ptype '|NamedElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The inheritedMember association is derived by inheriting the inheritable members of the parents."
    :body "result = self.inherit(self.parents()->collect(p | p.inheritableMembers(self))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|NamedElement| :return-p T))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query allParents() gives all of the direct and indirect ancestors of a generalized Classifier."
    :body "result = self.parents()->union(self.parents()->collect(p | p.allParents())"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Classifier| :return-p T))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The general classifiers are the classifiers referenced by the generalization relationships."
    :body "result = self.parents()"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Classifier| :return-p T))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query allFeatures() gives all of the features in the namespace of the classifier. In general, through mechanisms such as inheritance, this will be a larger set than feature."
    :body "result = member->select(oclIsKindOf(Feature))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Feature| :return-p T))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query parents() gives all of the immediate ancestors of a generalized Classifier."
    :body "result = generalization.general"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Classifier| :return-p T))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query maySpecializeType() determines whether this classifier may have a generalization relationship to classifiers of the specified type. By default a classifier may specialize classifiers of the same or a more general type. It is intended to be redefined by classifiers that have different specialization constraints."
    :body "result = self.oclIsKindOf(c.oclType)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|c| :ptype '|Classifier| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query inheritableMembers() gives all of the members of a classifier that may be inherited in one of its descendants, subject to whatever visibility restrictions apply."
    :body "result = member->select(m | c.hasVisibilityOf(m))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|NamedElement| :return-p T)
                      (make-instance 'parameter :pname '|c| :ptype '|Classifier| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query inheritableMembers() gives all of the members of a classifier that may be inherited in one of its descendants, subject to whatever visibility restrictions apply."
    :body "c.allParents()->includes(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|NamedElement| :return-p T)
                      (make-instance 'parameter :pname '|c| :ptype '|Classifier| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query inheritableMembers() gives all of the members of a classifier that may be inherited in one of its descendants, subject to whatever visibility restrictions apply."
    :body "c.allParents()->includes(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|NamedElement| :return-p T)
                      (make-instance 'parameter :pname '|c| :ptype '|Classifier| :return-p NIL))
  )

(def-mm-operation "Kernel" "Classifier" 
    "The query conformsTo() gives true for a classifier that defines a type that conforms to another. This is used, for example, in the specification of signature conformance for operations."
    :body "result = (self=other) or (self.allParents()->includes(other))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|other| :ptype '|Classifier| :return-p NIL))
  )


(def-mm-CLASS |Classifier| (:UML "AuxiliaryConstructs" "Templates") (|Namespace| |ParameterableElement| |TemplateableElement|)
"  Classifier is defined to be a kind of templateable element so that a classifier
  can be parameterized. It is also defined to be a kind of parameterable
  element so that a classifier can be a formal template parameter."
  ((|ownedTemplateSignature| :range |RedefinableTemplateSignature| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The optional template signature specifying the formal template parameters.")
   (|templateParameter| :range |ClassifierTemplateParameter| :multiplicity (0 1 )
  :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The template parameter that exposes this element as a formal parameter.")))

(def-mm-operation "Templates" |Classifier| 
    "The query isTemplate() returns whether this templateable element is actually a template."
    :body "result = oclAsType(TemplatableElement).isTemplate() or general->exists(g | g.isTemplate())"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |ClassifierTemplateParameter| (:UML "AuxiliaryConstructs" "Templates") (|TemplateParameter|)
"  A classifier template parameter exposes a classifier as a formal template
  parameter."
  ((|allowSubstitutable| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  Constrains the required relationship between an actual parameter and the
  parameteredElement for this formal parameter.")
   (|constrainingClassifier| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  The classifiers that constrain the argument that can be used for the parameter.
  If the allowSubstitutable attribute is true, then any classifier that is
  compatible with this constraining classifier can be substituted; otherwise,
  it must be either this classifier or one of its subclasses. If this property
  is empty, there are no constraints on the classifier that can be used as
  an argument.")
   (|parameteredElement| :range |Classifier| :multiplicity (1 1 )
  :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The parameterable classifier for this template parameter.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-ClassifierTemplateParameter-has_constraining_classifier" |ClassifierTemplateParameter| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Clause" (:UML "Activities" "CompleteStructuredActivities") NIL
   ""
  ((|bodyOutput| :range |OutputPin| :multiplicity (0 -1 )
  :is-ordered-p t 
    :documentation
   "  A list of output pins within the body fragment whose values are moved to
  the result pins of the containing conditional node after execution of the
  clause body.")))

(def-mm-constraint "Activities-CompleteStructuredActivities-Clause-body_output_pins" "Clause" 
    ""
    :operation-body NIL)


(def-mm-CLASS |Clause| (:UML "Activities" "StructuredActivities") (|Element|)
"  A clause is an element that represents a single branch of a conditional
  construct, including a test and a body section. The body section is executed
  only if (but not necessarily if) the test section evaluates true."
  ((|body| :range |ExecutableNode| :multiplicity (0 -1 )
  
    :documentation
   "  A nested activity fragment that is executed if the test evaluates to true
  and the clause is chosen over any concurrent clauses that also evaluate
  to true.")
   (|decider| :range |OutputPin| :multiplicity (1 1 )
  
    :documentation
   "  An output pin within the test fragment the value of which is examined after
  execution of the test to determine whether the body should be executed.")
   (|predecessorClause| :range |Clause| :multiplicity (0 -1 )
  
    :documentation
   "  A set of clauses whose tests must all evaluate false before the current
  clause can be tested.")
   (|successorClause| :range |Clause| :multiplicity (0 -1 )
  
    :documentation
   "  A set of clauses which may not be tested unless the current clause tests
  false.")
   (|test| :range |ExecutableNode| :multiplicity (0 -1 )
  
    :documentation
   "  A nested activity fragment with a designated output pin that specifies
  the result of the test.")))

(def-mm-constraint "Activities-StructuredActivities-Clause-decider_output" |Clause| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ClearAssociationAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  A clear association action is an action that destroys all links of an association
  in which a particular object participates."
  ((|association| :range |Association| :multiplicity (1 1 )
  
    :documentation
   "  Association to be cleared.")
   (|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the input pin from which is obtained the object whose participation
  in the association is to be cleared.")))

(def-mm-constraint "Actions-IntermediateActions-ClearAssociationAction-multiplicity" |ClearAssociationAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ClearAssociationAction-same_type" |ClearAssociationAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ClearStructuralFeatureAction| (:UML "Actions" "IntermediateActions") (|StructuralFeatureAction|)
"  A clear structural feature action is a structural feature action that removes
  all values of a structural feature."
  ((|result| :range |OutputPin| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "Actions-IntermediateActions-ClearStructuralFeatureAction-multiplicity_of_result" |ClearStructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ClearStructuralFeatureAction-type_of_result" |ClearStructuralFeatureAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ClearVariableAction| (:UML "Actions" "StructuredActions") (|VariableAction|)
"  A clear variable action is a variable action that removes all values of
  a variable."
  ())


(def-mm-CLASS |Collaboration| (:UML "CompositeStructures" "Collaborations") (|BehavioredClassifier| |StructuredClassifier| |Classifier|)
"  A collaboration use represents the application of the pattern described
  by a collaboration to a specific situation involving specific classes or
  instances playing the roles of the collaboration."
  ((|collaborationRole| :range |ConnectableElement| :multiplicity (0 -1 )
  :subsetted-properties ((|CompositeStructures| |InternalStructures|)) 
    :documentation
   "  References connectable elements (possibly owned by other classifiers) which
  represent roles that instances may play in this collaboration.")))


(def-mm-CLASS |CollaborationUse| (:UML "CompositeStructures" "Collaborations") (|NamedElement|)
"  A collaboration use represents one particular use of a collaboration to
  explain the relationships between the properties of a classifier. A collaboration
  use shows how the pattern described by a collaboration is applied in a
  given context, by binding specific entities from that context to the roles
  of the collaboration. Depending on the context, these entities could be
  structural features of a classifier, instance specifications, or even roles
  in some containing collaboration. There may be multiple occurrences of
  a given collaboration within a classifier, each involving a different set
  of roles and connectors. A given role or connector may be involved in multiple
  occurrences of the same or different collaborations.  Associated dependencies
  map features of the collaboration type to features in the classifier. These
  dependencies indicate which role in the classifier plays which role in
  the collaboration."
  ((|roleBinding| :range |Dependency| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A mapping between features of the collaboration type and features of the
  classifier or operation. This mapping indicates which connectable element
  of the classifier or operation plays which role(s) in the collaboration.
  A connectable element may be bound to multiple roles in the same collaboration
  use (that is, it may play multiple roles).")
   (|type| :range |Collaboration| :multiplicity (1 1 )
  
    :documentation
   "  The collaboration which is used in this occurrence. The collaboration defines
  the cooperation between its roles which are mapped to properties of the
  classifier owning the collaboration use.")))

(def-mm-constraint "CompositeStructures-Collaborations-CollaborationUse-connectors" |CollaborationUse| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Collaborations-CollaborationUse-every_role" |CollaborationUse| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Collaborations-CollaborationUse-client_elements" |CollaborationUse| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CombinedFragment| (:UML "Interactions" "Fragments") (|InteractionFragment|)
"  A combined fragment defines an expression of interaction fragments. A combined
  fragment is defined by an interaction operator and corresponding interaction
  operands. Through the use of combined fragments the user will be able to
  describe a number of traces in a compact and concise manner."
  ((|cfragmentGate| :range |Gate| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the gates that form the interface between this CombinedFragment
  and its surroundings")
   (|interactionOperator| :range |InteractionOperatorKind| :multiplicity (1 1 )
  :default :SEQ 
    :documentation
   "  Specifies the operation which defines the semantics of this combination
  of InteractionFragments.")
   (|operand| :range |InteractionOperand| :multiplicity (1 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The set of operands of the combined fragment.")))

(def-mm-constraint "Interactions-Fragments-CombinedFragment-consider_and_ignore" |CombinedFragment| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-CombinedFragment-break" |CombinedFragment| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-CombinedFragment-minint_and_maxint" |CombinedFragment| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-CombinedFragment-opt_loop_break_neg" |CombinedFragment| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Comment| (:UML "Classes" "Kernel") (|Element|)
"  A comment is a textual annotation that can be attached to a set of elements."
  ((|annotatedElement| :range |Element| :multiplicity (0 -1 )
  
    :documentation
   "  References the Element(s) being commented.")
   (|body| :range NIL :multiplicity (0 1 )
    :documentation
   "  Specifies a string that is the comment.")))


(def-mm-CLASS |CommunicationPath| (:UML "Deployments" "Nodes") (|Association|)
"  A communication path is an association between two deployment targets,
  through which they are able to exchange signals and messages."
  ())

(def-mm-constraint "Deployments-Nodes-CommunicationPath-association_ends" |CommunicationPath| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Component" (:UML "Components" "BasicComponents") (|NamedElement| |Class|)
"  A component represents a modular part of a system that encapsulates its
  contents and whose manifestation is replaceable within its environment."
  ((|isIndirectlyInstantiated| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  The kind of instantiation that applies to a Component. If false, the component
  is instantiated as an addressable object. If true, the Component is defined
  at design-time, but at runtime (or execution-time) an object specified
  by the Component does not exist, that is, the component is instantiated
  indirectly, through the instantiation of its realizing classifiers or parts.
  Several standard stereotypes use this meta attribute, e.g. <<specification>>,
  <<focus>>, <<subsystem>>.")
   (|provided| :range |Interface| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The interfaces that the component exposes to its environment. These interfaces
  may be Realized by the Component or any of its realizingClassifiers, or
  they may be the Interfaces that are provided by its public Ports.")
   (|realization| :range |ComponentRealization| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The set of Realizations owned by the Component. Realizations reference
  the Classifiers of which the Component is an abstraction; i.e., that realize
  its behavior.")
   (|required| :range |Interface| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The interfaces that the component requires from other components in its
  environment in order to be able to offer its full set of provided functionality.
  These interfaces may be used by the Component or any of its realizingClassifiers,
  or they may be the Interfaces that are required by its public Ports.")))

(def-mm-operation "BasicComponents" "Component" 
    ""
    :body "result = let implementedInterfaces : Set(Interface) = self.implementation->collect(impl|impl.contract),
realizedInterfaces : Set(Interface) = RealizedInterfaces(self),
realizingClassifiers : Set(Classifier) = Set{self.realizingClassifier}->union(self.allParents().realizingClassifier),
allRealizingClassifiers : Set(Classifier) = realizingClassifiers->union(realizingClassifiers.allParents()),
realizingClassifierInterfaces : Set(Interface) = allRealizingClassifiers->iterate(c; rci : Set(Interface) = Set{} | rci->union(RealizedInterfaces(c))),
ports : Set(Port) = self.ownedPort->union(allParents.oclAsType(Set(EncapsulatedClassifier)).ownedPort) ,
providedByPorts : Set(Interface) = ports.provided in ((implementedInterfaces->union(realizedInterfaces)->union(realizingClassifierInterfaces))->union(providedByPorts))->asSet()"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Interface| :return-p T))
  )

(def-mm-operation "BasicComponents" "Component" 
    ""
    :body "result = let usingInterfaces : Set(Interface) = self.implementation->collect(impl|impl.contract),
usedInterfaces : Set(Interface) = UsedInterfaces(self),
realizingClassifiers : Set(Classifier) = Set{self.realizingClassifier}->union(self.allParents().realizingClassifier),
allRealizingClassifiers : Set(Classifier) = realizingClassifiers->union(realizingClassifiers.allParents()),
realizingClassifierInterfaces : Set(Interface) = allRealizingClassifiers->iterate(c; rci : Set(Interface) = Set{} | rci->union(UsedInterfaces(c))),
ports : Set(Port) = self.ownedPort->union(allParents.oclAsType(Set(EncapsulatedClassifier)).ownedPort),
usedByPorts : Set(Interface) = ports.provided in ((usingInterfaces->union(usedInterfaces)->union(realizingClassifierInterfaces))->union(usedByPorts))->asSet()"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Interface| :return-p T))
  )

(def-mm-operation "BasicComponents" "Component" 
    "Utility returning the set of used interfaces of a component."
    :body "result = (classifier.supplierDependency->
select(dependency|dependency.oclIsKindOf(Usage) and dependency.supplier.oclIsKindOf(interface)))->
collect(dependency|dependency.supplier)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Interface| :return-p T)
                      (make-instance 'parameter :pname '|classifier| :ptype '|Classifier| :return-p NIL))
  )

(def-mm-operation "BasicComponents" "Component" 
    "Utility returning the set of realized interfaces of a component."
    :body "result = (classifier.clientDependency->
select(dependency|dependency.oclIsKindOf(Realization) and dependency.supplier.oclIsKindOf(Interface)))->
collect(dependency|dependency.client)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Interface| :return-p T)
                      (make-instance 'parameter :pname '|classifier| :ptype '|Classifier| :return-p NIL))
  )


(def-mm-CLASS |Component| (:UML "Components" "PackagingComponents") (|Namespace|)
"  In the namespace of a component, all model elements that are involved in
  or related to its definition are either owned or imported explicitly. This
  may include, for example, use cases and dependencies (e.g. mappings), packages,
  components, and artifacts."
  ((|packagedElement| :range |PackageableElement| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The set of PackageableElements that a Component owns. In the namespace
  of a component, all model elements that are involved in or related to its
  definition may be owned or imported explicitly. These may include e.g.
  Classes, Interfaces, Components, Packages, Use cases, Dependencies (e.g.
  mappings), and Artifacts.")))


(def-mm-CLASS |ComponentRealization| (:UML "Components" "BasicComponents") (|Realization|)
"  The realization concept is specialized to (optionally) define the classifiers
  that realize the contract offered by a component in terms of its provided
  and required interfaces. The component forms an abstraction from these
  various classifiers."
  ((|abstraction| :range |Component| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Dependencies|) (|Classes| |Kernel|)) 
    :documentation
   "  The Component that owns this ComponentRealization and which is implemented
  by its realizing classifiers.")
   (|realizingClassifier| :range |Classifier| :multiplicity (1 -1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  The classifiers that are involved in the implementation of the Component
  that owns this Realization.")))


(def-mm-CLASS "ConditionalNode" (:UML "Activities" "CompleteStructuredActivities") (|StructuredActivityNode|)
   ""
  ((|result| :range |OutputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  A list of output pins that constitute the data flow outputs of the conditional.")))

(def-mm-constraint "Activities-CompleteStructuredActivities-ConditionalNode-result_no_incoming" "ConditionalNode" 
    ""
    :operation-body NIL)


(def-mm-CLASS |ConditionalNode| (:UML "Activities" "StructuredActivities") (|StructuredActivityNode|)
"  A conditional node is a structured activity node that represents an exclusive
  choice among some number of alternatives."
  ((|clause| :range |Clause| :multiplicity (1 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Set of clauses composing the conditional.")
   (|isAssured| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, the modeler asserts that at least one test will succeed.")
   (|isDeterminate| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, the modeler asserts that at most one test will succeed.")))


(def-mm-CLASS |ConnectableElement| (:UML "AuxiliaryConstructs" "Templates") (|ParameterableElement|)
"  A connectable element may be exposed as a connectable element template
  parameter."
  ((|templateParameter| :range |ConnectableElementTemplateParameter| :multiplicity (0 1 )
  :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The ConnectableElementTemplateParameter for this ConnectableElement parameter.")))


(def-mm-CLASS "ConnectableElement" (:UML "CompositeStructures" "InternalStructures") (|TypedElement|)
"  ConnectableElement is an abstract metaclass representing a set of instances
  that play roles of a classifier. Connectable elements may be joined by
  attached connectors and specify configurations of linked instances to be
  created within an instance of the containing classifier."
  ((|end| :range |ConnectorEnd| :multiplicity (0 -1 )
  :is-derived-p t 
    :documentation
   "  Denotes a connector that attaches to this connectable element.")))

(def-mm-operation "InternalStructures" "ConnectableElement" 
    ""
    :body "result = ConnectorEnd.allInstances()->select(e | e.role=self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|ConnectorEnd| :return-p T))
  )


(def-mm-CLASS |ConnectableElementTemplateParameter| (:UML "AuxiliaryConstructs" "Templates") (|TemplateParameter|)
"  A connectable element template parameter exposes a connectable element
  as a formal parameter for a template."
  ((|parameteredElement| :range |ConnectableElement| :multiplicity (1 1 )
  :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The ConnectableElement for this template parameter.")))


(def-mm-CLASS |ConnectionPointReference| (:UML "StateMachines" "BehaviorStateMachines") (|Vertex|)
"  A connection point reference represents a usage (as part of a submachine
  state) of an entry/exit point defined in the statemachine reference by
  the submachine state."
  ((|entry| :range |Pseudostate| :multiplicity (0 -1 )
  
    :documentation
   "  The entryPoint kind pseudo states corresponding to this connection point.")
   (|exit| :range |Pseudostate| :multiplicity (0 -1 )
  
    :documentation
   "  The exitPoints kind pseudo states corresponding to this connection point.")
   (|state| :range |State| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The State in which the connection point refreshens are defined.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-ConnectionPointReference-exit_pseudostates" |ConnectionPointReference| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-ConnectionPointReference-entry_pseudostates" |ConnectionPointReference| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Connector| (:UML "Components" "BasicComponents") NIL
"  A delegation connector is a connector that links the external contract
  of a component (as specified by its ports) to the internal realization
  of that behavior by the component's parts. It represents the forwarding
  of signals (operation requests and events): a signal that arrives at a
  port that has a delegation connector to a part or to another port will
  be passed on to that target for handling.  An assembly connector is a connector
  between two components that defines that one component provides the services
  that another component requires. An assembly connector is a connector that
  is defined from a required interface or port to a provided interface or
  port."
  ((|contract| :range |Behavior| :multiplicity (0 -1 )
  
    :documentation
   "  The set of Behaviors that specify the valid interaction patterns across
  the connector.")
   (|kind| :range |ConnectorKind| :multiplicity (0 1 )
    :documentation
   "  Indicates the kind of connector.")))

(def-mm-constraint "Components-BasicComponents-Connector-assembly_connector" |Connector| 
    ""
    :operation-body NIL)

(def-mm-constraint "Components-BasicComponents-Connector-union_signature_compatible" |Connector| 
    ""
    :operation-body NIL)

(def-mm-constraint "Components-BasicComponents-Connector-between_interface_port_signature" |Connector| 
    ""
    :operation-body NIL)

(def-mm-constraint "Components-BasicComponents-Connector-between_interface_port_implements" |Connector| 
    ""
    :operation-body NIL)

(def-mm-constraint "Components-BasicComponents-Connector-between_interfaces_ports" |Connector| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Connector" (:UML "CompositeStructures" "InternalStructures") (|Feature|)
"  Specifies a link that enables communication between two or more instances.
  This link may be an instance of an association, or it may represent the
  possibility of the instances being able to communicate because their identities
  are known by virtue of being passed in as parameters, held in variables
  or slots, or because the communicating instances are the same instance.
  The link may be realized by something as simple as a pointer or by something
  as complex as a network connection. In contrast to associations, which
  specify links between any instance of the associated classifiers, connectors
  specify links between instances playing the connected parts only."
  ((|end| :range |ConnectorEnd| :multiplicity (2 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A connector consists of at least two connector ends, each representing
  the participation of instances of the classifiers typing the connectable
  elements attached to this end. The set of connector ends is ordered.")
   (|redefinedConnector| :range |Connector| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A connector may be redefined when its containing classifier is specialized.
  The redefining connector may have a type that specializes the type of the
  redefined connector. The types of the connector ends of the redefining
  connector may specialize the types of the connector ends of the redefined
  connector. The properties of the connector ends of the redefining connector
  may be replaced.")
   (|type| :range |Association| :multiplicity (0 1 )
  
    :documentation
   "  An optional association that specifies the link corresponding to this connector.")))

(def-mm-constraint "CompositeStructures-InternalStructures-Connector-roles" "Connector" 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-InternalStructures-Connector-compatible" "Connector" 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-InternalStructures-Connector-types" "Connector" 
    ""
    :operation-body NIL)


(def-mm-CLASS "ConnectorEnd" (:UML "CompositeStructures" "InternalStructures") (|MultiplicityElement|)
"  A connector end is an endpoint of a connector, which attaches the connector
  to a connectable element. Each connector end is part of one connector."
  ((|definingEnd| :range |Property| :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  A derived association referencing the corresponding association end on
  the association which types the connector owing this connector end. This
  association is derived by selecting the association end at the same place
  in the ordering of association ends as this connector end.")
   (|role| :range |ConnectableElement| :multiplicity (1 1 )
  
    :documentation
   "  The connectable element attached at this connector end. When an instance
  of the containing classifier is created, a link may (depending on the multiplicities)
  be created to an instance of the classifier that types this connectable
  element.")))

(def-mm-constraint "CompositeStructures-InternalStructures-ConnectorEnd-multiplicity" "ConnectorEnd" 
    ""
    :operation-body NIL)


(def-mm-CLASS |ConnectorEnd| (:UML "CompositeStructures" "Ports") NIL
"  A connector end is an endpoint of a connector, which attaches the connector
  to a connectable element. Each connector end is part of one connector."
  ((|partWithPort| :range |Property| :multiplicity (0 1 )
  
    :documentation
   "  Indicates the role of the internal structure of a classifier with the port
  to which the connector end is attached.")))

(def-mm-constraint "CompositeStructures-Ports-ConnectorEnd-self_part_with_port" |ConnectorEnd| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Ports-ConnectorEnd-role_and_part_with_port" |ConnectorEnd| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Ports-ConnectorEnd-part_with_port_empty" |ConnectorEnd| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ConsiderIgnoreFragment| (:UML "Interactions" "Fragments") (|CombinedFragment|)
"  A consider ignore fragment is a kind of combined fragment that is used
  for the consider and ignore cases, which require lists of pertinent messages
  to be specified."
  ((|message| :range |NamedElement| :multiplicity (0 -1 )
  
    :documentation
   "  The set of messages that apply to this fragment")))

(def-mm-constraint "Interactions-Fragments-ConsiderIgnoreFragment-type" |ConsiderIgnoreFragment| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-ConsiderIgnoreFragment-consider_or_ignore" |ConsiderIgnoreFragment| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Constraint| (:UML "Classes" "Kernel") (|PackageableElement|)
"  A constraint is a condition or restriction expressed in natural language
  text or in a machine readable language for the purpose of declaring some
  of the semantics of an element."
  ((|constrainedElement| :range |Element| :multiplicity (0 -1 )
  :is-ordered-p t 
    :documentation
   "  The ordered set of Elements referenced by this Constraint.")
   (|context| :range |Namespace| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the namespace that owns the NamedElement.")
   (|specification| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A condition that must be true when evaluated in order for the constraint
  to be satisfied.")))

(def-mm-constraint "Classes-Kernel-Constraint-not_applied_to_self" |Constraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Constraint-no_side_effects" |Constraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Constraint-boolean_value" |Constraint| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Continuation| (:UML "Interactions" "Fragments") (|InteractionFragment|)
"  A continuation is a syntactic way to define continuations of different
  branches of an alternative combined fragment. Continuations is intuitively
  similar to labels representing intermediate points in a flow of control."
  ((|setting| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  True: when the Continuation is at the end of the enclosing InteractionFragment
  and False when it is in the beginning.")))

(def-mm-constraint "Interactions-Fragments-Continuation-first_or_last_interaction_fragment" |Continuation| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-Continuation-global" |Continuation| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-Continuation-same_name" |Continuation| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ControlFlow| (:UML "Activities" "BasicActivities") (|ActivityEdge|)
"  A control flow is an edge that starts an activity node after the previous
  one is finished."
  ())

(def-mm-constraint "Activities-BasicActivities-ControlFlow-object_nodes" |ControlFlow| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ControlNode| (:UML "Activities" "BasicActivities") (|ActivityNode|)
"  A control node is an abstract activity node that coordinates flows in an
  activity."
  ())


(def-mm-CLASS |CreateLinkAction| (:UML "Actions" "IntermediateActions") (|WriteLinkAction|)
"  A create link action is a write link action for creating links."
  ((|endData| :range |LinkEndCreationData| :multiplicity (2 -1 ) :is-composite-p t 
  :redefined-property (|Actions| |IntermediateActions|) 
    :documentation
   "  Specifies ends of association and inputs.")))

(def-mm-constraint "Actions-IntermediateActions-CreateLinkAction-association_not_abstract" |CreateLinkAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CreateLinkObjectAction| (:UML "Actions" "CompleteActions") (|CreateLinkAction|)
"  A create link object action creates a link object."
  ((|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "Actions-CompleteActions-CreateLinkObjectAction-multiplicity" |CreateLinkObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-CreateLinkObjectAction-type_of_result" |CreateLinkObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-CreateLinkObjectAction-association_class" |CreateLinkObjectAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CreateObjectAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  A create object action is an action that creates an object that conforms
  to a statically specified classifier and puts it on an output pin at runtime."
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
  
    :documentation
   "  Classifier to be instantiated.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "Actions-IntermediateActions-CreateObjectAction-multiplicity" |CreateObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-CreateObjectAction-same_type" |CreateObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-CreateObjectAction-classifier_not_association_class" |CreateObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-CreateObjectAction-classifier_not_abstract" |CreateObjectAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |CreationEvent| (:UML "Interactions" "BasicInteractions") (|Event|)
"  A creation event models the creation of an object."
  ())

(def-mm-constraint "Interactions-BasicInteractions-CreationEvent-no_occurrence_above" |CreationEvent| 
    ""
    :operation-body NIL)


(def-mm-CLASS |DataStoreNode| (:UML "Activities" "CompleteActivities") (|CentralBufferNode|)
"  A data store node is a central buffer node for non-transient information."
  ())


(def-mm-CLASS |DataType| (:UML "Classes" "Kernel") (|Classifier|)
"  A data type is a type whose instances are identified only by their value.
  A data type may contain attributes to support the modeling of structured
  data types."
  ((|ownedAttribute| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Attributes owned by the DataType.")
   (|ownedOperation| :range |Operation| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Operations owned by the DataType.")))


(def-mm-CLASS |DecisionNode| (:UML "Activities" "IntermediateActivities") (|ControlNode|)
"  A decision node is a control node that chooses between outgoing flows."
  ((|decisionInput| :range |Behavior| :multiplicity (0 1 )
  
    :documentation
   "  Provides input to guard specifications on edges outgoing from the decision
  node.")
   (|decisionInputFlow| :range |ObjectFlow| :multiplicity (0 1 )
  
    :documentation
   "  An additional edge incoming to the decision node that provides a decision
  input value.")))

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-incoming_outgoing_edges" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-incoming_control_one_input_parameter" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-decision_input_flow_incoming" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-zero_input_parameters" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-edges" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-two_input_parameters" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-incoming_object_one_input_parameter" |DecisionNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-DecisionNode-parameters" |DecisionNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Dependency| (:UML "Classes" "Dependencies") (|PackageableElement| |DirectedRelationship|)
"  A dependency is a relationship that signifies that a single or a set of
  model elements requires other model elements for their specification or
  implementation. This means that the complete semantics of the depending
  elements is either semantically or structurally dependent on the definition
  of the supplier element(s)."
  ((|client| :range |NamedElement| :multiplicity (1 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The element(s) dependent on the supplier element(s). In some cases (such
  as a Trace Abstraction) the assignment of direction (that is, the designation
  of the client element) is at the discretion of the modeler, and is a stipulation.")
   (|supplier| :range |NamedElement| :multiplicity (1 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The element(s) independent of the client element(s), in the same respect
  and the same dependency relationship. In some directed dependency relationships
  (such as Refinement Abstractions), a common convention in the domain of
  class-based OO software is to put the more abstract element in this role.
  Despite this convention, users of UML may stipulate a sense of dependency
  suitable for their domain, which makes a more abstract element dependent
  on that which is more specific.")))


(def-mm-CLASS |DeployedArtifact| (:UML "Deployments" "Nodes") (|NamedElement|)
"  A deployed artifact is an artifact or artifact instance that has been deployed
  to a deployment target."
  ())


(def-mm-CLASS "Deployment" (:UML "Deployments" "Nodes") (|Dependency|)
"  A deployment is the allocation of an artifact or artifact instance to a
  deployment target."
  ((|deployedArtifact| :range |DeployedArtifact| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  The Artifacts that are deployed onto a Node. This association specializes
  the supplier association.")
   (|location| :range |DeploymentTarget| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  The DeployedTarget which is the target of a Deployment.")))


(def-mm-CLASS |Deployment| (:UML "Deployments" "ComponentDeployments") (|Dependency|)
"  A component deployment is the deployment of one or more artifacts or artifact
  instances to a deployment target, optionally parameterized by a deployment
  specification. Examples are executables and configuration files."
  ((|configuration| :range |DeploymentSpecification| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The specification of properties that parameterize the deployment and execution
  of one or more Artifacts.")))


(def-mm-CLASS |DeploymentSpecification| (:UML "Deployments" "ComponentDeployments") (|Artifact|)
"  A deployment specification specifies a set of properties that determine
  execution parameters of a component artifact that is deployed on a node.
  A deployment specification can be aimed at a specific type of container.
  An artifact that reifies or implements deployment specification properties
  is a deployment descriptor."
  ((|deployment| :range |Deployment| :multiplicity (0 1 )
  
    :documentation
   "  The deployment with which the DeploymentSpecification is associated.")
   (|deploymentLocation| :range NIL :multiplicity (0 1 )
    :documentation
   "  The location where an Artifact is deployed onto a Node. This is typically
  a 'directory' or 'memory address'.")
   (|executionLocation| :range NIL :multiplicity (0 1 )
    :documentation
   "  The location where a component Artifact executes. This may be a local or
  remote location.")))

(def-mm-constraint "Deployments-ComponentDeployments-DeploymentSpecification-deployment_target" |DeploymentSpecification| 
    ""
    :operation-body NIL)

(def-mm-constraint "Deployments-ComponentDeployments-DeploymentSpecification-deployed_elements" |DeploymentSpecification| 
    ""
    :operation-body NIL)


(def-mm-CLASS |DeploymentTarget| (:UML "Deployments" "Nodes") (|NamedElement|)
"  A deployment target is the location for a deployed artifact."
  ((|deployedElement| :range |PackageableElement| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The set of elements that are manifested in an Artifact that is involved
  in Deployment to a DeploymentTarget.")
   (|deployment| :range |Deployment| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Dependencies|) (|Classes| |Kernel|)) 
    :documentation
   "  The set of Deployments for a DeploymentTarget.")))

(def-mm-operation "Nodes" |DeploymentTarget| 
    ""
    :body "result = ((self.deployment->collect(deployedArtifact))->collect(manifestation))->collect(utilizedElement)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|PackageableElement| :return-p T))
  )


(def-mm-CLASS |DestroyLinkAction| (:UML "Actions" "IntermediateActions") (|WriteLinkAction|)
"  A destroy link action is a write link action that destroys links and link
  objects."
  ((|endData| :range |LinkEndDestructionData| :multiplicity (2 -1 ) :is-composite-p t 
  :redefined-property (|Actions| |IntermediateActions|) 
    :documentation
   "  Specifies ends of association and inputs.")))


(def-mm-CLASS |DestroyObjectAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  A destroy object action is an action that destroys objects."
  ((|isDestroyLinks| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether links in which the object participates are destroyed
  along with the object.")
   (|isDestroyOwnedObjects| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether objects owned by the object are destroyed along with
  the object.")
   (|target| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The input pin providing the object to be destroyed.")))

(def-mm-constraint "Actions-IntermediateActions-DestroyObjectAction-no_type" |DestroyObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-DestroyObjectAction-multiplicity" |DestroyObjectAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |DestructionEvent| (:UML "Interactions" "BasicInteractions") (|Event|)
"  A destruction event models the destruction of an object."
  ())

(def-mm-constraint "Interactions-BasicInteractions-DestructionEvent-no_occurrence_specifications_below" |DestructionEvent| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Device| (:UML "Deployments" "Nodes") (|Node|)
"  A device is a physical computational resource with processing capability
  upon which artifacts may be deployed for execution. Devices may be complex
  (i.e., they may consist of other devices)."
  ())


(def-mm-CLASS |DirectedRelationship| (:UML "Classes" "Kernel") (|Relationship|)
"  A directed relationship represents a relationship between a collection
  of source model elements and a collection of target model elements."
  ((|source| :range |Element| :multiplicity (1 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the sources of the DirectedRelationship.")
   (|target| :range |Element| :multiplicity (1 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the targets of the DirectedRelationship.")))


(def-mm-CLASS |Duration| (:UML "CommonBehaviors" "SimpleTime") (|ValueSpecification|)
"  Duration defines a value specification that specifies the temporal distance
  between two time instants."
  ((|expr| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  
    :documentation
   "  The value of the Duration.")
   (|observation| :range |Observation| :multiplicity (0 -1 )
  
    :documentation
   "  Refers to the time and duration observations that are involved in expr.")))


(def-mm-CLASS |DurationConstraint| (:UML "CommonBehaviors" "SimpleTime") (|IntervalConstraint|)
"  A duration constraint is a constraint that refers to a duration interval."
  ((|firstEvent| :range NIL :multiplicity (0 2 )
  :default :TRUE 
    :documentation
   "  The value of firstEvent[i] is related to constrainedElement[i] (where i
  is 1 or 2). If firstEvent[i] is true, then the corresponding observation
  event is the first time instant the execution enters constrainedElement[i].
  If firstEvent[i] is false, then the corresponding observation event is
  the last time instant the execution is within constrainedElement[i]. Default
  value is true applied when constrainedElement[i] refers an element that
  represents only one time instant.")
   (|specification| :range |DurationInterval| :multiplicity (1 1 ) :is-composite-p t 
  :redefined-property (|CommonBehaviors| |SimpleTime|) 
    :documentation
   "  The interval constraining the duration.")))

(def-mm-constraint "CommonBehaviors-SimpleTime-DurationConstraint-first_event_multiplicity" |DurationConstraint| 
    ""
    :operation-body NIL)


(def-mm-CLASS |DurationInterval| (:UML "CommonBehaviors" "SimpleTime") (|Interval|)
"  A duration interval defines the range between two durations."
  ((|max| :range |Duration| :multiplicity (1 1 )
  :redefined-property (|CommonBehaviors| |SimpleTime|) 
    :documentation
   "  Refers to the Duration denoting the maximum value of the range.")
   (|min| :range |Duration| :multiplicity (1 1 )
  :redefined-property (|CommonBehaviors| |SimpleTime|) 
    :documentation
   "  Refers to the Duration denoting the minimum value of the range.")))


(def-mm-CLASS |DurationObservation| (:UML "CommonBehaviors" "SimpleTime") (|Observation|)
"  A duration observation is a reference to a duration during an execution.
  It points out the element(s) in the model to observe and whether the observations
  are when this model element is entered or when it is exited."
  ((|event| :range |NamedElement| :multiplicity (1 2 )
  
    :documentation
   "  The observation is determined by the entering or exiting of the event element
  during execution.")
   (|firstEvent| :range NIL :multiplicity (0 2 )
  :default :TRUE 
    :documentation
   "  The value of firstEvent[i] is related to event[i] (where i is 1 or 2).
  If firstEvent[i] is true, then the corresponding observation event is the
  first time instant the execution enters event[i]. If firstEvent[i] is false,
  then the corresponding observation event is the time instant the execution
  exits event[i]. Default value is true applied when event[i] refers an element
  that represents only one time instant.")))

(def-mm-constraint "CommonBehaviors-SimpleTime-DurationObservation-first_event_multiplicity" |DurationObservation| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Element| (:UML "Classes" "Kernel") NIL
"  An element is a constituent of a model. As such, it has the capability
  of owning other elements."
  ((|ownedComment| :range |Comment| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Comments owned by this element.")
   (|ownedElement| :range |Element| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t  :is-composite-p t 
  :is-derived-p t 
    :documentation
   "  The Elements owned by this element.")
   (|owner| :range |Element| :multiplicity (0 1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The Element that owns this element.")))

(def-mm-constraint "Classes-Kernel-Element-has_owner" |Element| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Element-not_own_self" |Element| 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" |Element| 
    "The query mustBeOwned() indicates whether elements of this type must have an owner. Subclasses of Element that do not require an owner must override this operation."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |Element| 
    "The query allOwnedElements() gives all of the direct and indirect owned elements of an element."
    :body "result = ownedElement->union(ownedElement->collect(e | e.allOwnedElements()))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Element| :return-p T))
  )


(def-mm-CLASS |ElementImport| (:UML "Classes" "Kernel") (|DirectedRelationship|)
"  An element import identifies an element in another package, and allows
  the element to be referenced using its name without a qualifier."
  ((|alias| :range NIL :multiplicity (0 1 )
    :documentation
   "  Specifies the name that should be added to the namespace of the importing
  package in lieu of the name of the imported packagable element. The aliased
  name must not clash with any other member name in the importing package.
  By default, no alias is used.")
   (|importedElement| :range |PackageableElement| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the PackageableElement whose name is to be added to a Namespace.")
   (|importingNamespace| :range |Namespace| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the Namespace that imports a PackageableElement from another
  Package.")
   (|visibility| :range |VisibilityKind| :multiplicity (1 1 )
  :default :PUBLIC 
    :documentation
   "  Specifies the visibility of the imported PackageableElement within the
  importing Package. The default visibility is the same as that of the imported
  element. If the imported element does not have a visibility, it is possible
  to add visibility to the element import.")))

(def-mm-constraint "Classes-Kernel-ElementImport-imported_element_is_public" |ElementImport| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-ElementImport-visibility_public_or_private" |ElementImport| 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" |ElementImport| 
    "The query getName() returns the name under which the imported PackageableElement will be known in the importing namespace."
    :body "result = if self.alias->notEmpty() then
  self.alias
else
  self.importedElement.name
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |EncapsulatedClassifier| (:UML "CompositeStructures" "Ports") (|StructuredClassifier|)
"  A classifier has the ability to own ports as specific and type checked
  interaction points."
  ((|ownedPort| :range |Port| :multiplicity (0 -1 ) :is-composite-p t 
  :is-derived-p t :subsetted-properties ((|CompositeStructures| |InternalStructures|)) 
    :documentation
   "  References a set of ports that an encapsulated classifier owns.")))


(def-mm-CLASS |Enumeration| (:UML "Classes" "Kernel") (|DataType|)
"  An enumeration is a data type whose values are enumerated in the model
  as enumeration literals."
  ((|ownedLiteral| :range |EnumerationLiteral| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ordered set of literals for this Enumeration.")))


(def-mm-CLASS |EnumerationLiteral| (:UML "Classes" "Kernel") (|InstanceSpecification|)
"  An enumeration literal is a user-defined data value for an enumeration."
  ((|enumeration| :range |Enumeration| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Enumeration that this EnumerationLiteral is a member of.")))


(def-mm-CLASS |Event| (:UML "CommonBehaviors" "Communications") (|PackageableElement|)
"  An event is the specification of some occurrence that may potentially trigger
  effects by an object."
  ())


(def-mm-CLASS |ExceptionHandler| (:UML "Activities" "ExtraStructuredActivities") (|Element|)
"  An exception handler is an element that specifies a body to execute in
  case the specified exception occurs during the execution of the protected
  node."
  ((|exceptionInput| :range |ObjectNode| :multiplicity (1 1 )
  
    :documentation
   "  An object node within the handler body. When the handler catches an exception,
  the exception token is placed in this node, causing the body to execute.")
   (|exceptionType| :range |Classifier| :multiplicity (1 -1 )
  
    :documentation
   "  The kind of instances that the handler catches. If an exception occurs
  whose type is any of the classifiers in the set, the handler catches the
  exception and executes its body.")
   (|handlerBody| :range |ExecutableNode| :multiplicity (1 1 )
  
    :documentation
   "  A node that is executed if the handler satisfies an uncaught exception.")
   (|protectedNode| :range |ExecutableNode| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The node protected by the handler. The handler is examined if an exception
  propagates to the outside of the node.")))

(def-mm-constraint "Activities-ExtraStructuredActivities-ExceptionHandler-edge_source_target" |ExceptionHandler| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-ExtraStructuredActivities-ExceptionHandler-one_input" |ExceptionHandler| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-ExtraStructuredActivities-ExceptionHandler-result_pins" |ExceptionHandler| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-ExtraStructuredActivities-ExceptionHandler-exception_body" |ExceptionHandler| 
    ""
    :operation-body NIL)


(def-mm-CLASS "ExecutableNode" (:UML "Activities" "ExtraStructuredActivities") (|ActivityNode|)
"  An executable node is an abstract class for activity nodes that may be
  executed. It is used as an attachment point for exception handlers."
  ((|handler| :range |ExceptionHandler| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A set of exception handlers that are examined if an uncaught exception
  propagates to the outer level of the executable node.")))


(def-mm-CLASS |ExecutableNode| (:UML "Activities" "StructuredActivities") (|ActivityNode|)
"  An executable node is an abstract class for activity nodes that may be
  executed. It is used as an attachment point for exception handlers."
  ())


(def-mm-CLASS |ExecutionEnvironment| (:UML "Deployments" "Nodes") (|Node|)
"  An execution environment is a node that offers an execution environment
  for specific types of components that are deployed on it in the form of
  executable artifacts."
  ())


(def-mm-CLASS |ExecutionEvent| (:UML "Interactions" "BasicInteractions") (|Event|)
"  An execution event models the start or finish of an execution occurrence."
  ())


(def-mm-CLASS |ExecutionOccurrenceSpecification| (:UML "Interactions" "BasicInteractions") (|OccurrenceSpecification|)
"  An execution occurrence specification represents moments in time at which
  actions or behaviors start or finish."
  ((|event| :range |ExecutionEvent| :multiplicity (1 1 )
  :redefined-property (|Interactions| |BasicInteractions|) 
    :documentation
   "  The event referenced is restricted to an execution event.")
   (|execution| :range |ExecutionSpecification| :multiplicity (1 1 )
  
    :documentation
   "  References the execution specification describing the execution that is
  started or finished at this execution event.")))


(def-mm-CLASS |ExecutionSpecification| (:UML "Interactions" "BasicInteractions") (|InteractionFragment|)
"  An execution specification is a specification of the execution of a unit
  of behavior or action within the lifeline. The duration of an execution
  specification is represented by two cccurrence specifications, the start
  occurrence specification and the finish occurrence specification."
  ((|finish| :range |OccurrenceSpecification| :multiplicity (1 1 )
  
    :documentation
   "  References the OccurrenceSpecification that designates the finish of the
  Action or Behavior.")
   (|start| :range |OccurrenceSpecification| :multiplicity (1 1 )
  
    :documentation
   "  References the OccurrenceSpecification that designates the start of the
  Action or Behavior")))

(def-mm-constraint "Interactions-BasicInteractions-ExecutionSpecification-same_lifeline" |ExecutionSpecification| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ExpansionNode| (:UML "Activities" "ExtraStructuredActivities") (|ObjectNode|)
"  An expansion node is an object node used to indicate a flow across the
  boundary of an expansion region. A flow into a region contains a collection
  that is broken into its individual elements inside the region, which is
  executed once per element. A flow out of a region combines individual elements
  into a collection for use outside the region."
  ((|regionAsInput| :range |ExpansionRegion| :multiplicity (0 1 )
  
    :documentation
   "  The expansion region for which the node is an input.")
   (|regionAsOutput| :range |ExpansionRegion| :multiplicity (0 1 )
  
    :documentation
   "  The expansion region for which the node is an output.")))


(def-mm-CLASS |ExpansionRegion| (:UML "Activities" "ExtraStructuredActivities") (|StructuredActivityNode|)
"  An expansion region is a structured activity region that executes multiple
  times corresponding to elements of an input collection."
  ((|inputElement| :range |ExpansionNode| :multiplicity (1 -1 )
  
    :documentation
   "  An object node that holds a separate element of the input collection during
  each of the multiple executions of the region.")
   (|mode| :range |ExpansionKind| :multiplicity (1 1 )
  :default :ITERATIVE 
    :documentation
   "  The way in which the executions interact:  parallel: all interactions are
  independent  iterative: the interactions occur in order of the elements
   stream: a stream of values flows into a single execution")
   (|outputElement| :range |ExpansionNode| :multiplicity (0 -1 )
  
    :documentation
   "  An object node that accepts a separate element of the output collection
  during each of the multiple executions of the region. The values are formed
  into a collection that is available when the execution of the region is
  complete.")))

(def-mm-constraint "Activities-ExtraStructuredActivities-ExpansionRegion-expansion_nodes" |ExpansionRegion| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Expression| (:UML "Classes" "Kernel") (|ValueSpecification|)
"  An expression represents a node in an expression tree, which may be non-terminal
  or terminal. It defines a symbol, and has a possibly empty sequence of
  operands which are value specifications."
  ((|operand| :range |ValueSpecification| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies a sequence of operands.")
   (|symbol| :range NIL :multiplicity (0 1 )
    :documentation
   "  The symbol associated with the node in the expression tree.")))


(def-mm-CLASS |Extend| (:UML "UseCases") (|NamedElement| |DirectedRelationship|)
"  A relationship from an extending use case to an extended use case that
  specifies how and when the behavior defined in the extending use case can
  be inserted into the behavior defined in the extended use case."
  ((|condition| :range |Constraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the condition that must hold when the first extension point
  is reached for the extension to take place. If no constraint is associated
  with the extend relationship, the extension is unconditional.")
   (|extendedCase| :range |UseCase| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the use case that is being extended.")
   (|extension| :range |UseCase| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the use case that represents the extension and owns the extend
  relationship.")
   (|extensionLocation| :range |ExtensionPoint| :multiplicity (1 -1 )
  :is-ordered-p t 
    :documentation
   "  An ordered list of extension points belonging to the extended use case,
  specifying where the respective behavioral fragments of the extending use
  case are to be inserted. The first fragment in the extending use case is
  associated with the first extension point in the list, the second fragment
  with the second point, and so on. (Note that, in most practical cases,
  the extending use case has just a single behavior fragment, so that the
  list of extension points is trivial.)")))

(def-mm-constraint "UseCases-Extend-extension_points" |Extend| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ExtensionEnd| (:UML "AuxiliaryConstructs" "Profiles") NIL
"  The default multiplicity of an extension end is 0..1."
  ((|lower| :range NIL :multiplicity (0 1 )
  :is-derived-p t :default 0 )))


(def-mm-CLASS |ExtensionPoint| (:UML "UseCases") (|RedefinableElement|)
"  An extension point identifies a point in the behavior of a use case where
  that behavior can be extended by the behavior of some other (extending)
  use case, as specified by an extend relationship."
  ((|useCase| :range |UseCase| :multiplicity (1 1 )
  
    :documentation
   "  References the use case that owns this extension point.")))

(def-mm-constraint "UseCases-ExtensionPoint-must_have_name" |ExtensionPoint| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Feature| (:UML "Classes" "Kernel") (|RedefinableElement|)
"  A feature declares a behavioral or structural characteristic of instances
  of classifiers."
  ((|featuringClassifier| :range |Classifier| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The Classifiers that have this Feature as a feature.")
   (|isStatic| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether this feature characterizes individual instances classified
  by the classifier (false) or the classifier itself (true).")))


(def-mm-CLASS |FinalNode| (:UML "Activities" "IntermediateActivities") (|ControlNode|)
"  A final node is an abstract control node at which a flow in an activity
  stops."
  ())

(def-mm-constraint "Activities-IntermediateActivities-FinalNode-no_outgoing_edges" |FinalNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS |FinalState| (:UML "StateMachines" "BehaviorStateMachines") (|State|)
"  A special kind of state signifying that the enclosing region is completed.
  If the enclosing region is directly contained in a state machine and all
  other regions in the state machine also are completed, then it means that
  the entire state machine is completed."
  ())

(def-mm-constraint "StateMachines-BehaviorStateMachines-FinalState-no_state_behavior" |FinalState| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-FinalState-no_exit_behavior" |FinalState| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-FinalState-no_entry_behavior" |FinalState| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-FinalState-cannot_reference_submachine" |FinalState| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-FinalState-no_regions" |FinalState| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-FinalState-no_outgoing_transitions" |FinalState| 
    ""
    :operation-body NIL)


(def-mm-CLASS |FlowFinalNode| (:UML "Activities" "IntermediateActivities") (|FinalNode|)
"  A flow final node is a final node that terminates a flow."
  ())


(def-mm-CLASS |ForkNode| (:UML "Activities" "IntermediateActivities") (|ControlNode|)
"  A fork node is a control node that splits a flow into multiple concurrent
  flows."
  ())

(def-mm-constraint "Activities-IntermediateActivities-ForkNode-edges" |ForkNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-ForkNode-one_incoming_edge" |ForkNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS |FunctionBehavior| (:UML "CommonBehaviors" "BasicBehaviors") (|OpaqueBehavior|)
"  A function behavior is an opaque behavior that does not access or modify
  any objects or other external data."
  ())

(def-mm-constraint "CommonBehaviors-BasicBehaviors-FunctionBehavior-types_of_parameters" |FunctionBehavior| 
    ""
    :operation-body NIL)

(def-mm-constraint "CommonBehaviors-BasicBehaviors-FunctionBehavior-one_output_parameter" |FunctionBehavior| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Gate| (:UML "Interactions" "Fragments") (|MessageEnd|)
"  A gate is a connection point for relating a message outside an interaction
  fragment with a message inside the interaction fragment."
  ())

(def-mm-constraint "Interactions-Fragments-Gate-messages_combined_fragment" |Gate| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-Gate-messages_actual_gate" |Gate| 
    ""
    :operation-body NIL)


(def-mm-CLASS |GeneralOrdering| (:UML "Interactions" "BasicInteractions") (|NamedElement|)
"  A general ordering represents a binary relation between two occurrence
  specifications, to describe that one occurrence specification must occur
  before the other in a valid trace. This mechanism provides the ability
  to define partial orders of occurrence cpecifications that may otherwise
  not have a specified order."
  ((|after| :range |OccurrenceSpecification| :multiplicity (1 1 )
  
    :documentation
   "  The OccurrenceSpecification referenced comes after the OccurrenceSpecification
  referenced by before.")
   (|before| :range |OccurrenceSpecification| :multiplicity (1 1 )
  
    :documentation
   "  The OccurrenceSpecification referenced comes before the OccurrenceSpecification
  referenced by after.")))


(def-mm-CLASS |Generalization| (:UML "Classes" "Kernel") (|DirectedRelationship|)
"  A generalization is a taxonomic relationship between a more general classifier
  and a more specific classifier. Each instance of the specific classifier
  is also an indirect instance of the general classifier. Thus, the specific
  classifier inherits the features of the more general classifier."
  ((|general| :range |Classifier| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the general classifier in the Generalization relationship.")
   (|isSubstitutable| :range NIL :multiplicity (0 1 )
  :default :TRUE 
    :documentation
   "  Indicates whether the specific classifier can be used wherever the general
  classifier can be used. If true, the execution traces of the specific classifier
  will be a superset of the execution traces of the general classifier.")
   (|specific| :range |Classifier| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the specializing classifier in the Generalization relationship.")))


(def-mm-CLASS "Generalization" (:UML "Classes" "PowerTypes") NIL
"  A generalization relates a specific classifier to a more general classifier,
  and is owned by the specific classifier."
  ((|generalizationSet| :range |GeneralizationSet| :multiplicity (0 -1 )
  
    :documentation
   "  Designates a set in which instances of Generalization is considered members.")))

(def-mm-constraint "Classes-PowerTypes-Generalization-generalization_same_classifier" "Generalization" 
    ""
    :operation-body NIL)


(def-mm-CLASS |GeneralizationSet| (:UML "Classes" "PowerTypes") (|PackageableElement|)
"  A generalization set is a packageable element whose instances define collections
  of subsets of generalization relationships."
  ((|generalization| :range |Generalization| :multiplicity (0 -1 )
  
    :documentation
   "  Designates the instances of Generalization which are members of a given
  GeneralizationSet.")
   (|isCovering| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Indicates (via the associated Generalizations) whether or not the set of
  specific Classifiers are covering for a particular general classifier.
  When isCovering is true, every instance of a particular general Classifier
  is also an instance of at least one of its specific Classifiers for the
  GeneralizationSet. When isCovering is false, there are one or more instances
  of the particular general Classifier that are not instances of at least
  one of its specific Classifiers defined for the GeneralizationSet.")
   (|isDisjoint| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Indicates whether or not the set of specific Classifiers in a Generalization
  relationship have instance in common. If isDisjoint is true, the specific
  Classifiers for a particular GeneralizationSet have no members in common;
  that is, their intersection is empty. If isDisjoint is false, the specific
  Classifiers in a particular GeneralizationSet have one or more members
  in common; that is, their intersection is not empty. For example, Person
  could have two Generalization relationships, each with the different specific
  Classifier: Manager or Staff. This would be disjoint because every instance
  of Person must either be a Manager or Staff. In contrast, Person could
  have two Generalization relationships involving two specific (and non-covering)
  Classifiers: Sales Person and Manager. This GeneralizationSet would not
  be disjoint because there are instances of Person which can be a Sales
  Person and a Manager.")
   (|powertype| :range |Classifier| :multiplicity (0 1 )
  
    :documentation
   "  Designates the Classifier that is defined as the power type for the associated
  GeneralizationSet.")))

(def-mm-constraint "Classes-PowerTypes-GeneralizationSet-maps_to_generalization_set" |GeneralizationSet| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-PowerTypes-GeneralizationSet-generalization_same_classifier" |GeneralizationSet| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Include| (:UML "UseCases") (|NamedElement| |DirectedRelationship|)
"  An include relationship defines that a use case contains the behavior defined
  in another use case."
  ((|addition| :range |UseCase| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the use case that is to be included.")
   (|includingCase| :range |UseCase| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the use case which will include the addition and owns the include
  relationship.")))


(def-mm-CLASS |InformationFlow| (:UML "AuxiliaryConstructs" "InformationFlows") (|PackageableElement| |DirectedRelationship|)
"  An information flow specifies that one or more information items circulates
  from its sources to its targets. Information flows require some kind of
  information channel for transmitting information items from the source
  to the destination. An information channel is represented in various ways
  depending on the nature of its sources and targets. It may be represented
  by connectors, links, associations, or even dependencies. For example,
  if the source and destination are parts in some composite structure such
  as a collaboration, then the information channel is likely to be represented
  by a connector between them. Or, if the source and target are objects (which
  are a kind of instance specification), they may be represented by a link
  that joins the two, and so on."
  ((|conveyed| :range |Classifier| :multiplicity (1 -1 )
  
    :documentation
   "  Specifies the information items that may circulate on this information
  flow.")
   (|informationSource| :range |NamedElement| :multiplicity (1 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Defines from which source the conveyed InformationItems are initiated.")
   (|informationTarget| :range |NamedElement| :multiplicity (1 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Defines to which target the conveyed InformationItems are directed.")
   (|realization| :range |Relationship| :multiplicity (0 -1 )
  
    :documentation
   "  Determines which Relationship will realize the specified flow")
   (|realizingActivityEdge| :range |ActivityEdge| :multiplicity (0 -1 )
  
    :documentation
   "  Determines which ActivityEdges will realize the specified flow.")
   (|realizingConnector| :range |Connector| :multiplicity (0 -1 )
  
    :documentation
   "  Determines which Connectors will realize the specified flow.")
   (|realizingMessage| :range |Message| :multiplicity (0 -1 )
  
    :documentation
   "  Determines which Messages will realize the specified flow.")))

(def-mm-constraint "AuxiliaryConstructs-InformationFlows-InformationFlow-convey_classifiers" |InformationFlow| 
    ""
    :operation-body NIL)

(def-mm-constraint "AuxiliaryConstructs-InformationFlows-InformationFlow-must_conform" |InformationFlow| 
    ""
    :operation-body NIL)

(def-mm-constraint "AuxiliaryConstructs-InformationFlows-InformationFlow-sources_and_targets_kind" |InformationFlow| 
    ""
    :operation-body NIL)


(def-mm-CLASS |InformationItem| (:UML "AuxiliaryConstructs" "InformationFlows") (|Classifier|)
"  An information item is an abstraction of all kinds of information that
  can be exchanged between objects. It is a kind of classifier intended for
  representing information in a very abstract way, one which cannot be instantiated."
  ((|represented| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  Determines the classifiers that will specify the structure and nature of
  the information. An information item represents all its represented classifiers.")))

(def-mm-constraint "AuxiliaryConstructs-InformationFlows-InformationItem-not_instantiable" |InformationItem| 
    ""
    :operation-body NIL)

(def-mm-constraint "AuxiliaryConstructs-InformationFlows-InformationItem-has_no" |InformationItem| 
    ""
    :operation-body NIL)

(def-mm-constraint "AuxiliaryConstructs-InformationFlows-InformationItem-sources_and_targets" |InformationItem| 
    ""
    :operation-body NIL)


(def-mm-CLASS |InitialNode| (:UML "Activities" "BasicActivities") (|ControlNode|)
"  An initial node is a control node at which flow starts when the activity
  is invoked."
  ())

(def-mm-constraint "Activities-BasicActivities-InitialNode-control_edges" |InitialNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-InitialNode-no_incoming_edges" |InitialNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS "InputPin" (:UML "Activities" "StructuredActivities") NIL
   ""
  ())

(def-mm-constraint "Activities-StructuredActivities-InputPin-outgoing_edges_structured_only" "InputPin" 
    ""
    :operation-body NIL)


(def-mm-CLASS |InputPin| (:UML "Actions" "BasicActions") (|Pin|)
"  An input pin is a pin that holds input values to be consumed by an action."
  ())


(def-mm-CLASS |InstanceSpecification| (:UML "Classes" "Kernel") (|PackageableElement|)
"  An instance specification is a model element that represents an instance
  in a modeled system."
  ((|classifier| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  The classifier or classifiers of the represented instance. If multiple
  classifiers are specified, the instance is classified by all of them.")
   (|slot| :range |Slot| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A slot giving the value or values of a structural feature of the instance.
  An instance specification can have one slot per structural feature of its
  classifiers, including inherited features. It is not necessary to model
  a slot for each structural feature, in which case the instance specification
  is a partial description.")
   (|specification| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A specification of how to compute, derive, or construct the instance.")))

(def-mm-constraint "Classes-Kernel-InstanceSpecification-structural_feature" |InstanceSpecification| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-InstanceSpecification-defining_feature" |InstanceSpecification| 
    ""
    :operation-body NIL)


(def-mm-CLASS "InstanceSpecification" (:UML "Deployments" "Nodes") (|DeployedArtifact| |DeploymentTarget|)
"  An instance specification has the capability of being a deployment target
  in a deployment relationship, in the case that it is an instance of a node.
  It is also has the capability of being a deployed artifact, if it is an
  instance of an artifact."
  ())

(def-mm-constraint "Deployments-Nodes-InstanceSpecification-deployment_artifact" "InstanceSpecification" 
    ""
    :operation-body NIL)

(def-mm-constraint "Deployments-Nodes-InstanceSpecification-deployment_target" "InstanceSpecification" 
    ""
    :operation-body NIL)


(def-mm-CLASS |InstanceValue| (:UML "Classes" "Kernel") (|ValueSpecification|)
"  An instance value is a value specification that identifies an instance."
  ((|instance| :range |InstanceSpecification| :multiplicity (1 1 )
  
    :documentation
   "  The instance that is the specified value.")))


(def-mm-CLASS |Interaction| (:UML "Interactions" "BasicInteractions") (|Behavior| |InteractionFragment|)
"  An interaction is a unit of behavior that focuses on the observable exchange
  of information between connectable elements."
  ((|action| :range |Action| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Actions owned by the Interaction.")
   (|fragment| :range |InteractionFragment| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The ordered set of fragments in the Interaction.")
   (|lifeline| :range |Lifeline| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the participants in this Interaction.")
   (|message| :range |Message| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Messages contained in this Interaction.")))


(def-mm-CLASS "Interaction" (:UML "Interactions" "Fragments") (|Behavior|)
   ""
  ((|formalGate| :range |Gate| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the gates that form the message interface between this Interaction
  and any InteractionUses which reference it.")))


(def-mm-CLASS |InteractionConstraint| (:UML "Interactions" "Fragments") (|Constraint|)
"  An interaction constraint is a Boolean expression that guards an operand
  in a combined fragment."
  ((|maxint| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The maximum number of iterations of a loop")
   (|minint| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The minimum number of iterations of a loop")))

(def-mm-constraint "Interactions-Fragments-InteractionConstraint-maxint_greater_equal_minint" |InteractionConstraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionConstraint-maxint_positive" |InteractionConstraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionConstraint-minint_non_negative" |InteractionConstraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionConstraint-minint_maxint" |InteractionConstraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionConstraint-global_data" |InteractionConstraint| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionConstraint-dynamic_variables" |InteractionConstraint| 
    ""
    :operation-body NIL)


(def-mm-CLASS |InteractionFragment| (:UML "Interactions" "BasicInteractions") (|NamedElement|)
"  InteractionFragment is an abstract notion of the most general interaction
  unit. An interaction fragment is a piece of an interaction. Each interaction
  fragment is conceptually like an interaction by itself."
  ((|covered| :range |Lifeline| :multiplicity (0 -1 )
  
    :documentation
   "  References the Lifelines that the InteractionFragment involves.")
   (|enclosingInteraction| :range |Interaction| :multiplicity (0 1 )
  
    :documentation
   "  The Interaction enclosing this InteractionFragment.")
   (|generalOrdering| :range |GeneralOrdering| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The general ordering relationships contained in this fragment.")))


(def-mm-CLASS "InteractionFragment" (:UML "Interactions" "Fragments") (|NamedElement|)
   ""
  ((|enclosingOperand| :range |InteractionOperand| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The operand enclosing this InteractionFragment (they may nest recursively)")))


(def-mm-CLASS |InteractionOperand| (:UML "Interactions" "Fragments") (|Namespace| |InteractionFragment|)
"  An interaction operand is contained in a combined fragment. An interaction
  operand represents one operand of the expression given by the enclosing
  combined fragment."
  ((|fragment| :range |InteractionFragment| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The fragments of the operand.")
   (|guard| :range |InteractionConstraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Constraint of the operand.")))

(def-mm-constraint "Interactions-Fragments-InteractionOperand-guard_contain_references" |InteractionOperand| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionOperand-guard_directly_prior" |InteractionOperand| 
    ""
    :operation-body NIL)


(def-mm-CLASS |InteractionUse| (:UML "Interactions" "Fragments") (|InteractionFragment|)
"  An interaction use refers to an interaction. The interaction use is a shorthand
  for copying the contents of the referenced interaction where the interaction
  use is. To be accurate the copying must take into account substituting
  parameters with arguments and connect the formal gates with the actual
  ones."
  ((|actualGate| :range |Gate| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The actual gates of the InteractionUse")
   (|argument| :range |Action| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  The actual arguments of the Interaction")
   (|refersTo| :range |Interaction| :multiplicity (1 1 )
  
    :documentation
   "  Refers to the Interaction that defines its meaning")))

(def-mm-constraint "Interactions-Fragments-InteractionUse-arguments_are_constants" |InteractionUse| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionUse-arguments_correspond_to_parameters" |InteractionUse| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionUse-all_lifelines" |InteractionUse| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-InteractionUse-gates_match" |InteractionUse| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Interface| (:UML "Classes" "Interfaces") (|Classifier|)
"  An interface is a kind of classifier that represents a declaration of a
  set of coherent public features and obligations. An interface specifies
  a contract; any instance of a classifier that realizes the interface must
  fulfill that contract. The obligations that may be associated with an interface
  are in the form of various kinds of constraints (such as pre- and post-conditions)
  or protocol specifications, which may impose ordering restrictions on interactions
  through the interface."
  ((|nestedClassifier| :range |Classifier| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References all the Classifiers that are defined (nested) within the Class.")
   (|ownedAttribute| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The attributes (i.e. the properties) owned by the class.")
   (|ownedOperation| :range |Operation| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The operations owned by the class.")
   (|redefinedInterface| :range |Interface| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References all the Interfaces redefined by this Interface.")))

(def-mm-constraint "Classes-Interfaces-Interface-visibility" |Interface| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Interface" (:UML "StateMachines" "ProtocolStateMachines") (|Classifier|)
"  Since an interface specifies conformance characteristics, it does not own
  detailed behavior specifications. Instead, interfaces may own a protocol
  state machine that specifies event sequences and pre/post conditions for
  the operations and receptions described by the interface."
  ((|ownedReception| :range |Reception| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Receptions that objects providing this interface are willing to accept.")
   (|protocol| :range |ProtocolStateMachine| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References a protocol state machine specifying the legal sequences of the
  invocation of the behavioral features described in the interface.")))


(def-mm-CLASS |InterfaceRealization| (:UML "Classes" "Interfaces") (|Realization|)
"  An interface realization is a specialized realization relationship between
  a classifier and an interface. This relationship signifies that the realizing
  classifier conforms to the contract specified by the interface."
  ((|contract| :range |Interface| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  References the Interface specifying the conformance contract.")
   (|implementingClassifier| :range |BehavioredClassifier| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  References the BehavioredClassifier that owns this Interfacerealization
  (i.e., the classifier that realizes the Interface to which it points).")))


(def-mm-CLASS |InterruptibleActivityRegion| (:UML "Activities" "CompleteActivities") (|ActivityGroup|)
"  An interruptible activity region is an activity group that supports termination
  of tokens flowing in the portions of an activity."
  ((|interruptingEdge| :range |ActivityEdge| :multiplicity (0 -1 )
  
    :documentation
   "  The edges leaving the region that will abort other tokens flowing in the
  region.")
   (|node| :range |ActivityNode| :multiplicity (0 -1 )
  :subsetted-properties ((|Activities| |CompleteActivities|)) 
    :documentation
   "  Nodes immediately contained in the group.")))

(def-mm-constraint "Activities-CompleteActivities-InterruptibleActivityRegion-interrupting_edges" |InterruptibleActivityRegion| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Interval| (:UML "CommonBehaviors" "SimpleTime") (|ValueSpecification|)
"  An interval defines the range between two value specifications."
  ((|max| :range |ValueSpecification| :multiplicity (1 1 )
  
    :documentation
   "  Refers to the ValueSpecification denoting the maximum value of the range.")
   (|min| :range |ValueSpecification| :multiplicity (1 1 )
  
    :documentation
   "  Refers to the ValueSpecification denoting the minimum value of the range.")))


(def-mm-CLASS |IntervalConstraint| (:UML "CommonBehaviors" "SimpleTime") (|Constraint|)
"  An interval constraint is a constraint that refers to an interval."
  ((|specification| :range |Interval| :multiplicity (1 1 ) :is-composite-p t 
  :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  A condition that must be true when evaluated in order for the constraint
  to be satisfied.")))


(def-mm-CLASS "InvocationAction" (:UML "CompositeStructures" "InvocationActions") NIL
"  In addition to targeting an object, invocation actions can also invoke
  behavioral features on ports from where the invocation requests are routed
  onwards on links deriving from attached connectors. Invocation actions
  may also be sent to a target via a given port, either on the sending object
  or on another object."
  ((|onPort| :range |Port| :multiplicity (0 1 )
  
    :documentation
   "  A optional port of the receiver object on which the behavioral feature
  is invoked.")))

(def-mm-constraint "CompositeStructures-InvocationActions-InvocationAction-on_port_receiver" "InvocationAction" 
    ""
    :operation-body NIL)


(def-mm-CLASS |InvocationAction| (:UML "Actions" "BasicActions") (|Action|)
"  InvocationAction is an abstract class for the various actions that invoke
  behavior."
  ((|argument| :range |InputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Specification of the ordered set of argument values that appears during
  execution.")))


(def-mm-CLASS |JoinNode| (:UML "Activities" "IntermediateActivities") (|ControlNode|)
"  A join node is a control node that synchronizes multiple flows."
  ())


(def-mm-CLASS "JoinNode" (:UML "Activities" "CompleteActivities") (|ControlNode|)
"  Join nodes have a Boolean value specification using the names of the incoming
  edges to specify the conditions under which the join will emit a token."
  ((|isCombineDuplicate| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  Tells whether tokens having objects with the same identity are combined
  into one by the join.")
   (|joinSpec| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A specification giving the conditions under which the join with emit a
  token. Default is 'and'.")))

(def-mm-constraint "Activities-CompleteActivities-JoinNode-incoming_object_flow" "JoinNode" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-JoinNode-one_outgoing_edge" "JoinNode" 
    ""
    :operation-body NIL)


(def-mm-CLASS "Lifeline" (:UML "Interactions" "Fragments") NIL
   ""
  ((|decomposedAs| :range |PartDecomposition| :multiplicity (0 1 )
  
    :documentation
   "  References the Interaction that represents the decomposition.")))


(def-mm-CLASS |Lifeline| (:UML "Interactions" "BasicInteractions") (|NamedElement|)
"  A lifeline represents an individual participant in the interaction. While
  parts and structural features may have multiplicity greater than 1, lifelines
  represent only one interacting entity."
  ((|coveredBy| :range |InteractionFragment| :multiplicity (0 -1 )
  
    :documentation
   "  References the InteractionFragments in which this Lifeline takes part.")
   (|interaction| :range |Interaction| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Interaction enclosing this Lifeline.")
   (|represents| :range |ConnectableElement| :multiplicity (0 1 )
  
    :documentation
   "  References the ConnectableElement within the classifier that contains the
  enclosing interaction.")
   (|selector| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  If the referenced ConnectableElement is multivalued, then this specifies
  the specific individual part within that set.")))

(def-mm-constraint "Interactions-BasicInteractions-Lifeline-same_classifier" |Lifeline| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Lifeline-selector_specified" |Lifeline| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Lifeline-interaction_uses_share_lifeline" |Lifeline| 
    ""
    :operation-body NIL)


(def-mm-CLASS |LinkAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  LinkAction is an abstract class for all link actions that identify their
  links by the objects at the ends of the links and by the qualifiers at
  ends of the links."
  ((|endData| :range |LinkEndData| :multiplicity (2 -1 ) :is-composite-p t 
  
    :documentation
   "  Data identifying one end of a link by the objects on its ends and qualifiers.")
   (|inputValue| :range |InputPin| :multiplicity (1 -1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Pins taking end objects and qualifier values as input.")))

(def-mm-constraint "Actions-IntermediateActions-LinkAction-same_pins" |LinkAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-LinkAction-not_static" |LinkAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-LinkAction-same_association" |LinkAction| 
    ""
    :operation-body NIL)

(def-mm-operation "IntermediateActions" |LinkAction| 
    "The association operates on LinkAction. It returns the association of the action."
    :body "result = self.endData->asSequence().first().end.association"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Association| :return-p T))
  )


(def-mm-CLASS |LinkEndCreationData| (:UML "Actions" "IntermediateActions") (|LinkEndData|)
"  A link end creation data is not an action. It is an element that identifies
  links. It identifies one end of a link to be created by a create link action."
  ((|insertAt| :range |InputPin| :multiplicity (0 1 )
  
    :documentation
   "  Specifies where the new link should be inserted for ordered association
  ends, or where an existing link should be moved to. The type of the input
  is UnlimitedNatural, but the input cannot be zero. This pin is omitted
  for association ends that are not ordered.")
   (|isReplaceAll| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether the existing links emanating from the object on this
  end should be destroyed before creating a new link.")))

(def-mm-constraint "Actions-IntermediateActions-LinkEndCreationData-single_input_pin" |LinkEndCreationData| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-LinkEndCreationData-create_link_action" |LinkEndCreationData| 
    ""
    :operation-body NIL)


(def-mm-CLASS |LinkEndData| (:UML "Actions" "CompleteActions") NIL
   ""
  ((|qualifier| :range |QualifierValue| :multiplicity (0 -1 ) :is-composite-p t 
  
    :documentation
   "  List of qualifier values")))

(def-mm-constraint "Actions-CompleteActions-LinkEndData-end_object_input_pin" |LinkEndData| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-LinkEndData-qualifiers" |LinkEndData| 
    ""
    :operation-body NIL)


(def-mm-CLASS "LinkEndData" (:UML "Actions" "IntermediateActions") (|Element|)
"  A link end data is not an action. It is an element that identifies links.
  It identifies one end of a link to be read or written by the children of
  a link action. A link cannot be passed as a runtime value to or from an
  action. Instead, a link is identified by its end objects and qualifier
  values, if any. This requires more than one piece of data, namely, the
  statically-specified end in the user model, the object on the end, and
  the qualifier values for that end, if any. These pieces are brought together
  around a link end data. Each association end is identified separately with
  an instance of the LinkEndData class."
  ((|end| :range |Property| :multiplicity (1 1 )
  
    :documentation
   "  Association end for which this link-end data specifies values.")
   (|value| :range |InputPin| :multiplicity (0 1 )
  
    :documentation
   "  Input pin that provides the specified object for the given end. This pin
  is omitted if the link-end data specifies an 'open' end for reading.")))

(def-mm-constraint "Actions-IntermediateActions-LinkEndData-multiplicity" "LinkEndData" 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-LinkEndData-same_type" "LinkEndData" 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-LinkEndData-property_is_association_end" "LinkEndData" 
    ""
    :operation-body NIL)


(def-mm-CLASS |LinkEndDestructionData| (:UML "Actions" "IntermediateActions") (|LinkEndData|)
"  A link end destruction data is not an action. It is an element that identifies
  links. It identifies one end of a link to be destroyed by destroy link
  action."
  ((|destroyAt| :range |InputPin| :multiplicity (0 1 )
  
    :documentation
   "  Specifies the position of an existing link to be destroyed in ordered nonunique
  association ends. The type of the pin is UnlimitedNatural, but the value
  cannot be zero or unlimited.")
   (|isDestroyDuplicates| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether to destroy duplicates of the value in nonunique association
  ends.")))

(def-mm-constraint "Actions-IntermediateActions-LinkEndDestructionData-unlimited_natural_and_multiplicity" |LinkEndDestructionData| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-LinkEndDestructionData-destroy_link_action" |LinkEndDestructionData| 
    ""
    :operation-body NIL)


(def-mm-CLASS |LiteralBoolean| (:UML "Classes" "Kernel") (|LiteralSpecification|)
"  A literal Boolean is a specification of a Boolean value."
  ((|value| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  The specified Boolean value.")))

(def-mm-operation "Kernel" |LiteralBoolean| 
    "The query booleanValue() gives the value."
    :body "result = value"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |LiteralBoolean| 
    "The query isComputable() is redefined to be true."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |LiteralInteger| (:UML "Classes" "Kernel") (|LiteralSpecification|)
"  A literal integer is a specification of an integer value."
  ((|value| :range NIL :multiplicity (1 1 )
  :default 0 
    :documentation
   "  The specified Integer value.")))

(def-mm-operation "Kernel" |LiteralInteger| 
    "The query integerValue() gives the value."
    :body "result = value"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |LiteralInteger| 
    "The query isComputable() is redefined to be true."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |LiteralNull| (:UML "Classes" "Kernel") (|LiteralSpecification|)
"  A literal null specifies the lack of a value."
  ())

(def-mm-operation "Kernel" |LiteralNull| 
    "The query isNull() returns true."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |LiteralNull| 
    "The query isComputable() is redefined to be true."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |LiteralSpecification| (:UML "Classes" "Kernel") (|ValueSpecification|)
"  A literal specification identifies a literal constant being modeled."
  ())


(def-mm-CLASS |LiteralString| (:UML "Classes" "Kernel") (|LiteralSpecification|)
"  A literal string is a specification of a string value."
  ((|value| :range NIL :multiplicity (0 1 )
    :documentation
   "  The specified String value.")))

(def-mm-operation "Kernel" |LiteralString| 
    "The query stringValue() gives the value."
    :body "result = value"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |LiteralString| 
    "The query isComputable() is redefined to be true."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |LiteralUnlimitedNatural| (:UML "Classes" "Kernel") (|LiteralSpecification|)
"  A literal unlimited natural is a specification of an unlimited natural
  number."
  ((|value| :range NIL :multiplicity (1 1 )
  :default 0 
    :documentation
   "  The specified UnlimitedNatural value.")))

(def-mm-operation "Kernel" |LiteralUnlimitedNatural| 
    "The query unlimitedValue() gives the value."
    :body "result = value"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |LiteralUnlimitedNatural| 
    "The query isComputable() is redefined to be true."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |LoopNode| (:UML "Activities" "StructuredActivities") (|StructuredActivityNode|)
"  A loop node is a structured activity node that represents a loop with setup,
  test, and body sections."
  ((|bodyPart| :range |ExecutableNode| :multiplicity (0 -1 )
  
    :documentation
   "  The set of nodes and edges that perform the repetitive computations of
  the loop. The body section is executed as long as the test section produces
  a true value.")
   (|decider| :range |OutputPin| :multiplicity (1 1 )
  
    :documentation
   "  An output pin within the test fragment the value of which is examined after
  execution of the test to determine whether to execute the loop body.")
   (|isTestedFirst| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, the test is performed before the first execution of the body.
  If false, the body is executed once before the test is performed.")
   (|setupPart| :range |ExecutableNode| :multiplicity (0 -1 )
  
    :documentation
   "  The set of nodes and edges that initialize values or perform other setup
  computations for the loop.")
   (|test| :range |ExecutableNode| :multiplicity (0 -1 )
  
    :documentation
   "  The set of nodes, edges, and designated value that compute a Boolean value
  to determine if another execution of the body will be performed.")))


(def-mm-CLASS "LoopNode" (:UML "Activities" "CompleteStructuredActivities") (|StructuredActivityNode|)
   ""
  ((|bodyOutput| :range |OutputPin| :multiplicity (0 -1 )
  :is-ordered-p t 
    :documentation
   "  A list of output pins within the body fragment the values of which are
  moved to the loop variable pins after completion of execution of the body,
  before the next iteration of the loop begins or before the loop exits.")
   (|loopVariable| :range |OutputPin| :multiplicity (0 -1 )
  :is-ordered-p t 
    :documentation
   "  A list of output pins that hold the values of the loop variables during
  an execution of the loop. When the test fails, the values are movied to
  the result pins of the loop.")
   (|loopVariableInput| :range |InputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  A list of values that are moved into the loop variable pins before the
  first iteration of the loop.")
   (|result| :range |OutputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  A list of output pins that constitute the data flow output of the entire
  loop.")))

(def-mm-constraint "Activities-CompleteStructuredActivities-LoopNode-result_no_incoming" "LoopNode" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteStructuredActivities-LoopNode-body_output_pins" "LoopNode" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteStructuredActivities-LoopNode-input_edges" "LoopNode" 
    ""
    :operation-body NIL)


(def-mm-CLASS |Manifestation| (:UML "Deployments" "Artifacts") (|Abstraction|)
"  A manifestation is the concrete physical rendering of one or more model
  elements by an artifact."
  ((|utilizedElement| :range |PackageableElement| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  The model element that is utilized in the manifestation in an Artifact.")))


(def-mm-CLASS |MergeNode| (:UML "Activities" "IntermediateActivities") (|ControlNode|)
"  A merge node is a control node that brings together multiple alternate
  flows. It is not used to synchronize concurrent flows but to accept one
  among several alternate flows."
  ())

(def-mm-constraint "Activities-IntermediateActivities-MergeNode-edges" |MergeNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-IntermediateActivities-MergeNode-one_outgoing_edge" |MergeNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Message| (:UML "Interactions" "BasicInteractions") (|NamedElement|)
"  A message defines a particular communication between lifelines of an interaction."
  ((|argument| :range |ValueSpecification| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The arguments of the Message")
   (|connector| :range |Connector| :multiplicity (0 1 )
  
    :documentation
   "  The Connector on which this Message is sent.")
   (|interaction| :range |Interaction| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The enclosing Interaction owning the Message")
   (|messageKind| :range |MessageKind| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :default :UNKNOWN 
    :documentation
   "  The derived kind of the Message (complete, lost, found or unknown)")
   (|messageSort| :range |MessageSort| :multiplicity (1 1 )
  :default :SYNCHCALL 
    :documentation
   "  The sort of communication reflected by the Message")
   (|receiveEvent| :range |MessageEnd| :multiplicity (0 1 )
  
    :documentation
   "  References the Receiving of the Message")
   (|sendEvent| :range |MessageEnd| :multiplicity (0 1 )
  
    :documentation
   "  References the Sending of the Message.")
   (|signature| :range |NamedElement| :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The definition of the type or signature of the Message (depending on its
  kind). The associated named element is derived from the message end that
  constitutes the sending or receiving message event. If both a sending event
  and a receiving message event are present, the signature is obtained from
  the sending event.")))

(def-mm-constraint "Interactions-BasicInteractions-Message-signature_refer_to" |Message| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Message-signature_is_operation" |Message| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Message-signature_is_signal" |Message| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Message-sending_receiving_message_event" |Message| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Message-occurrence_specifications" |Message| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Message-arguments" |Message| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-BasicInteractions-Message-cannot_cross_boundaries" |Message| 
    ""
    :operation-body NIL)


(def-mm-CLASS |MessageEnd| (:UML "Interactions" "BasicInteractions") (|NamedElement|)
"  MessageEnd is an abstract specialization of NamedElement that represents
  what can occur at the end of a message."
  ((|message| :range |Message| :multiplicity (0 1 )
  
    :documentation
   "  References a Message.")))


(def-mm-CLASS |MessageEvent| (:UML "CommonBehaviors" "Communications") (|Event|)
"  A message event specifies the receipt by an object of either a call or
  a signal."
  ())


(def-mm-CLASS |MessageOccurrenceSpecification| (:UML "Interactions" "BasicInteractions") (|OccurrenceSpecification| |MessageEnd|)
"  A message occurrence specification pecifies the occurrence of message events,
  such as sending and receiving of signals or invoking or receiving of operation
  calls. A message occurrence specification is a kind of message end. Messages
  are generated either by synchronous operation calls or asynchronous signal
  sends. They are received by the execution of corresponding accept event
  actions."
  ())


(def-mm-CLASS |Model| (:UML "AuxiliaryConstructs" "Models") (|Package|)
"  A model captures a view of a physical system. It is an abstraction of the
  physical system, with a certain purpose. This purpose determines what is
  to be included in the model and what is irrelevant. Thus the model completely
  describes those aspects of the physical system that are relevant to the
  purpose of the model, at the appropriate level of detail."
  ((|viewpoint| :range NIL :multiplicity (0 1 )
    :documentation
   "  The name of the viewpoint that is expressed by a model (This name may refer
  to a profile definition).")))


(def-mm-CLASS "MultiplicityElement" (:UML "Classes" "Kernel") (|Element|)
"  A multiplicity is a definition of an inclusive interval of non-negative
  integers beginning with a lower bound and ending with a (possibly infinite)
  upper bound. A multiplicity element embeds this information to specify
  the allowable cardinalities for an instantiation of this element."
  ((|isOrdered| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  For a multivalued multiplicity, this attribute specifies whether the values
  in an instantiation of this element are sequentially ordered.")
   (|isUnique| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  For a multivalued multiplicity, this attributes specifies whether the values
  in an instantiation of this element are unique.")
   (|lower| :range NIL :multiplicity (0 1 )
  :is-derived-p t :default 1 
    :documentation
   "  Specifies the lower bound of the multiplicity interval.")
   (|lowerValue| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The specification of the lower bound for this multiplicity.")
   (|upper| :range NIL :multiplicity (0 1 )
  :is-derived-p t :default 1 
    :documentation
   "  Specifies the upper bound of the multiplicity interval.")
   (|upperValue| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The specification of the upper bound for this multiplicity.")))

(def-mm-constraint "Classes-Kernel-MultiplicityElement-value_specification_constant" "MultiplicityElement" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-MultiplicityElement-value_specification_no_side_effects" "MultiplicityElement" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-MultiplicityElement-upper_ge_lower" "MultiplicityElement" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-MultiplicityElement-lower_ge_0" "MultiplicityElement" 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query lowerBound() returns the lower bound of the multiplicity as an integer."
    :body "result = if lowerValue->isEmpty() then 1 else lowerValue.integerValue() endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query upperBound() returns the upper bound of the multiplicity for a bounded multiplicity as an unlimited natural."
    :body "result = if upperValue->isEmpty() then 1 else upperValue.unlimitedValue() endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The derived lower attribute must equal the lowerBound."
    :body "result = lowerBound()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query includesCardinality() checks whether the specified cardinality is valid for this multiplicity."
    :body "result = (lowerBound() <= C) and (upperBound() >= C)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|C| :ptype 'NIL :return-p NIL))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query includesCardinality() checks whether the specified cardinality is valid for this multiplicity."
    :body "upperBound()->notEmpty() and lowerBound()->notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|C| :ptype 'NIL :return-p NIL))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query includesMultiplicity() checks whether this multiplicity includes all the cardinalities allowed by the specified multiplicity."
    :body "result = (self.lowerBound() <= M.lowerBound()) and (self.upperBound() >= M.upperBound())"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|M| :ptype '|MultiplicityElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query includesMultiplicity() checks whether this multiplicity includes all the cardinalities allowed by the specified multiplicity."
    :body "self.upperBound()->notEmpty() and self.lowerBound()->notEmpty() and M.upperBound()->notEmpty() and M.lowerBound()->notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|M| :ptype '|MultiplicityElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query isMultivalued() checks whether this multiplicity has an upper bound greater than one."
    :body "result = upperBound() > 1"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The query isMultivalued() checks whether this multiplicity has an upper bound greater than one."
    :body "upperBound()->notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "MultiplicityElement" 
    "The derived upper attribute must equal the upperBound."
    :body "result = upperBound()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |MultiplicityElement| (:UML "Actions" "BasicActions") NIL
   ""
  ())

(def-mm-operation "BasicActions" |MultiplicityElement| 
    "The operation is determines if the upper and lower bound of the ranges are the ones given."
    :body "result = (lowerbound = self.lowerbound and upperbound = self.upperbound)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|lowerbound| :ptype 'NIL :return-p NIL)
                      (make-instance 'parameter :pname '|upperbound| :ptype 'NIL :return-p NIL))
  )

(def-mm-operation "BasicActions" |MultiplicityElement| 
    "The operation compatibleWith takes another multiplicity as input. It checks if one multiplicity is compatible with another."
    :body "result = Integer.allInstances()->forAll(i : Integer | self.includesCardinality(i) implies other.includesCardinality(i))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|other| :ptype '|MultiplicityElement| :return-p NIL))
  )


(def-mm-CLASS "NamedElement" (:UML "Classes" "Dependencies") (|Element|)
"  A named element is an element in a model that may have a name."
  ((|clientDependency| :range |Dependency| :multiplicity (0 -1 )
  
    :documentation
   "  Indicates the dependencies that reference the client.")
   (|name| :range NIL :multiplicity (0 1 )
    :documentation
   "  The name of the NamedElement.")
   (|namespace| :range |Namespace| :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Specifies the namespace that owns the NamedElement.")
   (|namespace| :range |Namespace| :multiplicity (0 1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the namespace that owns the NamedElement.")
   (|qualifiedName| :range NIL :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  A name which allows the NamedElement to be identified within a hierarchy
  of nested Namespaces. It is constructed from the names of the containing
  namespaces starting at the root of the hierarchy and ending with the name
  of the NamedElement itself.")
   (|visibility| :range |VisibilityKind| :multiplicity (0 1 )
    :documentation
   "  Determines where the NamedElement appears within different Namespaces within
  the overall model, and its accessibility.")))

(def-mm-constraint "Classes-Kernel-NamedElement-visibility_needs_ownership" "NamedElement" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-NamedElement-has_qualified_name" "NamedElement" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-NamedElement-has_no_qualified_name" "NamedElement" 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" "NamedElement" 
    "The query separator() gives the string that is used to separate names when constructing a qualified name."
    :body "result = '::'"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "NamedElement" 
    "The query isDistinguishableFrom() determines whether two NamedElements may logically co-exist within a Namespace. By default, two named elements are distinguishable if (a) they have unrelated types or (b) they have related types but different names."
    :body "result = if self.oclIsKindOf(n.oclType) or n.oclIsKindOf(self.oclType)
then ns.getNamesOfMember(self)->intersection(ns.getNamesOfMember(n))->isEmpty()
else true
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|n| :ptype '|NamedElement| :return-p NIL)
                      (make-instance 'parameter :pname '|ns| :ptype '|Namespace| :return-p NIL))
  )

(def-mm-operation "Kernel" "NamedElement" 
    "The query allNamespaces() gives the sequence of namespaces in which the NamedElement is nested, working outwards."
    :body "result = if self.namespace->isEmpty()
then Sequence{}
else self.namespace.allNamespaces()->prepend(self.namespace)
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Namespace| :return-p T))
  )


(def-mm-CLASS |NamedElement| (:UML "AuxiliaryConstructs" "Templates") (|Element|)
"  A named element supports using a string expression to specify its name.
  This allows names of model elements to involve template parameters. The
  actual name is evaluated from the string expression only when it is sensible
  to do so (e.g., when a template is bound)."
  ((|nameExpression| :range |StringExpression| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The string expression used to define the name of this named element.")))


(def-mm-CLASS "Namespace" (:UML "Classes" "Dependencies") (|NamedElement|)
   ""
  ((|ownedMember| :range |NamedElement| :multiplicity (0 -1 ) :is-readonly-p t  :is-composite-p t 
  :is-derived-p t 
    :documentation
   "  A collection of NamedElements owned by the Namespace.")))


(def-mm-CLASS |Namespace| (:UML "Classes" "Kernel") (|NamedElement|)
"  A namespace is an element in a model that contains a set of named elements
  that can be identified by name."
  ((|elementImport| :range |ElementImport| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the ElementImports owned by the Namespace.")
   (|importedMember| :range |PackageableElement| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the PackageableElements that are members of this Namespace as
  a result of either PackageImports or ElementImports.")
   (|member| :range |NamedElement| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  A collection of NamedElements identifiable within the Namespace, either
  by being owned or by being introduced by importing or inheritance.")
   (|ownedMember| :range |NamedElement| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t  :is-composite-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A collection of NamedElements owned by the Namespace.")
   (|ownedRule| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies a set of Constraints owned by this Namespace.")
   (|packageImport| :range |PackageImport| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the PackageImports owned by the Namespace.")))

(def-mm-constraint "Classes-Kernel-Namespace-members_distinguishable" |Namespace| 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" |Namespace| 
    "The query excludeCollisions() excludes from a set of PackageableElements any that would not be distinguishable from each other in this namespace."
    :body "result = imps->reject(imp1 | imps.exists(imp2 | not imp1.isDistinguishableFrom(imp2, self)))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|PackageableElement| :return-p T)
                      (make-instance 'parameter :pname '|imps| :ptype '|PackageableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" |Namespace| 
    "The query importMembers() defines which of a set of PackageableElements are actually imported into the namespace. This excludes hidden ones, i.e., those which have names that conflict with names of owned members, and also excludes elements which would have the same name when imported."
    :body "result = self.excludeCollisions(imps)->select(imp | self.ownedMember->forAll(mem |
mem.imp.isDistinguishableFrom(mem, self)))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|PackageableElement| :return-p T)
                      (make-instance 'parameter :pname '|imps| :ptype '|PackageableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" |Namespace| 
    "The Boolean query membersAreDistinguishable() determines whether all of the namespace's members are distinguishable within it."
    :body "result = self.member->forAll( memb |
self.member->excluding(memb)->forAll(other |
memb.isDistinguishableFrom(other, self)))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |Namespace| 
    "The query getNamesOfMember() gives a set of all of the names that a member would have in a Namespace. In general a member can have multiple names in a Namespace if it is imported more than once with different aliases. The query takes account of importing. It gives back the set of names that an element would have in an importing namespace, either because it is owned, or if not owned then imported individually, or if not individually then from a package."
    :body "result = if self.ownedMember ->includes(element)
then Set{}->include(element.name)
else let elementImports: ElementImport = self.elementImport->select(ei | ei.importedElement = element) in
  if elementImports->notEmpty()
  then elementImports->collect(el | el.getName())
  else self.packageImport->select(pi | pi.importedPackage.visibleMembers()->includes(element))-> collect(pi | pi.importedPackage.getNamesOfMember(element))
  endif
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|element| :ptype '|NamedElement| :return-p NIL))
  )

(def-mm-operation "Kernel" |Namespace| 
    "The importedMember property is derived from the ElementImports and the PackageImports. References the PackageableElements that are members of this Namespace as a result of either PackageImports or ElementImports."
    :body "result = self.importMembers(self.elementImport.importedElement.asSet()-
>union(self.packageImport.importedPackage->collect(p | p.visibleMembers())))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|PackageableElement| :return-p T))
  )


(def-mm-CLASS |Node| (:UML "Deployments" "Nodes") (|DeploymentTarget| |Class|)
"  A node is computational resource upon which artifacts may be deployed for
  execution.  Nodes can be interconnected through communication paths to
  define network structures."
  ((|nestedNode| :range |Node| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Nodes that are defined (nested) within the Node.")))

(def-mm-constraint "Deployments-Nodes-Node-internal_structure" |Node| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ObjectFlow| (:UML "Activities" "BasicActivities") (|ActivityEdge|)
"  An object flow is an activity edge that can have objects or data passing
  along it."
  ())

(def-mm-constraint "Activities-BasicActivities-ObjectFlow-same_upper_bounds" |ObjectFlow| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ObjectFlow-compatible_types" |ObjectFlow| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ObjectFlow-no_actions" |ObjectFlow| 
    ""
    :operation-body NIL)


(def-mm-CLASS "ObjectFlow" (:UML "Activities" "CompleteActivities") NIL
"  Object flows have support for multicast/receive, token selection from object
  nodes, and transformation of tokens."
  ((|isMulticast| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the objects in the flow are passed by multicasting.")
   (|isMultireceive| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the objects in the flow are gathered from respondents to
  multicasting.")
   (|selection| :range |Behavior| :multiplicity (0 1 )
  
    :documentation
   "  Selects tokens from a source object node.")
   (|transformation| :range |Behavior| :multiplicity (0 1 )
  
    :documentation
   "  Changes or replaces data tokens flowing along edge.")))

(def-mm-constraint "Activities-CompleteActivities-ObjectFlow-is_multicast_or_is_multireceive" "ObjectFlow" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ObjectFlow-input_and_output_parameter" "ObjectFlow" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ObjectFlow-selection_behaviour" "ObjectFlow" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ObjectFlow-transformation_behaviour" "ObjectFlow" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ObjectFlow-target" "ObjectFlow" 
    ""
    :operation-body NIL)


(def-mm-CLASS "ObjectNode" (:UML "Activities" "CompleteActivities") (|TypedElement|)
"  Object nodes have support for token selection, limitation on the number
  of tokens, specifying the state required for tokens, and carrying control
  values."
  ((|inState| :range |State| :multiplicity (0 -1 )
  
    :documentation
   "  The required states of the object available at this point in the activity.")
   (|isControlType| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the type of the object node is to be treated as control.")
   (|ordering| :range |ObjectNodeOrderingKind| :multiplicity (1 1 )
  :default :FIFO 
    :documentation
   "  Tells whether and how the tokens in the object node are ordered for selection
  to traverse edges outgoing from the object node.")
   (|selection| :range |Behavior| :multiplicity (0 1 )
  
    :documentation
   "  Selects tokens for outgoing edges.")
   (|upperBound| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The maximum number of tokens allowed in the node. Objects cannot flow into
  the node if the upper bound is reached.")))

(def-mm-constraint "Activities-CompleteActivities-ObjectNode-input_output_parameter" "ObjectNode" 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ObjectNode-selection_behavior" "ObjectNode" 
    ""
    :operation-body NIL)


(def-mm-CLASS |ObjectNode| (:UML "Activities" "BasicActivities") (|TypedElement| |ActivityNode|)
"  An object node is an abstract activity node that is part of defining object
  flow in an activity."
  ())

(def-mm-constraint "Activities-BasicActivities-ObjectNode-not_unique" |ObjectNode| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-BasicActivities-ObjectNode-object_flow_edges" |ObjectNode| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Observation| (:UML "CommonBehaviors" "SimpleTime") (|PackageableElement|)
"  Observation is a superclass of TimeObservation and DurationObservation
  in order for TimeExpression and Duration to refer to either in a simple
  way."
  ())


(def-mm-CLASS |OccurrenceSpecification| (:UML "Interactions" "BasicInteractions") (|InteractionFragment|)
"  An occurrence specification is the basic semantic unit of interactions.
  The sequences of occurrences specified by them are the meanings of interactions."
  ((|covered| :range |Lifeline| :multiplicity (1 1 )
  :redefined-property (|Interactions| |BasicInteractions|) 
    :documentation
   "  References the Lifeline on which the OccurrenceSpecification appears.")
   (|event| :range |Event| :multiplicity (1 1 )
  
    :documentation
   "  References a specification of the occurring event.")
   (|toAfter| :range |GeneralOrdering| :multiplicity (0 -1 )
  
    :documentation
   "  References the GeneralOrderings that specify EventOcurrences that must
  occur after this OccurrenceSpecification")
   (|toBefore| :range |GeneralOrdering| :multiplicity (0 -1 )
  
    :documentation
   "  References the GeneralOrderings that specify EventOcurrences that must
  occur before this OccurrenceSpecification")))


(def-mm-CLASS |OpaqueAction| (:UML "Actions" "BasicActions") (|Action|)
"  An action with implementation-specific semantics."
  ((|body| :range NIL :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  Specifies the action in one or more languages.")
   (|inputValue| :range |InputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Provides input to the action.")
   (|language| :range NIL :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  Languages the body strings use, in the same order as the body strings")
   (|outputValue| :range |OutputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Takes output from the action.")))


(def-mm-CLASS |OpaqueBehavior| (:UML "CommonBehaviors" "BasicBehaviors") (|Behavior|)
"  An behavior with implementation-specific semantics."
  ((|body| :range NIL :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  Specifies the behavior in one or more languages.")
   (|language| :range NIL :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  Languages the body strings use in the same order as the body strings.")))


(def-mm-CLASS "OpaqueExpression" (:UML "CommonBehaviors" "BasicBehaviors") NIL
"  Provides a mechanism for precisely defining the behavior of an opaque expression.
  An opaque expression is defined by a behavior restricted to return one
  result."
  ((|behavior| :range |Behavior| :multiplicity (0 1 )
  
    :documentation
   "  Specifies the behavior of the opaque expression.")
   (|result| :range |Parameter| :multiplicity (0 1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Restricts an opaque expression to return exactly one return result. When
  the invocation of the opaque expression completes, a single set of values
  is returned to its owner. This association is derived from the single return
  result parameter of the associated behavior.")))

(def-mm-constraint "CommonBehaviors-BasicBehaviors-OpaqueExpression-one_return_result_parameter" "OpaqueExpression" 
    ""
    :operation-body NIL)

(def-mm-constraint "CommonBehaviors-BasicBehaviors-OpaqueExpression-only_return_result_parameters" "OpaqueExpression" 
    ""
    :operation-body NIL)


(def-mm-CLASS |OpaqueExpression| (:UML "Classes" "Kernel") (|ValueSpecification|)
"  An opaque expression is an uninterpreted textual statement that denotes
  a (possibly empty) set of values when evaluated in a context."
  ((|body| :range NIL :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  The text of the expression, possibly in multiple languages.")
   (|language| :range NIL :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t 
    :documentation
   "  Specifies the languages in which the expression is stated. The interpretation
  of the expression body depends on the languages. If the languages are unspecified,
  they might be implicit from the expression body or the context. Languages
  are matched to body strings by order.")))

(def-mm-constraint "Classes-Kernel-OpaqueExpression-language_body_size" |OpaqueExpression| 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query isNonNegative() tells whether an integer expression has a non-negative value."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query isNonNegative() tells whether an integer expression has a non-negative value."
    :body "self.isIntegral()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query isPositive() tells whether an integer expression has a positive value."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query isPositive() tells whether an integer expression has a positive value."
    :body "self.isIntegral()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query isIntegral() tells whether an expression is intended to produce an integer."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query value() gives an integer value for an expression intended to produce one."
    :body "true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" |OpaqueExpression| 
    "The query value() gives an integer value for an expression intended to produce one."
    :body "self.isIntegral()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |Operation| (:UML "AuxiliaryConstructs" "Templates") (|TemplateableElement| |ParameterableElement|)
"  Operation specializes TemplateableElement in order to support specification
  of template operations and bound operations. Operation specializes ParameterableElement
  to specify that an operation can be exposed as a formal template parameter,
  and provided as an actual parameter in a binding of a template."
  ((|templateParameter| :range |OperationTemplateParameter| :multiplicity (0 1 )
  :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The template parameter that exposes this element as a formal parameter.")))


(def-mm-CLASS "Operation" (:UML "CommonBehaviors" "Communications") (|BehavioralFeature|)
"  An operation may invoke both the execution of method behaviors as well
  as other behavioral responses."
  ((|bodyCondition| :range |Constraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional Constraint on the result values of an invocation of this Operation.")
   (|class| :range |Class| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The class that owns the operation.")
   (|datatype| :range |DataType| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The DataType that owns this Operation.")
   (|interface| :range |Interface| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The Interface that owns this Operation.")
   (|isOrdered| :range NIL :multiplicity (1 1 )
  :is-derived-p t :default :FALSE 
    :documentation
   "  Specifies whether the return parameter is ordered or not, if present.")
   (|isQuery| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether an execution of the BehavioralFeature leaves the state
  of the system unchanged (isQuery=true) or whether side effects may occur
  (isQuery=false).")
   (|isUnique| :range NIL :multiplicity (1 1 )
  :is-derived-p t :default :TRUE 
    :documentation
   "  Specifies whether the return parameter is unique or not, if present.")
   (|lower| :range NIL :multiplicity (0 1 )
  :is-derived-p t :default 1 
    :documentation
   "  Specifies the lower multiplicity of the return parameter, if present.")
   (|ownedParameter| :range |Parameter| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  Specifies the parameters owned by this Operation.")
   (|postcondition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional set of Constraints specifying the state of the system when
  the Operation is completed.")
   (|precondition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional set of Constraints on the state of the system when the Operation
  is invoked.")
   (|raisedException| :range |Type| :multiplicity (0 -1 )
  :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  References the Types representing exceptions that may be raised during
  an invocation of this operation.")
   (|redefinedOperation| :range |Operation| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Operations that are redefined by this Operation.")
   (|type| :range |Type| :multiplicity (0 1 )
  :is-derived-p t 
    :documentation
   "  Specifies the return result of the operation, if present.")
   (|upper| :range NIL :multiplicity (0 1 )
  :is-derived-p t :default 1 
    :documentation
   "  Specifies the upper multiplicity of the return parameter, if present.")))

(def-mm-constraint "Classes-Kernel-Operation-only_body_for_query" "Operation" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Operation-at_most_one_return" "Operation" 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" "Operation" 
    "If this operation has a return parameter, upper equals the value of upper for that parameter. Otherwise upper is not defined."
    :body "result = if returnResult()->notEmpty() then returnResult()->any().upper else Set{} endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "Operation" 
    "If this operation has a return parameter, isUnique equals the value of isUnique for that parameter. Otherwise isUnique is true."
    :body "result = if returnResult()->notEmpty() then returnResult()->any().isUnique else true endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "Operation" 
    "A redefining operation is consistent with a redefined operation if it has the same number of owned parameters, and the type of each owned parameter conforms to the type of the corresponding redefined parameter. "
    :body "result = (redefinee.oclIsKindOf(Operation) and
let op: Operation = redefinee.oclAsType(Operation) in
self.ownedParameter.size() = op.ownedParameter.size() and
forAll(i | op.ownedParameter[i].type.conformsTo(self.ownedParameter[i].type))
)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Operation" 
    "A redefining operation is consistent with a redefined operation if it has the same number of owned parameters, and the type of each owned parameter conforms to the type of the corresponding redefined parameter. "
    :body "redefinee.isRedefinitionContextValid(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Operation" 
    "The query returnResult() returns the set containing the return parameter of the Operation if one exists, otherwise, it returns an empty set"
    :body "result = ownedParameter->select (par | par.direction = #return)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Parameter| :return-p T))
  )

(def-mm-operation "Kernel" "Operation" 
    "If this operation has a return parameter, lower equals the value of lower for that parameter. Otherwise lower is not defined."
    :body "result = if returnResult()->notEmpty() then returnResult()->any().lower else Set{} endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "Operation" 
    "If this operation has a return parameter, type equals the value of type for that parameter. Otherwise type is not defined."
    :body "result = if returnResult()->notEmpty() then returnResult()->any().type else Set{} endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Type| :return-p T))
  )

(def-mm-operation "Kernel" "Operation" 
    "If this operation has a return parameter, isOrdered equals the value of isOrdered for that parameter. Otherwise isOrdered is false."
    :body "result = if returnResult()->notEmpty() then returnResult()->any().isOrdered else false endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |OperationTemplateParameter| (:UML "AuxiliaryConstructs" "Templates") (|TemplateParameter|)
"  An operation template parameter exposes an operation as a formal parameter
  for a template."
  ((|parameteredElement| :range |Operation| :multiplicity (1 1 )
  :redefined-property (|AuxiliaryConstructs| |Templates|) 
    :documentation
   "  The operation for this template parameter.")))


(def-mm-CLASS |OutputPin| (:UML "Actions" "BasicActions") (|Pin|)
"  An output pin is a pin that holds output values produced by an action."
  ())


(def-mm-CLASS "OutputPin" (:UML "Activities" "StructuredActivities") NIL
   ""
  ())

(def-mm-constraint "Activities-StructuredActivities-OutputPin-incoming_edges_structured_only" "OutputPin" 
    ""
    :operation-body NIL)


(def-mm-CLASS "Package" (:UML "Classes" "Kernel") (|Namespace| |PackageableElement|)
"  A package is used to group elements, and provides a namespace for the grouped
  elements."
  ((|nestedPackage| :range |Package| :multiplicity (0 -1 ) :is-composite-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the packaged elements that are Packages.")
   (|nestingPackage| :range |Package| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Package that owns this Package.")
   (|ownedType| :range |Type| :multiplicity (0 -1 ) :is-composite-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the packaged elements that are Types.")
   (|packageMerge| :range |PackageMerge| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the PackageMerges that are owned by this Package.")
   (|packagedElement| :range |PackageableElement| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the packageable elements that are owned by this Package.")))

(def-mm-constraint "Classes-Kernel-Package-elements_public_or_private" "Package" 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" "Package" 
    "The query makesVisible() defines whether a Package makes an element visible outside itself. Elements with no visibility and elements with public visibility are made visible."
    :body "result = (ownedMember->includes(el)) or
(elementImport->select(ei|ei.importedElement = #public)->collect(ei|ei.importedElement)->includes(el)) or
(packageImport->select(pi|pi.visibility = #public)->collect(pi|pi.importedPackage.member->includes(el))->notEmpty())"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|el| :ptype '|NamedElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Package" 
    "The query makesVisible() defines whether a Package makes an element visible outside itself. Elements with no visibility and elements with public visibility are made visible."
    :body "self.member->includes(el)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|el| :ptype '|NamedElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Package" 
    "The query visibleMembers() defines which members of a Package can be accessed outside it."
    :body "result = member->select( m | self.makesVisible(m))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|PackageableElement| :return-p T))
  )

(def-mm-operation "Kernel" "Package" 
    "The query mustBeOwned() indicates whether elements of this type must have an owner."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |Package| (:UML "AuxiliaryConstructs" "Templates") (|TemplateableElement|)
"  Package specializes TemplateableElement and PackageableElement specializes
  ParameterableElement to specify that a package can be used as a template
  and a PackageableElement as a template parameter."
  ())


(def-mm-CLASS |PackageImport| (:UML "Classes" "Kernel") (|DirectedRelationship|)
"  A package import is a relationship that allows the use of unqualified names
  to refer to package members from other namespaces."
  ((|importedPackage| :range |Package| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the Package whose members are imported into a Namespace.")
   (|importingNamespace| :range |Namespace| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the Namespace that imports the members from a Package.")
   (|visibility| :range |VisibilityKind| :multiplicity (1 1 )
  :default :PUBLIC 
    :documentation
   "  Specifies the visibility of the imported PackageableElements within the
  importing Namespace, i.e., whether imported elements will in turn be visible
  to other packages that use that importingPackage as an importedPackage.
  If the PackageImport is public, the imported elements will be visible outside
  the package, while if it is private they will not.")))

(def-mm-constraint "Classes-Kernel-PackageImport-public_or_private" |PackageImport| 
    ""
    :operation-body NIL)


(def-mm-CLASS |PackageMerge| (:UML "Classes" "Kernel") (|DirectedRelationship|)
"  A package merge defines how the contents of one package are extended by
  the contents of another package."
  ((|mergedPackage| :range |Package| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Package that is to be merged with the receiving package
  of the PackageMerge.")
   (|receivingPackage| :range |Package| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Package that is being extended with the contents of the
  merged package of the PackageMerge.")))


(def-mm-CLASS "PackageableElement" (:UML "Classes" "Dependencies") (|NamedElement|)
"  A packageable element indicates a named element that may be owned directly
  by a package."
  ((|visibility| :range |VisibilityKind| :multiplicity (1 1 )
  :redefined-property (|Classes| |Kernel|) :default :PUBLIC 
    :documentation
   "  Indicates that packageable elements must always have a visibility, i.e.,
  visibility is not optional.")))


(def-mm-CLASS |PackageableElement| (:UML "AuxiliaryConstructs" "Templates") (|ParameterableElement|)
"  Packageable elements are able to serve as a template parameter."
  ())


(def-mm-CLASS "Parameter" (:UML "CompositeStructures" "Collaborations") (|ConnectableElement| |MultiplicityElement| |TypedElement|)
"  Parameters are allowed to be treated as connectable elements."
  ((|default| :range NIL :multiplicity (0 1 )
  :is-derived-p t 
    :documentation
   "  Specifies a String that represents a value to be used when no argument
  is supplied for the Parameter.")
   (|defaultValue| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies a ValueSpecification that represents a value to be used when
  no argument is supplied for the Parameter.")
   (|direction| :range |ParameterDirectionKind| :multiplicity (1 1 )
  :default :IN 
    :documentation
   "  Indicates whether a parameter is being sent into or out of a behavioral
  element.")
   (|operation| :range |Operation| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Operation owning this parameter.")))

(def-mm-constraint "CompositeStructures-Collaborations-Parameter-connector_end" "Parameter" 
    ""
    :operation-body NIL)


(def-mm-CLASS |Parameter| (:UML "Activities" "CompleteActivities") NIL
"  Parameters have support for streaming, exceptions, and parameter sets."
  ((|effect| :range |ParameterEffectKind| :multiplicity (0 1 )
    :documentation
   "  Specifies the effect that the owner of the parameter has on values passed
  in or out of the parameter.")
   (|isException| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether an output parameter may emit a value to the exclusion of
  the other outputs.")
   (|isStream| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether an input parameter may accept values while its behavior is
  executing, or whether an output parameter post values while the behavior
  is executing.")
   (|parameterSet| :range |ParameterSet| :multiplicity (0 -1 )
  
    :documentation
   "  The parameter sets containing the parameter. See ParameterSet.")))

(def-mm-constraint "Activities-CompleteActivities-Parameter-in_and_out" |Parameter| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-Parameter-reentrant_behaviors" |Parameter| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-Parameter-not_exception" |Parameter| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-Parameter-stream_and_exception" |Parameter| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ParameterSet| (:UML "Activities" "CompleteActivities") (|NamedElement|)
"  A parameter set is an element that provides alternative sets of inputs
  or outputs that a behavior may use."
  ((|condition| :range |Constraint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Constraint that should be satisfied for the owner of the parameters in
  an input parameter set to start execution using the values provided for
  those parameters, or the owner of the parameters in an output parameter
  set to end execution providing the values for those parameters, if all
  preconditions and conditions on input parameter sets were satisfied.")
   (|parameter| :range |Parameter| :multiplicity (1 -1 )
  
    :documentation
   "  Parameters in the parameter set.")))

(def-mm-constraint "Activities-CompleteActivities-ParameterSet-two_parameter_sets" |ParameterSet| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ParameterSet-input" |ParameterSet| 
    ""
    :operation-body NIL)

(def-mm-constraint "Activities-CompleteActivities-ParameterSet-same_parameterized_entity" |ParameterSet| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ParameterableElement| (:UML "AuxiliaryConstructs" "Templates") (|Element|)
"  A parameterable element is an element that can be exposed as a formal template
  parameter for a template, or specified as an actual parameter in a binding
  of a template."
  ((|owningTemplateParameter| :range |TemplateParameter| :multiplicity (0 1 )
  :subsetted-properties ((|AuxiliaryConstructs| |Templates|) (|Classes| |Kernel|)) 
    :documentation
   "  The formal template parameter that owns this element.")
   (|templateParameter| :range |TemplateParameter| :multiplicity (0 1 )
  
    :documentation
   "  The template parameter that exposes this element as a formal parameter.")))

(def-mm-operation "Templates" |ParameterableElement| 
    "The query isTemplateParameter() determines if this parameterable element is exposed as a formal template parameter."
    :body "result = templateParameter->notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Templates" |ParameterableElement| 
    "The query isCompatibleWith() determines if this parameterable element is compatible with the specified parameterable element. By default parameterable element P is compatible with parameterable element Q if the kind of P is the same or a subtype as the kind of Q. Subclasses should override this operation to specify different compatibility constraints."
    :body "result = p->oclIsKindOf(self.oclType)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|p| :ptype '|ParameterableElement| :return-p NIL))
  )


(def-mm-CLASS |PartDecomposition| (:UML "Interactions" "Fragments") (|InteractionUse|)
"  A part decomposition is a description of the internal interactions of one
  lifeline relative to an interaction."
  ())

(def-mm-constraint "Interactions-Fragments-PartDecomposition-commutativity_of_decomposition" |PartDecomposition| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-PartDecomposition-assume" |PartDecomposition| 
    ""
    :operation-body NIL)

(def-mm-constraint "Interactions-Fragments-PartDecomposition-parts_of_internal_structures" |PartDecomposition| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Pin| (:UML "Actions" "BasicActions") (|MultiplicityElement| |TypedElement|)
"  A pin is a typed element and multiplicity element that provides values
  to actions and accept result values from them."
  ())


(def-mm-CLASS "Pin" (:UML "Activities" "CompleteActivities") (|ObjectNode|)
"  A pin is an object node for inputs and outputs to actions."
  ((|isControl| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the pins provide data to the actions, or just controls when
  it executes it.")))

(def-mm-constraint "Activities-CompleteActivities-Pin-control_pins" "Pin" 
    ""
    :operation-body NIL)


(def-mm-CLASS |Port| (:UML "CompositeStructures" "Ports") (|Property|)
"  A port is a property of a classifier that specifies a distinct interaction
  point between that classifier and its environment or between the (behavior
  of the) classifier and its internal parts. Ports are connected to properties
  of the classifier by connectors through which requests can be made to invoke
  the behavioral features of a classifier. A Port may specify the services
  a classifier provides (offers) to its environment as well as the services
  that a classifier expects (requires) of its environment."
  ((|isBehavior| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether requests arriving at this port are sent to the classifier
  behavior of this classifier. Such ports are referred to as behavior port.
  Any invocation of a behavioral feature targeted at a behavior port will
  be handled by the instance of the owning classifier itself, rather than
  by any instances that this classifier may contain.")
   (|isService| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  If true indicates that this port is used to provide the published functionality
  of a classifier; if false, this port is used to implement the classifier
  but is not part of the essential externally-visible functionality of the
  classifier and can, therefore, be altered or deleted along with the internal
  implementation of the classifier and other properties that are considered
  part of its implementation.")
   (|provided| :range |Interface| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  References the interfaces specifying the set of operations and receptions
  which the classifier offers to its environment, and which it will handle
  either directly or by forwarding it to a part of its internal structure.
  This association is derived from the interfaces realized by the type of
  the port or by the type of the port, if the port was typed by an interface.")
   (|redefinedPort| :range |Port| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A port may be redefined when its containing classifier is specialized.
  The redefining port may have additional interfaces to those that are associated
  with the redefined port or it may replace an interface by one of its subtypes.")
   (|required| :range |Interface| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  References the interfaces specifying the set of operations and receptions
  which the classifier expects its environment to handle. This association
  is derived as the set of interfaces required by the type of the port or
  its supertypes.")))

(def-mm-constraint "CompositeStructures-Ports-Port-default_value" |Port| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Ports-Port-port_destroyed" |Port| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Ports-Port-port_aggregation" |Port| 
    ""
    :operation-body NIL)

(def-mm-constraint "CompositeStructures-Ports-Port-required_interfaces" |Port| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Port" (:UML "StateMachines" "ProtocolStateMachines") NIL
"  A port has an associated protocol state machine."
  ((|protocol| :range |ProtocolStateMachine| :multiplicity (0 1 )
  
    :documentation
   "  References an optional protocol state machine which describes valid interactions
  at this interaction point.")))


(def-mm-CLASS |PrimitiveType| (:UML "Classes" "Kernel") (|DataType|)
"  A primitive type defines a predefined data type, without any relevant substructure
  (i.e., it has no parts in the context of UML). A primitive datatype may
  have an algebra and operations defined outside of UML, for example, mathematically."
  ())


(def-mm-CLASS "Property" (:UML "Deployments" "Nodes") (|DeploymentTarget| |ConnectableElement| |StructuralFeature|)
"  A property has the capability of being a deployment target in a deployment
  relationship. This enables modeling the deployment to hierarchical nodes
  that have properties functioning as internal parts."
  ((|aggregation| :range |AggregationKind| :multiplicity (1 1 )
  :default :NONE 
    :documentation
   "  Specifies the kind of aggregation that applies to the Property.")
   (|association| :range |Association| :multiplicity (0 1 )
  
    :documentation
   "  References the association of which this property is a member, if any.")
   (|associationEnd| :range |Property| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Designates the optional association end that owns a qualifier attribute.")
   (|class| :range |Class| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Class that owns the Property.")
   (|datatype| :range |DataType| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The DataType that owns this Property.")
   (|default| :range NIL :multiplicity (0 1 )
  :is-derived-p t 
    :documentation
   "  A String that is evaluated to give a default value for the Property when
  an object of the owning Classifier is instantiated.")
   (|defaultValue| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A ValueSpecification that is evaluated to give a default value for the
  Property when an object of the owning Classifier is instantiated.")
   (|isComposite| :range NIL :multiplicity (1 1 )
  :is-derived-p t 
    :documentation
   "  This is a derived value, indicating whether the aggregation of the Property
  is composite or not.")
   (|isDerived| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether the Property is derived, i.e., whether its value or values
  can be computed from other information.")
   (|isDerivedUnion| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether the property is derived as the union of all of the properties
  that are constrained to subset it.")
   (|isReadOnly| :range NIL :multiplicity (1 1 )
  :redefined-property (|Classes| |Kernel|) :default :FALSE 
    :documentation
   "  If true, the attribute may only be read, and not written.")
   (|opposite| :range |Property| :multiplicity (0 1 )
  :is-derived-p t 
    :documentation
   "  In the case where the property is one navigable end of a binary association
  with both ends navigable, this gives the other end.")
   (|owningAssociation| :range |Association| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the owning association of this property, if any.")
   (|qualifier| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional list of ordered qualifier attributes for the end. If the list
  is empty, then the Association is not qualified.")
   (|redefinedProperty| :range |Property| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the properties that are redefined by this property.")
   (|subsettedProperty| :range |Property| :multiplicity (0 -1 )
  
    :documentation
   "  References the properties of which this property is constrained to be a
  subset.")))

(def-mm-constraint "Classes-Kernel-Property-derived_union_is_derived" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-derived_union_is_read_only" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-subsetted_property_names" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Deployments-Nodes-Property-deployment_target" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-multiplicity_of_composite" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-subsetting_context_conforms" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-redefined_property_inherited" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-subsetting_rules" "Property" 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-Property-navigable_readonly" "Property" 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" "Property" 
    "The query isNavigable() indicates whether it is possible to navigate across the property."
    :body "result = not classifier->isEmpty() or association.owningAssociation.navigableOwnedEnd->includes(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "Property" 
    "The query subsettingContext() gives the context for subsetting a property. It consists, in the case of an attribute, of the corresponding classifier, and in the case of an association end, all of the classifiers at the other ends."
    :body "result = if association->notEmpty()
then association.endType-type
else if classifier->notEmpty() then Set{classifier} else Set{} endif
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Type| :return-p T))
  )

(def-mm-operation "Kernel" "Property" 
    "The query isConsistentWith() specifies, for any two Properties in a context in which redefinition is possible, whether redefinition would be logically consistent. A redefining property is consistent with a redefined property if the type of the redefining property conforms to the type of the redefined property, the multiplicity of the redefining property (if specified) is contained in the multiplicity of the redefined property, and the redefining property is derived if the redefined property is derived."
    :body "result = redefinee.oclIsKindOf(Property) and 
  let prop : Property = redefinee.oclAsType(Property) in 
  (prop.type.conformsTo(self.type) and 
  ((prop.lowerBound()->notEmpty() and self.lowerBound()->notEmpty()) implies prop.lowerBound() >= self.lowerBound()) and 
  ((prop.upperBound()->notEmpty() and self.upperBound()->notEmpty()) implies prop.lowerBound() <= self.lowerBound()) and 
  (self.isDerived implies prop.isDerived) and
  (self.isComposite implies prop.isComposite))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Property" 
    "The query isConsistentWith() specifies, for any two Properties in a context in which redefinition is possible, whether redefinition would be logically consistent. A redefining property is consistent with a redefined property if the type of the redefining property conforms to the type of the redefined property, the multiplicity of the redefining property (if specified) is contained in the multiplicity of the redefined property, and the redefining property is derived if the redefined property is derived."
    :body "redefinee.isRedefinitionContextValid(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" "Property" 
    "The value of isComposite is true only if aggregation is composite."
    :body "result = (self.aggregation = #composite)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "Property" 
    "If this property is owned by a class, associated with a binary association, and the other end of the association is also owned by a class, then opposite gives the other end."
    :body "result = if owningAssociation->isEmpty() and association.memberEnd->size() = 2
  then
    let otherEnd = (association.memberEnd - self)->any() in
      if otherEnd.owningAssociation->isEmpty() then otherEnd else Set{} endif
    else Set {}
    endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Property| :return-p T))
  )

(def-mm-operation "Kernel" "Property" 
    "The query isAttribute() is true if the Property is defined as an attribute of some classifier."
    :body "result = Classifier.allInstances->exists(c | c.attribute->includes(p))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|p| :ptype '|Property| :return-p NIL))
  )


(def-mm-CLASS |Property| (:UML "AuxiliaryConstructs" "Templates") (|ParameterableElement|)
"  Property specializes ParameterableElement to specify that a property can
  be exposed as a formal template parameter, and provided as an actual parameter
  in a binding of a template."
  ())

(def-mm-constraint "AuxiliaryConstructs-Templates-Property-binding_to_attribute" |Property| 
    ""
    :operation-body NIL)

(def-mm-operation "Templates" |Property| 
    "The query isCompatibleWith() determines if this parameterable element is compatible with the specified parameterable element. By default parameterable element P is compatible with parameterable element Q if the kind of P is the same or a subtype as the kind of Q. In addition, for properties, the type must be conformant with the type of the specified parameterable element.
"
    :body "result = p->oclIsKindOf(self.oclType) and self.type.conformsTo(p.oclAsType(TypedElement).type)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|p| :ptype '|ParameterableElement| :return-p NIL))
  )


(def-mm-CLASS |ProtocolConformance| (:UML "StateMachines" "ProtocolStateMachines") (|DirectedRelationship|)
"  Protocol state machines can be redefined into more specific protocol state
  machines, or into behavioral state machines. Protocol conformance declares
  that the specific protocol state machine specifies a protocol that conforms
  to the general state machine one, or that the specific behavioral state
  machine abide by the protocol of the general protocol state machine."
  ((|generalMachine| :range |ProtocolStateMachine| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the protocol state machine to which the specific state machine
  conforms.")
   (|specificMachine| :range |ProtocolStateMachine| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the state machine which conforms to the general state machine.")))


(def-mm-CLASS |ProtocolStateMachine| (:UML "StateMachines" "ProtocolStateMachines") (|StateMachine|)
"  A protocol state machine is always defined in the context of a classifier.
  It specifies which operations of the classifier can be called in which
  state and under which condition, thus specifying the allowed call sequences
  on the classifier's operations. A protocol state machine presents the possible
  and permitted transitions on the instances of its context classifier, together
  with the operations which carry the transitions. In this manner, an instance
  lifecycle can be created for a classifier, by specifying the order in which
  the operations can be activated and the states through which an instance
  progresses during its existence."
  ((|conformance| :range |ProtocolConformance| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Conformance between protocol state machines.")))

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolStateMachine-ports_connected" |ProtocolStateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolStateMachine-deep_or_shallow_history" |ProtocolStateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolStateMachine-entry_exit_do" |ProtocolStateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolStateMachine-protocol_transitions" |ProtocolStateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolStateMachine-classifier_context" |ProtocolStateMachine| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ProtocolTransition| (:UML "StateMachines" "ProtocolStateMachines") (|Transition|)
"  A protocol transition specifies a legal transition for an operation. Transitions
  of protocol state machines have the following information: a pre condition
  (guard), on trigger, and a post condition. Every protocol transition is
  associated to zero or one operation (referred BehavioralFeature) that belongs
  to the context classifier of the protocol state machine."
  ((|postCondition| :range |Constraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the post condition of the transition which is the condition that
  should be obtained once the transition is triggered. This post condition
  is part of the post condition of the operation connected to the transition.")
   (|preCondition| :range |Constraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|StateMachines| |BehaviorStateMachines|)) 
    :documentation
   "  Specifies the precondition of the transition. It specifies the condition
  that should be verified before triggering the transition. This guard condition
  added to the source state will be evaluated as part of the precondition
  of the operation referred by the transition if any.")
   (|referred| :range |Operation| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  This association refers to the associated operation. It is derived from
  the operation of the call trigger when applicable.")))

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolTransition-refers_to_operation" |ProtocolTransition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolTransition-associated_actions" |ProtocolTransition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-ProtocolStateMachines-ProtocolTransition-belongs_to_psm" |ProtocolTransition| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Pseudostate| (:UML "StateMachines" "BehaviorStateMachines") (|Vertex|)
"  A pseudostate is an abstraction that encompasses different types of transient
  vertices in the state machine graph."
  ((|kind| :range |PseudostateKind| :multiplicity (1 1 )
  :default :INITIAL 
    :documentation
   "  Determines the precise type of the Pseudostate and can be one of: entryPoint,
  exitPoint, initial, deepHistory, shallowHistory, join, fork, junction,
  terminate or choice.")
   (|state| :range |State| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The State that owns this pseudostate and in which it appears.")
   (|stateMachine| :range |StateMachine| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The StateMachine in which this Pseudostate is defined. This only applies
  to Pseudostates of the kind entryPoint or exitPoint.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-initial_vertex" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-outgoing_from_initial" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-choice_vertex" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-junction_vertex" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-transitions_outgoing" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-fork_vertex" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-transitions_incoming" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-join_vertex" |Pseudostate| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Pseudostate-history_vertices" |Pseudostate| 
    ""
    :operation-body NIL)


(def-mm-CLASS |QualifierValue| (:UML "Actions" "CompleteActions") (|Element|)
"  A qualifier value is not an action. It is an element that identifies links.
  It gives a single qualifier within a link end data specification."
  ((|qualifier| :range |Property| :multiplicity (1 1 )
  
    :documentation
   "  Attribute representing the qualifier for which the value is to be specified.")
   (|value| :range |InputPin| :multiplicity (1 1 )
  
    :documentation
   "  Input pin from which the specified value for the qualifier is taken.")))

(def-mm-constraint "Actions-CompleteActions-QualifierValue-multiplicity_of_qualifier" |QualifierValue| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-QualifierValue-type_of_qualifier" |QualifierValue| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-QualifierValue-qualifier_attribute" |QualifierValue| 
    ""
    :operation-body NIL)


(def-mm-CLASS |RaiseExceptionAction| (:UML "Actions" "StructuredActions") (|Action|)
"  A raise exception action is an action that causes an exception to occur.
  The input value becomes the exception object."
  ((|exception| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  An input pin whose value becomes an exception object.")))


(def-mm-CLASS |ReadExtentAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A read extent action is an action that retrieves the current instances
  of a classifier."
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
  
    :documentation
   "  The classifier whose instances are to be retrieved.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The runtime instances of the classifier.")))

(def-mm-constraint "Actions-CompleteActions-ReadExtentAction-multiplicity_of_result" |ReadExtentAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadExtentAction-type_is_classifier" |ReadExtentAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadIsClassifiedObjectAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A read is classified object action is an action that determines whether
  a runtime object is classified by a given classifier."
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
  
    :documentation
   "  The classifier against which the classification of the input object is
  tested.")
   (|isDirect| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Indicates whether the classifier must directly classify the input object.")
   (|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Holds the object whose classification is to be tested.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  After termination of the action, will hold the result of the test.")))

(def-mm-constraint "Actions-CompleteActions-ReadIsClassifiedObjectAction-boolean_result" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadIsClassifiedObjectAction-multiplicity_of_output" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadIsClassifiedObjectAction-no_type" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadIsClassifiedObjectAction-multiplicity_of_input" |ReadIsClassifiedObjectAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadLinkAction| (:UML "Actions" "IntermediateActions") (|LinkAction|)
"  A read link action is a link action that navigates across associations
  to retrieve objects on one end."
  ((|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The pin on which are put the objects participating in the association at
  the end not specified by the inputs.")))

(def-mm-constraint "Actions-IntermediateActions-ReadLinkAction-visibility" |ReadLinkAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadLinkAction-navigable_open_end" |ReadLinkAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadLinkAction-compatible_multiplicity" |ReadLinkAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadLinkAction-type_and_ordering" |ReadLinkAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadLinkAction-one_open_end" |ReadLinkAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadLinkObjectEndAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A read link object end action is an action that retrieves an end object
  from a link object."
  ((|end| :range |Property| :multiplicity (1 1 )
  
    :documentation
   "  Link end to be read.")
   (|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the input pin from which the link object is obtained.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Pin where the result value is placed.")))

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-multiplicity_of_result" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-type_of_result" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-multiplicity_of_object" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-type_of_object" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-ends_of_association" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-association_of_association" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndAction-property" |ReadLinkObjectEndAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadLinkObjectEndQualifierAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A read link object end qualifier action is an action that retrieves a qualifier
  end value from a link object."
  ((|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the input pin from which the link object is obtained.")
   (|qualifier| :range |Property| :multiplicity (1 1 )
  
    :documentation
   "  The attribute representing the qualifier to be read.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Pin where the result value is placed.")))

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-association_of_association" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-qualifier_attribute" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-multiplicity_of_result" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-same_type" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-multiplicity_of_object" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-multiplicity_of_qualifier" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-type_of_object" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReadLinkObjectEndQualifierAction-ends_of_association" |ReadLinkObjectEndQualifierAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadSelfAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  A read self action is an action that retrieves the host object of an action."
  ((|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the hosting object is placed.")))

(def-mm-constraint "Actions-IntermediateActions-ReadSelfAction-multiplicity" |ReadSelfAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadSelfAction-type" |ReadSelfAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadSelfAction-not_static" |ReadSelfAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadSelfAction-contained" |ReadSelfAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadStructuralFeatureAction| (:UML "Actions" "IntermediateActions") (|StructuralFeatureAction|)
"  A read structural feature action is a structural feature action that retrieves
  the values of a structural feature."
  ((|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "Actions-IntermediateActions-ReadStructuralFeatureAction-multiplicity" |ReadStructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ReadStructuralFeatureAction-type_and_ordering" |ReadStructuralFeatureAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReadVariableAction| (:UML "Actions" "StructuredActions") (|VariableAction|)
"  A read variable action is a variable action that retrieves the values of
  a variable."
  ((|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "Actions-StructuredActions-ReadVariableAction-compatible_multiplicity" |ReadVariableAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-StructuredActions-ReadVariableAction-type_and_ordering" |ReadVariableAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Realization| (:UML "Classes" "Dependencies") (|Abstraction|)
"  Realization is a specialized abstraction relationship between two sets
  of model elements, one representing a specification (the supplier) and
  the other represents an implementation of the latter (the client). Realization
  can be used to model stepwise refinement, optimizations, transformations,
  templates, model synthesis, framework composition, etc."
  ())


(def-mm-CLASS |ReceiveOperationEvent| (:UML "Interactions" "BasicInteractions") (|MessageEvent|)
"  A receive operation event specifies the event of receiving an operation
  invocation for a particular operation by the target entity."
  ((|operation| :range |Operation| :multiplicity (1 1 )
  
    :documentation
   "  The operation associated with this event.")))


(def-mm-CLASS |ReceiveSignalEvent| (:UML "Interactions" "BasicInteractions") (|MessageEvent|)
"  A receive signal event specifies the event of receiving a signal by the
  target entity."
  ((|signal| :range |Signal| :multiplicity (1 1 )
  
    :documentation
   "  The signal associated with this event.")))


(def-mm-CLASS |Reception| (:UML "CommonBehaviors" "Communications") (|BehavioralFeature|)
"  A reception is a declaration stating that a classifier is prepared to react
  to the receipt of a signal. A reception designates a signal and specifies
  the expected behavioral response. The details of handling a signal are
  specified by the behavior associated with the reception or the classifier
  itself."
  ((|signal| :range |Signal| :multiplicity (0 1 )
  
    :documentation
   "  The signal that this reception handles.")))

(def-mm-constraint "CommonBehaviors-Communications-Reception-not_query" |Reception| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReclassifyObjectAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A reclassify object action is an action that changes which classifiers
  classify an object."
  ((|isReplaceAll| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether existing classifiers should be removed before adding
  the new classifiers.")
   (|newClassifier| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  A set of classifiers to be added to the classifiers of the object.")
   (|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Holds the object to be reclassified.")
   (|oldClassifier| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  A set of classifiers to be removed from the classifiers of the object.")))

(def-mm-constraint "Actions-CompleteActions-ReclassifyObjectAction-input_pin" |ReclassifyObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReclassifyObjectAction-multiplicity" |ReclassifyObjectAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReclassifyObjectAction-classifier_not_abstract" |ReclassifyObjectAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |RedefinableElement| (:UML "Classes" "Kernel") (|NamedElement|)
"  A redefinable element is an element that, when defined in the context of
  a classifier, can be redefined more specifically or differently in the
  context of another classifier that specializes (directly or indirectly)
  the context classifier."
  ((|isLeaf| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Indicates whether it is possible to further specialize a RedefinableElement.
  If the value is true, then it is not possible to further specialize the
  RedefinableElement.")
   (|redefinedElement| :range |RedefinableElement| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  The redefinable element that is being redefined by this element.")
   (|redefinitionContext| :range |Classifier| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  References the contexts that this element may be redefined from.")))

(def-mm-constraint "Classes-Kernel-RedefinableElement-redefinition_consistent" |RedefinableElement| 
    ""
    :operation-body NIL)

(def-mm-constraint "Classes-Kernel-RedefinableElement-redefinition_context_valid" |RedefinableElement| 
    ""
    :operation-body NIL)

(def-mm-operation "Kernel" |RedefinableElement| 
    "The query isRedefinitionContextValid() specifies whether the redefinition contexts of this RedefinableElement are properly related to the redefinition contexts of the specified RedefinableElement to allow this element to redefine the other. By default at least one of the redefinition contexts of this element must be a specialization of at least one of the redefinition contexts of the specified element."
    :body "result = redefinitionContext->exists(c | c.allParents()->includes(redefined.redefinitionContext)))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefined| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" |RedefinableElement| 
    "The query isConsistentWith() specifies, for any two RedefinableElements in a context in which redefinition is possible, whether redefinition would be logically consistent. By default, this is false; this operation must be overridden for subclasses of RedefinableElement to define the consistency conditions."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Kernel" |RedefinableElement| 
    "The query isConsistentWith() specifies, for any two RedefinableElements in a context in which redefinition is possible, whether redefinition would be logically consistent. By default, this is false; this operation must be overridden for subclasses of RedefinableElement to define the consistency conditions."
    :body "redefinee.isRedefinitionContextValid(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )


(def-mm-CLASS |RedefinableTemplateSignature| (:UML "AuxiliaryConstructs" "Templates") (|TemplateSignature| |RedefinableElement|)
"  A redefinable template signature supports the addition of formal template
  parameters in a specialization of a template classifier."
  ((|classifier| :range |Classifier| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The classifier that owns this template signature.")
   (|extendedSignature| :range |RedefinableTemplateSignature| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The template signature that is extended by this template signature.")
   (|inheritedParameter| :range |TemplateParameter| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|AuxiliaryConstructs| |Templates|)) 
    :documentation
   "  The formal template parameters of the extendedSignature.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-RedefinableTemplateSignature-inherited_parameters" |RedefinableTemplateSignature| 
    ""
    :operation-body NIL)

(def-mm-operation "Templates" |RedefinableTemplateSignature| 
    "The query isConsistentWith() specifies, for any two RedefinableTemplateSignatures in a context in which redefinition is possible, whether redefinition would be logically consistent. A redefining template signature is always consistent with a redefined template signature, since redefinition only adds new formal parameters."
    :body "result = redefinee.oclIsKindOf(RedefineableTemplateSignature)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "Templates" |RedefinableTemplateSignature| 
    "The query isConsistentWith() specifies, for any two RedefinableTemplateSignatures in a context in which redefinition is possible, whether redefinition would be logically consistent. A redefining template signature is always consistent with a redefined template signature, since redefinition only adds new formal parameters."
    :body "redefinee.isRedefinitionContextValid(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )


(def-mm-CLASS |ReduceAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A reduce action is an action that reduces a collection to a single value
  by combining the elements of the collection."
  ((|collection| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The collection to be reduced.")
   (|isOrdered| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Tells whether the order of the input collection should determine the order
  in which the behavior is applied to its elements.")
   (|reducer| :range |Behavior| :multiplicity (1 1 )
  
    :documentation
   "  Behavior that is applied to two elements of the input collection to produce
  a value that is the same type as elements of the collection.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")))

(def-mm-constraint "Actions-CompleteActions-ReduceAction-reducer_inputs_output" |ReduceAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReduceAction-output_types_are_compatible" |ReduceAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReduceAction-input_type_is_collection" |ReduceAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Region" (:UML "StateMachines" "ProtocolStateMachines") NIL
   ""
  ())

(def-mm-operation "ProtocolStateMachines" "Region" 
    "The operation belongsToPSM () checks if the region belongs to a protocol state machine"
    :body "result = if not stateMachine->isEmpty() then
oclIsTypeOf(ProtocolStateMachine)
else if not state->isEmpty() then
state.container.belongsToPSM ()
else false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |Region| (:UML "StateMachines" "BehaviorStateMachines") (|Namespace| |RedefinableElement|)
"  A region is an orthogonal part of either a composite state or a state machine.
  It contains states and transitions."
  ((|extendedRegion| :range |Region| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The region of which this region is an extension.")
   (|redefinitionContext| :range |Classifier| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  References the classifier in which context this element may be redefined.")
   (|state| :range |State| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The State that owns the Region. If a Region is owned by a State, then it
  cannot also be owned by a StateMachine.")
   (|stateMachine| :range |StateMachine| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The StateMachine that owns the Region. If a Region is owned by a StateMachine,
  then it cannot also be owned by a State.")
   (|subvertex| :range |Vertex| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The set of vertices that are owned by this region.")
   (|transition| :range |Transition| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The set of transitions owned by the region. Note that internal transitions
  are owned by a region, but applies to the source state.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-Region-owned" |Region| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Region-shallow_history_vertex" |Region| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Region-deep_history_vertex" |Region| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Region-initial_vertex" |Region| 
    ""
    :operation-body NIL)

(def-mm-operation "BehaviorStateMachines" |Region| 
    "The operation containingStateMachine() returns the sate machine in which this Region is defined"
    :body "result = if stateMachine->isEmpty() 
then
state.containingStateMachine()
else
stateMachine
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|StateMachine| :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |Region| 
    "The query isConsistentWith() specifies that a redefining region is consistent with a redefined region provided that the redefining region is an extension of the redefined region, i.e. it adds vertices and transitions and it redefines states and transitions of the redefined region."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |Region| 
    "The query isRedefinitionContextValid() specifies whether the redefinition contexts of a region are properly related to the redefinition contexts of the specified region to allow this element to redefine the other. The containing statemachine/state of a redefining region must redefine the containing statemachine/state of the redefined region."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefined| :ptype '|Region| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |Region| 
    "The redefinition context of a region is the nearest containing statemachine"
    :body "result = let sm = containingStateMachine() in
if sm.context->isEmpty() or sm.general->notEmpty() then
sm
else
sm.context
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Classifier| :return-p T))
  )


(def-mm-CLASS |Relationship| (:UML "Classes" "Kernel") (|Element|)
"  Relationship is an abstract concept that specifies some kind of relationship
  between elements."
  ((|relatedElement| :range |Element| :multiplicity (1 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  Specifies the elements related by the Relationship.")))


(def-mm-CLASS |RemoveStructuralFeatureValueAction| (:UML "Actions" "IntermediateActions") (|WriteStructuralFeatureAction|)
"  A remove structural feature value action is a write structural feature
  action that removes values from structural features."
  ((|isRemoveDuplicates| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether to remove duplicates of the value in nonunique structural
  features.")
   (|removeAt| :range |InputPin| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Specifies the position of an existing value to remove in ordered nonunique
  structural features. The type of the pin is UnlimitedNatural, but the value
  cannot be zero or unlimited.")))

(def-mm-constraint "Actions-IntermediateActions-RemoveStructuralFeatureValueAction-non_unique_removal" |RemoveStructuralFeatureValueAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |RemoveVariableValueAction| (:UML "Actions" "StructuredActions") (|WriteVariableAction|)
"  A remove variable value action is a write variable action that removes
  values from variables."
  ((|isRemoveDuplicates| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether to remove duplicates of the value in nonunique variables.")
   (|removeAt| :range |InputPin| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Specifies the position of an existing value to remove in ordered nonunique
  variables. The type of the pin is UnlimitedNatural, but the value cannot
  be zero or unlimited.")))

(def-mm-constraint "Actions-StructuredActions-RemoveVariableValueAction-unlimited_natural" |RemoveVariableValueAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |ReplyAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A reply action is an action that accepts a set of return values and a value
  containing return information produced by a previous accept call action.
  The reply action returns the values to the caller of the previous call,
  completing execution of the call."
  ((|replyToCall| :range |Trigger| :multiplicity (1 1 )
  
    :documentation
   "  The trigger specifying the operation whose call is being replied to.")
   (|replyValue| :range |InputPin| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  A list of pins containing the reply values of the operation. These values
  are returned to the caller.")
   (|returnInformation| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  A pin containing the return information value produced by an earlier AcceptCallAction.")))

(def-mm-constraint "Actions-CompleteActions-ReplyAction-event_on_reply_to_call_trigger" |ReplyAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-ReplyAction-pins_match_parameter" |ReplyAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |SendObjectAction| (:UML "Actions" "IntermediateActions") (|InvocationAction|)
"  A send object action is an action that transmits an object to the target
  object, where it may invoke behavior such as the firing of state machine
  transitions or the execution of an activity. The value of the object is
  available to the execution of invoked behaviors. The requestor continues
  execution immediately. Any reply message is ignored and is not transmitted
  to the requestor."
  ((|request| :range NIL :multiplicity (1 1 ) :is-composite-p t 
  :redefined-property (|Actions| |BasicActions|) 
    :documentation
   "  The request object, which is transmitted to the target object. The object
  may be copied in transmission, so identity might not be preserved.")
   (|target| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The target object to which the object is sent.")))


(def-mm-CLASS |SendOperationEvent| (:UML "Interactions" "BasicInteractions") (|MessageEvent|)
"  A send operation event models the invocation of an operation call."
  ((|operation| :range |Operation| :multiplicity (1 1 )
  
    :documentation
   "  The operation associated with this event.")))


(def-mm-CLASS |SendSignalAction| (:UML "Actions" "BasicActions") (|InvocationAction|)
"  A send signal action is an action that creates a signal instance from its
  inputs, and transmits it to the target object, where it may cause the firing
  of a state machine transition or the execution of an activity. The argument
  values are available to the execution of associated behaviors. The requestor
  continues execution immediately. Any reply message is ignored and is not
  transmitted to the requestor. If the input is already a signal instance,
  use a send object action."
  ((|signal| :range |Signal| :multiplicity (1 1 )
  
    :documentation
   "  The type of signal transmitted to the target object.")
   (|target| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The target object to which the signal is sent.")))

(def-mm-constraint "Actions-BasicActions-SendSignalAction-type_ordering_multiplicity" |SendSignalAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-BasicActions-SendSignalAction-number_order" |SendSignalAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |SendSignalEvent| (:UML "Interactions" "BasicInteractions") (|MessageEvent|)
"  A send signal event models the sending of a signal."
  ((|signal| :range |Signal| :multiplicity (1 1 )
  
    :documentation
   "  The signal associated with this event.")))


(def-mm-CLASS |SequenceNode| (:UML "Activities" "StructuredActivities") (|StructuredActivityNode|)
"  A sequence node is a structured activity node that executes its actions
  in order."
  ((|executableNode| :range |ExecutableNode| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :redefined-property (|Activities| |StructuredActivities|) 
    :documentation
   "  An ordered set of executable nodes.")))


(def-mm-CLASS |Signal| (:UML "CommonBehaviors" "Communications") (|Classifier|)
"  A signal is a specification of send request instances communicated between
  objects. The receiving object handles the received request instances as
  specified by its receptions. The data carried by a send request (which
  was passed to it by the send invocation occurrence that caused that request)
  are represented as attributes of the signal. A signal is defined independently
  of the classifiers handling the signal occurrence."
  ((|ownedAttribute| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The attributes owned by the signal.")))


(def-mm-CLASS |SignalEvent| (:UML "CommonBehaviors" "Communications") (|MessageEvent|)
"  A signal event represents the receipt of an asynchronous signal instance.
  A signal event may, for example, cause a state machine to trigger a transition."
  ((|signal| :range |Signal| :multiplicity (1 1 )
  
    :documentation
   "  The specific signal that is associated with this event.")))


(def-mm-CLASS |Slot| (:UML "Classes" "Kernel") (|Element|)
"  A slot specifies that an entity modeled by an instance specification has
  a value or values for a specific structural feature."
  ((|definingFeature| :range |StructuralFeature| :multiplicity (1 1 )
  
    :documentation
   "  The structural feature that specifies the values that may be held by the
  slot.")
   (|owningInstance| :range |InstanceSpecification| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The instance specification that owns this slot.")
   (|value| :range |ValueSpecification| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The value or values corresponding to the defining feature for the owning
  instance specification.")))


(def-mm-CLASS |StartClassifierBehaviorAction| (:UML "Actions" "CompleteActions") (|Action|)
"  A start classifier behavior action is an action that starts the classifier
  behavior of the input."
  ((|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Holds the object on which to start the owned behavior.")))

(def-mm-constraint "Actions-CompleteActions-StartClassifierBehaviorAction-type_has_classifier" |StartClassifierBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-StartClassifierBehaviorAction-multiplicity" |StartClassifierBehaviorAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |StartObjectBehaviorAction| (:UML "Actions" "CompleteActions") (|CallAction|)
"  StartObjectBehaviorAction is an action that starts the execution either
  of a directly instantiated behavior or of the classifier behavior of an
  object. Argument values may be supplied for the input parameters of the
  behavior. If the behavior is invoked synchronously, then output values
  may be obtained for output parameters."
  ((|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Holds the object which is either a behavior to be started or has a classifier
  behavior to be started.")))

(def-mm-constraint "Actions-CompleteActions-StartObjectBehaviorAction-type_ordering_multiplicity_match" |StartObjectBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-StartObjectBehaviorAction-number_order_results" |StartObjectBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-StartObjectBehaviorAction-number_order_arguments" |StartObjectBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-StartObjectBehaviorAction-multiplicity_of_object" |StartObjectBehaviorAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-StartObjectBehaviorAction-type_of_object" |StartObjectBehaviorAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |State| (:UML "StateMachines" "BehaviorStateMachines") (|Namespace| |RedefinableElement| |Vertex|)
"  A state models a situation during which some (usually implicit) invariant
  condition holds."
  ((|connection| :range |ConnectionPointReference| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The entry and exit connection points used in conjunction with this (submachine)
  state, i.e. as targets and sources, respectively, in the region with the
  submachine state. A connection point reference references the corresponding
  definition of a connection point pseudostate in the statemachine referenced
  by the submachinestate.")
   (|connectionPoint| :range |Pseudostate| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The entry and exit pseudostates of a composite state. These can only be
  entry or exit Pseudostates, and they must have different names. They can
  only be defined for composite states.")
   (|deferrableTrigger| :range |Trigger| :multiplicity (0 -1 ) :is-composite-p t 
  
    :documentation
   "  A list of triggers that are candidates to be retained by the state machine
  if they trigger no transitions out of the state (not consumed). A deferred
  trigger is retained until the state machine reaches a state configuration
  where it is no longer deferred.")
   (|doActivity| :range |Behavior| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional behavior that is executed while being in the state. The execution
  starts when this state is entered, and stops either by itself, or when
  the state is exited, whichever comes first.")
   (|entry| :range |Behavior| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional behavior that is executed whenever this state is entered regardless
  of the transition taken to reach the state. If defined, entry actions are
  always executed to completion prior to any internal behavior or transitions
  performed within the state.")
   (|exit| :range |Behavior| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An optional behavior that is executed whenever this state is exited regardless
  of which transition was taken out of the state. If defined, exit actions
  are always executed to completion only after all internal activities and
  transition actions have completed execution.")
   (|isComposite| :range NIL :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :default :FALSE 
    :documentation
   "  A state with isComposite=true is said to be a composite state. A composite
  state is a state that contains at least one region.")
   (|isOrthogonal| :range NIL :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :default :FALSE 
    :documentation
   "  A state with isOrthogonal=true is said to be an orthogonal composite state.
  An orthogonal composite state contains two or more regions.")
   (|isSimple| :range NIL :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :default :TRUE 
    :documentation
   "  A state with isSimple=true is said to be a simple state. A simple state
  does not have any regions and it does not refer to any submachine state
  machine.")
   (|isSubmachineState| :range NIL :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :default :FALSE 
    :documentation
   "  A state with isSubmachineState=true is said to be a submachine state. Such
  a state refers to a state machine (submachine).")
   (|redefinedState| :range |State| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The state of which this state is a redefinition.")
   (|redefinitionContext| :range |Classifier| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  References the classifier in which context this element may be redefined.")
   (|region| :range |Region| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The regions owned directly by the state.")
   (|stateInvariant| :range |Constraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies conditions that are always true when this state is the current
  state. In protocol state machines, state invariants are additional conditions
  to the preconditions of the outgoing transitions, and to the postcondition
  of the incoming transitions.")
   (|submachine| :range |StateMachine| :multiplicity (0 1 )
  
    :documentation
   "  The state machine that is to be inserted in place of the (submachine) state.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-State-entry_or_exit" |State| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-State-composite_states" |State| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-State-submachine_or_regions" |State| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-State-destinations_or_sources_of_transitions" |State| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-State-submachine_states" |State| 
    ""
    :operation-body NIL)

(def-mm-operation "BehaviorStateMachines" |State| 
    "The query isRedefinitionContextValid() specifies whether the redefinition contexts of a state are properly related to the redefinition contexts of the specified state to allow this element to redefine the other. The containing region of a redefining state must redefine the containing region of the redefined state."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefined| :ptype '|State| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "An orthogonal state is a composite state with at least 2 regions"
    :body "result = (region->size () > 1)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "The query containingStateMachine() returns the state machine that contains the state either directly or transitively."
    :body "result = container.containingStateMachine()"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|StateMachine| :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "The redefinition context of a state is the nearest containing statemachine."
    :body "result = let sm = containingStateMachine() in
if sm.context->isEmpty() or sm.general->notEmpty() then
sm
else
sm.context
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Classifier| :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "A composite state is a state with at least one region."
    :body "result = region.notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "The query isConsistentWith() specifies that a redefining state is consistent with a redefined state provided that the redefining state is an extension of the redefined state: A simple state can be redefined (extended) to become a composite state (by adding a region) and a composite state can be redefined (extended) by adding regions and by adding vertices, states, and transitions to inherited regions. All states may add or replace entry, exit, and 'doActivity' actions."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "A simple state is a state without any regions."
    :body "result = region.isEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |State| 
    "Only submachine states can have a reference statemachine."
    :body "result = submachine.notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS "State" (:UML "StateMachines" "ProtocolStateMachines") (|Namespace|)
"  The states of protocol state machines are exposed to the users of their
  context classifiers. A protocol state represents an exposed stable situation
  of its context classifier: when an instance of the classifier is not processing
  any operation, users of this instance can always know its state configuration."
  ())


(def-mm-CLASS |StateInvariant| (:UML "Interactions" "BasicInteractions") (|InteractionFragment|)
"  A state invariant is a runtime constraint on the participants of the interaction.
  It may be used to specify a variety of different kinds of constraints,
  such as values of attributes or variables, internal or external states,
  and so on. A state invariant is an interaction fragment and it is placed
  on a lifeline."
  ((|covered| :range |Lifeline| :multiplicity (1 1 )
  :redefined-property (|Interactions| |BasicInteractions|) 
    :documentation
   "  References the Lifeline on which the StateInvariant appears.")
   (|invariant| :range |Constraint| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A Constraint that should hold at runtime for this StateInvariant")))


(def-mm-CLASS |StateMachine| (:UML "StateMachines" "BehaviorStateMachines") (|Behavior|)
"  State machines can be used to express the behavior of part of a system.
  Behavior is modeled as a traversal of a graph of state nodes interconnected
  by one or more joined transition arcs that are triggered by the dispatching
  of series of (event) occurrences. During this traversal, the state machine
  executes a series of activities associated with various elements of the
  state machine."
  ((|connectionPoint| :range |Pseudostate| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The connection points defined for this state machine. They represent the
  interface of the state machine when used as part of submachine state.")
   (|extendedStateMachine| :range |StateMachine| :multiplicity (0 -1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The state machines of which this is an extension.")
   (|region| :range |Region| :multiplicity (1 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The regions owned directly by the state machine.")
   (|submachineState| :range |State| :multiplicity (0 -1 )
  
    :documentation
   "  References the submachine(s) in case of a submachine state. Multiple machines
  are referenced in case of a concurrent state.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-StateMachine-method" |StateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-StateMachine-connection_points" |StateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-StateMachine-context_classifier" |StateMachine| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-StateMachine-classifier_context" |StateMachine| 
    ""
    :operation-body NIL)

(def-mm-operation "BehaviorStateMachines" |StateMachine| 
    "The query isConsistentWith() specifies that a redefining state machine is consistent with a redefined state machine provided that the redefining state machine is an extension of the redefined state machine: Regions are inherited and regions can be added, inherited regions can be redefined. In case of multiple redefining state machines, extension implies that the redefining state machine gets orthogonal regions for each of the redefined state machines."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |StateMachine| 
    "The query isRedefinitionContextValid() specifies whether the redefinition contexts of a statemachine are properly related to the redefinition contexts of the specified statemachine to allow this element to redefine the other. The containing classifier of a redefining statemachine must redefine the containing classifier of the redefined statemachine."
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefined| :ptype '|StateMachine| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |StateMachine| 
    "The query ancestor(s1, s2) checks whether s2 is an ancestor state of state s1. context StateMachine::ancestor (s1 : State, s2 : State) : Boolean
"
    :body "result = if (s2 = s1) then
true
else if (s1.container->isEmpty) then
true
else if (s2.container->isEmpty) then
false
else (ancestor (s1, s2.container))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|s1| :ptype '|State| :return-p NIL)
                      (make-instance 'parameter :pname '|s2| :ptype '|State| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |StateMachine| 
    "The operation LCA(s1,s2) returns an orthogonal state or region which is the least common ancestor of states s1 and s2, based on the statemachine containment hierarchy."
    :body "true"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Namespace| :return-p T)
                      (make-instance 'parameter :pname '|s1| :ptype '|State| :return-p NIL)
                      (make-instance 'parameter :pname '|s2| :ptype '|State| :return-p NIL))
  )


(def-mm-CLASS |StringExpression| (:UML "AuxiliaryConstructs" "Templates") (|Expression| |TemplateableElement|)
"  An expression that specifies a string value that is derived by concatenating
  a set of sub string expressions, some of which might be template parameters."
  ((|owningExpression| :range |StringExpression| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The string expression of which this expression is a substring.")
   (|subExpression| :range |StringExpression| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The StringExpressions that constitute this StringExpression.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-StringExpression-subexpressions" |StringExpression| 
    ""
    :operation-body NIL)

(def-mm-constraint "AuxiliaryConstructs-Templates-StringExpression-operands" |StringExpression| 
    ""
    :operation-body NIL)

(def-mm-operation "Templates" |StringExpression| 
    "The query stringValue() returns the string that concatenates, in order, all the component string literals of all the subexpressions that are part of the StringExpression.
"
    :body "result = if subExpression->notEmpty()
then subExpression->iterate(se; stringValue = ‘| stringValue.concat(se.stringValue()))
else operand->iterate()(op; stringValue = ‘ | stringValue.concat(op.value))"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |StructuralFeature| (:UML "Classes" "Kernel") (|MultiplicityElement| |TypedElement| |Feature|)
"  By specializing multiplicity element, it supports a multiplicity that specifies
  valid cardinalities for the collection of values associated with an instantiation
  of the structural feature."
  ((|isReadOnly| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  States whether the feature's value may be modified by a client.")))


(def-mm-CLASS |StructuralFeatureAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  StructuralFeatureAction is an abstract class for all structural feature
  actions."
  ((|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the input pin from which the object whose structural feature is to
  be read or written is obtained.")
   (|structuralFeature| :range |StructuralFeature| :multiplicity (1 1 )
  
    :documentation
   "  Structural feature to be read.")))

(def-mm-constraint "Actions-IntermediateActions-StructuralFeatureAction-one_featuring_classifier" |StructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-StructuralFeatureAction-visibility" |StructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-StructuralFeatureAction-multiplicity" |StructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-StructuralFeatureAction-same_type" |StructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-StructuralFeatureAction-not_static" |StructuralFeatureAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS "StructuredActivityNode" (:UML "Activities" "CompleteStructuredActivities") (|ActivityGroup| |Action|)
"  Because of the concurrent nature of the execution of actions within and
  across activities, it can be difficult to guarantee the consistent access
  and modification of object memory. In order to avoid race conditions or
  other concurrency-related problems, it is sometimes necessary to isolate
  the effects of a group of actions from the effects of actions outside the
  group. This may be indicated by setting the mustIsolate attribute to true
  on a structured activity node. If a structured activity node is 'isolated,'
  then any object used by an action within the node cannot be accessed by
  any action outside the node until the structured activity node as a whole
  completes. Any concurrent actions that would result in accessing such objects
  are required to have their execution deferred until the completion of the
  node."
  ((|edge| :range |ActivityEdge| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Activities| |CompleteStructuredActivities|)) 
    :documentation
   "  Edges immediately contained in the structured node.")
   (|mustIsolate| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  If true, then the actions in the node execute in isolation from actions
  outside the node.")))

(def-mm-constraint "Activities-CompleteStructuredActivities-StructuredActivityNode-edges" "StructuredActivityNode" 
    ""
    :operation-body NIL)


(def-mm-CLASS |StructuredActivityNode| (:UML "Activities" "StructuredActivities") (|Namespace| |ExecutableNode| |ActivityGroup|)
"  A structured activity node is an executable activity node that may have
  an expansion into subordinate nodes as an activity group. The subordinate
  nodes must belong to only one structured activity node, although they may
  be nested."
  ((|activity| :range |Activity| :multiplicity (0 1 )
  :redefined-property (|Activities| |StructuredActivities|) 
    :documentation
   "  Activity immediately containing the node.")
   (|node| :range |ActivityNode| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Activities| |StructuredActivities|)) 
    :documentation
   "  Nodes immediately contained in the group.")
   (|variable| :range |Variable| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A variable defined in the scope of the structured activity node. It has
  no value and may not be accessed")))


(def-mm-CLASS |StructuredClassifier| (:UML "CompositeStructures" "InternalStructures") (|Classifier|)
"  A structured classifier is an abstract metaclass that represents any classifier
  whose behavior can be fully or partly described by the collaboration of
  owned or referenced instances."
  ((|ownedAttribute| :range |Property| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|Classes| |Kernel|) (|CompositeStructures| |InternalStructures|)) 
    :documentation
   "  References the properties owned by the classifier.")
   (|ownedConnector| :range |Connector| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the connectors owned by the classifier.")
   (|part| :range |Property| :multiplicity (0 -1 ) :is-readonly-p t 
  :is-derived-p t 
    :documentation
   "  References the properties specifying instances that the classifier owns
  by composition. This association is derived, selecting those owned properties
  where isComposite is true.")
   (|role| :range |ConnectableElement| :multiplicity (0 -1 ) :is-derived-union-p t  :is-readonly-p t 
  :is-derived-p t :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the roles that instances may play in this classifier.")))

(def-mm-constraint "CompositeStructures-InternalStructures-StructuredClassifier-multiplicities" |StructuredClassifier| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Substitution| (:UML "Classes" "Dependencies") (|Realization|)
"  A substitution is a relationship between two classifiers signifies that
  the substituting classifier complies with the contract specified by the
  contract classifier. This implies that instances of the substituting classifier
  are runtime substitutable where instances of the contract classifier are
  expected."
  ((|contract| :range |Classifier| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  The contract with which the substituting classifier complies.")
   (|substitutingClassifier| :range |Classifier| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Dependencies|)) 
    :documentation
   "  Instances of the substituting classifier are runtime substitutable where
  instances of the contract classifier are expected.")))


(def-mm-CLASS |TemplateBinding| (:UML "AuxiliaryConstructs" "Templates") (|DirectedRelationship|)
"  A template binding represents a relationship between a templateable element
  and a template. A template binding specifies the substitutions of actual
  parameters for the formal parameters of the template."
  ((|boundElement| :range |TemplateableElement| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The element that is bound by this binding.")
   (|parameterSubstitution| :range |TemplateParameterSubstitution| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The parameter substitutions owned by this template binding.")
   (|signature| :range |TemplateSignature| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The template signature for the template that is the target of the binding.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-TemplateBinding-one_parameter_substitution" |TemplateBinding| 
    ""
    :operation-body NIL)

(def-mm-constraint "AuxiliaryConstructs-Templates-TemplateBinding-parameter_substitution_formal" |TemplateBinding| 
    ""
    :operation-body NIL)


(def-mm-CLASS |TemplateParameter| (:UML "AuxiliaryConstructs" "Templates") (|Element|)
"  A template parameter exposes a parameterable element as a formal template
  parameter of a template."
  ((|default| :range |ParameterableElement| :multiplicity (0 1 )
  
    :documentation
   "  The element that is the default for this formal template parameter.")
   (|ownedDefault| :range |ParameterableElement| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|) (|AuxiliaryConstructs| |Templates|)) 
    :documentation
   "  The element that is owned by this template parameter for the purpose of
  providing a default.")
   (|ownedParameteredElement| :range |ParameterableElement| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|AuxiliaryConstructs| |Templates|) (|Classes| |Kernel|)) 
    :documentation
   "  The element that is owned by this template parameter.")
   (|parameteredElement| :range |ParameterableElement| :multiplicity (1 1 )
  
    :documentation
   "  The element exposed by this template parameter.")
   (|signature| :range |TemplateSignature| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The template signature that owns this template parameter.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-TemplateParameter-must_be_compatible" |TemplateParameter| 
    ""
    :operation-body NIL)


(def-mm-CLASS |TemplateParameterSubstitution| (:UML "AuxiliaryConstructs" "Templates") (|Element|)
"  A template parameter substitution relates the actual parameter to a formal
  template parameter as part of a template binding."
  ((|actual| :range |ParameterableElement| :multiplicity (1 1 )
  
    :documentation
   "  The element that is the actual parameter for this substitution.")
   (|formal| :range |TemplateParameter| :multiplicity (1 1 )
  
    :documentation
   "  The formal template parameter that is associated with this substitution.")
   (|ownedActual| :range |ParameterableElement| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|) (|AuxiliaryConstructs| |Templates|)) 
    :documentation
   "  The actual parameter that is owned by this substitution.")
   (|templateBinding| :range |TemplateBinding| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The optional bindings from this element to templates.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-TemplateParameterSubstitution-must_be_compatible" |TemplateParameterSubstitution| 
    ""
    :operation-body NIL)


(def-mm-CLASS |TemplateSignature| (:UML "AuxiliaryConstructs" "Templates") (|Element|)
"  A template signature bundles the set of formal template parameters for
  a templated element."
  ((|ownedParameter| :range |TemplateParameter| :multiplicity (0 -1 ) :is-composite-p t 
  :is-ordered-p t :subsetted-properties ((|AuxiliaryConstructs| |Templates|) (|Classes| |Kernel|)) 
    :documentation
   "  The formal template parameters that are owned by this template signature.")
   (|parameter| :range |TemplateParameter| :multiplicity (1 -1 )
  :is-ordered-p t 
    :documentation
   "  The ordered set of all formal template parameters for this template signature.")
   (|template| :range |TemplateableElement| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The element that owns this template signature.")))

(def-mm-constraint "AuxiliaryConstructs-Templates-TemplateSignature-own_elements" |TemplateSignature| 
    ""
    :operation-body NIL)


(def-mm-CLASS |TemplateableElement| (:UML "AuxiliaryConstructs" "Templates") (|Element|)
"  A templateable element is an element that can optionally be defined as
  a template and bound to other templates."
  ((|ownedTemplateSignature| :range |TemplateSignature| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The optional template signature specifying the formal template parameters.")
   (|templateBinding| :range |TemplateBinding| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The optional bindings from this element to templates.")))

(def-mm-operation "Templates" |TemplateableElement| 
    "The query isTemplate() returns whether this templateable element is actually a template."
    :body "result = ownedTemplateSignature->notEmpty()"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Templates" |TemplateableElement| 
    "The query parameterableElements() returns the set of elements that may be used as the parametered elements for a template parameter of this templateable element. By default, this set includes all the owned elements. Subclasses may override this operation if they choose to restrict the set of parameterable elements."
    :body "result = allOwnedElements->select(oclIsKindOf(ParameterableElement))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|ParameterableElement| :return-p T))
  )


(def-mm-CLASS |TestIdentityAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  A test identity action is an action that tests if two values are identical
  objects."
  ((|first| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the pin on which an object is placed.")
   (|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Tells whether the two input objects are identical.")
   (|second| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the pin on which an object is placed.")))

(def-mm-constraint "Actions-IntermediateActions-TestIdentityAction-result_is_boolean" |TestIdentityAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-TestIdentityAction-multiplicity" |TestIdentityAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-TestIdentityAction-no_type" |TestIdentityAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |TimeConstraint| (:UML "CommonBehaviors" "SimpleTime") (|IntervalConstraint|)
"  A time constraint is a constraint that refers to a time interval."
  ((|firstEvent| :range NIL :multiplicity (0 1 )
  :default :TRUE 
    :documentation
   "  The value of firstEvent is related to constrainedElement. If firstEvent
  is true, then the corresponding observation event is the first time instant
  the execution enters constrainedElement. If firstEvent is false, then the
  corresponding observation event is the last time instant the execution
  is within constrainedElement.")
   (|specification| :range |TimeInterval| :multiplicity (1 1 ) :is-composite-p t 
  :redefined-property (|CommonBehaviors| |SimpleTime|) 
    :documentation
   "  A condition that must be true when evaluated in order for the constraint
  to be satisfied.")))


(def-mm-CLASS "TimeEvent" (:UML "StateMachines" "BehaviorStateMachines") (|Event|)
"  A time event can be defined relative to entering the current state of the
  executing state machine."
  ((|when| :range |TimeExpression| :multiplicity (1 1 ) :is-composite-p t 
  
    :documentation
   "  Specifies the corresponding time deadline.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-TimeEvent-starting_time" "TimeEvent" 
    ""
    :operation-body NIL)

(def-mm-constraint "CommonBehaviors-SimpleTime-TimeEvent-when_non_negative" "TimeEvent" 
    ""
    :operation-body NIL)


(def-mm-CLASS |TimeEvent| (:UML "CommonBehaviors" "Communications") (|Event|)
"  A time event specifies a point in time. At the specified time, the event
  occurs."
  ((|isRelative| :range NIL :multiplicity (1 1 )
  :default :FALSE 
    :documentation
   "  Specifies whether it is relative or absolute time.")
   (|when| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the corresponding time deadline.")))


(def-mm-CLASS |TimeExpression| (:UML "CommonBehaviors" "SimpleTime") (|ValueSpecification|)
"  A time expression defines a value specification that represents a time
  value."
  ((|expr| :range |ValueSpecification| :multiplicity (0 1 ) :is-composite-p t 
  
    :documentation
   "  The value of the time expression.")
   (|observation| :range |Observation| :multiplicity (0 -1 )
  
    :documentation
   "  Refers to the time and duration observations that are involved in expr.")))


(def-mm-CLASS |TimeInterval| (:UML "CommonBehaviors" "SimpleTime") (|Interval|)
"  A time interval defines the range between two time expressions."
  ((|max| :range |TimeExpression| :multiplicity (1 1 )
  :redefined-property (|CommonBehaviors| |SimpleTime|) 
    :documentation
   "  Refers to the TimeExpression denoting the maximum value of the range.")
   (|min| :range |TimeExpression| :multiplicity (1 1 )
  :redefined-property (|CommonBehaviors| |SimpleTime|) 
    :documentation
   "  Refers to the TimeExpression denoting the minimum value of the range.")))


(def-mm-CLASS |TimeObservation| (:UML "CommonBehaviors" "SimpleTime") (|Observation|)
"  A time observation is a reference to a time instant during an execution.
  It points out the element in the model to observe and whether the observation
  is when this model element is entered or when it is exited."
  ((|event| :range |NamedElement| :multiplicity (1 1 )
  
    :documentation
   "  The observation is determined by the entering or exiting of the event element
  during execution.")
   (|firstEvent| :range NIL :multiplicity (1 1 )
  :default :TRUE 
    :documentation
   "  The value of firstEvent is related to event. If firstEvent is true, then
  the corresponding observation event is the first time instant the execution
  enters event. If firstEvent is false, then the corresponding observation
  event is the time instant the execution exits event.")))


(def-mm-CLASS |Transition| (:UML "StateMachines" "BehaviorStateMachines") (|Namespace| |RedefinableElement|)
"  A transition is a directed relationship between a source vertex and a target
  vertex. It may be part of a compound transition, which takes the state
  machine from one state configuration to another, representing the complete
  response of the state machine to an occurrence of an event of a particular
  type."
  ((|container| :range |Region| :multiplicity (1 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Designates the region that owns this transition.")
   (|effect| :range |Behavior| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies an optional behavior to be performed when the transition fires.")
   (|guard| :range |Constraint| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A guard is a constraint that provides a fine-grained control over the firing
  of the transition. The guard is evaluated when an event occurrence is dispatched
  by the state machine. If the guard is true at that time, the transition
  may be enabled, otherwise, it is disabled. Guards should be pure expressions
  without side effects. Guard expressions with side effects are ill formed.")
   (|kind| :range |TransitionKind| :multiplicity (1 1 )
  :default :EXTERNAL 
    :documentation
   "  Indicates  the precise type of the transition.")
   (|redefinedTransition| :range |Transition| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The transition that is redefined by this transition.")
   (|redefinitionContext| :range |Classifier| :multiplicity (1 1 ) :is-readonly-p t 
  :is-derived-p t :redefined-property (|Classes| |Kernel|) 
    :documentation
   "  References the classifier in which context this element may be redefined.")
   (|source| :range |Vertex| :multiplicity (1 1 )
  
    :documentation
   "  Designates the originating vertex (state or pseudostate) of the transition.")
   (|target| :range |Vertex| :multiplicity (1 1 )
  
    :documentation
   "  Designates the target vertex that is reached when the transition is taken.")
   (|trigger| :range |Trigger| :multiplicity (0 -1 ) :is-composite-p t 
  
    :documentation
   "  Specifies the triggers that may fire the transition.")))

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-join_segment_guards" |Transition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-fork_segment_guards" |Transition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-signatures_compatible" |Transition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-initial_transition" |Transition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-outgoing_pseudostates" |Transition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-join_segment_state" |Transition| 
    ""
    :operation-body NIL)

(def-mm-constraint "StateMachines-BehaviorStateMachines-Transition-fork_segment_state" |Transition| 
    ""
    :operation-body NIL)

(def-mm-operation "BehaviorStateMachines" |Transition| 
    "The query containingStateMachine() returns the state machine that contains the transition either directly or transitively."
    :body "result = container.containingStateMachine()"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|StateMachine| :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |Transition| 
    "The query isConsistentWith() specifies that a redefining transition is consistent with a redefined transition provided that the redefining transition has the following relation to the redefined transition: A redefining transition redefines all properties of the corresponding redefined transition, except the source state and the trigger."
    :body "redefinee.isRedefinitionContextValid(self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |Transition| 
    "The query isConsistentWith() specifies that a redefining transition is consistent with a redefined transition provided that the redefining transition has the following relation to the redefined transition: A redefining transition redefines all properties of the corresponding redefined transition, except the source state and the trigger."
    :body "result = (redefinee.oclIsKindOf(Transition) and
  let trans: Transition = redefinee.oclAsType(Transition) in
    (source() = trans.source() and trigger() = tran.trigger())"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|redefinee| :ptype '|RedefinableElement| :return-p NIL))
  )

(def-mm-operation "BehaviorStateMachines" |Transition| 
    "The redefinition context of a transition is the nearest containing statemachine."
    :body "result = let sm = containingStateMachine() in
if sm.context->isEmpty() or sm.general->notEmpty() then
sm
else
sm.context
endif"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Classifier| :return-p T))
  )


(def-mm-CLASS |Trigger| (:UML "CommonBehaviors" "Communications") (|NamedElement|)
"  A trigger relates an event to a behavior that may affect an instance of
  the classifier."
  ((|event| :range |Event| :multiplicity (1 1 )
  
    :documentation
   "  The event that causes the trigger.")))


(def-mm-CLASS "Trigger" (:UML "CompositeStructures" "InvocationActions") NIL
"  A trigger specification may be qualified by the port on which the event
  occurred."
  ((|port| :range |Port| :multiplicity (0 -1 )
  
    :documentation
   "  A optional port of the receiver object on which the behavioral feature
  is invoked.")))


(def-mm-CLASS |Type| (:UML "Classes" "Kernel") (|PackageableElement|)
"  A type constrains the values represented by a typed element."
  ((|package| :range |Package| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  Specifies the owning package of this classifier, if any.")))

(def-mm-operation "Kernel" |Type| 
    "The query conformsTo() gives true for a type that conforms to another. By default, two types do not conform to each other. This query is intended to be redefined for specific conformance situations."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|other| :ptype '|Type| :return-p NIL))
  )


(def-mm-CLASS |TypedElement| (:UML "Classes" "Kernel") (|NamedElement|)
"  A typed element has a type."
  ((|type| :range |Type| :multiplicity (0 1 )
  
    :documentation
   "  The type of the TypedElement.")))


(def-mm-CLASS |UnmarshallAction| (:UML "Actions" "CompleteActions") (|Action|)
"  An unmarshall action is an action that breaks an object of a known type
  into outputs each of which is equal to a value from a structural feature
  of the object."
  ((|object| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The object to be unmarshalled.")
   (|result| :range |OutputPin| :multiplicity (1 -1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  The values of the structural features of the input object.")
   (|unmarshallType| :range |Classifier| :multiplicity (1 1 )
  
    :documentation
   "  The type of the object to be unmarshalled.")))

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-number_of_result" |UnmarshallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-type_and_ordering" |UnmarshallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-multiplicity_of_result" |UnmarshallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-same_type" |UnmarshallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-unmarshallType_is_classifier" |UnmarshallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-structural_feature" |UnmarshallAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-CompleteActions-UnmarshallAction-multiplicity_of_object" |UnmarshallAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Usage| (:UML "Classes" "Dependencies") (|Dependency|)
"  A usage is a relationship in which one element requires another element
  (or set of elements) for its full implementation or operation. A usage
  is a dependency in which the client requires the presence of the supplier."
  ())


(def-mm-CLASS |UseCase| (:UML "UseCases") (|BehavioredClassifier|)
"  A use case is the specification of a set of actions performed by a system,
  which yields an observable result that is, typically, of value for one
  or more actors or other stakeholders of the system."
  ((|extend| :range |Extend| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Extend relationships owned by this use case.")
   (|extensionPoint| :range |ExtensionPoint| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the ExtensionPoints owned by the use case.")
   (|include| :range |Include| :multiplicity (0 -1 ) :is-composite-p t 
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  References the Include relationships owned by this use case.")
   (|subject| :range |Classifier| :multiplicity (0 -1 )
  
    :documentation
   "  References the subjects to which this use case applies. The subject or
  its parts realize all the use cases that apply to this subject. Use cases
  need not be attached to any specific subject, however. The subject may,
  but need not, own the use cases that apply to it.")))

(def-mm-constraint "UseCases-UseCase-cannot_include_self" |UseCase| 
    ""
    :operation-body NIL)

(def-mm-constraint "UseCases-UseCase-no_association_to_use_case" |UseCase| 
    ""
    :operation-body NIL)

(def-mm-constraint "UseCases-UseCase-binary_associations" |UseCase| 
    ""
    :operation-body NIL)

(def-mm-constraint "UseCases-UseCase-must_have_name" |UseCase| 
    ""
    :operation-body NIL)

(def-mm-operation "UseCase" |UseCase| 
    "The query allIncludedUseCases() returns the transitive closure of all use cases (directly or indirectly) included by this use case."
    :body "result = self.include->union(self.include->collect(in | in.allIncludedUseCases()))"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|UseCase| :return-p T))
  )


(def-mm-CLASS |ValuePin| (:UML "Actions" "BasicActions") (|InputPin|)
"  A value pin is an input pin that provides a value by evaluating a value
  specification."
  ((|value| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  
    :documentation
   "  Value that the pin will provide.")))

(def-mm-constraint "Actions-BasicActions-ValuePin-compatible_type" |ValuePin| 
    ""
    :operation-body NIL)


(def-mm-CLASS "ValuePin" (:UML "Activities" "BasicActivities") NIL
   ""
  ())

(def-mm-constraint "Activities-BasicActivities-ValuePin-no_incoming_edges" "ValuePin" 
    ""
    :operation-body NIL)


(def-mm-CLASS "ValueSpecification" (:UML "Classes" "Kernel") (|PackageableElement| |TypedElement|)
"  A value specification is the specification of a (possibly empty) set of
  instances, including both objects and data values."
  ())

(def-mm-operation "Kernel" "ValueSpecification" 
    "The query isNull() returns true when it can be computed that the value is null."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "ValueSpecification" 
    "The query unlimitedValue() gives a single UnlimitedNatural value when one can be computed."
    :body "result = Set{}"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "ValueSpecification" 
    "The query stringValue() gives a single String value when one can be computed."
    :body "result = Set{}"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "ValueSpecification" 
    "The query booleanValue() gives a single Boolean value when one can be computed."
    :body "result = Set{}"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "ValueSpecification" 
    "The query integerValue() gives a single Integer value when one can be computed."
    :body "result = Set{}"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )

(def-mm-operation "Kernel" "ValueSpecification" 
    "The query isComputable() determines whether a value specification can be computed in a model. This operation cannot be fully defined in OCL. A conforming implementation is expected to deliver true for this operation for all value specifications that it can compute, and to compute all of those for which the operation is true. A conforming implementation is expected to be able to compute the value of all literals."
    :body "result = false"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T))
  )


(def-mm-CLASS |ValueSpecification| (:UML "AuxiliaryConstructs" "Templates") (|ParameterableElement|)
"  ValueSpecification specializes ParameterableElement to specify that a value
  specification can be exposed as a formal template parameter, and provided
  as an actual parameter in a binding of a template."
  ())

(def-mm-operation "Templates" |ValueSpecification| 
    "The query isCompatibleWith() determines if this parameterable element is compatible with the specified parameterable element. By default parameterable element P is compatible with parameterable element Q if the kind of P is the same or a subtype as the kind of Q. In addition, for ValueSpecification, the type must be conformant with the type of the specified parameterable element.
"
    :body "result = p->oclIsKindOf(self.oclType) and self.type.conformsTo(p.oclAsType(TypedElement).type)"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|p| :ptype '|ParameterableElement| :return-p NIL))
  )


(def-mm-CLASS |ValueSpecificationAction| (:UML "Actions" "IntermediateActions") (|Action|)
"  A value specification action is an action that evaluates a value specification."
  ((|result| :range |OutputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")
   (|value| :range |ValueSpecification| :multiplicity (1 1 ) :is-composite-p t 
  
    :documentation
   "  Value specification to be evaluated.")))

(def-mm-constraint "Actions-IntermediateActions-ValueSpecificationAction-multiplicity" |ValueSpecificationAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-ValueSpecificationAction-compatible_type" |ValueSpecificationAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS "Variable" (:UML "CompositeStructures" "StructuredActivities") (|ConnectableElement|)
"  A variable is considered a connectable element."
  ())


(def-mm-CLASS |Variable| (:UML "Activities" "StructuredActivities") (|MultiplicityElement| |TypedElement|)
"  Variables are elements for passing data between actions indirectly. A local
  variable stores values shared by the actions within a structured activity
  group but not accessible outside it. The output of an action may be written
  to a variable and read for the input to a subsequent action, which is effectively
  an indirect data flow path. Because there is no predefined relationship
  between actions that read and write variables, these actions must be sequenced
  by control flows to prevent race conditions that may occur between actions
  that read or write the same variable."
  ((|activityScope| :range |Activity| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  An activity that owns the variable.")
   (|scope| :range |StructuredActivityNode| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  A structured activity node that owns the variable.")))

(def-mm-constraint "Activities-StructuredActivities-Variable-owned" |Variable| 
    ""
    :operation-body NIL)

(def-mm-operation "StructuredActivities" |Variable| 
    "The isAccessibleBy() operation is not defined in standard UML. Implementations should define it to specify which actions can access a variable.
"
    :body "result = true"
    :parameters (list (make-instance 'parameter :pname nil :ptype 'NIL :return-p T)
                      (make-instance 'parameter :pname '|a| :ptype '|Action| :return-p NIL))
  )


(def-mm-CLASS |VariableAction| (:UML "Actions" "StructuredActions") (|Action|)
"  VariableAction is an abstract class for actions that operate on a statically
  specified variable."
  ((|variable| :range |Variable| :multiplicity (1 1 )
  
    :documentation
   "  Variable to be read.")))

(def-mm-constraint "Actions-StructuredActions-VariableAction-scope_of_variable" |VariableAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |Vertex| (:UML "StateMachines" "BehaviorStateMachines") (|NamedElement|)
"  A vertex is an abstraction of a node in a state machine graph. In general,
  it can be the source or destination of any number of transitions."
  ((|container| :range |Region| :multiplicity (0 1 )
  :subsetted-properties ((|Classes| |Kernel|)) 
    :documentation
   "  The region that contains this vertex.")
   (|incoming| :range |Transition| :multiplicity (0 -1 )
  :is-derived-p t 
    :documentation
   "  Specifies the transitions entering this vertex.")
   (|outgoing| :range |Transition| :multiplicity (0 -1 )
  :is-derived-p t 
    :documentation
   "  Specifies the transitions departing from this vertex.")))

(def-mm-operation "BehaviorStateMachines" |Vertex| 
    ""
    :body "result = Transition.allInstances()->select(t | t.target=self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Transition| :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |Vertex| 
    ""
    :body "result = Transition.allInstances()->select(t | t.source=self)"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|Transition| :return-p T))
  )

(def-mm-operation "BehaviorStateMachines" |Vertex| 
    "The operation containingStateMachine() returns the state machine in which this Vertex is defined"
    :body "result = if not container->isEmpty()
then
-- the container is a region
container.containingStateMachine()
else if (oclIsKindOf(Pseudostate)) then
-- entry or exit point?
if (kind = #entryPoint) or (kind = #exitPoint) then
stateMachine
else if (oclIsKindOf(ConnectionPointReference)) then
state.containingStateMachine() -- no other valid cases possible
endif
"
    :parameters (list (make-instance 'parameter :pname nil :ptype '|StateMachine| :return-p T))
  )


(def-mm-CLASS |WriteLinkAction| (:UML "Actions" "IntermediateActions") (|LinkAction|)
"  WriteLinkAction is an abstract class for link actions that create and destroy
  links."
  ())

(def-mm-constraint "Actions-IntermediateActions-WriteLinkAction-allow_access" |WriteLinkAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |WriteStructuralFeatureAction| (:UML "Actions" "IntermediateActions") (|StructuralFeatureAction|)
"  WriteStructuralFeatureAction is an abstract class for structural feature
  actions that change structural feature values."
  ((|result| :range |OutputPin| :multiplicity (0 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Gives the output pin on which the result is put.")
   (|value| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Value to be added or removed from the structural feature.")))

(def-mm-constraint "Actions-IntermediateActions-WriteStructuralFeatureAction-multiplicity_of_result" |WriteStructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-WriteStructuralFeatureAction-type_of_result" |WriteStructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-WriteStructuralFeatureAction-multiplicity" |WriteStructuralFeatureAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-IntermediateActions-WriteStructuralFeatureAction-input_pin" |WriteStructuralFeatureAction| 
    ""
    :operation-body NIL)


(def-mm-CLASS |WriteVariableAction| (:UML "Actions" "StructuredActions") (|VariableAction|)
"  WriteVariableAction is an abstract class for variable actions that change
  variable values."
  ((|value| :range |InputPin| :multiplicity (1 1 ) :is-composite-p t 
  :subsetted-properties ((|Actions| |BasicActions|)) 
    :documentation
   "  Value to be added or removed from the variable.")))

(def-mm-constraint "Actions-StructuredActions-WriteVariableAction-multiplicity" |WriteVariableAction| 
    ""
    :operation-body NIL)

(def-mm-constraint "Actions-StructuredActions-WriteVariableAction-same_type" |WriteVariableAction| 
    ""
    :operation-body NIL)

(with-slots (mofi::abstract-classes) *model*
    (setf mofi::abstract-classes '("NamedElement" |ConnectableElement| "ActivityNode" |Type| |NamedElement| |Namespace| |ActivityNode| |VariableAction| "BehavioralFeature" |DeployedArtifact| "PackageableElement" |DeploymentTarget| |Observation| |ObjectNode| |StructuralFeature| |TemplateableElement| "ActivityGroup" |Relationship| |ExecutionSpecification| |WriteStructuralFeatureAction| "Trigger" |Pin| |MessageEvent| "ExecutableNode" |FinalNode| "Namespace" |MessageEnd| |CallAction| |ControlNode| |ActivityGroup| "Classifier" |PackageableElement| |ValueSpecification| |Feature| "ConnectableElement" |LiteralSpecification| "ActivityEdge" |MultiplicityElement| |RedefinableElement| "ValueSpecification" |TypedElement| "MultiplicityElement" |Action| |WriteLinkAction| "Action" |Element| |InteractionFragment| |StructuredClassifier| |WriteVariableAction| |Event| |DirectedRelationship| "Behavior" "InteractionFragment" "BehavioredClassifier" "InvocationAction" |ParameterableElement| |ExecutableNode| |BehavioredClassifier| |EncapsulatedClassifier| |InvocationAction| |LinkAction| |Behavior| |Vertex| |BehavioralFeature| "ObjectNode" |Classifier| |ActivityEdge| |StructuralFeatureAction|))) 

;;; End of Output