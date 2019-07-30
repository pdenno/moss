;;; Automatically generated from the EXPRESS MM by Expresso on 2006-07-05  14:28:22
;;; Do not edit.
;;; Expresso 4.0.0 (compiled 2006-Jul-05 14:13)

(cl:in-package :MEXICO)
;;; POD changed:
;;;    (1) added BooleanType, ABSTRACTConstraint
;;;    (2) Made BinaryOperator and UnaryOperator subclasses of Function

; pod7 will have fix problem with forward-ref-class before changing to primitive types
(mofi:def-mm-class-e |BooleanType| |Core| (|LogicType|)
	())	    

(mofi:def-mm-class-e |ABSTRACTConstraint| |Core| (|SubtypeConstraint|)
	())	    

;;; All things that should be |AttributeRef| start out as these. The goal 
;;; in resolving them is to find the %refers-to (and |Attribute|) and maybe
;;; the %id (a |TypeScopedId|). POD, finding the %entity-instance seems to be
;;; redundant, if we know the |Attribute|.
(mofi:def-mm-class-e unresolved-attribute-ref |Errors|  ()
  ((|local-name| :RANGE T :MULTIPLICITY (0 1))
   (|entity-instance| :RANGE T :MULTIPLICITY (0 1))
   (|%scope| :RANGE T :MULTIPLICITY (0 1))))

;;; These are used because the Scope object needed to create a ScopeId
;;; may not exist yet. (And resolving it without the defining-entity is impossible). 
;;; They are used in :redeclared_attribute and UNIQUE Rules
(mofi:def-mm-class-e unresolved-attribute |Errors| ()
  ((|defining-entity| :RANGE T :MULTIPLICITY (0 1))
   (|attribute-name| :RANGE T :MULTIPLICITY (0 1))))

; pod 7 adding from injector/post-process.lisp
(mofi:def-mm-class-e unresolved-operator |Errors| ()
  ((|enum-symbol| :multiplicity (1 1) :RANGE |String|)))

;;; <p>Conceptual EXPRESS language element representing the interpretation
;;; of a binary operation symbol in the context of the operand datatypes. 
;;; Instances of this class are distinct operations, such as number-addition,
;;; set-union, string-compare-equal, etc.  
;;; Some BinaryOperators are denoted by "built-in functions" in EXPRESS syntax.</p>
;;; <note>See ISO 10303-11.2:2004 clause 12 and some elements of clause 15.</note>
(MOFI:DEF-MM-ENUM |BinaryOperator| |Expressions| (|Function|)
  ("EXP2:AND" "EXP2:Add" "EXP2:ArrayEqual" "EXP2:ArrayInstanceEqual" "EXP2:ArrayInstanceUnequal" 
   "EXP2:ArrayUnequal" "EXP2:BagAdd" "EXP2:BagDifference" "EXP2:BagEqual" "EXP2:BagInstanceEqual" 
   "EXP2:BagInstanceUnequal" "EXP2:BagRemove" "EXP2:BagUnequal" "EXP2:BagUnion" "EXP2:BinaryAppend" 
   "EXP2:BinaryEqual" "EXP2:BinaryGreater" "EXP2:BinaryGreaterEqual" "EXP2:BinaryLess" 
   "EXP2:BinaryLessEqual" "EXP2:BinaryUnequal" "EXP2:DIV" "EXP2:EntityConstructor" "EXP2:EntityInstanceEqual" 
   "EXP2:EntityInstanceUnequal" "EXP2:EntityValueEqual" "EXP2:EntityValueIN" "EXP2:EntityValueUnequal" 
   "EXP2:EnumEqual" "EXP2:EnumGreater" "EXP2:EnumGreaterEqual" "EXP2:EnumLess" "EXP2:EnumLessEqual" 
   "EXP2:EnumUnequal" "EXP2:Equal" "EXP2:Exponent" "EXP2:Greater" "EXP2:GreaterEqual" "EXP2:IN" "EXP2:Intersection" 
   "EXP2:LIKE" "EXP2:Less" "EXP2:LessEqual" "EXP2:ListAddFirst" "EXP2:ListAddLast" "EXP2:ListAppend" 
   "EXP2:ListEqual" "EXP2:ListInstanceEqual" "EXP2:ListInstanceUnequal" "EXP2:ListUnequal" "EXP2:LogicalEqual" 
   "EXP2:LogicalGreater" "EXP2:LogicalGreaterEqual" "EXP2:LogicalLess" "EXP2:LogicalLessEqual" 
   "EXP2:LogicalUnequal" "EXP2:MOD" "EXP2:Multiply" "EXP2:NVL" "EXP2:OR" "EXP2:RealDivide" "EXP2:SetAdd" 
   "EXP2:SetUnion" "EXP2:StringAppend" "EXP2:StringEqual" "EXP2:StringGreater" "EXP2:StringGreaterEqual" 
   "EXP2:StringLess" "EXP2:StringLessEqual" "EXP2:StringUnequal" "EXP2:Subset" "EXP2:Substitute" "EXP2:Subtract" 
   "EXP2:Unequal" "EXP2:XOR"))

;;; <p>Conceptual EXPRESS language element representing the interpretation
;;; of a unary operation symbol in the context of the operand datatype.  
;;; Instances of this class are distinct operations, such as numeric-negation,
;;; boolean-negation, real-square-root, absolute-value, etc.  
;;; Some UnaryOperators are denoted by "built-in functions" in EXPRESS syntax.</p>
;;; <note>See ISO 10303-11.2:2004 clause 12 and some elements of clause 15.</note>
(MOFI:DEF-MM-ENUM |UnaryOperator| |Expressions| (|Function|)
  ("EXP2:ABS" "EXP2:ACOS" "EXP2:ASIN" "EXP2:ATAN" "EXP2:BinaryLength" "EXP2:COS" "EXP2:EXP" 
   "EXP2:Exists" "EXP2:HiBound" "EXP2:HiIndex" "EXP2:Identity" "EXP2:LOG" "EXP2:LOG10" "EXP2:LOG2" 
   "EXP2:LoBound" "EXP2:LoIndex" "EXP2:NOT" "EXP2:Negate" "EXP2:ODD" "EXP2:RolesOf" "EXP2:SIN" 
   "EXP2:SQRT" "EXP2:SizeOf" "EXP2:StringLength" "EXP2:TAN" "EXP2:TypeOf" "EXP2:VALUE" 
   "EXP2:VALUE_UNIQUE"))

(MOFI:DEF-MM-ENUM |OrderingKind| |Core| ()
  ("Indexed" "Ordered" "Unordered" ))

;;; ================== END POD ADDS (but not end of edits) ========================

;;; <p>a GeneralizedType that is an abstraction of all AggregationTypes and
;;; all GeneralAggregationTypes.  
;;; That is, any ARRAY, BAG, LIST or SET Instance that satisfies the SizeConstraints
;;; (if any), whose members are of the specified member type or some specialization
;;; of it, is an instance of the AGGREGATEType.   
;;; It follows that any ARRAY, BAG, LIST or SET type whose instances are necessarily
;;; instances of the AGGREGATEType is a specialization.</p>
;;; <note>See 9.5.3.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |AGGREGATEType| |Core| (|GeneralizedType|)
  (
   ;; <p>represents a lower-bound constraint on aggregate values conforming to
   ;; the AGGREGATE type.  
   ;; If the lower-bound constraint is present, the number of members of the
   ;; aggregate value shall be greater than or equal to this value.  
   ;; If the lower-bound is not present or evaluates to zero, there is no constraint.
   ;;  
   ;; Unless the lower-bound specified for the AGGREGATIONType is an explicit
   ;; '0', this constraint shall appear.</p>
   ;; <note>See 9.5.3.2 of ISO 10303-11:2004.</note>
   (|lower-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between an AGGREGATE Type and the specification
   ;; for the data type of the members of its instances.  If the specification
   ;; is an InstantiableType, the member-type of conforming aggregation types
   ;; is required to be exactly that data type.  If the specification is a GeneralizedType,
   ;; the member-type of the conforming aggregation types must conform to it.</p>
   ;; <note>See 9.5.3.1 of ISO 10303-11:2004.</note>
   (|member-type| :RANGE |ParameterType| :MULTIPLICITY (1 1))
   
   ;; <p>represents an upper-bound constraint on aggregate values conforming
   ;; to the AGGREGATE type.  
   ;; If the upper-bound constraint is present and does not evaluate to indeterminate
   ;; ('?'), the number of members of the aggregate value shall be less than
   ;; or equal to this value.  
   ;; If the upper-bound is not present or evaluates to indeterminate, there
   ;; is no constraint.  
   ;; Unless the upper-bound specified for the AGGREGATE type is an explicit
   ;; '?', this constraint shall appear.</p>
   ;; <note>See 9.5.3.3 of ISO 10303-11:2004.</note>
   (|upper-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>a constraint requiring its two operands to be equal as sets.  Each operand
;;; can be a single Extent or a union of Extents.</p>
;;; <note>See 9.2.5.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ANDConstraint| |Rules| (|SubtypeConstraint|)
  ())

;;; <p>an AggregationType representing all EXPRESS ARRAY data types.</p>
(mofi:def-mm-class-e |ARRAYType| |Core| (|AggregationType|)
  (
   ;; <p>represents the relationship between the ARRAYType and the upper bound
   ;; on the Integer index-range of each value of the ARRAYType.</p>
   ;; <note>See 8.2.1 and 15.11 of ISO 10303-11:2004.</note>
   (|hi-index| :RANGE |ArrayBound| :MULTIPLICITY (1 1))
   
   ;; <p>True if the member type is declared to be OPTIONAL in the syntactic
   ;; designation for the ARRAYType; False otherwise.  When isOptional is True,
   ;; any instance of the ARRAYType is permitted to have members whose value
   ;; is unspecified ('?').</p>
   ;; <note>See 8.2.1 of ISO 10303-11:2004.</note>
   (|isOptional| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the ARRAYType and the lower bound
   ;; on the Integer index-range of each value of the ARRAYType.</p>
   ;; <note>See 8.2.1 and 15.17 of ISO 10303-11:2004.</note>
   (|lo-index| :RANGE |ArrayBound| :MULTIPLICITY (1 1))
   ))

;;; <p>an AggregateValue, representing a value of an EXPRESS ARRAY data type:
;;; a set of pairs of the form (index value, domain value) where the index
;;; value is selected from a finite range of integers, and each such value
;;; occurs in exactly one pair, and the domain value is an instance of the
;;; member-type of the ARRAY.</p>
(mofi:def-mm-class-e |ARRAYValue| |Instances| (|AggregateValue|)
  (
   ;; <p>represents the relationship between an ArrayValue and each of its distinct
   ;; slots for member values.</p>
   (|member-slot| :RANGE |ArrayMember| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the relationship between the ARRAYValue and the ARRAYTypes
   ;; of which it is an instance.</p>
   (|of-type| :RANGE |ARRAYType| :MULTIPLICITY (1 -1))
   ))

;;; <p>represents the substitution of the actual parameter instance for the
;;; formal parameter and, where required, the substitution of the data type
;;; of the actual parameter for the GeneralizedType of the formal parameter
;;; and any derivatives.</p>
;;; <note>See 12.8 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ActualParameter| |Expressions| ()
  (
   ;; <p>represents the actual parameter value that results from the Expression.</p>
   ;; <note>See 12.8 of ISO 10303-11:2004.</note>
   (|actual-value| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the formal parameter to which the ParameterBinding applies.</p>
   ;; <note>See 12.8 of ISO 10303-11:2004.</note>
   (|formal-parameter| :RANGE |Parameter| :MULTIPLICITY (1 1))
   
   ;; <p>represents the position in which the ActualParameter occurs in the sequence
   ;; associated with the FunctionCall (used to associate the ActualParameter
   ;; with a formal parameter).</p>
   ;; <note>See 12.8 of ISO 10303-11:2004.</note>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>specification of an actual data type by reference to (a component of)
;;; the data type of the actual parameter that corresponds to a formal parameter
;;; of the Algorithm. 
;;; It is denoted in EXPRESS by the type_label on a generalized_type. 
;;; An ActualType is uniquely identified within an Algorithm scope by its label
;;; and the Parameter to which it refers, denoted by the .source relationship.</p>
;;; <note>See 9.5.3.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ActualType| |Algorithms| (|LocalElement|)
  (
   ;; <p>the .id value for the ActualType.  
   ;; It represents the type_label on the GeneralizedType (ActualType.refers-to)
   ;; that corresponds to the actual data type in the Parameter to which ActualType.source
   ;; refers.  
   ;; The namespace of the ScopedId is the Algorithm: The type_label uniquely
   ;; identifies the ActualType within the context of the Algorithm (definition).
   ;; </p>
   ;; <note>See 9.5.3.4 of ISO 10303-11:2004.</note>
   (|label| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the ActualType specification and
   ;; the Algorithm in which it occurs, and therefore the Algorithm which is
   ;; the namespace for its .label. </p>
   (|namespace| :RANGE |Algorithm| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an ActualType and the GeneralizedType
   ;; that is the component of the formal-parameter-type of the .source Parameter
   ;; to which the actual type corresponds.</p>
   (|refers-to| :RANGE |GeneralizedType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an ActualType and the Parameter
   ;; whose formal parameter type defines the label.  
   ;; The first (by .position) Parameter whose formal parameter type contains
   ;; the label defines the label.  
   ;; The corresponding component of the data type of the actual parameter is
   ;; used to define the actual data type that corresponds to the ActualType.</p>
   ;; <note>See 9.5.3.4 of ISO 10303-11:2004.</note>
   (|source| :RANGE |Parameter| :MULTIPLICITY (1 1))
   ))

;;; <p>a constraint that requires type compatibility between the .required-type
;;; ActualType and the (component of the) actual data type of the actual parameter
;;; that corresponds to the occurrence of the .refers-to GeneralizedType in
;;; the formal-parameter-type of the .matching Parameter.
;;; It is denoted in EXPRESS by the type_label on the generalized_type in the
;;; formal parameter type.  
;;; The ActualTypeConstraint refers to one pair of Parameters whose formal
;;; parameter types contain the same type_label.
;;; If the formal parameter types of additional Parameters contain the same
;;; type_label, each such occurrence constitutes a distinct ActualTypeConstraint.
;;;  
;;; The .matching Parameter and the type_label (.label) uniquely identify the
;;; ActualTypeConstraint in the context of the Algorithm definition.</p>
;;; <note>See 9.5.3.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ActualTypeConstraint| |Algorithms| ()
  (
   ;; <p>represents the relationship between an ActualTypeConstraint and the
   ;; Algorithm to which it applies.</p>
   (|for-function| :RANGE |Algorithm| :MULTIPLICITY (1 1))  ;; POD added back this slot (was in 060301)

   ;; <p>the type_label on a generalized_type that denotes the requirement for
   ;; identity of the actual types corresponding to the generalized_type with
   ;; this label. 
   ;; In effect, it names the constraint.  </p>
   ;; <note>See 9.5.3.4 of ISO 10303-11:2004.</note>
   (|label| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the ActualTypeConstraint and the
   ;; ActualType whose corresponding actual data type is required to be type-compatible
   ;; with the .required-type ActualType.</p>
   (|matching-type| :RANGE |ActualType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the ActualTypeConstraint and the
   ;; ActualType that the .matching-type is required to match. </p>
   (|required-type| :RANGE |ActualType| :MULTIPLICITY (1 1))
   ))

;;; <p>an IndexOperation that returns the value of a specified member of a
;;; given AggregateValue.  
;;; .base-value evaluates to the AggregateValue.  
;;; .index-value evaluates to the "position" of the member to be extracted.
;;;  
;;; The interpretation of the .index-value depends on the kind of AggregateValue
;;; (Indexed, Ordered, Unordered).</p>
;;; <note>See 12.6.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |AggregateIndex| |Expressions| (|IndexOperation|)
  (
   ;; <p>represents the (Integer) index value designating the member whose value
   ;; is to be extracted.  
   ;; The interpretation of the index value depends on the kind of AggregateValue.</p>
   ;; <note>See 12.6.1 of ISO 10303-11:2004.</note>
   (|index-value| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   ))

;;; <p>represents the EXPRESS "aggregate initializer".   It produces a value
;;; of type AGGREGATE OF GENERIC, by binding a sequence of member values to
;;; positions in the generic aggregate value. </p></p>
;;; <note>See 12.9 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |AggregateInitializer| |Expressions| (|FullExpression|)
  (
   ;; <p>represents the relationship between the AggregateInitializer and the
   ;; set of MemberBindings it comprises.</p>
   ;; <note>See 12.9 of ISO 10303-11:2004.</note>
   (|bindings| :RANGE |MemberBinding| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the aggregate value that results from the aggregate initializer.
   ;;  
   ;; If the AggregateInitializer expression can be evaluated without regard
   ;; to any actual population ("compile time"), this value shall be present,
   ;; but not otherwise.</p>
   ;; <note>See 12.9 of ISO 10303-11:2004.</note>
   (|result-value| :RANGE |GenericAggregate| :MULTIPLICITY (0 -1))
   ))

;;; <p>a ConcreteValue that is composite, consisting of a collection of Instances
;;; from a given member DataType.</p>
(mofi:def-mm-class-e |AggregateValue| |Instances| (|ConcreteValue|)
  (
   ;; <p>represents the relationship between the AggregateValue and the AggregationTypes
   ;; of which it is an instance.</p>
   (|of-type| :RANGE |AggregationType| :MULTIPLICITY (1 -1))
   ))

;;; <p>an AnonymousType representing an EXPRESS "aggregation type", whose instances
;;; are collections of instances of a "member type": ARRAY, BAG, LIST, SET.</p>
;;; <note>See 8.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |AggregationType| |Core| (|AnonymousType|)
  (
   ;; <p>True if the members of a given instance of the type are required to
   ;; be distinct; else False.  
   ;; isUnique is always True for a SET type, always False for a BAG type, and
   ;; True for LIST and ARRAY types if and only if the UNIQUE keyword is present
   ;; in the type designation</p>
   ;; <note>See 8.2 of ISO 10303-11:2004.</note>
   (|isUnique| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the appearance of a lower-bound constraint in syntactic designation
   ;; for the aggregation type.  
   ;; Refines InstantiableType.constraints.  
   ;; For this purpose the appearance of an explicit zero ('0') value may be
   ;; considered to represent no lower-bound constraint; and the lower-bound
   ;; relationship need not appear.  
   ;; (The appearance of a lower-bound expression that may evaluate to zero shall
   ;; always be represented by a lower-bound relationship.)</p>
   ;; <note>See 8.2.x of ISO 10303-11:2004.</note>
   (|lower-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship of an AggregationType to the data type of
   ;; its components (members).</p>
   (|member-type| :RANGE |InstantiableType| :MULTIPLICITY (1 1))
   
   ;; <p>Specifies the structure of the AggregationType: indexed (ARRAY), ordered
   ;; (LIST), unordered (BAG, SET).</p>
   (|ordering| :RANGE |OrderingKind| :MULTIPLICITY (1 1))
   
   ;; <p>represents the appearance of an upper-bound constraint in the syntactic
   ;; designation for the aggregation type.  
   ;; Refines InstantiableType.constraints.  
   ;; For this purpose the appearance of an explicit indeterminate value ('?')
   ;; is considered to represent no upper-bound constraint, and shall not be
   ;; represented by an upper-bound relationship.  
   ;; (The appearance of an upper-bound expression that may evaluate to '?' shall
   ;; be represented by an upper-bound relationship.)</p>
   ;; <note>See 8.2.x of ISO 10303-11:2004.</note>
   (|upper-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>a CommonElement that represents an operation or process that transforms
;;; information.  Every Algorithm is either a Procedure or a Function.  Every
;;; Algorithm is also an AlgorithmScope, in that it may define CommonElements
;;; and local ModelElements.</p>
;;; <note>See 9.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Algorithm| |Algorithms| (|AlgorithmScope| |CommonElement|)
  ((|actual-types| :RANGE |ActualType| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between a (conceptual) Algorithm and the
   ;; implementation specification represented by the FunctionBody</p>
   ;; <note>See 9.5 of ISO 10303-11:2004.</note>
   (|body| :RANGE |FunctionBody| :MULTIPLICITY (1 1) :XMI-HIDDEN t) ; POD added xmi-hidden
   
   ;; <p>represents the relationship between an Algorithm and its formal Parameters.</p>
   ;; <note>See 9.5.3 of ISO 10303-11:2004.</note>
   (|formal-parameters| :RANGE |Parameter| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an Algorithm and the set of ActualTypeConstraints
   ;; that apply to its formal parameters.</p>
   (|type-constraints| :RANGE |ActualTypeConstraint| :MULTIPLICITY (0 -1))
   (|variables| :RANGE |Variable| :MULTIPLICITY (0 -1))
   ))

;;; <p>A LocalScope that can be the namespace of CommonElements.</p>
(mofi:def-mm-class-e |AlgorithmScope| |Core| (|LocalScope|)
  (
   ;; <p>represents the relationship between an AlgorithmScope and the CommonElements
   ;; that are defined in it.  
   ;; This is a refinement of the (abstract) Scope->named-elements relationship.</p>
   ;; <note>See clause 10 of ISO 10303-11:2004.</note>
   (|common-elements| :RANGE |CommonElement| :MULTIPLICITY (0 -1))
   ))

;;; <p>represents any InstantiableType that is not a NamedType.</p>
(mofi:def-mm-class-e |AnonymousType| |Core| (|ConcreteType|)
  (
   ;; <p>represents the relationship of an AnonymousType to an AnonymousType
   ;; of which it is a "specialization", as specified in Part 11 clause 9.2.7.
   ;;  
   ;; Unlike the specialization for defined data types, these relationships are
   ;; true subtypes: the domain of the "specialization" is a subset of the domain
   ;; of AnonymousType and has the same interpretation.</p>
   (|specializes| :RANGE |AnonymousType| :MULTIPLICITY (0 -1))
   ))

;;; <p>represents a bound on the index domain of an ARRAY data type .</p>
;;; <note>See 8.2.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ArrayBound| |Core| ()
  (
   ;; <p>the integer value of the bound, when it can be determined "by inspection"
   ;; of the bound expression.</p>
   ;; <note>See 8.2.1 of ISO 10303-11:2004.</note>
   (|bound| :RANGE |Integer| :MULTIPLICITY (0 1))
   
   ;; <p>the Expression that defines the ArrayBound.</p>
   ;; <note>See 8.2.1 of ISO 10303-11:2004.</note>
   (|bound-expression| :RANGE |Expression| :MULTIPLICITY (1 1))
   ))

;;; <p>Represents a single element of an ARRAYValue seen as a relation.  It
;;; maps one index-value to one value of the base data type (the "member" value).
;;;  In the case of an ARRAY OF OPTIONAL, the member-value need not be present.</p>
(mofi:def-mm-class-e |ArrayMember| |Instances| ()
  (
   ;; <p>represents the index value to which the ArrayMember corresponds. 
   ;; In a given ARRAYValue, there is exactly one ArrayMember that corresponds
   ;; to each index value.</p>
   (|index| :RANGE |Integer| :MULTIPLICITY (1 1))
   
   ;; <p>for a given ARRAYValue, represents the relationship between an index
   ;; value (represented by an ArrayMember) and the Instance value that is the
   ;; image of that index value in the base type. </p>
   (|member-value| :RANGE |Instance| :MULTIPLICITY (0 1))
   ))

;;; <p>represents an EXPRESS attribute, i.e. a model of a property of an entity
;;; instance</p>
;;; <note>See 9.2.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Attribute| |Core| (|TypeElement|)
  (
   ;; <p>represents the required DataType for all values of that Attribute in
   ;; all instances of the EntityType.  The DataType is required to be an InstantiableType
   ;; unless isAbstract is True for the EntityType.</p>
   ;; <note>See 9.2.1 of ISO 10303-11:2004.</note>
   (|attribute-type| :RANGE |ParameterType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship of an Attribute to the SingleEntityType
   ;; for which it was originally declared.</p>
   (|of-entity| :RANGE |SingleEntityType| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the position of the attribute declaration in the sequence
   ;; of attribute declarations in the entity declaration.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>represents the assignment of a specific value to one Attribute in the
;;; group that comprises the PartialEntityType.</p>
;;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |AttributeBinding| |Expressions| ()
  (
   ;; <p>represents the explicit attribute to which the AttributeBinding assigns
   ;; a value.  Position is used to identify the attribute.</p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|attribute| :RANGE |ExplicitAttribute| :MULTIPLICITY (1 1))
   
   ;; <p>represents the value to be assigned to the explicit attribute by the
   ;; AttributeBinding, as the result of the Expression.</p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|attribute-value| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the position of the AttributeBinding in the constructor (and
   ;; thus the association with the explicit attribute).</p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the AttributeBinding and the AttributeValue
   ;; in which the attribute-value (expression) is bound to the Attribute.  
   ;; The AttributeValue is an .attribute-of a unique SingleEntityValue.
   ;; When the PartialEntityConstructor (expression) is evaluated, the PartialEntityValue
   ;; equivalent to that SingleEntityValue is the result of the expression. 
   ;; If the expression can be evaluated without regard to any actual population
   ;; ("compile time"), this value shall be present, but not otherwise.</p>
   (|to-value| :RANGE |AttributeValue| :MULTIPLICITY (0 -1))
   ))

;;; <p>a Selector expression that returns the value of a given Attribute of
;;; a given entity instance</p>
;;; <note>See 12.7.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |AttributeRef| |Expressions| (|Selector|)
  (
   ;; <p>Represents the identifier that is the content of the reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the AttributeReference and the Attribute
   ;; to which it refers.</p>
   (|refers-to| :RANGE |Attribute| :MULTIPLICITY (1 1))
   ))

;;; <p>represents the assignment of a value to a given Attribute of the EntityType
;;; corresponding to the SingleEntityValue.</p>
(mofi:def-mm-class-e |AttributeValue| |Instances| ()
  (
   ;; <p>represents the value assigned to the Attribute by the AttributeValue.
   ;;  If the Attribute is declared OPTIONAL, it is possible that no value is
   ;; assigned.</p>
   (|actual-value| :RANGE |Instance| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between the AttributeValue assignment and
   ;; the ExplicitAttribute to which it assigns a value.</p>
   (|attribute| :RANGE |ExplicitAttribute| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an AttributeValue and the SingleEntityValue
   ;; in which it occurs.</p>
   (|attribute-of| :RANGE |SingleEntityValue| :MULTIPLICITY (1 1))
   ))

;;; <p>an AggregationType representing all EXPRESS BAG data types</p>
;;; <note>See 8.2.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |BAGType| |Core| (|AggregationType|)
  ())

;;; <p>an AggregateValue, representing a value of an EXPRESS BAG data type:
;;; a collection of instances of the member-type of the BAG, in which a given
;;; instance can appear more than once.</p>
(mofi:def-mm-class-e |BAGValue| |Instances| (|AggregateValue|)
  (
   ;; <p>represents the relationship between a BagValue and each of its distinct
   ;; member values.  
   ;; Each distinct member value is represented by a BagMember (slot) that counts
   ;; its occurrences in the bag.</p>
   (|member-slot| :RANGE |BagMember| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the BAGValue and the BAGTypes of
   ;; which it is an instance.</p>
   (|of-type| :RANGE |BAGType| :MULTIPLICITY (1 -1))
   ))

;;; <p>Represents the relationship between a BAGValue and one value of the
;;; base data type (the "member" value).  It has a 'count' attribute that represents
;;; the number of times the given member-value occurs in the BAGValue.</p>
(mofi:def-mm-class-e |BagMember| |Instances| ()
  (
   ;; <p>represents the relationship between a BagMember and the number of occurrences
   ;; of the member-value that it represents, i.e. the number of occurrences
   ;; of that member-value in the bag. </p>
   (|count| :RANGE |Integer| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a BagMember and the Instance that
   ;; it includes, one or more times, in the BAGValue.</p>
   (|member-value| :RANGE |Instance| :MULTIPLICITY (1 1))
   ))

;;; <p>An IndexOperation that returns a substring of one or more bits from
;;; a BINARY value.  
;;; .base-value is the BINARY value.  
;;; .first-bit designates the position of the first bit to be extracted.  
;;; .last-bit designates the position of the last bit to be extracted.  
;;; .last-bit has no value if only one bit is to be extracted.</p>
;;; <note>See clause 12.3.1. of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |BinaryIndex| |Expressions| (|IndexOperation|)
  (
   ;; <p>represents the (postive integer) value that designates the position
   ;; of the first bit to be extracted.</p>
   (|first-bit| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the (postive integer) value that designates the position
   ;; of the last bit to be extracted.  
   ;; .last-bit has no value if only one bit is to be extracted.</p>
   (|last-bit| :RANGE |FullExpression| :MULTIPLICITY (0 1))
   ))

;;; <p>an Operation representing the result of a well-defined mathematical
;;; operation or character manipulation on two Expression operands, which are
;;; distinguished.  
;;; An instance of BinaryOperation represents a usage of a value of BinaryOperator
;;; with a specific left and right operand.</p>
;;; <note>See clause 12 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |BinaryOperation| |Expressions| (|Operation|)
  (
   ;; <p>represents the operand Expression that produces one input to a BinaryOperation,
   ;; distinguished (if needed) as the "left" operand in the definition of the
   ;; operation</p>
   ;; <note>See clause 12 of ISO 10303-11:2004.</note>
   (|left-operand| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the conceptual operation that is actually being performed
   ;; by the BinaryOperation.</p>
   ;; <note>See ISO 10303-11.2:2004, clause 12.</note>
   (|operator| :RANGE |BinaryOperator| :MULTIPLICITY (1 1))
   
   ;; <p>represents the operand Expression that produces one input to a BinaryOperation,
   ;; distinguished (if needed) as the "right" operand in the definition of the
   ;; operation.</p>
   ;; <note>See clause 12 of ISO 10303-11:2004.</note>
   (|right-operand| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   ))

;;; <p>Conceptual EXPRESS language element representing the interpretation
;;; of a binary operation symbol in the context of the operand datatypes. 
;;; Instances of this class are distinct operations, such as number-addition,
;;; set-union, string-compare-equal, etc.  
;;; Some BinaryOperators are denoted by "built-in functions" in EXPRESS syntax.</p>
;;; <note>See ISO 10303-11.2:2004 clause 12 and some elements of clause 15.</note>
#| POD hmmm...?
(mofi:def-mm-class-e |BinaryOperator| |Expressions| ()
  (
   ;; <p>Returns true if both operands are true, unknown if both are unknown,
   ;; and false if either is false. </p>
   (AND :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the arithmetic sum of two NUMBER operands.</p>
   (|Add| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the BagValue resulting from adding one to the count of occurrences
   ;; of the value of the second operand in the first operand, which must be
   ;; a BagValue. </p>
   (|BagAdd| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the BagValue resulting from subtracting one from the count of
   ;; occurrences of the value of the second operand in the first operand, which
   ;; must be a BagValue.  If the first operand contains no occurrences of the
   ;; value of the second operand, returns the value of the first operand.</p>
   (|BagRemove| :RANGE NIL :MULTIPLICITY (NIL NIL))
   (|BagUnion| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the BinaryValue whose bits are the bits of the value of the
   ;; first operand, which must be a BinaryValue, in that order, followed by
   ;; the bits of the value of the second operand, which must be a BinaryValue,
   ;; in that order. </p>
   (|BinaryAppend| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two INTEGER operands, returns the integral part of the quotient
   ;; of dividing the value of the first by the value of the second.</p>
   (DIV :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two SET operands with a common member type, returns the SET value
   ;; containing all members of the first operand except for those that are also
   ;; members of the second operand.  
   ;; For two BAG operands with a common member type, returns the BAG value in
   ;; which the number of occurrences of each value of the member type is the
   ;; number of its occurrences in the first operand minus the number of its
   ;; occurences in the second operand, but not less than zero. </p>
   (|Difference| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two NUMBER operands, returns the quotient of dividing the value
   ;; of the first by the value of the second. .</p>
   (|Divide| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two operands that are PartialEntityValues, returns the PartialEntityValue
   ;; that contains all of the SingleEntityValues that were present in either
   ;; operand. 
   ;; This operation is referred to in EXPRESS as the "complex entity constructor"
   ;; (||).</p>
   ;; <note>See ISO 10303-11:2004 clause 12.10</note>
   (|EntityConstructor| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>If both operands are of a common data type and that data type is an
   ;; entity data type, returns false if the value of any attribute of the first
   ;; operand is NotEqual to (or EntityValueNotEqual to) the value of that attribute
   ;; of the second operand, else true.  
   ;; If both operands are of a common data type and that data type is an aggregation
   ;; type whose members are entity instances, returns false if the operands
   ;; are of different sizes, or if for any of the corresponding members of the
   ;; two operands, the value of any attribute of the member of the first operand
   ;; is NotEqual to (or EntityValueNotEqual to) the value of that attribute
   ;; of the member of the second operand, else true.  
   ;; If the common data type is anything else, this operator is equivalent to
   ;; Equal.</p>
   (|EntityValueEqual| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>If both operands are of a common data type and that data type is an
   ;; entity data type, returns true if the value of any attribute of the first
   ;; operand is NotEqual to (or EntityValueNotEqual to) the value of that attribute
   ;; of the second operand, else false.  
   ;; If both operands are of a common data type and that data type is an aggregation
   ;; type whose members are entity instances, returns true if the operands are
   ;; of different sizes, or if for any of the corresponding members of the two
   ;; operands, the value of any attribute of the member of the first operand
   ;; is NotEqual to (or EntityValueNotEqual to) the value of that attribute
   ;; of the member of the second operand, else false.  
   ;; If the common data type is anything else, this operator is equivalent to
   ;; NotEqual.</p>
   (|EntityValueNotEqual| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Definition: Returns true if both operands are of a common data type
   ;; and equal in value, as defined for that type, else false.  
   ;; For the definition of "equal in value", see ISO 10303-11:2004 clause 12.2.1.
   ;; .</p>
   (|Equal| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two NUMBER operands, returns the the value of the first raised to
   ;; the power specified by the value of the second. </p>
   (|Exponent| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if both operands are of a common data type and the value
   ;; of the first operand is greater than the value of the second operand, as
   ;; defined for that type, else false.  
   ;; For the definition of "is greater than", see ISO 10303-11:2004 clause 12.2.1.</p>
   (|Greater| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if the value of the first operand is Equal to the value
   ;; of any member of the second operand (which must be an AggregateValue);
   ;; else false.  If the first operand is an EntityInstance, "is Equal to" is
   ;; interpreted as "is InstanceEqual to". </p>
   (IN :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>If both operands are of a common data type and that data type is an
   ;; entity data type, returns true if both operands refer to the same individual,
   ;; else false.  
   ;; If both operands are of a common data type and that data type is an aggregation
   ;; type whose members are entity instances, returns false if the operands
   ;; are of different sizes, or if any of the corresponding members of the two
   ;; operands refer to different individuals, else true.  
   ;; If the common data type is anything else, this operator is equivalent to
   ;; Equal.</p>
   (|InstanceEqual| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>If both operands are of a common data type and that data type is an
   ;; entity data type, returns true if the operands refer to distinct individuals,
   ;; else false.  
   ;; If both operands are of a common data type and that data type is an aggregation
   ;; type whose members are entity instances, returns true if the operands are
   ;; of different sizes, or if any of the corresponding members of the two operands
   ;; refer to different individuals, else false.  
   ;; If the common data type is anything else, this operator is equivalent to
   ;; NotEqual.</p>
   (|InstanceNotEqual| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two SET operands with a common member type, returns the mathematical
   ;; intersection of the two sets. 
   ;; For two BAG operands with a common member type, returns the BAG value in
   ;; which the number of occurrences of each value of the member type is the
   ;; smaller of the number of its occurrences in the two operands.</p>
   (|Intersection| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if both operands are StringValues and the value of the
   ;; first operand is a match for the pattern that is the value of the second
   ;; operand.  
   ;; For the interpretation of the pattern, see ISO 10303-11:2004 clause 12.2.5.
   ;; </p>
   (LIKE :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if both operands are of a common data type and the value
   ;; of the first operand is less than the value of the second operand, as defined
   ;; for that type, else false.  
   ;; For the definition of "is less than ", see ISO 10303-11:2004 clause 12.2.1.
   ;; </p>
   (|Less| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the ListValue whose first member is the value of the second
   ;; operand and whose subsequent members are the members of the value of the
   ;; first operand, which must be a ListValue, in that order.</p>
   (|ListAddFirst| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the ListValue whose members are the members of the value of
   ;; the first operand, which must be a ListValue, in that order, followed by
   ;; the value of the second operand. .</p>
   (|ListAddLast| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the ListValue whose members are the members of the value of
   ;; the first operand, which must be a ListValue, in that order, followed by
   ;; the members of the value of the second operand, which must be a ListValue,
   ;; in that order.</p>
   (|ListAppend| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two INTEGER operands, returns the remainder of dividing the value
   ;; of the first by the value of the second.</p>
   (MOD :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the arithmetic product of two NUMBER operands.</p>
   (|Multiply| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>If the value of the first operand is Indeterminate (?), returns the
   ;; value of the second operand; else returns the value of the first operand.
   ;; </p> 
   ;; <note>See ISO 10303-11:2004 clause 15.18.</note>
   (NVL :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if both operands are of a common data type and unequal
   ;; in value, as defined for that type, else false.  
   ;; For the definition of "equal in value", see ISO 10303-11:2004 clause 12.2.1.</p>
   (|NotEqual| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if both operands are of a common data type and the value
   ;; of the first operand is less than or equal to the value of the second operand,
   ;; as defined for that type, else false.  
   ;; For the definition of "is less than or equal to", see ISO 10303-11:2004
   ;; clause 12.2.1.</p>
   (|NotGreater| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if both operands are of a common data type and the value
   ;; of the first operand is greater than or equal to the value of the second
   ;; operand, as defined for that type, else false.  
   ;; For the definition of "is greater than or equal to", see ISO 10303-11:2004
   ;; clause 12.2.1. </p>
   (|NotLess| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if either operand is true, unknown if both are unknown,
   ;; and false if both are false. </p>
   (OR :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the SetValue that is the union of the value of the first operand,
   ;; which must be a SetValue, with the SetValue comprising exactly one member
   ;; equal (or InstanceEqual) to the value of the second operand.</p>
   (|SetAdd| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two SET operands with a common member type, returns the mathematical
   ;; union of the two sets.</p>
   (|SetUnion| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the StringValue whose characters are the characters of the value
   ;; of the first operand, which must be a StringValue, in that order, followed
   ;; by the characters of the value of the second operand, which must be a StringValue,
   ;; in that order. </p>
   (|StringAppend| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if every member of the value of the first operand (which
   ;; must be an AggregateValue) is IN the value of the second operand (which
   ;; must be an AggregateValue); else false. .</p>
   (|Subset| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For two NUMBER operands, returns the result of subtracting the value
   ;; of the second from the value of the first. .</p>
   (|Subtract| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if the value of the first operand is Equal to the value
   ;; of any member of the second operand (which must be an AggregateValue);
   ;; else false.  
   ;; If the first operand is an EntityInstance, "is Equal to" is interpreted
   ;; as "is EntityValueEqual to".</p>
   ;; <note>See ISO 10303-11:2004 clause 15.28.</note>
   (|ValueIn| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns true if one operand is true and one is false, unknown if either
   ;; is unknown, and false otherwise.</p>
   (XOR :RANGE NIL :MULTIPLICITY (NIL NIL))
   ))
|#

;;; <p>a SimpleType representing all EXPRESS BINARY data types, which are distinguished
;;; by different LengthConstraints.  By definition, every EXPRESS BINARY type
;;; with a LengthConstraint is different from every other BINARY data type.
;;;  (They may be compatible with others, but not the same.)  The only instance
;;; of BINARYType with no LengthConstraint is the EXPRESS data type BINARY.</p>
;;; <note>See 8.1.7 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |BinaryType| |Core| (|SimpleType|)
  (
   ;; <p>represents a constraint on the length (in bits) of the values in the
   ;; domain of the BINARY data type.  
   ;; Refines InstantiableType.constraints.</p>
   ;; <note>See 8.1.7 of ISO 10303-11:2004.</note>
   (|binary-length-constraint| :RANGE |LengthConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>an AggregateValue, representing a value of an EXPRESS BAG data type:
;;; a collection of instances of the member-type of the BAG, in which a given
;;; instance can appear more than once.</p>
(mofi:def-mm-class-e |BinaryValue| |Instances| (|SimpleValue|)
  ())

;;; <p>MOF metatype for logical values.</p>
(mofi:def-mm-class-e |Boolean| |Core| ()
  ())

;;; <p>a SimpleValue,  a value of the EXPRESS data type BOOLEAN: TRUE, FALSE</p>
(mofi:def-mm-class-e |BooleanValue| |Instances| (|LogicalValue|)
  ())

;;; <p>an Operation representing the conversion of the operand to a specific
;;; data type (InstantiableType).  
;;; This operation is implicit in a number of EXPRESS expressions, notably:<br>
;;; - in converting between a defined data type and its fundamental type (on
;;; which the operations are defined), and <br>
;;; - in converting an EntityValue to an EntityInstance of the corresponding
;;; EntityType.<br>
;;; In most cases, the Coercion does not change the "value" of the operand;
;;; rather the Coercion maps the value to the corresponding value of the related
;;; data type.</p>
;;; <note>See clause 12 of ISO 10303-11:2004, and the proposed revision to
;;; clause 12.10.</note>
(mofi:def-mm-class-e |Coercion| |Expressions| (|Operation|)
  (
   ;; <p>represents the Expression whose result is to be converted to the target-type
   ;; by the Coercion operation.</p>
   (|operand| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the data type to which the operand of the Coercion is to
   ;; be converted.</p>
   (|target-type| :RANGE |InstantiableType| :MULTIPLICITY (1 1))
   ))

;;; <p>a SchemaElement that can be defined in either a Schema or a LocalScope,
;;; and has (or may have) a unique identifier within that Scope.  
;;; This is an artifact of the declaration and namespace rules for the EXPRESS
;;; language.  
;;; NamedTypes, Algorithms, Constants, and "SupertypeRules" can be defined
;;; at the Schema level or within Algorithms and GlobalRules (AlgorithmScopes).
;;;  
;;; Every CommonElement has a Scope.  The Scope is either a SchemaScope or
;;; an AlgorithmScope.</p>
(mofi:def-mm-class-e |CommonElement| |Core| (|SchemaElement|)
  (
   ;; <p>represents the relationship between a CommonElement that is defined
   ;; in an AlgorithmScope and the scope in which it is defined; 
   ;; also, the scope (set of model elements) in which the id of the CommonElement
   ;; refers to that CommonElement.</p>
   ;; <note>See Clause 10 of ISO 10303-11:2004.</note>
   (|local-scope| :RANGE |AlgorithmScope| :MULTIPLICITY (0 1))
   ))

;;; <p>represents any InstantiableType that is not an EntityType</p>
;;; <note>See 9.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ConcreteType| |Core| (|InstantiableType|)
  ())

;;; <p>represents a data item, an Instance that is an item of information that
;;; has an explicit data representation conveying its meaning.</p>
(mofi:def-mm-class-e |ConcreteValue| |Instances| (|Instance|)
  ())

;;; <p>a CommonElement denoting a single instance value throughout each of
;;; its life cycles.</p>
;;; <note>Note: "Constant" is a reserved word in EXPRESS; if this metamodel
;;; is converted to EXPRESS, this class must be renamed.</note>
;;; <note>See clause 9.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Constant| |Instances| (|CommonElement|)
  (
   ;; <p>represents the value resulting from evaluating the value-expression.
   ;; This value may only be computable for a given population, or it may require
   ;; computational capabilities a given agent does not have.</p>
   (|actual-value| :RANGE |Instance| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between the Constant and the DataType of
   ;; the Instance denoted by the Constant.</p>
   (|data-type| :RANGE |InstantiableType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the Expression that specifies the value of the Constant for
   ;; a given lifetime.</p>
   (|value-expression| :RANGE |Expression| :MULTIPLICITY (1 1))
   ))

;;; <p>a Reference Expression that returns the (current) value of a given Constant.
;;;  
;;; The .id attribute refers to an identifier for a Constant defined in, or
;;; interfaced into, the schema.</p>
;;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
;;; <note>Note: A reference to an EXPRESS "Built-in Constant" is considered
;;; to be a Literal, not a ConstantRef.</note>
(mofi:def-mm-class-e |ConstantRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the identifier that is the content of the Reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the Constant referred to by a ConstantRef.</p>
   ;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
   (|refers-to| :RANGE |Constant| :MULTIPLICITY (1 1))
   ))

;;; <p>an ExpressionType that represents all the data type notions that can
;;; be declared for objects and properties in EXPRESS.  Syntactically called
;;; parameter_type, it includes InstantiableTypes and GeneralizedTypes (which
;;; represent conformance rules for InstantiableTypes).  It excludes PartialEntityTypes,
;;; which are only classifiers for intermediate results.</p>
;;; <note>See clause 8 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |DataType| |Core| ()
  ())

;;; <p>a NamedType representing an EXPRESS defined data type, a type declared
;;; by a type_declaration.</p>
;;; <note>See 8.3.2 and 9.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |DefinedType| |Core| (|NamedType| |ConcreteType|)
  ())

;;; <p>represents an EXPRESS DERIVE attribute = a property whose value can
;;; be determined from other attributes and relationships of the entity instance.</p>
;;; <note>See 9.2.1.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |DerivedAttribute| |Core| (|Attribute|)
  (
   ;; <p>the Expression that specifies how to determine the value of the DerivedAttribute
   ;; from the values of other Attributes.</p>
   ;; <note>See 9.2.1.2 of ISO 10303-11:2004.</note>
   (|derivation| :RANGE |Expression| :MULTIPLICITY (1 1))
   ))

;;; <p>represents a constraint on the allowable values of an EXPRESS data type.
;;;  
;;; This concept does not appear explicitly in the EXPRESS language.  
;;; Some DomainConstraints are explicit DomainRules (WHERE rules); 
;;; others, such as SizeConstrraints and LengthConstraints, are stated in the
;;; EXPRESS syntax for the data type.</p>
(mofi:def-mm-class-e |DomainConstraint| |Core| ()
  (
   ;; <p>represents the relationship between the domain constraint and a Boolean
   ;; expression that can be evaluated to determine if it holds.</p>
   (|asserts| :RANGE |Expression| :MULTIPLICITY (1 1))
   
   ;; <p>a dependency -- represents the relationship between the DomainConstraint
   ;; and the data type whose values it constrains</p>
   (|domain| :RANGE |InstantiableType| :MULTIPLICITY (1 1))
   ))

;;; <p>a role representing the behavior of the entity instances that is designated
;;; the "domain" of the relationship</p>
(mofi:def-mm-class-e |DomainRole| |Core| (|Role|)
  (
   ;; <p>represents the (single) entity data type common to all instances that
   ;; play the Domain Role.  
   ;; Derivation: .domain = .in-relationship.range.domain-view.of-entity.</p>
   (|domain| :RANGE |EntityType| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the "complete" identifier for the Role.
   ;; The identifier for the DomainRole is derived from the identifier for the
   ;; InverseAttribute, when present, including the Identifier value and the
   ;; associated EntityType identifier.  
   ;; When there is no InverseAttribute, .id has no proper value, but the DomainRole
   ;; may be identified by the pseudo-identifier: UsedIn.<RangeRole.id>, 
   ;; where <RangeRole.id> is the identifier for the RangeRole in the Relationship.</p>
   (|id| :RANGE |ScopedId| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between a Domain Role and the (unique) Relationship
   ;; in which it is defined</p>
   (|in-relationship| :RANGE |Relationship| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a domain-role and the inverse attributes
   ;; of the range entities that model it.
   ;; Different subtypes of the primary "range" entity data type can define different
   ;; views of (and constraints on) the domain role.  
   ;; The "range" entity has an inverse attribute that defines the "domain" role
   ;; (the role of the other entity).</p>
   (|range-view| :RANGE |InverseAttribute| :MULTIPLICITY (0 1))
   ))

;;; <p>represents a DomainConstraint that is stated as an EXPRESS domain rule
;;; in a WHERE clause in the type_declaration or the entity declaration.  
;;; In a type_declaration, it is a Boolean expression in terms of SELF that
;;; limits the allowable values in the domain of the data type.  
;;; In an entity_declaration, it is a Boolean expression that constrains the
;;; values of one or more attributes (or other relationships) of the entity
;;; data type.</p>
;;; <note>Note:  Part 11 permits the evaluation of a DomainRule which evaluates
;;; to indeterminate ('?') and requires that to be treated as satisfied.  
;;; The most common case is the evaluation of an expression involving an OPTIONAL
;;; attribute.  
;;; Languages like OCL and OWL require the possibly indeterminate values to
;;; be protected by an EXISTS operation,  
;;; So translation of the EXPRESS DomainRule may require the rule to be prefixed
;;; with IF EXISTS(expression) THEN ...</note>
;;; <note>See clauses 9.1 and 9.2.2.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |DomainRule| |Core| (|TypeElement| |DomainConstraint|)
  (
   ;; <p>represents the relationship of the DomainRule to the NamedType that
   ;; is the domain of values to which it applies</p>
   (|domain| :RANGE |NamedType| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the position of the Domain Rule in the list of rules following
   ;; the WHERE keyword in the entity/type declaration.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>a TaggedInstance that represents an EXPRESS entity instance -- an instance
;;; of an entity data type, a view of an object that incorporates those properties
;;; and relationships that are significant to some particular purpose(s).
;;; The EntityInstance is distinct from the EntityValue -- a collection of
;;; information about the object that represents those properties and relationships.</p>
;;; <note>See clause 5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |EntityInstance| |Instances| (|TypedInstance|)
  (
   ;; <p>inherited from Instance, represents the relationship between an EntityInstance
   ;; and the Populations that contain it.</p>
   ;(|appears-in-population| :RANGE |Population| :MULTIPLICITY (1 -1)) ; POD implicit
   
   ;; <p>represents a nominal identifier for an EntityInstance that distinguishes
   ;; it from other EntityInstances. 
   ;; The nature of this identifier is not defined in EXPRESS, but it is stated
   ;; that this identifier is not necessarily constructed from any group of modeled
   ;; attribute values.  
   ;; Each EntityName is unique within a Population, but the actual namespace
   ;; of an EntityName is not specified in Part 11.</p>
   ;; <note>See clause 5 of ISO 10303-11:2004.</note>
   (|id| :RANGE |EntityName| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an EntityInstance and each of the
   ;; EntityType classifiers it satisfies.</p>
   (|instance-of| :RANGE |EntityType| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the relationship between the EntityInstance and the EntityValue
   ;; that describes the current state of the Instance (in terms of its modeled
   ;; properties) at any given time. </p>
   (|state| :RANGE |EntityValue| :MULTIPLICITY (1 1))
   ))

;;; <p>represents the unique underlying identity of an entity instance, expressed
;;; as some kind of identifier.  
;;; The nature of this identifier is not defined in EXPRESS, but it is stated
;;; that this identifier is not necessarily constructed from any group of modeled
;;; attribute values.  
;;; Each EntityName is unique within a Population, but the actual namespace
;;; of an EntityName is not specified in Part 11.</p>
;;; <note>See clause 5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |EntityName| |Instances| ()
  ())

;;; <p>a NamedType representing an EXPRESS entity data type, a type declared
;;; by an entity_declaration.</p>
;;; <note>See 9.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |EntityType| |Core| (|NamedType|)
  (
   ;; <p>represents the relationship between an EntityType and the declared Attributes
   ;; of that EntityType, including those in the entity declaration and those
   ;; inherited from supertypes.</p>
   ;; <note>See 9.2 of ISO 10303-11:2004.</note>
   (|attributes| :RANGE |Attribute| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an EntityType and the declared Attributes
   ;; of that EntityType, including those in the entity declaration and those
   ;; inherited from supertypes.</p>
   ;; <note>See 9.2 of ISO 10303-11:2004.</note>
   ;; (|attributes| :RANGE |InvertibleAttribute| :MULTIPLICITY (0 -1)) POD implicit
   
   ;; <p>represents the relationship between the EntityType and the SingleEntityType
   ;; that is derived from it.</p>
   (|declares| :RANGE |SingleEntityType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an EntityType and its extent (the
   ;; set of corresponding EntityInstances) in a given Population. </p>
   (|extension| :RANGE |Extent| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an EntityType (classifier) and the
   ;; EntityInstances that satisfy it.</p>
   (|instances| :RANGE |EntityInstance| :MULTIPLICITY (0 -1))
   
   ;; <p>True if the EXPRESS entity data type is declared ABSTRACT in its orginal
   ;; declaration, either as ABSTRACT entity or as ABSTRACT SUPERTYPE; False
   ;; otherwise.  
   ;; The entity data type can also/later be declared "abstract" in a SUBTYPE_CONSTRAINT,
   ;; e.g. in an interfacing Schema, but that is taken as a constraint on the
   ;; usage of the EntityType in that context.</p>
   ;; <note>See 9.2.4 and 9.2.5.1 of ISO 10303-11:2004.</note>
   (|isAbstract| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship betwen an entity type and the domain roles
   ;; that its instances play.  
   ;; For each explicit attribute of the EntityType such that .attribute-type
   ;; is another EntityType, this EntityType plays the corresponding DomainRole,
   ;; i.e..the Role specified by ExplicitAttribute.models-range.in-relationship.domain.
   ;; The EntityInstance is considered to play the DomainRole once for each member
   ;; of an Attribute whose data type is an AggregationType.</p>
   (|plays-domain-role| :RANGE |DomainRole| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship betwen an entity type and the range roles
   ;; that its instances play.  
   ;; For each occurrence of the EntityType as the attribute-type of an explicit
   ;; attribute, i.e. EntityType\ParameterType.role, the EntityType plays the
   ;; corresponding RangeRole.</p>
   (|plays-range-role| :RANGE |RangeRole| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an EntityType and the Roles its
   ;; Instances can play.  
   ;; This relationship is an abstraction of plays-domain-role and plays-range-role.</p>
   (|plays-role| :RANGE |Role| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the EntityType and any attribute
   ;; Redeclarations that appear in its declaration.</p>
   ;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
   (|redeclarations| :RANGE |Redeclaration| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship of an entity data type to its immediate
   ;; supertypes -- those entity data types from whose common domain the instances
   ;; of the EntityType are drawn.  
   ;; For compatibility with the interpretation of other features of EXPRESS,
   ;; this relationship extends only to those EntityTypes that are "immediate
   ;; supertypes", i.e. those explicitly declared in the SUBTYPE OF clause for
   ;; this EntityType.</p>
   ;; <note>See 9.2.3 of ISO 10303-11:2004.</note>
   (|subtype-of| :RANGE |EntityType| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an EntityType and the local uniqueness
   ;; rules that constrain the values of attributes of that EntityType</p>
   ;; <note>See 9.2.2.1 of ISO 10303-11:2004.</note>
   (|unique-rules| :RANGE |UniqueRule| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the EntityType and the InvertibleAttributes
   ;; (of other EntityTypes) that establish relationships to it.</p>
   (|used-in| :RANGE |InvertibleAttribute| :MULTIPLICITY (0 -1))
   ))

;;; <p>A PartialEntityValue that completely describes an Instance of some EntityType(s)</p>
(mofi:def-mm-class-e |EntityValue| |Instances| (|PartialEntityValue|)
  (
   ;; <p>represents the EntityType(s) whose complete modeled description comprises
   ;; a set of Attributes that is contained in the EntityValue.  
   ;; The complete modeled description of an EntityType is a set of SingleEntityTypes,
   ;; and the EntityValue contains SingleEntityValues corresponding to each of
   ;; them.</p>
   (|corresponds to| :RANGE |EntityType| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the EntityInstances, if any, whose current state is described
   ;; by the EntityValue.  
   ;; This direction of the association is only significant when the EntityValue
   ;; is used as the means of identification of a particular EntityInstance.</p>
   (|describes| :RANGE |EntityInstance| :MULTIPLICITY (0 -1))
   ))

;;; <p>a Reference Expression that returns an EnumerationItem (value)</p>
;;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |EnumItemRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the identifier that is the content of the reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the EnumerationItem value referred to by an EnumItemRef.
   ;;  
   ;; This relationship is modeled as implicit, because it specializes Expression.evaluation</p>
   ;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
   (|refers-to| :RANGE |EnumerationItem| :MULTIPLICITY (1 1))
   ))

;;; <p>a ConcreteValue representing a named value of an EnumerationType. 
;;; An EnumerationItem is also a TypedInstance, because the corresponding EnumerationType
;;; has an Identifier.  
;;; An EnumerationItem is also a TypeElement, in that the scope of its identifier
;;; is the EnumerationType.</p>
;;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |EnumerationItem| |Instances| (|TypedInstance| |ConcreteValue| |TypeElement|)
  (
   ;; <p>represents the relationship between an EnumerationItem and the EnumerationType
   ;; whose declaration defines the item.</p>
   (|declared-in| :RANGE |EnumerationType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an EnumerationItem and the EnumerationTypes
   ;; of which it is a value.
   ;; An EnumerationItem is a value of every EnumerationType that is related
   ;; by extension to the type that declares it.  
   ;; This relationship can be derived recursively from the sequence of .base
   ;; relationships beginning with the .declared-in EnumerationType, 
   ;; and from the sequence of .extension relationships of that EnumerationType.</p>
   ;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
   (|of-type| :RANGE |EnumerationType| :MULTIPLICITY (1 -1))
   
   ;; <p>Represents the position of the Enumeration Item in the list of items
   ;; in the type_declaration that defines the EnumerationItem.
   ;; That is, .position relates to the .declared-in EnumerationType.  
   ;; When the number of values of .of-type (the types of which this EnumerationItem
   ;; is a value) is exactly 1, the position defines an ordering on the values
   ;; of the EnumerationType.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>a DefinedType representing an EXPRESS defined data type whose underlying_type
;;; is a ENUMERATION data type.</p>
;;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |EnumerationType| |Core| (|DefinedType|)
  (
   ;; <p>represents the relationship of an extended EnumerationType to the EnumerationType
   ;; it is BASED ON.  
   ;; The domain of the extended type includes all of the values of the base
   ;; type and all the values defined in the extension.</p>
   ;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
   (|base| :RANGE |EnumerationType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship of an EnumerationType to the EnumerationItems
   ;; that are declared in its type_declaration.
   ;; For extended enumeration types, this is distinct from the .values relationship,
   ;; which captures all of the valid values of the type.</p>
   ;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
   (|declared-items| :RANGE |EnumerationItem| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship of an EXTENSIBLE EnumerationType to the
   ;; EnumerationTypes that are BASED ON it. 
   ;; Each extension type may add additional values to the domain, and these
   ;; are considered to be values of the base type for all uses within the schema
   ;; containing the extension.</p>
   ;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
   (|extension| :RANGE |EnumerationType| :MULTIPLICITY (0 -1))
   
   ;; <p>True if the EnumerationType can have additional values in a schema that
   ;; interfaces it; False if not.</p>
   ;; <p>In the context schema for a population, the final set of possible values
   ;; is known.  But the set given in the defining schema may be incomplete and
   ;; be extended by other EnumerationTypes for which this is the base.</p>
   ;; <note>See 8.4.1 of ISO 10303-11:2004.</note>
   (|isExtensible| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an EnumerationType and the EnumerationItems
   ;; that are valid values of the type.  
   ;; An EnumerationItem is a value of every EnumerationType that is related
   ;; by extension to the type that declares it.  
   ;; This relationship can be derived recursively as the union of the values
   ;; of the .declared-items attribute for the EnumerationType, 
   ;; for each EnumerationType in the sequence of .base relationships from the
   ;; EnumerationType, 
   ;; and from all the extensions of the EnumerationType.</p>
   ;; <note>See clause 8.4.1 of ISO 10303-11:2004.</note>
   (|values| :RANGE |EnumerationItem| :MULTIPLICITY (0 -1))
   ))

;;; <p>represents an EXPRESS "explicit" attribute, a model of a property of
;;; an entity instance that is not, in general, derived from other properties
;;; of that instance or other entity instances.</p>
;;; <note>See 9.2.1.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ExplicitAttribute| |Core| (|Attribute|)
  (
   ;; <p>This is the Attribute.attribute-type relationship as inherited by ExplicitAttributes.</p>
   ;;(|attribute-type| :RANGE |ParameterType| :MULTIPLICITY (1 1))  ; pod implicit
   
   ;; <p>True if the entity instance is permitted to have no specified value
   ;; for this attribute; False if a value for this attribute is required.</p>
   ;; <note>See 9.2.1.1 of ISO 10303-11:2004.</note>
   (|isOptional| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Attribute of the EntityType
   ;; and its value in a given EntityInstance.</p>
   (|state-in-instance| :RANGE |AttributeValue| :MULTIPLICITY (0 -1))
   ))

;;; <p>Represents any EXPRESS language text, including both unparsed text and
;;; specific syntactic elements. </p>
;;; <note>See clause 7 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ExpressText| |Core| ()
  ())

;;; <p>In general, an Expression is the representation of an Instance by a
;;; set of computational operations that will produce that Instance when performed
;;; in the context in which the Expression occurs.  
;;; An Expression is always evaluated in a context which determines the assignment
;;; of Instances to model elements (e.g., Variables, Attributes, etc.) that
;;; appear in the Expression.  
;;; The Instance produced by the same Expression may vary from context to context.
;;;  
;;; The Instance produced is said to be the value, or the evaluation, of the
;;; Expression. </p>
(mofi:def-mm-class-e |Expression| |Core| ()
  (
   ;; <p>represents the relationship between an Expression and the DataType of
   ;; its result.</p>
   (|data-type| :RANGE |DataType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the Instance (value) that results from evaluating the Expression.
   ;; Since the same Expression can be evaluated in more than one "situation",
   ;; i.e. different values for the operands, the result in each situation may
   ;; be a different Instance.</p>
   (|evaluation| :RANGE |Instance| :MULTIPLICITY (0 -1))
   ))

;;; <p>the collection of all Instances in a given Population that satisfy the
;;; specified EntityType.
;;; That is, Extent is the SetValue that is the intersection of EntityType.instances
;;; and  Population.composition</p>
;;; <note>See 9.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Extent| |Rules| (|SETValue|)
  (
   ;; <p>represents the relationship between an EntityType and the GlobalRules
   ;; that constrain it.</p>
   ;; <note>See 9.6 of ISO 10303-11:2004.</note>
   (|constraint-rules| :RANGE |GlobalRule| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an EntityType and the SubtypeConstraints
   ;; that involve it.</p>
   ;; <note>See 9.2.5 of ISO 10303-11:2004.</note>
   (|constraints| :RANGE |SubtypeConstraint| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an Extent (within a Population)
   ;; and the EntityInstances it contains.
   ;; Extent is a SetValue and Extent.content is just the relationship between
   ;; that SetValue and its members.</p>
   (|content| :RANGE |EntityInstance| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an Extent and the EntityType to
   ;; which it corresponds.</p>
   ;; <note>See 9.6 of ISO 10303-11:2004.</note>
   (|for-type| :RANGE |EntityType| :MULTIPLICITY (1 1))
   
   ;; <p>the identifier for the EntityType, used as a name for the Extent within
   ;; the body of the Rule.</p>
   ;; <note>See 9.6 of ISO 10303-11:2004.</note>
   (|id| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an Extent and the Population from
   ;; which the Set of instances is drawn.</p>
   ;; <note>See 9.6 of ISO 10303-11:2004.</note>
   (|within-population| :RANGE |Population| :MULTIPLICITY (1 1))
   ))

;;; <p>a Reference denoting the extent of a NamedType (almost always an entity
;;; data type), that is, the set of instances of that data type that appear
;;; in the population. 
;;; This type of Reference is only permitted in an Expression that states a
;;; Rule.</p>
;;; <note>See 9.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ExtentRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the identifier that is the content of the reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Extent Reference and the NamedType
   ;; to which the .id value refers.  
   ;; The value returned is the Extent of that NamedType within the (current)
   ;; Population.</p>
   (|refers-to| :RANGE |NamedType| :MULTIPLICITY (1 1))
   ))

;;; <p>an abstract subclass of Expression representing an Expression as an
;;; interpreted collection of operations.</p>
(mofi:def-mm-class-e |FullExpression| |Expressions| (|Expression|)
  ())

;;; <p>an Algorithm that returns a single Instance and can appear in an Expression.</p>
;;; <note>Note: "Function" is a reserved word in EXPRESS; if this metamodel
;;; is converted to EXPRESS, this class must be renamed.</note>
;;; <note>See 9.5.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Function| |Algorithms| (|Algorithm|)
  (
   ;; <p>represents the relationship between a Function and its FunctionResult.</p>
   ;; <note>See 9.5.1 of ISO 10303-11:2004.</note>
   (|result| :RANGE |FunctionResult| :MULTIPLICITY (1 1))
   ))

;;; <p>the definition of an Algorithm as a sequence of actions to be performed.</p>
;;; <note>See 9.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |FunctionBody| |Algorithms| ()
  (
   ;; <p>represents the relationship between a FunctionBody and the Algorithm
   ;; for which it specifies an implementation.
   (|implements| :RANGE |Algorithm| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the FunctionBody and the Statements
   ;; of which it consists.</p>
   (|statements| :RANGE |Statement| :MULTIPLICITY (0 -1))
   ))

;;; <p>an Expression that represents the instance resulting from the invocation
;;; of a Function with zero or more Expression operands called "actual parameters".</p>
;;; <note>See 12.8 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |FunctionCall| |Expressions| (|FullExpression|)
  (
   ;; <p>represents the relationship between a FunctionCall and the specifications
   ;; for the values of its actual parameters.</p>
   (|actual-parameters| :RANGE |ActualParameter| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the FunctionCall and the formal
   ;; definition of the Function invoked.</p>
   ;; <note>See 12.8 of ISO 10303-11:2004.</note>
   (|invokes-function| :RANGE |Function| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the FunctionCall and the formal
   ;; definition of the FunctionResult, which describes the instance that results
   ;; from the FunctionCall.</p>
   ;; <note>See 12.8 of ISO 10303-11:2004.</note>
   (|returns-result| :RANGE |FunctionResult| :MULTIPLICITY (1 1))
   ))

;;; <p>the formal description of the result Instance that is returned by the
;;; invocation of a Function.</p>
;;; <note>See 9.5.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |FunctionResult| |Algorithms| ()
  (
   ;; <p>represents the relationship between the FunctionResult and an ActualType
   ;; that identifies the actual parameter data type from which the data type
   ;; of the FunctionResult is derived.
   ;; If the FunctionResult is declared to have a GeneralizedType, it has an
   ;; ActualType instead of a fixed InstantiableType.</p>
   ;; <note>See 9.5.4 of ISO 10303-11:2004.</note>
   (|actual-type| :RANGE |ActualType| :MULTIPLICITY (0 1))
   
   ;; <p>represents the actual data type of the FunctionResult.
   ;; In any given invocation, the data type of the FunctionResult is an InstantiableType.
   ;; If the data type of the FunctionResult is specified as an InstantiableType,
   ;; it is fixed for all invocations. 
   ;; If the data type of the FunctionResult is specified as a GeneralizedType,
   ;; the actual data type varies from invocation to invocation, according  to
   ;; the data type of an actual parameter.</p>
   ;; <note>See 9.5.1 of ISO 10303-11:2004.</note>
   (|result-type| :RANGE |InstantiableType| :MULTIPLICITY (0 1))
   ))

;;; <p>represents a GeneralAggregationType whose structure is an ARRAY.  
;;; The hi-index and lo-index values of a conforming ARRAYInstance are required
;;; to be equal to the values given for the GeneralARRAYType.</p>
;;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GeneralARRAYType| |Core| (|GeneralAggregationType|)
  (
   ;; <p>The hi-index value of a conforming ARRAY data type is required to be
   ;; equal to the hi-index value, if any, for the GeneralARRAYType.</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|hi-index| :RANGE |ArrayBound| :MULTIPLICITY (0 1))
   
   ;; <p>Represents ...</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|isOptional| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>The lo-index value of a conforming ARRAY data type is required to be
   ;; equal to the lo-index value, if any, for the GeneralARRAYType.</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|lo-index| :RANGE |ArrayBound| :MULTIPLICITY (0 1))
   ))

;;; <p>represents a GeneralizedType whose instances are AggregateValues with
;;; a specific structure (ARRAY, BAG, LIST or SET), but whose member-types
;;; are specializations of some specified GeneralizedType.  
;;; That is, a GeneralAggregationType is an aggregation data type whose member-type
;;; is specified to be a GeneralizedType; 
;;; while an (Instantiable) AggregationType is an aggregation data type whose
;;; member-type is specified to be an InstantiableType. </p>
;;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GeneralAggregationType| |Core| (|GeneralizedType|)
  (
   ;; <p>True if the members of a given instance of the type are required to
   ;; be distinct; else False.  
   ;; isUnique is always True for a GeneralSETType, always False for a GeneralBAGType,
   ;; and True for a GeneralLISTType or a GeneralARRAYType if and only if the
   ;; UNIQUE keyword is present in the type designation</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|isUnique| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents a lower-bound constraint on aggregate values conforming to
   ;; the GeneralAggregationType.  
   ;; If the lower-bound constraint is present, the number of members of the
   ;; aggregate value shall be greater than or equal to this value.  
   ;; If the lower-bound is not present or evaluates to zero, there is no constraint.
   ;;  
   ;; Unless the lower-bound specified on the GeneralAggregationType is an explicit
   ;; '0', this constraint shall appear.    
   ;; For a GeneralArrayType, the implicit SizeConstraints should not actually
   ;; appear.</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|lower-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between a GeneralAggregationType and the
   ;; conformance specification for the member-type.</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|member-type| :RANGE |GeneralizedType| :MULTIPLICITY (1 1))
   
   ;; <p>Specifies the structure of the GeneralAggregationType: indexed (ARRAY),
   ;; ordered (LIST), unordered (BAG, SET).</p>
   (|ordering| :RANGE |OrderingKind| :MULTIPLICITY (1 1))
   
   ;; <p>represents an upper-bound constraint on aggregate values conforming
   ;; to the GeneralAggregationType.  
   ;; If the upper-bound constraint is present and does not evaluate to indeterminate
   ;; ('?'), the number of members of the aggregate value shall be less than
   ;; or equal to this value.  
   ;; If the upper-bound is not present or evaluates to indeterminate, there
   ;; is no constraint.  
   ;; Unless the upper-bound specified for the generalized aggregation type is
   ;; an explicit '?', this constraint shall appear.  
   ;; For a GeneralArrayType, the implicit SizeConstraints should not actually
   ;; appear.</p>
   ;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
   (|upper-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>represents a GeneralAggregationType whose structure is a BAG.</p>
;;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GeneralBAGType| |Core| (|GeneralAggregationType|)
  ())

;;; <p>represents a GeneralAggregationType whose structure is a LIST.</p>
;;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GeneralLISTType| |Core| (|GeneralAggregationType|)
  ())

;;; <p>represents a GeneralAggregationType whose structure is a SET.</p>
;;; <note>See 9.5.3.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GeneralSETType| |Core| (|GeneralAggregationType|)
  ())

;;; <p>an abstract classifier, representing those EXPRESS data types that are
;;; "abstract", in the sense that every actual instance is an instance of some
;;; InstantiableType(s).
;;; These types are only permitted as the data type of formal parameters and
;;; the data type of "abstract" Attributes of ABSTRACT EntityTypes.  
;;; GeneralizedType is a proper subclass of ParameterType that is disjoint
;;; with InstantiableType.</p>
(mofi:def-mm-class-e |GeneralizedType| |Core| (|ParameterType|)
  (
   ;; <p>relates the GeneralizedType to the ParameterType in which it occurs.
   ;;  
   ;; A GeneralizedType can be a ParameterType or be a component of another GeneralizedType.</p>
   ; (|occurs-in| :RANGE |ParameterType| :MULTIPLICITY (1 -1)) ; pod implicit
   ))

;;; <p>An AggregateValue representing the output of an AggregateInitializer.
;;;  
;;; It is interpreted as a LIST value whose member-type is GENERIC, but actually
;;; constrained to the common DataType of all the Expressions in the Initializer.
;;; It can be coerced to an ARRAY, BAG, SET or LIST value of the appropriate
;;; member-type, according to the context of its use.</p>
;;; <note>Note:  Certain GenericAggregate values have a syntactic parse as
;;; a LIST of instances, but no clear semantics as to data type;  this is a
;;; defect in Part 11.</note>
;;; <note>See 12.9 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GenericAggregate| |Instances| (|LISTValue|)
  ())

;;; <p>represents the EXPRESS generalized types GENERIC and GENERIC_ENTITY,
;;; and they are the only instances.  
;;; Every data type is a specialization of the GenericType GENERIC, and every
;;; Instance is an Instance of GENERIC.  
;;; Every entity data type is a specialization of the GenericType GENERIC_ENTITY.
;;; Every EntityInstance is an instance of GENERIC_ENTITY and every instance
;;; of GENERIC_ENTITY is an EntityInstance.</p>
;;; <note>See 9.5.3.2 and 9.5.3.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GenericType| |Core| (|GeneralizedType|)
  (
   ;; <p>represents the EXPRESS keyword that denotes the GenericType. </p>
   (|id| :RANGE |Keyword| :MULTIPLICITY (1 1))
   ))

;;; <p>a SchemaElement denoting a collection of NamedRules for the interaction
;;; of the Extents of one or more EntityTypes.  It corresponds to the RULE
;;; declaration in EXPRESS.  Every GlobalRule is also an AlgorithmScope and
;;; may define CommonElements and Variables.</p>
;;; <note>See 9.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GlobalRule| |Rules| (|SchemaElement| |AlgorithmScope|)
  (
   ;; <p>represents the relationship between a GlobalRule and the Extents of
   ;; the EntityTypes that it constrains</p>
   ;; <note>See 9.6 of ISO 10303-11:2004.</note>
   (|constrained-extents| :RANGE |Extent| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the relationship between the GlobalRule (container) and the
   ;; NamedRules it contains.
   ;; Since the GlobalRule also constitutes the scope of the id (if any) for
   ;; the NamedRule, this relationship is treated as a specialization of the
   ;; Scope.named-elements relationship.</p>
   (|contains-rules| :RANGE |NamedRule| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the inclusion of a FunctionBody that defines the values of
   ;; Variables that are local to the GlobalRule.
   ;; The supporting-body exists if and only if the GlobalRule defines one or
   ;; more local Variables.</p>
   (|supporting-body| :RANGE |FunctionBody| :MULTIPLICITY (0 1) :XMI-HIDDEN T) ; pod hidden
   (|variables| :RANGE |Variable| :MULTIPLICITY (0 -1))
   ))

;;; <p>a Selector that returns a PartialEntityValue consisting of the values
;;; of the Attributes of a given entity instance that constitute a given SingleEntityType.</p>
;;; <note>See 12.7.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |GroupRef| |Expressions| (|Selector|)
  (
   ;; <p>Represents the identifier that is the content of the reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the GroupReference and the SingleEntityType
   ;; (group of Attributes) to which it refers.</p>
   (|refers-to| :RANGE |SingleEntityType| :MULTIPLICITY (1 1))
   ))

;;; <p>EXPRESS language element used for naming NamedElements.</p>
;;; <note>See 7.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Identifier| |Core| ()
  ())

;;; <p>Represents the class containing only the "indeterminate" value (?),
;;; which represents "no value" or no meaningful value.  
;;; This value arises primarily as the evaluation of an Expression in which
;;; one of the operations "fails".
;;; Indeterminate is not clearly an instance of any data type, or of all data
;;; types.</p>
;;; <note>See 14.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Indeterminate| |Instances| (|Instance|)
  ())

;;; <p>a Reference Expression that denotes the Indeterminate value.</p>
;;; <note>See 14.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |IndeterminateRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the symbol '?' which denotes the Indeterminate value.</p>
   (|id| :RANGE |Keyword| :MULTIPLICITY (1 1))
   
   ;; <p>represents the fact that an IndeterminateRef (a literal '?') refers
   ;; to the Indeterminate value.  
   ;;  This relationship is modeled as implicit, because it specializes Expression.evaluation</p>
   (|refers-to| :RANGE |Indeterminate| :MULTIPLICITY (1 1))
   ))

;;; <p>an Expression that returns a value "extracted from" a given base value.</p>
(mofi:def-mm-class-e |IndexOperation| |Expressions| (|FullExpression|)
  (
   ;; <p>represents the base value from which the result value is to be extracted.
   ;;  
   ;; For an AggregateIndex, the base-value Expression must evaluate to an AggregateValue.
   ;;  
   ;; For a BinaryIndex, the base-value Expression must evaluate to a BINARY
   ;; value.  
   ;; For a StringIndex, the base-value Expression must evaluate to a STRING
   ;; Value.</p>
   (|base-value| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   ))

;;; <p>represents any real or conceptual object, information unit or data item.</p>
(mofi:def-mm-class-e |Instance| |Core| ()
  (
   ;; <p>represents the relationship between an Instance and the Populations
   ;; in which it appears.</p>
   (|appears-in-population| :RANGE |Population| :MULTIPLICITY (0 -1))
   
   ;; <p>Represents the relationship between an Instance and the DataTypes of
   ;; which it is a valid instance.  
   ;; This is the abstract relationship -- every subclass of Instance has the
   ;; of-type relationship to a specific class of DataTypes.</p>
   (|of-type| :RANGE |DataType| :MULTIPLICITY (1 -1))
   ))

;;; <p>an abstract classifier, encompassing all the data type notions that
;;; characterize objects and properties in EXPRESS.  InstantiableType is a
;;; proper subtype of DataType (which includes classifiers that represent conformance
;;; rules for InstantiableTypes).</p>
;;; <note>See 8.6.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |InstantiableType| |Core| (|ParameterType| |DataType|)
  (
   ;; <p>represents the association of DomainConstraints that restrict the value
   ;; domain of the InstantiableType</p>
   ;; <note>See 8.1.6, 8.1.7, 8.2, and 9.1  of ISO 10303-11:2004.</note>
   (|constraints| :RANGE |DomainConstraint| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the DefinedType and the data type
   ;; used to represent its values.  
   ;; The fundamental-type of a DefinedType is the fundamental-type of its underlying-type;
   ;; the fundamental-type of any other InstantiableType is the type itself.
   ;; </p>
   ;; <note>See 13.3.2 of ISO 10303-11:2004.</note>
   (|fundamental-type| :RANGE |InstantiableType| :MULTIPLICITY (1 1))
   ))

;;; <p>MOF metatype for numeric information.</p>
(mofi:def-mm-class-e |Integer| |Core| (|NumericType|) ; pod added inherit from SimpleType 
  ())

;;; <p>a SimpleValue,  a value of the EXPRESS data type INTEGER: any mathematical
;;; integer value.</p>
(mofi:def-mm-class-e |IntegerValue| |Instances| (|RealValue|)
  ())

;;; <p>represents the EXPRESS "interface" relationship (USE, REFERENCE) between
;;; an interfacing Schema and one SchemaElement that is defined in some other
;;; Schema.  
;;; It can be viewed as a "role" of the .refers-to SchemaElement in the interfacing
;;; schema.  
;;; Because a given schema can only inteface a given SchemaElement once, the
;;; combination (.interfacing-schema, .refers-to) uniquely identifies an InterfacedElement
;;; relationship.</p>
;;; <note>See clause 11 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |InterfacedElement| |Core| ()
  (
   ;; <p>the new Identifier for the .refers-to SchemaElement in the interfacing
   ;; schema.</p>
   ;; <note>See clause 11 of ISO 10303-11:2004.</note>
   (|interfacedId| :RANGE |ScopedId| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between the InterfacedElement and the Schema
   ;; in which it appears.  
   ;; If the InterfacedElement renames the .refers-to SchemaElement, the interfacing-schema
   ;; is the namespace for the .interfacedId.</p>
   (|interfacing-schema| :RANGE |Schema| :MULTIPLICITY (1 1))
   
   ;; <p>True if the interfacing statement is USE; False otherwise.  
   ;; isUSE can only be True if the interfaced (.refers-to) SchemaElement is
   ;; a NamedType.  
   ;; The interpretation of USE is that Instances of the interfaced NamedType
   ;; are permitted to be "independent entities" in a Population governed by
   ;; the interfacing Schema.  
   ;; When the interfacing statement is REFERENCE, Instances of that NamedType
   ;; exist only to fulfill some Attribute of an entity that is ultimately dependent
   ;; on an "independent entity".</p>
   ;; <note>See clause 11.1 of ISO 10303-11:2004.</note>
   (|isUSE| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the SchemaElement being imported (interfaced) into the interfacing
   ;; schema as the InterfacedElement.</p>
   (|refers-to| :RANGE |SchemaElement| :MULTIPLICITY (1 1))
   ))

;;; <p>represents an EXPRESS INVERSE attribute = a property of each instance
;;; of this entity data type that represents a relationship between it and
;;; instances of some other entity data type, created by an InvertibleAttribute
;;; of that entity data type.</p>
;;; <note>See 9.2.1.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |InverseAttribute| |Core| (|Attribute|)
  (
   ;; <p>represents the relationship of an inverse attribute of one entity data
   ;; type to the explicit attribute (InvertibleAttribute) of another entity
   ;; data type that models the Relationship from which the inverse attribute
   ;; is derived.</p>
   ;; <note>See 9.2.1.3 of ISO 10303-11:2004.</note>
   (|explicit| :RANGE |InvertibleAttribute| :MULTIPLICITY (1 1))
   
   ;; <p>True if the designated relationship between this instance and any given
   ;; instance can occur at most once; False if it can occur more than once.
   ;;  
   ;; (True if the INVERSE attribute is described as a SET; False if it is described
   ;; as a BAG.)  </p>
   ;; <note>See 9.2.1.3 of ISO 10303-11:2004.</note>
   (|isUnique| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between an Inverse Attribute and the domain-role
   ;; it defines.  
   ;; By extension (models-role.in-relationship), it models the relationship
   ;; of the inverse attribute to the Relationship it denotes.</p>
   (|models-role| :RANGE |DomainRole| :MULTIPLICITY (1 1))
   ))

;;; <p>An ExplicitAttribute whose attribute type is one of:<br>
;;; - an EntityType<br>
;;; - a Select-type whose select-list consists of EntityTypes<br>
;;; - an AggregationType whose member-type is either of the above</p>
;;; <note>See ISO 10303-11.2:2004 clause 9.2.1.3</note>
(mofi:def-mm-class-e |InvertibleAttribute| |Core| (|ExplicitAttribute|)
  (
   ;; <p>represents the relationship between an InvertibleAttribute and the Relatiionship
   ;; between EntityTypes that it models.</p>
   (|creates-relationship| :RANGE |Relationship| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship of an explicit attribute denoting a Relationship
   ;; to the inverse attribute of the range entity data type that models the
   ;; same Relationship.  
   ;; While the inverse is conceptually unique, EXPRESS allows it to be declared
   ;; differently in different subtypes of the original range entity.</p>
   ;; <note>See 9.2.1.3 of ISO 10303-11:2004.</note>
   (|inverse| :RANGE |InverseAttribute| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between an Explicit Attribute and the RangeRole
   ;; it defines.  
   ;; Note: An explicit attribute only defines a RangeRole (and thus a Relationship),
   ;; when its attribute-type is an EntityType or an AggregationType whose member-type
   ;; is an EntityType.
   ;; By extension (models-role.in-relationship), it models the relationship
   ;; of the explicit attribute to the Relationship it denotes.</p>
   (|models-role| :RANGE |RangeRole| :MULTIPLICITY (0 1))
   
   ;; <p>models the relationship between the InvertibleAttribute and the EntityTypes
   ;; that are, or are members of, its attribute-type.  
   ;; These EntityTypes are the 'range' of the Relationship with the "referencing"
   ;; entity that is created by the InvertibleAttribute.</p>
   (|range-type| :RANGE |EntityType| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the relationship between an Attribute and the "owner" EntityTypes
   ;; of which it is an attribute, including those that inherit it.</p>
   ;; <note>See 9.2 of ISO 10303-11:2004.</note>
   (|referencing-type| :RANGE |EntityType| :MULTIPLICITY (1 -1))
   ))

;;; <p>EXPRESS language element used for names of built-in data types.</p>
;;; <note>See 7.2.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Keyword| |Core| ()
  ())

;;; <p>an AggregationType representing all EXPRESS LIST data types</p>
;;; <note>See 8.2.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |LISTType| |Core| (|AggregationType|)
  ())

;;; <p>an AggregateValue, representing a value of an EXPRESS LIST data type:
;;; a sequence of instances of the member-type of the LIST.</p>
(mofi:def-mm-class-e |LISTValue| |Instances| (|AggregateValue|)
  (
   ;; <p>represents the relationship between a ListValue and each of its distinct
   ;; slots for member values.  
   ;; Each member-slot represents a position in the ListValue.</p>
   (|member-slot| :RANGE |ListMember| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the LISTValue and the LISTTypes
   ;; of which it is an instance.</p>
   (|of-type| :RANGE |LISTType| :MULTIPLICITY (1 -1))
   ))

;;; <p>represents any maximum-length or fixed-length constraint on the length
;;; of the values of a STRING or BINARY type.  
;;; A LengthConstraint is a DomainConstraint, considered to have an equivalent
;;; Boolean expression using the built-in Length() function.</p>
;;; <note>See 8.1.6 and 8.1.7 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |LengthConstraint| |Core| (|DomainConstraint|)
  (
   ;; <p>True if all values of the SimpleType are required to be of the same
   ;; length; False if the constraint specifies only the maximum length of the
   ;; values.</p>
   ;; <note>See 8.1.6 and 8.1.8 of ISO 10303-11:2004.</note>
   (|isFixed| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents a constant value specifying the required maximum/fixed length
   ;; of the STRING or BINARY value.  This attribute is present when the constraint
   ;; expression is a "constant".</p>
   ;; <note>See 8.1.6 and 8.1.9 of ISO 10303-11:2004.</note>
   (|maxLength| :RANGE |Integer| :MULTIPLICITY (0 1))
   ))

;;; <p>represents one position in a ListValue and the instance of the member-type
;;; in that position.</p>
(mofi:def-mm-class-e |ListMember| |Instances| ()
  (
   ;; <p>represents the relationship between a position in a LISTValue (represented
   ;; by a ListMember) and the Instance that appears in that position.</p>
   (|member-value| :RANGE |Instance| :MULTIPLICITY (1 1))
   
   ;; <p>the ordinal identifier for the position in the sequence.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>a Reference Expression that denotes a specific value of a SimpleType.</p>
;;; <note>See 7.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Literal| |Expressions| (|Referencer|)
  (
   ;; <p>the EXPRESS language text that denotes the SimpleValue.</p>
   ;; <note>See 7.5 of ISO 10303-11:2004.</note>
   (|id| :RANGE |ExpressText| :MULTIPLICITY (1 1))
   
   ;; <p>represents the SimpleValue to which the Literal refers. 
   ;; Every Literal refers to a SimpleValue in all cases; making it a SpecializedValue
   ;; requires a (implicit) Coercion. 
   ;; This relationship is modeled as implicit, because it specializes Expression.evaluation.</p>
   ;; <note>See 7.5 of ISO 10303-11:2004.</note>
   (|refers-to| :RANGE |SimpleValue| :MULTIPLICITY (1 1))
   ))

;;; <p>An abstract class, representing NamedElements whose scope is a LocalScope.
;;;  
;;; No LocalElement is defined in the Core package.</p>
(mofi:def-mm-class-e |LocalElement| |Core| (|NamedElement|)
  (
   ;; <p>the Scope in which the LocalElement is defined.  Unlike SchemaElements,
   ;; a LocalElement is instantiated only in the context of a particular "use"
   ;; or "invocation" of the Scope in which it is defined.  As a consequence,
   ;; a LocalElement can be instantiated more than once in interpreting a Population
   ;; under a given Schema, and each such instantiation has a "lifetime" corresponding
   ;; to that use/invocation</p>
   (|namespace| :RANGE |LocalScope| :MULTIPLICITY (1 1))
   ))

;;; <p>A Scope that is neither a Schema nor a NamedType.  
;;; Terms defined in a LocalScope are not visible at the Schema level.</p>
;;; <note>See Clause 10 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |LocalScope| |Core| (|Scope|)
  (
   ;; <p>represents the relationship between a LocalScope and the LocalElements
   ;; that are defined in it.  
   ;; (A LocalScope that is an AlgorithmScope may also be the scope of CommonElements.</p>
   ;; <note>Note:  This relationship is very much conceptual.  Not every kind
   ;; of LocalElement can be defined in every LocalScope.  
   ;; In fact, only Variables can be defined in every LocalScope.</note>
   ;; <note>See Clause 10.3 of ISO 10303-11:2004.</note>
   ;(|local-elements| :RANGE |LocalElement| :MULTIPLICITY (1 1)) ; pod implicit
   
   ;; <p>represents the relationship between the LocalScope and the set of Variables
   ;; that are defined within it.</p>
   (|variables| :RANGE |Variable| :MULTIPLICITY (0 -1))
   ))

;;; <p>a SimpleType representing the EXPRESS data types BOOLEAN and LOGICAL,
;;; which are the only instances of LOGICALType.</p>
;;; <note>See 8.1.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-primitive |LogicType| |Core| (|SimpleType|))

;;; <p>a SimpleValue,  a value of the EXPRESS data type LOGICAL: TRUE, UNKNOWN,
;;; FALSE.</p>
(mofi:def-mm-class-e |LogicalValue| |Instances| (|SimpleValue|)
  ())

;;; <p>represents the placement of a member value in a particular position
;;; in the GenericAggregate value resulting from the aggregate initializer.
;;;  
;;; Unless the member value has a repetition count, the member binding associates
;;; the .member-value with one .to-slot ListMember in the GenericAggregate.
;;;  
;;; If the member value has a repetition count (that is not a literal '1'),
;;; the MemberBinding associates the .member-value with one or more consecutive
;;; ListMembers in the GenericAggregate.  
;;; If the member value has a repetition count that cannot be evaluated without
;;; a given population (i.e. at "compile time"), the relationship between the
;;; MemberBinding and ListMembers is not specified.  
;;; When the AggregateInitializer contains any MemberBinding with such a repetition,
;;; the relationship between subsequent MemberBindings and ListMembers cannot
;;; be determined without a given population.</p>
;;; <note>See 12.9 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |MemberBinding| |Expressions| ()
  (
   ;; <p>represents the member value to be assigned to the MemberBinding position
   ;; in the aggregate value, as the result of the Expression.</p>
   ;; <note>See 12.9 of ISO 10303-11:2004.</note>
   (|member-value| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the ordinal position of the MemberBinding specification in
   ;; the AggregateInitializer.  
   ;; When no MemberBinding in the AggregateInitializer has a represented .repetition
   ;; value, MemberBinding.position and .to-slot.position will coincide.  
   ;; Otherwise, the relationship between the two .position values will depend
   ;; on the .repetition values, and may not be determinable without a given
   ;; Population. </p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the MemberBinding and an associated
   ;; RepeatCount, if any.  
   ;; If the repetition count for the .member-value is implicitly 1, or explicitly
   ;; a literal '1', this relationship shall not appear.  
   ;; In all other cases, this relationship shall appear.</p>
   (|repetition| :RANGE |RepeatCount| :MULTIPLICITY (0 1))
   
   ;; <p>represents the slot in the GenericAggregate value to which the MemberBinding
   ;; assigns the member-value.  
   ;; ListMember.position is used to identify the slot.
   ;; A MemberBinding with a repetition count can assign the same value to more
   ;; than one slot.
   ;; Each time the AggregateInitializer (expression) is evaluated, the resulting
   ;; GenericAggregate can be different, and the ListMember is a part of that
   ;; result.  
   ;; If the (entire) AggregateInitializer expression can be evaluated without
   ;; regard to any actual population ("compile time"), this relationship and
   ;; the ListMember shall be present, but not otherwise.</p>
   ;; <note>See 12.9 of ISO 10303-11:2004.</note>
   (|to-slot| :RANGE |ListMember| :MULTIPLICITY (0 -1))
   ))

;;; <p>A (complex) EntityInstance that is a valid instance of more than one
;;; EntityType and whose state includes more SingleEntityValues than are declared
;;; for, or inherited by, any named EntityType defined in the governing Schema.
;;; The subtype/supertype graph corresponding to such an EntityInstance has
;;; multiple "leaf" nodes.</p>
;;; <note>This concept appears in Part 11 only in 3.3.12, but it appears in
;;; ISO 10303-21:2002 as an "uncharacterized instance" whose representation
;;; requires the "external mapping".</note>
(mofi:def-mm-class-e |MultiLeafInstance| |Instances| (|EntityInstance|)
  ())

;;; <p>An abstract class representing a principal modeling concept of the EXPRESS
;;; language: an object that is defined in a model, has a notion of "lifetime",
;;; and has an identifier that refers to it in Schemas or in some nested Scope
;;; in a Schema.</p>  
;;; <note>Note:  Every NamedElement has an .id attribute whose value is a ScopedId.
;;;  
;;; Some NamedElements are not required to have identifiers, and some NamedElements
;;; can have additional identifiers.  
;;; The scope of each such identifier is the Scope in which the NamedElement
;;; is defined.</note>
(mofi:def-mm-class-e |NamedElement| |Core| ()
  (
   ;; <p>represents the relationship between a NamedElement and the Remarks,
   ;; if any, that constitute its in-schema documentation.  
   ;; If the Scope (.appears-in) of the Remark is, or is contained in, a different
   ;; Schema from the declaration of the NamedElement, the Remark only applies
   ;; to the NamedElement as-interfaced.</p>
   ;; <note>See 7.1.6.3 of ISO 10303-11:2004.</note>
   (|documentation| :RANGE |Remark| :MULTIPLICITY (0 -1))
   
   ;; <p>Represents the identifier that uniquely identifies the NamedElement
   ;; within the Scope that is the .namespace.  
   ;; Not all NamedElements are required to have identifiers.</p>
   ;; <note>See Clause 10 of ISO 10303-11:2004.</note>
   (|id| :RANGE |ScopedId| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between a NamedElement and the "scope" in
   ;; which it is defined, i.e. the set of model elements for which that name
   ;; refers to that NamedElement</p>
   ;; <note>See clause 10 of ISO 10303-11:2004.</note>
   (|namespace| :RANGE |Scope| :MULTIPLICITY (1 1))
   ))

;;; <p>a constraint requiring a given Boolean Expression involving the Extents
;;; of one or more EntityTypes to evaluate to True.  It corresponds to a domain
;;; rule contained in a Rule declaration in EXPRESS.</p>
;;; <note>See 9.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |NamedRule| |Rules| (|LocalElement|)
  (
   ;; <p>represents the fact that every NamedRule states a Boolean expression
   ;; that is required to be True for the Extents in a given Population.</p>
   ;; <note>See 9.6 of ISO 10303-11:2004.</note>
   (|asserted-expression| :RANGE |Expression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the NamedRule and the GlobalRule
   ;; that contains it.
   ;; This is a refinement of the NamedElement.namespace relationship to Scope.
   ;; In addition to being the namespace for the id of the NamedRule, the GlobalRule
   ;; identifies the EntityTypes to which the NamedRule applies 
   ;; (and whose Extents may be referred to in the asserted-expression) and may
   ;; define Variables that are used in the asserted-expression.</p>
   (|namespace| :RANGE |GlobalRule| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the lexical position of the NamedRule in the sequence of
   ;; NamedRules contained in the GlobalRule.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>a CommonElement that defines a new InstantiableType.</p>
;;; <note>See 8.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |NamedType| |Core| (|CommonElement| |InstantiableType| |Scope|)
  (
   ;; <p>a refinement of InstantiableType.constraints, represents the association
   ;; of DomainRules that restrict the domain of valid values of the NamedType</p>
   ;; <note>See 9.1  of ISO 10303-11:2004.</note>
   (|domain-rules| :RANGE |DomainRule| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the NamedType and a SelectType whose
   ;; domain includes it.</p>
   ;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
   (|instantiates| :RANGE |SelectType| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the NamedType and the TypeElements
   ;; that are defined in its scope.</p>
   (|named-elements| :RANGE |TypeElement| :MULTIPLICITY (0 -1))
   ))

;;; <p>a SimpleValue,  a value of the EXPRESS data type NUMBER: any numeric
;;; value with its mathematical interpretation.</p>
(mofi:def-mm-class-e |NumberValue| |Instances| (|SimpleValue|)
  ())

;;; <p>a SimpleType representing the EXPRESS data types NUMBER, INTEGER and
;;; all REAL data types.  NUMBER and INTEGER are instances of NUMBERType.</p>
;;; <note>See 8.1.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |NumericType| |Core| (|SimpleType|)
  ())

;;; <p>a constraint requiring all of its operands to be mutually exclusive.
;;;  Each operand can be a single Extent or a union of Extents.</p>
;;; <note>See 9.2.5.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ONEOFConstraint| |Rules| (|SubtypeConstraint|)
  ())

;;; <p>an abstract subclass of Expression; represents the result of a well-defined
;;; mathematical operation or character manipulation.</p>
;;; <note>See clause 12 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Operation| |Expressions| (|FullExpression|)
  ())

#| POD There is an ENUM of this type....
;;; <p>Values that characterize the logical structure of the collections represented
;;; by an AggregationType (or a GeneralAggregationType).</p>
(mofi:def-mm-class-e |OrderingKind| |Core| ()
  (
   ;; <p>Specifies that the structure of the AggregateValues is an ARRAY.
   ;; That is, the positions in the sequence are associated with specific (consecutive)
   ;; INTEGER index values.</p>
   (|indexed| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Specifies that the structure of the AggregateValues is a LIST.
   ;; That is, the position of each member-value in the sequence is significant
   ;; in interpreting the AggregateValue.</p>
   (|ordered| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Specifies that the structure of the AggregateValues is a BAG or SET.
   ;; That is, the position of each member-value in the sequence has no significance
   ;; in interpreting the AggregateValue.</p>
   (|unordered| :RANGE NIL :MULTIPLICITY (NIL NIL))
   ))
|#

;;; <p>the formal description of an operand of a Procedure or Function.</p>
;;; <note>See 9.5.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Parameter| |Algorithms| (|LocalElement|)
  (
   ;; <p>represents the Data Type specification for the formal parameter.  
   ;; It can specify an InstantiableType of which the actual parameter value
   ;; must be a valid Instance, or a GeneralizedType to which the InstantiableType
   ;; of the actual parameter must conform.</p>
   ;; <note>See 9.5.3 of ISO 10303-11:2004.</note>
   (|formal-parameter-type| :RANGE |ParameterType| :MULTIPLICITY (1 1))
   
   ;; <p>True if the Parameter is declared to be a "var" Parameter to the Procedure;
   ;; False otherwise.  
   ;; Var parameters are said to have copy-in/copy-out semantics.</p>
   ;; <note>See 9.5.2 of ISO 10303-11:2004.</note>
   (|inout| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Parameter and the Algorithm
   ;; of which it is a formal parameter, and therefore the Algorithm which is
   ;; the namespace for its .id. </p>
   (|namespace| :RANGE |Algorithm| :MULTIPLICITY (1 1))
   
   ;; <p>Represents ...</p>
   ;; <note>See 9.5.3 of ISO 10303-11:2004.</note>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>a Reference Expression that returns the value of a given actual Parameter.
;;; This kind of reference is only permitted within a FunctionBody.</p>
;;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |ParameterRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the identifier that is the content of the reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the formal Parameter to which the ParameterRef refers; the
   ;; value returned is that of the corresponding actual parameter.</p>
   ;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
   (|refers-to| :RANGE |Parameter| :MULTIPLICITY (1 1))
   ))

;;; <p>An abstract classification of Types that includes both the InstantiableTypes
;;; and the GeneralizedTypes.  
;;; That is, a ParameterType is any Type that is admissible as the declared
;;; type of a Parameter or an (abstract) ExplicitAttribute.</p>
;;; <note>See ISO 10303-11:2004 clause 8.6.2</note>
(mofi:def-mm-class-e |ParameterType| |Core| ()
  (
   ;; <p>relates a ParameterType to the GeneralizedTypes (with labels) that it
   ;; contains.</p>
   ; (|contains| :RANGE |GeneralizedType| :MULTIPLICITY (0 -1)) ; pod implicit
   
   ;; <p>This is the ParameterType.role relationship as it applies to ExplicitAttributes.</p>
   (|explicit-role| :RANGE |ExplicitAttribute| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the ParameterType and the roles
   ;; (attributes of entities) that its admissible values may play.</p>
   ;; <note>See 9.2.1 of ISO 10303-11:2004.</note>
   (|role| :RANGE |Attribute| :MULTIPLICITY (0 -1))
   ))

;;; <p>represents the EXPRESS "partial entity constructor" named for a 'single
;;; entity data type'.  It takes one actual parameter (AttributeBinding) for
;;; each ExplicitAttribute in the group of Attributes identified by the SingleEntityType,
;;; and binds the values to the ExplicitAttributes in order of their occurrence
;;; in the entity_declaration.  The result is a PartialEntityValue of the partial
;;; entity data type that consists of exactly that one single entity data type.
;;; </p>
;;; <note>See 9.2.6 of ISO 10303-11:2004 (revised by TC#1).</note>
(mofi:def-mm-class-e |PartialEntityConstructor| |Expressions| (|FullExpression|)
  (
   ;; <p>represents the relationship between the PartialEntityConstructor and
   ;; the SingleEntityType that defines it, i.e. the list of explicit attributes,.</p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|attribute-group| :RANGE |SingleEntityType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the PartialEntityConstructor and
   ;; the set of AttributeBindings it comprises.</p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|bindings| :RANGE |AttributeBinding| :MULTIPLICITY (0 -1))
   
   ;; <p>Represents the identifier for the PartialEntityConstructor, which is
   ;; the identifier for the SingleEntityType to which it refers.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the instance that results from the partial entity constructor.
   ;;  
   ;; If the expression can be evaluated without regard to any actual population
   ;; ("compile time"), this value shall be present, but not otherwise.</p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|result-value| :RANGE |PartialEntityValue| :MULTIPLICITY (0 -1))
   ))

;;; <p>a-DataType representing a collection of SingleEntityTypes.  A PartialEntityType
;;; is the data type of a PartialEntityValue.</p>
;;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |PartialEntityType| |Core| (|DataType|)
  (
   ;; <p>represents the relationship between the PartialEntityValue and the SingleEntityValues
   ;; that make it up. </p>
   ;; <note>See 9.2.6 of ISO 10303-11:2004.</note>
   (|components| :RANGE |SingleEntityType| :MULTIPLICITY (1 -1))
   ))

;;; <p>an Instance that is a collection of Attributes (of SingleEntityTypes)
;;; with associated values.</p>
(mofi:def-mm-class-e |PartialEntityValue| |Instances| (|Instance|)
  ((|components| :RANGE |SingleEntityValue| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the relationship between a PartialEntityValue and the PartialEntityType
   ;; that identifies the collection of SingleEntityTypes for which the PartialEntityValue
   ;; provides values.</p>
   (|of-type| :RANGE |PartialEntityType| :MULTIPLICITY (1 1))
   ))

;;; <p>represents the collection of all entity instances (instances of NamedTypes?)
;;; over which the LocalRules and GlobalRules of a schema are to be evaluated</p>
;;; <note>See clause 5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Population| |Instances| ()
  (
   ;; <p>a refinement of Population.composition, represents the relationship
   ;; between a Population and the EntityInstances included in it.</p>
   (|composition| :RANGE |EntityInstance| :MULTIPLICITY (0 -1))
   
   ;; <p>a refinement of Population.composition, represents the relationship
   ;; between a Population and the EntityInstances included in it.</p>
   ;; (|composition| :RANGE |Instance| :MULTIPLICITY (0 -1)) pod duplicate
   
   ;; <p>represents the relationship between a Population and a Schema that governs
   ;;  (models, describes) it.</p>
   ;; <note>See 9.3 of ISO 10303-11:2004.</note>
   (|governing-schema| :RANGE |Schema| :MULTIPLICITY (0 -1))
   ))

;;; <p>an Algorithm that is executed as an action in a FunctionBody.</p>
;;; <note>Note: "Procedure" is a reserved word in EXPRESS; if this metamodel
;;; is converted to EXPRESS, this class must be renamed.</note>
;;; <note>See 9.5.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Procedure| |Algorithms| (|Algorithm|)
  ())

;;; <p>a subclass of Expression; represents the (aggregate) instance that results
;;; from extracting from an aggregate Expression operand the corresponding
;;; collection of member instances that satisfy a given select-condition. 
;;; Every Query is also the LocalScope for the Variable that designates members
;;; of the aggregate value in the select-condition.</p>
;;; <note>See 12.6.7 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |QueryExpression| |Expressions| (|Operation| |LocalScope|)
  (
   ;; <p>represents the operand Expression whose result is the aggregate value
   ;; from which members will be extracted by the Query operation.</p>
   ;; <note>See 12.6.7 of ISO 10303-11:2004.</note>
   (|aggregate-operand| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a Query expression and the Logical
   ;; Expression that defines admissibility of members in the Query result. 
   ;; This Expression is treated as a kind of "function definition" having a
   ;; single Parameter which is the Query variable.  
   ;; The .select-condition "function" is invoked once for each member value
   ;; of the .aggregate-value.</p>
   ;; <note>See Clause 12.6.7 of ISO 10303-11:2004.</note>
   (|select-condition| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   ))

;;; <p>a role representing the behavior of the entity instances that is designated
;;; the "range" of the relationship</p>
(mofi:def-mm-class-e |RangeRole| |Core| (|Role|)
  (
   ;; <p>represents the relationship between a RangeRole and the InvertibleAttribute
   ;; of the domain/referencing entity that models it.  
   ;; </p>
   (|domain-view| :RANGE |InvertibleAttribute| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the "complete" identifier for the Role.  
   ;; The identifier for a RangeRole is derived from the identifier for the ExplicitAttribute
   ;; that creates the relationship, including the Identifier value and the associated
   ;; EntityType identifier.</p>
   (|id| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a Range Role and the (unique) Relationship
   ;; in which it is defined</p>
   (|in-relationship| :RANGE |Relationship| :MULTIPLICITY (1 1))
   
   ;; <p>represents the (single) entity data type common to all instances that
   ;; play the Range Role.  
   ;; Derivation: .range = .domain-view.attribute-type</p>
   (|range| :RANGE |EntityType| :MULTIPLICITY (1 1))
   ))

;;; <p>represents all EXPRESS REAL data types, which are distinguished from
;;; one another by different values of "precision".  Type REAL (with no "precision"
;;; value) is one instance of REALType.</p>
;;; <note>See 8.1.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |RealType| |Core| (|NumericType|)
  (
   ;; <p>represents the number of significant figures in the values of the RealType,
   ;; as specified in its syntactic designation.  Although the value of "precision"
   ;; is specified in EXPRESS to be an expression, it is assumed in this model
   ;; that the value will in practice be a "constant".  The only REALType for
   ;; which "precision" is not present is the EXPRESS type REAL (with no precision
   ;; specification).</p>
   ;; <note>See 8.1.3 of ISO 10303-11:2004.</note>
   (|precision| :RANGE |Integer| :MULTIPLICITY (0 1))
   ))

;;; <p>a SimpleValue,  a value of the EXPRESS data type REAL: supposedly a
;;; mathematical "real" value, but properly a computational fixed or floating-point
;;; value.</p>
(mofi:def-mm-class-e |RealValue| |Instances| (|NumberValue|)
  ())

;;; <p>represents the "redeclaration" of an EXPRESS attribute in a subtype
;;; of the entity data type for which that attribute was originally declared.
;;;  
;;; A redeclaration represents a refinement of the original attribute concept
;;; in the subtype, and it states corresponding constraints on the possible
;;; values of that attribute in the subtype.  
;;; It may also rename the attribute for the subtype.  
;;; When the attribute-type of the original-attribute is an EntityType, the
;;; Redeclaration may be seen as refining the RangeRole represented by the
;;; original-attribute for the domain restricted to the subtype.</p>
;;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Redeclaration| |Core| ()
  (
   ;; <p>an additional EXPRESS identifier that may be used to identify the original
   ;; attribute in this subtype.</p>
   ;; <note>See 9.2.2.2 of ISO 10303-11:2004.</note>
   (|alias| :RANGE |ScopedId| :MULTIPLICITY (0 1))
   
   ;; <p>When specified, represents a Redeclaration that redeclares an ExplicitAttribute
   ;; to be "derived" in the .scope subtype.  
   ;; That is, it declares an Expression that can be used to derive (or validate)
   ;; the value of the redeclared Attribute in this subtype.</p>
   (|derivation| :RANGE |Expression| :MULTIPLICITY (0 1))
   
   ;; <p>True if the entity instance is required to have a value for this attribute
   ;; in this subtype; False if it is permitted to have no specified value. 
   ;; This attribute is only present if isOptional is True for the original attribute.</p>
   ;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
   (|isMandatory| :RANGE |Boolean| :MULTIPLICITY (0 1))
   
   ;; <p>represents a restriction on the minimum cardinality of the role that
   ;; is stated by the Redeclaration.  
   ;; This is the case when the Redeclaration redeclares the ParameterType to
   ;; restrict the minimum size of the aggregate values.</p>
   (|lower-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   
   ;; <p>identifies the original Attribute being redeclared by the Redeclaration.
   ;;  
   ;; If the Redeclaration redeclares another redeclared-attribute (see .refines),
   ;; the .original-attribute is determined transitively.  
   ;; Every Redeclaration ultimately constrains an original attribute in some
   ;; supertype.</p>
   ;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
   (|original-attribute| :RANGE |Attribute| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the position of the redeclaration in the sequence of attribute
   ;; declarations in the entity declaration.
   ;; By convention these follow all the new attribute declarations of each kind.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a Redeclaration and the Role represented
   ;; by the .original-attribute.  
   ;; If the Redeclaration redeclares an ExplicitAttribute, it refines the corresponding
   ;; DomainRole by restricting the allowable participants in the RangeRole for
   ;; the domain that is the .scope of the Redeclaration.  
   ;; If the Redeclaration redeclares an InverseAttribute, it refines the corresponding
   ;; RangeRole by restricting the allowable participants in the DomainRole for
   ;; the range that is the .scope of the Redeclaration.  
   ;; This relationship is derived by: .original-attribute.models-role.  
   ;; When a Redeclaration redeclares an ExplicitAttribute, this relationship
   ;; is only meaningful when models-role is meaningful, i.e. when the attribute-type
   ;; of the original-attribute is an EntityType (or a SelectType whose values
   ;; may be EntityInstances).  
   ;; </p>
   (|refined-role| :RANGE |Role| :MULTIPLICITY (0 1))
   
   ;; <p>This relationship is present only when a Redeclaration is stated as
   ;; a refinement of another redeclared attribute.  
   ;; .refines refers to the Redeclaration represented by that redeclared attribute.</p>
   ;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
   (|refines| :RANGE |Redeclaration| :MULTIPLICITY (0 1))
   
   ;; <p>when specified, specifies the subtype or specialization of the data
   ;; type of the original attribute to which all values of the original attribute
   ;; in instances of the "scope" EntityType must conform.</p>
   ;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
   (|restricted-type| :RANGE |ParameterType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Redeclaration and the entity
   ;; data type to which the redeclaration applies.
   ;; Values for the original attribute are constrained by the Redeclaration
   ;; for instances of the .scope EntityType and all of its subtypes.  
   ;; The .scope EntityType is the namespace of the .alias identifier, if present.</p>
   ;; <note>See 9.2.3.4 of ISO 10303-11:2004.</note>
   (|scope| :RANGE |EntityType| :MULTIPLICITY (1 1))
   
   ;; <p>represents a restriction on the maximum cardinality of the role that
   ;; is stated by the Redeclaration.  
   ;; This is the case when the Redeclaration redeclares the ParameterType to
   ;; restrict the maximum size of the aggregate values.</p>
   (|upper-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>an abstract subclass of Expression; represents a value of, or extracted
;;; from, another Instance.</p>
;;; <note>See 12.7 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Referencer| |Expressions| (|FullExpression|) ;; pod made non-abstract (below) and added id attribute.
  ((|id| :RANGE |ScopedId| :MULTIPLICITY (1 1)))) ;; for use as SELF in TYPE declarations.


;;; <p>a "distributive relationship" between entity data types.
;;; In EXPRESS, all relationships are directed.  The domain type has an explicit
;;; attribute denoting the relationship; 
;;; the range type may have an inverse attribute denoting the relationship.</p>
(mofi:def-mm-class-e |Relationship| |Core| ()
  (
   ;; <p>represents the relationship between a Relationship and the InvertibleAttribute
   ;; on which it is based, i.e. the Attribute that creates the Relationship.</p>
   (|based-on| :RANGE |InvertibleAttribute| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Relationship and the Role that
   ;; is its DomainRole.</p>
   (|domain| :RANGE |DomainRole| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Relationship and its "range"
   ;; role.</p>
   (|range| :RANGE |RangeRole| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship of a Relationship to the Roles it defines.
   ;;  
   ;; This association is an abstraction of the .domain and .range associations.</p>
   (|roles| :RANGE |Role| :MULTIPLICITY (2 2))
   ))

(mofi:def-mm-class-e |Remark| |Core| ()
  (
   ;; <p>represents the relationship of a Remark to the Schema that lexically
   ;; contains it.</p>
   (|appears-in| :RANGE |Scope| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a Remark and the NamedElement(s)
   ;; it describes.
   ;; While a tagged remark is formally associated with one or more NamedElement(s),
   ;; a processor may also ascribe a given un-tagged Remark to a given NamedElement,
   ;; based on its lexical position.</p>
   ;; <note>See 7.1.6.3 of ISO 10303-11:2004.</note>
   (|describes-element| :RANGE |NamedElement| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between a Remark that describes a Schema
   ;; and the Schema it describes.  
   ;; The Remark may be Tagged to refer to the Schema, or it may be ascribed
   ;; to the Schema if it lacks any other association.  
   ;; In particular, a Remark may appear in one Schema and refer to an interfaced
   ;; Schema or to elements interfaced from it.</p>
   ;; <note>See 7.1.6.3 of ISO 10303-11:2004.  Technically the Schema is a named
   ;; element of the EXPRESS language, but it has no defined Scope.</note>
   (|describes-schema| :RANGE |Schema| :MULTIPLICITY (0 -1))
   
   ;; <p>Is TRUE if the Remark is "tagged" to refer to one or more NamedElements,
   ;; and FALSE if the remark is not explicitly tagged.</p>
   ;; <note>See 7.1.6.3 of ISO 10303-11:2004.</note>
   (|isTagged| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>is True if the Remark is lexically a Tail Remark; and False if the Remark
   ;; is lexically an Embedded remark</p>
   ;; <note>See 7.1.6 of ISO 10303-11:2004.</note>
   (|isTail| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the actual text of the remark.
   ;; Note: Part 11 requires that the character set of the remark be the EXPRESS
   ;; character set, but in practice a larger subset of ISO 10646-1 Basic Multilingual
   ;; Plane is often used.</p>
   ;; <note>See 7.1.6 of ISO 10303-11:2004.</note>
   (|text| :RANGE |ExpressText| :MULTIPLICITY (1 1))
   ))

;;; <p>A specification for repeating a given initial value into n consecutive
;;; ListMember slots, where n is the .count value.  
;;; The repetition value is specified by the .derivation expression.  
;;; If that expression is, or evaluates to, a constant (without regard to a
;;; Population), the value of .count is that constant.</p>
;;; <note>See 12.9 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |RepeatCount| |Expressions| ()
  (
   ;; <p>The number of actual ListMembers that are to be filled with the member-value.
   ;;  
   ;; If the .derivation expression evaluates to a constant, without regard to
   ;; population, .count has a value; otherwise not.</p>
   (|count| :RANGE |Integer| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between the RepeatCount and the Expression
   ;; that denotes the value of the RepeatCount.  
   ;; This relationship shall be present whenever the specification for the RepeatCount
   ;; is not an integer literal.</p>
   (|derivation| :RANGE |FullExpression| :MULTIPLICITY (0 1))
   ))

;;; <p>a "slot" in a relationship, denoting the behavior of one of the Instances
;;; involved in the relationship.
;;; Since all relationships in EXPRESS are directed, the two slots are nominally
;;; designated domain and range.</p>
(mofi:def-mm-class-e |Role| |Core| ()
  (
   ;; <p>represents the relationship between a Role and the (unique) Relationship
   ;; in which it is defined</p>
   (|in-relationship| :RANGE |Relationship| :MULTIPLICITY (1 1))
   
   ;; <p>represents a lower-bound on the number of Relationship instances in
   ;; which a given EntityInstance can play this Role.  
   ;; An explicit zero ('0') value may be considered to represent no lower-bound
   ;; constraint; and the lower-bound relationship need not appear. 
   ;;  (A lower-bound expression that may evaluate to zero shall always be represented
   ;; by a lower-bound relationship.)  
   ;; The lower-bound on the Domain role is specified by the Explicit Attribute
   ;; that models the RangeRole.
   ;; The lower-bound on the Range role is specified by the Inverse Attribute
   ;; that models the Domain Role, if any, 
   ;; or possibly by a DomainRule on the "range" EntityType involving UsedIn(SELF,
   ;; <RangeRole>).</p>
   ;; <note>Note:  Because the ExplicitAttribute that creates the Relationship
   ;; may have an aggregation data type for which isUnique does not hold, 
   ;; a given pair of participating entity instances may occur more than once
   ;; as an instance of the Relationship.  
   ;; The Size constraint is on the count of pairs, not the count of distinct
   ;; pairs.</note>
   ;; <note>See 9.2.1.3 of ISO 10303-11:2004.</note>
   (|lower-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between a Role and the types of entity instances
   ;; that can play it.  
   ;; This is an abstraction of domain and range relationships. </p>
   (|of-entity| :RANGE |EntityType| :MULTIPLICITY (1 -1))
   
   ;; <p>represents an upper-bound on the number of Relationship instances in
   ;; which a given EntityInstance can play the Role.  
   ;; An explicit indeterminate value ('?') is considered to represent no upper-bound
   ;; constraint, and shall not be represented by an upper-bound relationship.
   ;;  
   ;; (An upper-bound expression that may evaluate to '?' shall be represented
   ;; by an upper-bound relationship.)</p>
   ;; The upper-bound on the Domain role is specified by the Explicit Attribute
   ;; that models the RangeRole.
   ;; The upper-bound on the Range role is specified by the Inverse Attribute
   ;; that models the Domain Role, if any, 
   ;; or possibly by a DomainRule on the "range" EntityType involving UsedIn(SELF,
   ;; <RangeRole>).  
   ;; <note>Note:  Because the ExplicitAttribute that creates the Relationship
   ;; may have an aggregation data type for which isUnique does not hold, 
   ;; a given pair of participating entity instances may occur more than once
   ;; as an instance of the Relationship.  
   ;; The Size constraint is on the count of pairs, not the count of distinct
   ;; pairs.</note>
   ;; <note>See 9.2.1.3 of ISO 10303-11:2004.</note>
   (|upper-bound| :RANGE |SizeConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>A RoleName is a reference to an Attribute that has the form of a StringValue.
;;;  
;;; It is an instance of StringType ROLE.  
;;; RoleNames are produced as the result-type of the UnaryOperator RolesOf,
;;; and used as the formal parameter type for UsedIn.  
;;; They have reserved syntax and reserved interpretation.</p>
;;; <note>Note:  The result of RolesOf is only well-defined for Attributes
;;; of EntityTypes defined in the Schema.  
;;; Some problems arise with interfaced EntityTypes, renamed Attributes, and
;;; attributes of EntityTypes defined in AlgorithmScopes.</note>
;;; <note>See Clause 15.25 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |RoleName| |Instances| (|StringValue|)
  (
   ;; <p>represents the relationship between a RoleName and the Attribute to
   ;; which it refers.</p>
   (|refers-to| :RANGE |Attribute| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the RoleName -- a StringValue --
   ;; and the (structured) TypeScopedId for the Attribute, of which it is a representation.</p>
   (|represents| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   ))

;;; <p>A Referencer Expression consisting of the symbol SELF.  
;;; It refers to the value of each instance (in any Population) of the data
;;; type being defined by the declaration in which it appears.  
;;; SELF is only a valid Referencer in a DomainRule.</p>
;;; <note>See clause 14.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SELFRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the symbol 'SELF'.</p>
   (|id| :RANGE |Keyword| :MULTIPLICITY (1 1))
   ))

;;; <p>an AggregationType representing all EXPRESS SET data types.</p>
;;; <note>See 8.2.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SETType| |Core| (|AggregationType|)
  ())

;;; <p>an AggregateValue representing a value of a SET data type.</p>  
;;; <note>Note: A SETValue can be viewed as a specialization of a BAGValue
;;; in which the 'count' value for each BagMember is 1. 
;;; But technically, the conversion of the SETValue to the corresponding BAGValue
;;; is a coercion, because the behavior of the resulting BAGValue is different.
;;;  
;;; For example, the union of two SETValues is different from the union of
;;; the corresponding BAGValues.</note>
(mofi:def-mm-class-e |SETValue| |Instances| (|AggregateValue|)
  (
   ;; <p>represents the relationship between a SETValue and the Instances that
   ;; appear in it.  
   ;; Any given Instance can take this role at most once for any given SetValue.</p>
   (|member-value| :RANGE |Instance| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between the SETValue and the SETTypes of
   ;; which it is an instance.</p>
   (|of-type| :RANGE |SETType| :MULTIPLICITY (1 -1))
   ))

;;; <p>a Scope that represents an EXPRESS SCHEMA, i.e. a collection of SchemaElement
;;; declarations and interface declarations.</p>
;;; <note>Note: "Schema" is a reserved word in EXPRESS; if this metamodel is
;;; converted to EXPRESS, this class must be renamed.</note>
;;; <note>See 9.3 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Schema| |Core| (|Scope|)
  (
   ;; <p>represents the relationship between a Schema and the Remarks, if any,
   ;; that constitute its in-schema documentation.  
   ;; If the Scope (.appears-in) of the Remark is a different Schema, the Remark
   ;; only applies to the Schema as-interfaced.</p>
   ;; <note>See 7.1.6.3 of ISO 10303-11:2004.  Technically the Schema is a named
   ;; element of the EXPRESS language, but it has no defined Scope.</note>
   (|documentation| :RANGE |Remark| :MULTIPLICITY (0 -1))
   
   ;; <p>represents relationship between a Schema and the SchemaElements it interfaces
   ;; from other Schemas. 
   ;; .interfaced-elements = .interfaces.refers-to</p>
   (|interfaced-elements| :RANGE |SchemaElement| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between a Schema and the InterfacedElements
   ;; it contains, that is, the SchemaElements that it imports/interfaces from
   ;; other Schemas.</p>
   ;; <note>See clause 11 of ISO 10303-11:2004.</note>
   (|interfaces| :RANGE |InterfacedElement| :MULTIPLICITY (0 -1))
   
   ;; <p>the name of the EXPRESS schema.</p>
   ;; <note>See clause 9.3 of ISO 10303-11:2004.</note>
   (|name| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Schema and the SchemaElements
   ;; that are defined in it, as distinct from those that are interfaced into
   ;; it.
   ;; refines the (abstract) Scope.named-elements relationship.</p>
   ;; <note>See 9.3 of ISO 10303-11:2004.</note>
   (|schema-elements| :RANGE |SchemaElement| :MULTIPLICITY (0 -1))
   
   ;; <p>the version identifier for the EXPRESS schema, if any.</p>
   ;; <note>See 9.3 of ISO 10303-11:2004.</note>
   (|version| :RANGE |Identifier| :MULTIPLICITY (0 1))
   ))

;;; <p>a NamedElement whose scope can be a Schema.   
;;; This includes all CommonElements and GlobalRule.  
;;; The scope of CommonElements can be a Schema, but is not required to be
;;; a Schema.</p>
(mofi:def-mm-class-e |SchemaElement| |Core| (|NamedElement|)
  (
   ;; <p>represents the relationship between the SchemaElement and the Schema
   ;; in which it is (originally) defined.
   ;; refines the (abstract) NamedElement.namespace relationship</p>
   ;; <note>See 9.3 of ISO 10303-11:2004.</note>
   (|defined-in| :RANGE |Schema| :MULTIPLICITY (0 1))
   
   ;; <p>represents a use of the SchemaElement in some Schema other than the
   ;; one in which it is defined.  
   ;; Only a SchemaElement whose scope is a Schema can be referenced as an InterfacedElement.</p>
   (|referenced-as| :RANGE |InterfacedElement| :MULTIPLICITY (0 -1))
   
   ;; p>represents the relationship between a SchemaElement and the Schemas,
   ;; if any, it is interfaced into.  
   ;; .referenced-in = .referenced-as.interfacing-schema</p>
   (|referenced-in| :RANGE |Schema| :MULTIPLICITY (0 -1))
   ))

;;; <p>any EXPRESS object that defines a namespace for the interpretation of
;;; identifiers.</p>
;;; <note>See clause 10 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Scope| |Core| ()
  (
   ;; <p>represents the relationship between a Schema and the Remarks that appear
   ;; in it.</p>
   ;; <note>See 7.1.6 of ISO 10303-11:2004.</note>
   (|includes-remarks| :RANGE |Remark| :MULTIPLICITY (0 -1))

   ;; These are for Expresso implementation (thus XMI-Hidden)
   ; pod7 added pod:
   (|%parent| :xmi-hidden t :initarg :%%parent :range |Scope| :multiplicity (1 1))
   (|%children| :xmi-hidden t :range |Scope| :multiplicity (0 -1))
   ;; ids - The keys in %%ids are P11UINTERNed (see add-type)
   (|%ids| :xmi-hidden t :range t :multiplicity (1 1))
   (|%inherited-objects| :xmi-hidden t :range |NamedType| :multiplicity (0 -1))))

;;; <p>The combination of an Identifier and its namespace, which together constitute
;;; a well-defined symbol for an EXPRESS ModelElement.  
;;; A ScopedId whose Scope is a Schema is visible throughout the Schema, and
;;; possibly to other Schemas that interface the NamedElement.  
;;; A ScopedId whose Scope is a LocalScope is visible only in that LocalScope.
;;;  
;;; A ScopedId whose Scope is a NamedType is visible only in the declaration
;;; of that NamedType and in Expressions involving references to elements whose
;;; data type is that NamedType.  
;;; </p>
(mofi:def-mm-class-e |ScopedId| |Core| ()
  (
   ;; <p>Represents the relationship between the ScopedId and the Scope in which
   ;; it is defined.</p>
   ;; <note>See Clause 10 of ISO 10303-11:2004.</note>
   (|definingScope| :RANGE |Scope| :MULTIPLICITY (1 1)) ; pod this was .namespace in older versions. 
   
   ;; <p>Represents the EXPRESS identifier that uniquely identifies the NamedElement
   ;; within the namespace that is the Scope.</p>
   (|localName| :RANGE |Identifier| :MULTIPLICITY (1 1))
   (|old-type| :RANGE T :MULTIPLICITY (1 1) :XMI-HIDDEN t) ; POD might to away.
   ))

;;; <p>a DefinedType representing an EXPRESS defined data type whose underlying_type
;;; is a SELECT data type.</p>
;;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SelectType| |Core| (|DefinedType|)
  (
   ;; <p>represents the relationship of the SelectType to a NamedType whose values
   ;; are included in the domain of the SelectType.
   ;; All values in the domain of the NamedType are valid values of the SelectType.</p>
   ;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
   (|allowed-types| :RANGE |NamedType| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship of an extended select type to the (extensible)
   ;; select type it is BASED ON.</p>
   ;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
   (|base| :RANGE |SelectType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship of an EXTENSIBLE select type to a select
   ;; type BASED ON it.</p>
   ;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
   (|extension| :RANGE |SelectType| :MULTIPLICITY (0 -1))
   
   ;; <p>represents a constraint on the extensions of an Extensible SelectType:
   ;; True if every NamedType in the extension must be an EntityType; otherwise
   ;; False..</p>
   (|isEntity| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>True if the SelectType is EXTENSIBLE, i.e. if it can have additional
   ;; NamedTypes in the select-list when it is interfaced into another Schema;
   ;; False otherwise.</p>
   ;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
   (|isExtensible| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the appearance of the NamedType in the select list in the
   ;; declaration of the SelectType.  
   ;; For extended and extensible SelectTypes, the NamedType should appear in
   ;; exactly one of the select-lists in any set of SelectTypes related by extension.
   ;;  
   ;; This is distinct from .allowed-types, which represents all of the NamedTypes
   ;; that can validly instantiate the SelectType, including any related by extension.
   ;;  
   ;; The select-list is said to be "ordered", to convey the syntactic ordering.
   ;;  The ordering has no semantic significance.</p>
   ;; <note>See 8.4.2 of ISO 10303-11:2004.</note>
   (|select-list| :RANGE |NamedType| :MULTIPLICITY (0 -1))
   ))

;;; <p>A FullExpression that returns the value of one or more Attributes of
;;; an EntityInstance.</p>
;;; <note>This concept does not appear in Part 11 per se, but the three subclasses
;;; all appear in Part 11 and have this property.</note>
(mofi:def-mm-class-e |Selector| |Expressions| (|FullExpression|)
  (
   ;; <p>represents the entity instance from which the Selector extracts the
   ;; value of the named Attribute(s).</p>
   ;; <note>See 12.7.3 of ISO 10303-11:2004.</note>
   (|entity-instance| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   ))

;;; <p>an AnonymousType representing those EXPRESS data types defined in the
;;; language as "simple types": BINARY types, BOOLEAN, INTEGER, LOGICAL, NUMBER,
;;; REAL types, and STRING types.</p>
;;; <note>See 8.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SimpleType| |Core| (|AnonymousType|)
  (
   ;; <p>represents the EXPRESS keyword denoting the SimpleType, one of: BINARY,
   ;; BOOLEAN, INTEGER, LOGICAL, NUMBER, REAL, STRING.</p>
   ;; <note>See 8.1 of ISO 10303-11:2004.</note>
   (|id| :RANGE |Keyword| :MULTIPLICITY (1 1))
   ))

;;; <p>a ConcreteValue that consists of a single atomic information unit of
;;; a data type defined in the EXPRESS language itself. </p>
(mofi:def-mm-class-e |SimpleValue| |Instances| (|ConcreteValue|)
  (
   ;; <p>the representation of the value, assumed to be a character string.</p>
   (|name| :RANGE |String| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a SimpleValue and the data types
   ;; of which it is an instance.</p>
   (|of-type| :RANGE |SimpleType| :MULTIPLICITY (1 -1))
   ))

;;; <p>the group of Attributes of a given EntityType that appear directly in
;;; the entity_declaration for that EntityType, i.e. excluding "inherited"
;;; attributes.  
;;; A SingleEntityType corresponds to, and has the same id as, the EntityType
;;; whose declaration defines it.</p>
;;; <note>A SingleEntityType is not a DataType; it cannot be the type of an
;;; Expression result or of any other EXPRESS concept.  
;;; It is only the "type" of SingleEntityValues, and they are not Instances.</note>
;;; <note>See 3.3.9 of ISO 10303-11:2004 (should be corrected by TC#1).</note>
(mofi:def-mm-class-e |SingleEntityType| |Core| ()
  (
   ;; <p>represents the relationship between a SingleEntityType and the Attributes
   ;; declared in the entity declaration for the corresponding EntityType..</p>
   (|declares| :RANGE |Attribute| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the derivation of the SingleEntityType from the entity_declaration
   ;; for the EntityType.</p>
   (|derived-from| :RANGE |EntityType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the SingleEntityType and the "equivalent"
   ;; PartialEntityType, namely, the PartialEntityType that consists of exactly
   ;; that one SingleEntityType.  
   ;; For those PartialEntityTypes that are equivalent to SingleEntityTypes,
   ;; the PartialEntityType.includes relationship is the inverse of this relationship.</p>
   (|equivalent| :RANGE |PartialEntityType| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the EXPRESS Identifier for the SingleEntityType, which is
   ;; the same as the Identifier for the corresponding EntityType</p>
   (|id| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   ))

;;; <p>A collection of values for the explicit Attributes of exactly one SingleEntityType.</p>
;;; <note>Note:  A SingleEntityValue is not an Instance; it is a part of a
;;; PartialEntityValue.  
;;; It cannot be the result of an Expression, nor can it be the value of any
;;; EXPRESS concept.  
;;; The result of a PartialEntityConstructor is the .equivalent PartialEntityValue.</note>
(mofi:def-mm-class-e |SingleEntityValue| |Instances| ()
  (
   ;; <p>represents the relationship between a SingleEntityValue and the PartialEntityValue
   ;; of which it is a component.</p>
   (|component-of| :RANGE |PartialEntityValue| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a SingleEntityValue and the PartialEntityValue
   ;; that consists of exactly that one SingleEntityValue.</p>
   (|equivalent| :RANGE |PartialEntityValue| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a SingleEntityValue and the SingleEntityType
   ;; that declares the Attributes whose values are contained in the SingleEntityValue.</p>
   ;; <note>While the relationship between a SingleEntityValue and a SingleEntityType
   ;; appears to be an Instance-to-Type relationship, it is not treated as such
   ;; in the metamodel, 
   ;; because SingleEntityValues are not Instances they can only appear as components
   ;; of a PartialEntityValue. </note>
   (|of-type| :RANGE |SingleEntityType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship of the SingleEntityValue to the AttributeValue
   ;; assignments it comprises.</p>
   (|properties| :RANGE |AttributeValue| :MULTIPLICITY (0 -1))
   ))

;;; <p>An EntityInstance that is completely characterized by a single EntityType
;;; (and all its supertypes) that is declared in the governing Schema</p>
;;; <note>This concept does not appear in Part 11, but is the "characterized
;;; instance" that is the basis for the "internal mapping" in ISO 10303-21:2002.</note>
(mofi:def-mm-class-e |SingleLeafInstance| |Instances| (|EntityInstance|)
  (
   ;; <p>represents the unique EntityType classifier that has (defines or inherits)
   ;; exactly all of the Attributes present in the representation of the EntityInstance.
   ;;  Not every EntityInstance has a characterizing-type -- it may be an "instance-of"
   ;; two or more EntityTypes for which the intersection is not explicitly modeled,
   ;; but permitted by the model to be non-empty.</p>
   (|characterizing-type| :RANGE |EntityType| :MULTIPLICITY (1 1))
   ))

;;; <p>A SizeConstraint represents a constraint on the number of members in
;;; each value of an EXPRESS aggregation type, stated as a bound in the syntactic
;;; designation for the type.  
;;; A SizeConstraint represents either an upper-bound or a lower-bound.  
;;; In the case of an ARRAY type, the value (hi-index - lo-index + 1) is both
;;; the lower-bound value and the upper-bound value.  
;;; A SizeConstraint is a DomainConstraint, considered to have an equivalent
;;; Boolean expression using the built-in SizeOf() function.</p>
;;; <note>See 8.2.2, 8.2.3, and 8.2.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SizeConstraint| |Core| (|DomainConstraint|)
  (
   ;; <p>represents the Expression that states the rule implied by the bound-expression,
   ;; as inherited from DomainConstraint.
   ;; Technically it always exists, but it need not be supplied when a fixed
   ;; value is supplied for .bound.</p>
   ; (|asserts| :RANGE |Expression| :MULTIPLICITY (0 1)) ; POD implicit
   
   ;; <p>represents a constant value specifying the (upper or lower) bound on
   ;; the number of members in a valid instance of the aggregation type.  This
   ;; attribute is present when the bound expression is a "constant".</p>
   ;; <note>See 8.2.2, 8.2.3, and 8.2.4 of ISO 10303-11:2004.</note>
   (|bound| :RANGE |Integer| :MULTIPLICITY (0 1))
   ))

;;; <p></p>
;;; <note>See 8.2.2, 8.2.3, and 8.2.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SpecializedType| |Core| (|DefinedType|)
  (
   ;; <p>represents the EXPRESS "specialization" relationship between a defined
   ;; data type and the "underlying type" used to represent it.</p>
   ;; <note>See 9.1 and 9.7 of ISO 10303-11:2004.</note>
   (|underlying-type| :RANGE |ConcreteType| :MULTIPLICITY (1 1))
   ))

;;; <p>a TaggedInstance that is a value of a SpecializedType; every SpecializedInstance
;;; is represented by some ConcreteValue.</p>
(mofi:def-mm-class-e |SpecializedValue| |Instances| (|TypedInstance|)
  (
   ;; <p>represents the relationship between a SpecializedInstance and the "fundamental"
   ;; ConcreteValue that is used to represent that Instance.</p>
   (|fundamental-value| :RANGE |ConcreteValue| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a SpecializedValue and its data
   ;; type.</p>
   (|of-type| :RANGE |SpecializedType| :MULTIPLICITY (1 1))
   ))

;;; <p>An EXPRESS Statement, a directive to perform a certain set of operations.</p>
;;; <note>See Clause 13 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Statement| |Algorithms| ()
  (
   ;; <p>represents the relationship between a Statement and the FunctionBody
   ;; in which it occurs.</p>
   (|of-function| :RANGE |FunctionBody| :MULTIPLICITY (1 1))
   
   ;; <p>Represents the EXPRESS statement verbatim.</p>
   (|text| :RANGE |ExpressText| :MULTIPLICITY (1 1))
   ))

;;; <p>MOF Metatype for arbitrary character (code) representation.</p>
(mofi:def-mm-class-e |String| |Core| ()
  ())

;;; <p>An IndexOperation that returns a substring of one or more characters
;;; (codes) from a STRING value.  
;;; .base-value is the STRING value.  
;;; .first-code designates the position of the first character (code) to be
;;; extracted.  
;;; .last-code designates the position of the last character (code) to be extracted.
;;;  
;;; .last-code has no value if only one character is to be extracted.</p>
;;; <note>See clause 12.5.1. of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |StringIndex| |Expressions| (|IndexOperation|)
  (
   ;; <p>represents the (postive integer) value that designates the position
   ;; of the first character (code) to be extracted.</p>
   (|first-code| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   
   ;; <p>represents the (postive integer) value that designates the position
   ;; of the last character (code) to be extracted.  
   ;; .last-code has no value if only one character (code) is to be extracted.</p>
   (|last-code| :RANGE |FullExpression| :MULTIPLICITY (0 1))
   ))

;;; <p>a SimpleType representing all EXPRESS STRING data types, which are distinguished
;;; by different LengthConstraints.  By definition, every EXPRESS STRING type
;;; with a LengthConstraint is different from every other STRING data type.
;;;  (They may be compatible with others, but not the same.)  The only instance
;;; of STRINGType with no LengthConstraint is the EXPRESS data type STRING.</p>
;;; <note>See 8.1.6 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |StringType| |Core| (|SimpleType|)
  (
   ;; <p>represents a constraint on the length (in characters) of the values
   ;; in the domain of the STRING data type.  
   ;; Refines InstantiableType.constraints.</p>
   ;; <note>See 8.1.6 of ISO 10303-11:2004.</note>
   (|string-length-constraint| :RANGE |LengthConstraint| :MULTIPLICITY (0 1))
   ))

;;; <p>a SimpleValue, a value of the EXPRESS data type STRING: a sequence of
;;; character codes from the ISO 10646-1 Basic Multilanguage Plane.</p>
(mofi:def-mm-class-e |StringValue| |Instances| (|SimpleValue|)
  ())

;;; <p>a Rule requiring a specific relationship among the Extents of two or
;;; more subtypes of a given supertype EntityType.  
;;; The constraint can be stated as a relationship among the Extents as Sets
;;; of entity instances, and is equivalent to a NamedRule.</p>
;;; <note>See 9.2.5 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SubtypeConstraint| |Rules| ()
  (
   ;; <p>represents the relationship of a SubtypeConstraint to the SupertypeRule
   ;; that contains it, which also identifies the common supertype.</p>
   (|collection| :RANGE |SupertypeRule| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a SubtypeConstraint and the Extents
   ;; of the EntityTypes to which it refers.</p>
   ;; <note>See 9.2.5 of ISO 10303-11:2004.</note>
   (|constrained-subtypes| :RANGE |Extent| :MULTIPLICITY (1 -1))
   
   ;; <p>represents the fact that every SubtypeConstraint is equivalent to a
   ;; BooleanExpression involving the Extents of the EntityTypes named in the
   ;; SubtypeConstraint.
   ;; The Expression is required to evaluate to True.  
   ;; The effect is that the SubtypeConstraint is equivalent to a NamedRule.</p>
   (|equivalent-rule| :RANGE |Expression| :MULTIPLICITY (1 1))
   ))

;;; <p>a CommonElement representing a collection of rules requiring specific
;;; relationships among the Extents of two or more subtypes of a given supertype
;;; EntityType.  
;;; The interpretation of a SupertypeRule is that all of the contained constraints
;;; shall hold.
;;; SupertypeRule corresponds to a SUBTYPE_CONSTRAINT declaration, or to the
;;; EXPRESS supertype-clause attached to an entity declaration.  
;;; A supertype-clause cannot have a ScopedId; a SUBTYPE_CONSTRAINT can have
;;; a ScopedId, but is not required to.</p>
;;; <note>See 9.2.5 and 9.7 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |SupertypeRule| |Rules| (|CommonElement|)
  (
   ;; <p>Represents a declaration in a SUBTYPE_CONSTRAINT that the .supertype
   ;; EntityType is to be treated as ABSTRACT in this context, 
   ;; which is usually an interfacing schema.</p>
   ;; <note>See clause 9.2.5.1 of ISO 10303-11:2004.</note>
   (|assertsAbstract| :RANGE |Boolean| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between a SupertypeRule (supertype-clause
   ;; or SUBTYPE_CONSTRAINT) and the individual subtype constraints it contains.</p>
   (|constraints| :RANGE |SubtypeConstraint| :MULTIPLICITY (0 -1))
   
   ;; <p>represents the relationship between a SupertypeRule and the EntityType
   ;; that is the supertype of all the EntityTypes that appear in the SupertypeRule.
   ;; This relationship is nominal for ANDConstraints and ONEOFConstraints, but
   ;; significant for ABSTRACT and TOTAL_OVERConstraints.</p>
   ;; <note>See 9.2.5 and 9.7 of ISO 10303-11:2004.</note>
   (|named-supertype| :RANGE |EntityType| :MULTIPLICITY (1 1))
   ))

;;; <p>a constraint requiring the union of all of its operands to be equal
;;; to the Extent of the supertype.</p>
;;; <note>See 9.7.2 of ISO 10303-11:2004.</note>
;;; <note>NOTE: The proper model of a TOTAL_OVER constraint requires that the
;;; supertype be one of the operands of the equivalent-expression and that
;;; the supertype be included among the constrained-subtypes.</note>
(mofi:def-mm-class-e |TOTAL_OVERConstraint| |Rules| (|SubtypeConstraint|)
  ())

;;; <p>An Expression represented as an unparsed EXPRESS text corpus.</p>
(mofi:def-mm-class-e |TextExpression| |Core| (|Expression|)
  (
   ;; <p>An Expression is always evaluated in a context which determines the
   ;; assignment of Instances to symbols (e.g. Variables, Attributes, etc.).
   ;;  
   ;; In addition, certain permissible EXPRESS constructs only permit interpretation
   ;; of certain keyword symbols to Operations in the presence of actual operand
   ;; Instances.</p>
   (|interpretation-context| :RANGE |Scope| :MULTIPLICITY (1 1))
   
   ;; <p>represents the actual EXPRESS language text denoting the Expression.
   ;; </p>
   (|text| :RANGE |ExpressText| :MULTIPLICITY (1 1))
   ))

;;; <p>A NamedElement whose namespace is a data type (NamedType).</p>
;;; <note>See 8.2.2, 8.2.3, and 8.2.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |TypeElement| |Core| (|NamedElement|)
  (
   ;; <p>represents the relationship between the TypeElement and the NamedType
   ;; in which it is defined.
   ;; This is a refinement of the NamedElement.namespace and an abstraction of
   ;; the specific relationships of TypeElements to their owner NamedTypes.</p>
   (|namespace| :RANGE |NamedType| :MULTIPLICITY (1 1))
   ))

;;; <p>A TypeName is a reference to a DataType that has the form of a StringValue.
;;;  
;;; It is an instance of StringType TYPE.  
;;; TypeNames are produced as the result-type of the UnaryOperator TypeOf.
;;;  
;;; They have reserved syntax and reserved interpretation.</p>
;;; <note>Note:  The result of TypeOf is only well-defined for NamedTypes defined
;;; in the Schema, although it can also produce EXPRESS keywords.  
;;; Some problems arise with interfaced NamedTypes, and NamedTypes defined
;;; in AlgorithmScopes.</note>
;;; <note>See Clause 15.25 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |TypeName| |Instances| (|StringValue|)
  (
   ;; <p>represents the relationship between a TypeName and the NamedType to
   ;; which it refers.</p>
   (|refers-to| :RANGE |NamedType| :MULTIPLICITY (1 1))
   
   ;; <p>the (structured) ScopedId for the NamedType, of which the TypeName is
   ;; a String representation.</p>
   (|represents| :RANGE |ScopedId| :MULTIPLICITY (1 1))
   ))

;;; <p>an abstract classifier, a subtype of Instance comprising those Instances
;;; that are instances of a NamedType.
;;; Only a TypedInstance can instantiate a SelectType.</p>
(mofi:def-mm-class-e |TypedInstance| |Instances| (|Instance|)
  (
   ;; <p>represents the relationship between a TaggedInstance and the SelectTypes
   ;; of which it is an allowable instance.</p>
   (|satisfies-type| :RANGE |SelectType| :MULTIPLICITY (0 -1))
   ))

;;; <p>an Operation representing the result of a well-defined mathematical
;;; operation on a single Expression operand.  
;;; A UnaryOperation models a use of a UnaryOperator with a particular operand.</p>
;;; <note>See clause 12 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |UnaryOperation| |Expressions| (|Operation|)
  (
   ;; <p>Represents the conceptual operation that is actually being performed
   ;; by the UnaryOperation.</p>
   ;; <note>See ISO 10303-11.2:2004, clause 12.</note>
   (|operator| :RANGE |UnaryOperator| :MULTIPLICITY (1 1))
   
   ;; <p>represents the operand Expression that produces the input to a UnaryOperation.</p>
   ;; <note>See clause 12 of ISO 10303-11:2004.</note>
   (|unary-operand| :RANGE |FullExpression| :MULTIPLICITY (1 1))
   ))

;;; <p>Conceptual EXPRESS language element representing the interpretation
;;; of a unary operation symbol in the context of the operand datatype.  
;;; Instances of this class are distinct operations, such as numeric-negation,
;;; boolean-negation, real-square-root, absolute-value, etc.  
;;; Some UnaryOperators are denoted by "built-in functions" in EXPRESS syntax.</p>
;;; <note>See ISO 10303-11.2:2004 clause 12 and some elements of clause 15.</note>
#| POD hmmm....?
(mofi:def-mm-class-e |UnaryOperator| |Expressions| ()
  (
   ;; <p>For a NUMBER operand, returns the magnitude (absolute value) of the
   ;; value of the operand. </p>
   (ABS :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical arccosine of the value
   ;; of the operand. </p>
   (ACOS :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical arcsine of the value
   ;; of the operand.</p>
   (ASIN :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical arctangent of the value
   ;; of the operand. </p>
   (ATAN :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is a BinaryValue, returns the number of bits in
   ;; the value.</p>
   (|BinaryLength| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical cosine of the value of
   ;; the operand. </p>
   (COS :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns false if the operand is Indeterminate (?), else true.</p>
   (EXISTS :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical exponential function
   ;; of the value of the operand. </p>
   (EXP :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand whose data type is an aggregation type, returns the declared
   ;; upper-bound value for the size of the values, or for an ARRAY, the declared
   ;; maximum index-value. </p>
   (|HiBound| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is an AggregateValue, returns the largest valid
   ;; index-value for the value.</p>
   (|HiIndex| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns the value of the operand.</p>
   (|Identity| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the Napierian logarithm of the value of
   ;; the operand.</p>
   (LOG :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the logarithm to the base 10 of the value
   ;; of the operand, which for an INTEGER value is the number of decimal digit
   ;; characters required to represent it.</p>
   (LOG10 :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the logarithm to the base 2 of the value
   ;; of the operand, which for an INTEGER value is the number of bits required
   ;; to represent it. </p>
   (LOG2 :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand whose data type is an aggregation type, returns the declared
   ;; lower-bound value for the size of the values, or for an ARRAY, the declared
   ;; minimum index-value.</p>
   (|LoBound| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is an AggregateValue, returns the smallest valid
   ;; index-value for the value. </p>
   (|LoIndex| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is a LogicalValue, returns true if the value is
   ;; false, unknown if the value is unknown, and false if the value is true.
   ;; </p>
   (NOT :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the additive inverse of the value of the
   ;; operand. </p>
   (|Negate| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is an INTEGERValue, returns false if the value is
   ;; exactly divisible by 2 and true otherwise. </p>
   (ODD :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an EntityInstance operand, returns a set of RoleName values representing
   ;; all the distinct Attributes (RangeRoles) which the operand plays in the
   ;; Population. </p>
   (|RolesOf| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical sine of the value of
   ;; the operand. </p>
   (SIN :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p> For a NUMBER operand, returns the mathematical square root of the value
   ;; of the operand, or Indeterminate if it is negative.</p>
   (SQRT :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is an AggregateValue, returns the number of members
   ;; in the value.</p>
   (|SizeOf| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is a StringValue, returns the number of characters
   ;; in the value.</p>
   (|StringLength| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a NUMBER operand, returns the mathematical tangent of the value
   ;; of the operand.</p>
   (TAN :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>Returns a Set of TypeName values representing the data types of which
   ;; the operand is an instance.</p>
   (|TypeOf| :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For a STRING operand, returns the NUMBER value resulting from interpreting
   ;; the operand as the representation of a numeric value, or Indeterminate,
   ;; if no such interpretation can be made.</p>
   (VALUE :RANGE NIL :MULTIPLICITY (NIL NIL))
   
   ;; <p>For an operand that is an AggregateValue, returns true if no two members
   ;; of the operand are Equal or EntityValueEqual.</p>
   (|ValueUnique| :RANGE NIL :MULTIPLICITY (NIL NIL))
   ))
|#

;;; <p>represents an EXPRESS UNIQUE rule = a requirement that the combination
;;; of values of the specified "key" attributes be unique over all instances
;;; of the entity data type in a given Population.</p>
;;; <note>See 9.2.2.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |UniqueRule| |Core| (|TypeElement|)
  (
   ;; <p>represents the relationship of the UniqueRule to the EntityType whose
   ;; Extent is the domain of values to which it applies.</p>
   (|domain| :RANGE |EntityType| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the UniqueRule and the "key" attributes
   ;; of the (possibly joint) key for the instances of the EntityType</p>
   ;; <note>See 9.2.2.1 of ISO 10303-11:2004.</note>
   (|key-component| :RANGE |Attribute| :MULTIPLICITY (1 -1))
   
   ;; <p>Represents the position of the Unique Rule in the list of rules following
   ;; the UNIQUE keyword in the entity/type declaration.</p>
   (|position| :RANGE |Integer| :MULTIPLICITY (1 1))
   ))

;;; <p>a Selector expression that returns the Set of EntityInstances for which
;;; the given entity instance is in the range of the specified Attribute. 
;;; In effect, it returns the value of the corresponding inverse attribute
;;; for the given entity instance.</p>
;;; <note>See clause 15.26 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |UsedInRef| |Expressions| (|Selector|)
  (
   ;; <p>Represents the text of the STRING value used to refer to the Attribute
   ;; that is to be inverted.</p>
   (|id| :RANGE |ExpressText| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the UsedIn Reference and the Attribute
   ;; designated by the .id value.  
   ;; The UsedIn Reference effectively produces the "inverse" of this Attribute.</p>
   (|inverse-of| :RANGE |Attribute| :MULTIPLICITY (1 1))
   ))

;;; <p>an object that exists during an invocation of an Algorithm and contains
;;; an Instance of a specified data type.</p>
;;; <note>See 9.5.4 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |Variable| |Algorithms| (|LocalElement|)
  (
   ;; <p>represents the relationship between the Variable and an ActualType that
   ;; identifies the actual parameter data type from which the data type of the
   ;; Variable is derived.
   ;; If the Variable is declared to have a GeneralizedType, it has an ActualTypeinstead
   ;; of a fixed InstantiableType.</p>
   ;; <note>See 9.5.4 of ISO 10303-11:2004.</note>
   (|actual-type| :RANGE |ActualType| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between the Variable and the Expression
   ;; that specifies its initial-value on entry to the FunctionBody, 
   ;; which may be the body of an Algorithm or a GlobalRule</p>
   (|initial-value| :RANGE |Expression| :MULTIPLICITY (0 1))
   
   ;; <p>represents the relationship between the Variable and the LocalScope
   ;; in which it is defined.
   ;; This is a refinement of the NamedElement.namespace relationship.
   ;; Unlike many other NamedElements, the lifetime of a Variable is exactly
   ;; equal to the lifetime of the instance having the LocalScope.</p>
   (|namespace| :RANGE |LocalScope| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the Variable and the LocalScope
   ;; in which it is defined.
   ;; This is a refinement of the NamedElement.namespace relationship.
   ;; Unlike many other NamedElements, the lifetime of a Variable is exactly
   ;; equal to the lifetime of the instance having the LocalScope.</p>
   ;(|namespace| :RANGE |AlgorithmScope| :MULTIPLICITY (1 1)) ;; POD duplicate
   
   ;; <p>represents the relationship between the Variable and the LocalScope
   ;; in which it is defined.
   ;; This is a refinement of the NamedElement.namespace relationship.
   ;; Unlike many other NamedElements, the lifetime of a Variable is exactly
   ;; equal to the lifetime of the instance having the LocalScope.</p>
   ;(|namespace| :RANGE |Algorithm| :MULTIPLICITY (1 1)) ;; POD duplicate
   
   ;; <p>represents the actual data type of the Variable.  
   ;; In any given invocation, the data type of the Variable is an InstantiableType.
   ;; If the data type of the Variable is specified as an InstantiableType, it
   ;; is fixed for all invocation. 
   ;; If the data type of the Variable is specified as a GeneralizedType, the
   ;; actual data type varies from invocation to invocation, according  to the
   ;; data type of an actual parameter.</p>
   ;; <note>See 9.5.4 of ISO 10303-11:2004.</note>
   (|variable-type| :RANGE |InstantiableType| :MULTIPLICITY (0 1))
   ))

;;; <p>a Reference Expression that returns the (current) value of a given local
;;; Variable.  
;;; It can occur within Query expressions and within NamedRules, and within
;;; FunctionBodys.</p>
;;; <note>See 12.7.1 of ISO 10303-11:2004.</note>
(mofi:def-mm-class-e |VariableRef| |Expressions| (|Referencer|)
  (
   ;; <p>Represents the identifier that is the content of the reference.</p>
   (|id| :RANGE |Identifier| :MULTIPLICITY (1 1))
   
   ;; <p>represents the relationship between the VariableReference and the local
   ;; Variable to which it refers.</p>
   (|refers-to| :RANGE |Variable| :MULTIPLICITY (1 1))
   ))

(setf (mofi:abstract-p (find-class '|SimpleType|)) t)
(setf (mofi:abstract-p (find-class '|DataType|)) t)
(setf (mofi:abstract-p (find-class '|Attribute|)) t)
(setf (mofi:abstract-p (find-class '|IndexOperation|)) t)
(setf (mofi:abstract-p (find-class '|AggregateValue|)) t)
(setf (mofi:abstract-p (find-class '|ConcreteType|)) t)
(setf (mofi:abstract-p (find-class '|ConcreteValue|)) t)
(setf (mofi:abstract-p (find-class '|LocalElement|)) t)
(setf (mofi:abstract-p (find-class '|InstantiableType|)) t)
(setf (mofi:abstract-p (find-class '|Instance|)) t)
(setf (mofi:abstract-p (find-class '|Scope|)) t)
(setf (mofi:abstract-p (find-class '|TypedInstance|)) t)
(setf (mofi:abstract-p (find-class '|CommonElement|)) t)
(setf (mofi:abstract-p (find-class '|LocalScope|)) t)
(setf (mofi:abstract-p (find-class '|Algorithm|)) t)
(setf (mofi:abstract-p (find-class '|GeneralizedType|)) t)
(setf (mofi:abstract-p (find-class '|Operation|)) t)
(setf (mofi:abstract-p (find-class '|DomainConstraint|)) t)
(setf (mofi:abstract-p (find-class '|ParameterType|)) t)
(setf (mofi:abstract-p (find-class '|TypeElement|)) t)
(setf (mofi:abstract-p (find-class '|AlgorithmScope|)) t)
(setf (mofi:abstract-p (find-class '|Expression|)) t)
(setf (mofi:abstract-p (find-class '|SchemaElement|)) t)
(setf (mofi:abstract-p (find-class '|NamedElement|)) t)
(setf (mofi:abstract-p (find-class '|SimpleValue|)) t)
(setf (mofi:abstract-p (find-class '|Selector|)) t)
(setf (mofi:abstract-p (find-class '|AnonymousType|)) t)
(setf (mofi:abstract-p (find-class '|Role|)) t)
; (setf (mofi:abstract-p (find-class '|Referencer|)) t) ; pod following approach of emm-060321.lisp
(setf (mofi:abstract-p (find-class '|NamedType|)) t)
(setf (mofi:abstract-p (find-class '|FullExpression|)) t)
(setf (mofi:abstract-p (find-class '|GeneralAggregationType|)) t)
(setf (mofi:abstract-p (find-class '|DefinedType|)) t)
(setf (mofi:abstract-p (find-class '|AggregationType|)) t)

;;; End of Output

;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP
;;;  STUFF FROM STMT.LISP

;;; Blocks ------------ (POD I suppose these comments could be types....)

(mofi:def-mm-class-e |AbstractCompoundStatement| |Algorithms| (|Statement|)
   ((|body| :range |Statement| :multiplicity (0 -1))))

(setf (mofi:abstract-p (find-class '|AbstractCompoundStatement|)) t)

(mofi:def-mm-class-e |CompoundStatement| |Algorithms| (|AbstractCompoundStatement|)
   ((|body| :range |Statement| :multiplicity (1 -1))))

;;; A AbstractCompoundStatement with zero Statements in its body. 
;;; This exists only because there might be Statement.text associated with it.
;;; I suppose, I could have just used Compound Statement for that...
(mofi:def-mm-class-e |NullStatement| |Algorithms| (|AbstractCompoundStatement|)
  ((|body| :range |Statement| :multiplicity (0 0))))

;;; A CompoundStatement with a variable binding environment.
(mofi:def-mm-class-e |AliasStatement| |Algorithms| (|CompoundStatement| |LocalScope|)
  ((|variable| :range |Variable| :multiplicity (1 1))
   (|expression| :range |Expression| :multiplicity (1 1))))

;;; I call a ProcedureCallStatemetn a Block because out parameters have 
;;; an effect on the binding of variables. 
;;; Good thing you'll never see one of these!
(mofi:def-mm-class-e |ProcedureCallStatement| |Algorithms| (|Statement|)
   ((|invokes-procedure| :RANGE |Procedure| :MULTIPLICITY (1 1))
    (|actual-parameters| :RANGE |ActualParameter| :MULTIPLICITY (0 -1))))

;;; Conditional Execution -----------------

(mofi:def-mm-class-e |IfStatement| |Algorithms| (|Statement|)
   ((|condition| :range |Expression| :multiplicity (1 1) :xmi-hidden t)
    (|action| :range |Statement| :multiplicity (1 -1) :xmi-hidden t)
    (|alternative-action| :range |Statement| :multiplicity (0 -1) :xmi-hidden t)))

;;; An action that is performed when a case-labels evaluates to TRUE.
(mofi:def-mm-class-e |ConditionalAction| |Algorithms| (|Statement|)
    ;; In the CaseStatement, the conditions are evaluated in order of position.
    ;; the action of the first condition to evaluate to true is executed.       
   ((|position| :range |Integer| :multiplicity (1 1) :xmi-hidden t) 
    ;; action is executed if condition (a logical expression) evaluates to true.
    (|case-labels| :range |Expression| :multiplicity (1 -1) :xmi-hidden t)
    (|action| :range |Statement| :multiplicity (1 1)  :xmi-hidden t)))

;;; The OTHERWISE statement is just a ConditionalAction with a single selector = TRUE
(mofi:def-mm-class-e |CaseStatement| |Algorithms| (|Statement|)
   ((|selector| :range |Expression| :multiplicity (1 1) :xmi-hidden t)
    (|conditional-actions| :range |ConditionalAction| :multiplicity (0 -1) :xmi-hidden t)))

;;; Flow Control -----------------------

(mofi:def-mm-class-e |ReturnStatement| |Algorithms| (|Statement|)
   ((|expression| :range |Expression| :multiplicity (1 1) :xmi-hidden t)))

(mofi:def-mm-class-e |AssignmentStatement| |Algorithms| (|Statement|)
  ;; POD Of course, this doesn't make sense, but I don't have time...	      
  ((|place-reference| :range |Referencer| :multiplicity (1 1) :xmi-hidden t) 
   (|expression| :range |Expression| :multiplicity (1 1) :xmi-hidden t)))

(mofi:def-mm-class-e |EscapeStatement| |Algorithms| (|Statement|)
  ())	      

(mofi:def-mm-class-e |SkipStatement| |Algorithms| (|Statement|)
  ())	      

(mofi:def-mm-class-e |RepeatStatement| |Algorithms| (|Statement| |LocalScope|)
   ((|body| :range |Statement| :multiplicity (0 -1) :xmi-hidden t)
    (|controls| :range |RepeatControl| :multiplicity (0 -1) :xmi-hidden t)))

(mofi:def-mm-class-e |RepeatControl| |Algorithms| (|Statement|)
   ())

(mofi:def-mm-class-e |RepeatIncrementControl| |Algorithms| (|RepeatControl|) 
   ((|variable| :range |Variable|  :multiplicity (1 1) :xmi-hidden t)
    (|lbound|  :range |Expression| :multiplicity (1 1) :xmi-hidden t)
    (|ubound|  :range |Expression| :multiplicity (1 1) :xmi-hidden t)
    (|increment|  :range |Expression| :multiplicity (0 1) :xmi-hidden t)))

(mofi:def-mm-class-e |RepeatWhileControl| |Algorithms| (|RepeatControl|)
   ((|condition| :range |Expression| :multiplicity (1 1) :xmi-hidden t)))

(mofi:def-mm-class-e |RepeatUntilControl| |Algorithms| (|RepeatControl|)
   ((|condition| :range |Expression| :multiplicity (1 1) :xmi-hidden t)))

(setf (mofi:abstract-p  (find-class '|RepeatControl|)) t)

;;; End of file