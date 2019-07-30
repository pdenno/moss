
;;; Automatically generated from the UML Metamodel by UML Testbed tools on 2008-06-01 12:01:35
;;; Load this file with ensure-model and load-model, not load
;;; Before editing, consider whether edits belong in the generator rather than here.

(in-package :MMM)

(def-mm-enum |ContentKind|
 :MMM () (|attributes| |datavalues| |elements| |mixed| )
    "  A datatype that indicates the nature of the content of a structure.")

(def-mm-enum |DataType|
 :MMM () (|any| |code| |datetime| |decimal| 
   |double| |enumeration| |identifier| |integer| |logical| 
   |number| |opaque| |string| |void| )
    "  NIL")

(def-mm-enum |DependencyKind|
 :MMM () (|all_or_none| |atleast1| |atmost1| |exactly1| 
   |implies_all| |implies_none| |implies_one| )
    "  NIL")

(def-mm-enum |ItemKind|
 :MMM () (|comment| |simple| |structure| |value| )
    "  A type whose values are essentially identifiers for the subtypes of Item:
  simple=SimpleElement, structure=StructuredElement, value=ValueItem, comment=Comment.")

(def-mm-enum |ModelKind|
 :MMM () (|attribute_model| |element_model| |simple_content| |structured_content| )
    "  A datatype that indicates the subtype of ContentModel being instantiated.This
  attribute is not used if the implementation implicitly provides reflection.")

(def-mm-enum |PathForm|
 :MMM () (|EDIPath| |XPath| |unspecified| )
    "  An enumeration type whose values denote specific syntaxes for Path expressions.")

(def-mm-enum |StructureKind|
 :MMM () (|all| |any| |choice| |empty| 
   |sequence| )
    "  A value denoting the structuring rule for a given StructuredContent.")



(def-mm-CLASS |Attribute| :MMM NIL
"  An XML Attribute or EXPRESS Attribute encoding, a lexical Item that is
  distinguished from an Element and required to be part of one.  (Other tagging
  and representation schemes do not have this concept.)  Every Attribute
  has a model in the message definition schema(ta).On input, an Attribute
  should be present whenever it is explicitly represented in the input element,
  and when it is not explicitly represented, but has a fixed or default value.On
  output, an Attribute should be present only if it is to be represented
  explicitly in the output message.  It should have a Value if that value
  is to be represented, and no"
  ((|model| :range |AttributeModel| :multiplicity (1 1)
    :documentation
   "  the schema AttributeModel that models the Attribute and its content.")
   (|ofElement| :range |Element| :multiplicity (1 1)
    :documentation
   "  the Element that contains the Attribute.")
   (|value| :range |ValueItem| :multiplicity (1 1)
    :documentation
   "  the Value that is the content of the Attribute.On input .hasValue must
  be present whenever it is explicitly represented in the input attribute.
   When the attribute is not explicitly represented,  but has a fixed or
  default value, .hasValue shall be that value.  In some cases, an Attribute
  will be present, but have some lexical indication that it has no value.
   In that case only, .hasValue shall not be present.On output, .hasValue
  should be the Value to be represented.  .hasValue should not be present
  if the Attribute is to be represented as having no value.")))


(def-mm-CLASS |AttributeModel| :MMM (|Component|)
"  A Component that is an XML 'attribute' or an EXPRESS 'attribute'.If the
  AttributeModel provides a .defaultValue or .fixedValue, the corresponding
  runtime Attribute is always considered to be present."
  ((|defaultValue| :range |Value| :multiplicity (1 1)
    :documentation
   "  A Value to be assigned to the Attribute in a runtime Element that may,
  but does not explicitly, contain a value for the Attribute.")
   (|fixedValue| :range |Value| :multiplicity (1 1)
    :documentation
   "  The Value to be assigned to the corresponding Attribute in every runtime
  Element that may contain a value for that Attribute.")
   (|useOnNil| :range |Boolean| :multiplicity (1 1)
    :documentation
   "  True if the Attribute should appear on Nil instances of the owning Element;
  otherwise False.  This attribute is not present if the owning Element is
  not nillable.")))


(def-mm-CLASS |Comment| :MMM (|Item|)
"  A lexical item that is permitted in the content of an Element, but has
  no information content.  (It can be thought of as metadata to be read by
  a software person who is examining the internal structure of the message
  object.)"
  ((|text| :range |String| :multiplicity (1 1)
    :documentation
   "  the content of the Comment.")))


(def-mm-CLASS |Component| :MMM (|ContentModel|)
"  An abstract class representing named components of a message structure.In
  most cases, the Name of a Component actually appears in the message structure,
  while the names of other ContentModels are used only in the schema.Component
  has  two instantiable subtypes: Element(Model) and Attribute(Model) to
  allow for encoding schemas that use different forms of representation for
  different 'component' concepts."
  ((|compType| :range |String| :multiplicity (1 1)
    :documentation
   "  A value representing the term used for this kind of Component.  This value
  is never required.  It is used primarily for documentary purposes in an
  EDI schema.")
   (|contentModel| :range |ContentModel| :multiplicity (1 1)
    :documentation
   "  The ContentModel that describes the content of the runtime instances of
  the Component.")
   (|isRef| :range |Boolean| :multiplicity (1 1)
    :documentation
   "  is True if the value of the corresponding Attributes is an ID value used
  to refer to another Element  (e.g., if the XML datatype is IDREF), and
  False otherwise.<note>In XML Schema, this attribute can be derived from
  the data type of the XML Attribute (the ContentModel), but in other message
  modeling languages it is derived from other syntactic aspects.</note>")))


(def-mm-CLASS |Configuration| :MMM NIL
"  The basic concept in specializing a Message definition.  A Configuration
  is a specialization of a standard message definition that restricts the
  usages of the message elements and interprets the result for the particular
  business practices of partners.A Configuration is identified by a 'name'
  (some identification used by each party) and the standard message it specializes
  (.forMessage).A Configuration is specified by a set of Restrictions.<note>An
  EDI Message Implementation Guideline (MIG) is a Configuration.</note>"
  ((|forMessage| :range |ElementModel| :multiplicity (1 1)
    :documentation
   "  The ElementModel that is the 'message model' or 'document type' for the
  standard messages that the Configuration specializes.")
   (|keys| :range |KeyValue| :multiplicity (1 -1)
    :documentation
   "  The KeyValues to be exported in the XMI file for the Configuration.")
   (|name| :range |String| :multiplicity (1 1)
    :documentation
   "  The text string that is used to identify the Configuration among the parties
  that use it.")
   (|paths| :range |Path| :multiplicity (1 -1)
    :documentation
   "  The Paths to be exported in the XMI file for the Configuration.")
   (|restrictions| :range |Restriction| :multiplicity (1 -1)
    :documentation
   "  the set of Restrictions that make up the specification of the Configuration.")))


(def-mm-CLASS |ContentModel| :MMM NIL
"  Any description of a unit of content in a message.  It corresponds roughly
  to the XML Schema 'datatype' concept."
  ((|defines| :range |ContentModel| :multiplicity (1 -1)
    :documentation
   "  the set of ContentModels that are defined in/by this ContentModel.")
   (|desc| :range |String| :multiplicity (1 1)
    :documentation
   "  A text description/definition of the ContentModel.This may be useful in
  assisting in semantic annotation.")
   (|inModel| :range |ContentModel| :multiplicity (1 1)
    :documentation
   "  The (outer) ContentModel, if any, in which this ContentModel is defined.
   Any ContentModel that is not defined in a Schema is defined in an outer
  ContentModel.  If the ContentModel has a Name, the Name must be defined
  in the LocalNamespace of the outer ContentModel.<note>In XML Schema, a
  ContentModel can be defined in a named Complex Type (a StructuredContent)
  or in the anonymous type (contentModel) of an ElementModel.  If the ContentModel
  is defined in a named ComplexType, the corresponding StructuredContent
  is the .inModel value.  If the ContentModel is, or is defined in, the anonymous
  type of an ElementModel, the ElementModel is the .inModel value.</note>")
   (|inSchema| :range |Schema| :multiplicity (1 1)
    :documentation
   "  The Schema (and thereby the Namespace) in which the Content Model is defined,
  if any.Every ContentModel is defined in some Schema, but only a ContentModel
  whose Name is in the schema namespace has this property.")
   (|localNamespace| :range |LocalNamespace| :multiplicity (1 1)
    :documentation
   "  the local Namespace that contains Names that are only defined within the
  ContentModel.<note>This applies to ContentModels that are ElementModels
  and to ContentModels that are (named) StructuredContent models, such as
  XML 'group' and 'complex type'.</note>")
   (|name| :range |Name| :multiplicity (1 1)
    :documentation
   "  the Name, if any, that identifies the ContentModel.")
   (|title| :range |String| :multiplicity (1 1)
    :documentation
   "  The 'semantic designation' for the ContentModel, for cases where the formal
  Name for the ContentModel does not convey its role.")))

(def-mm-constraint "schema_namespace_matches_schema" |ContentModel| 
    ""
    :operation-body "not (not isNull(name) and not isNull(inSchema)) or (SchemaNamespace)(name->definedIn)->sourceSchema = inSchema;")

(def-mm-constraint "local_namespace_matches_model" |ContentModel| 
    ""
    :operation-body "not (not isNull(name) and not isNull(inModel)) or (LocalNamespace)(name->definedIn)->forModel = inModel;")

(def-mm-constraint "has_owner" |ContentModel| 
    ""
    :operation-body "isNull(self->inSchema) xor isNull(self->inModel);")


(def-mm-CLASS |ContentUse| :MMM NIL
"  A slot representing the occurrence of a given ContentModel in a StructuredContent."
  ((|content| :range |ContentModel| :multiplicity (1 1)
    :documentation
   "  The ContentModel represented by the ContentUse -- the description of the
  information unit(s) that appear in an occurrence of this ContentUse.")
   (|isConditional| :range |Boolean| :multiplicity (1 1)
    :documentation
   "  represents the EDI 'conditional' concept:true if the field (ContentModel)
  is required under some circumstancesfalse if the usage of the field is
  entirely the choice of the sender")
   (|maxOccurs| :range |Integer| :multiplicity (1 1)
    :documentation
   "  The maximum number of information units with  the associated ContentModel
  that may appear in this place in the structure.maxOccurs = 0 indicates
  that no such information units are permitted here (usually used only in
  a Restriction)maxOccurs = 1 indicates that at most one such information
  unit is permitted.  maxOccurs can have a value greater than 1, but that
  is uncommon.  If maxOccurs is not present, there is no maximum -- the number
  of corresponding information units that may appear at this point is unbounded.<note>The
  convention used here may not match that of the schema language.</note><note>The
  Java/C convention for representing a maxOccurs that is not specified is
  -1.</note>")
   (|minOccurs| :range |Integer| :multiplicity (1 1)
    :documentation
   "  The minimum number of information units with  the associated ContentModel
  that must appear in this place in the structure.minOccurs = 0 indicates
  that the information units are entirely optional.  minOccurs = 1 indicates
  that at least one is required.  minOccurs can have a value greater than
  1, but that is uncommon.<note>This attribute is not optional.  If the corresponding
  syntactic specification in the schema language is omitted,  the 'default'
  value or 'fixed' value in the schema language must be supplied here.</note>")
   (|restrictions| :range |UseRestriction| :multiplicity (1 -1)
    :documentation
   "  the set of UseRestrictions, if any, that restrict the parameters of this
  ContentUse in certain Configurations.<note> it is possible to determine
  whether the ContentUse is restricted by examining the .restrictions and
  following the links to their .owners and comparing the owner Configuration
  with the active Configuration.</note>")
   (|seqId| :range |Integer| :multiplicity (1 1)
    :documentation
   "  When the structure is a sequence, this attribute denotes the position of
  the corresponding information units in the sequence.  Otherwise it does
  not appear.In EDI messages, this is the 'sequence number' of the ContentUse
  in the next higher content model.<note>An implementation may use some other
  means of representing the position in the sequence, and in that case, this
  attribute is never used.</note>")))


(def-mm-CLASS |Core| :MMM NIL
   ""
  ())


(def-mm-CLASS |Dependency| :MMM NIL
"  A required relationship among elements of a common structure.  The relationship
  is indicated by the .kind.For the 'implies' kinds, the .onUse ContentUse
  is the antecedent -- its presence creates the requirement, and the relatedUses
  are bound by the implied constraint.For the kinds that are not 'implies'
  kinds, onUse is not specified (it has no meaning), and the relatedUses
  are bound by the stated constraint."
  ((|forStructure| :range |StructuredContent| :multiplicity (1 1))
   (|kind| :range |DependencyKind| :multiplicity (1 1)
    :documentation
   "  The nature of the Dependency -- the set constraint that it actually represents.")
   (|onUse| :range |ContentUse| :multiplicity (1 1)
    :documentation
   "  the ContentUse whose presence indicates that the 'implies' dependency applies
  to this structure.")
   (|relatedUses| :range |ContentUse| :multiplicity (1 -1)
    :documentation
   "  the ContentUses (elements of the structure) whose joint appearance is constrained
  by the Dependency.")))


(def-mm-CLASS |Element| :MMM (|Item|)
"  A named/numbered component of a message instance (even when the name/number
  does not itself occur in the instance encoding).  An Element always has
  a corresponding model in the message definition schema(ta).  In addition,
  the element instance may have a specific content model when the schema
  allows any of several content models for elements of this kind."
  ((|attributes| :range |Attribute| :multiplicity (1 -1)
    :documentation
   "  the Attributes contained in the Element.")
   (|bindings| :range |NSBinding| :multiplicity (1 -1)
    :documentation
   "  the prefix-to-Namespace bindings that are used, or are to be used, inside
  this element.<note>In general, a message Element sets the namespace bindings
  for all uses in the message.  But an element whose content is modeled as
  'any' can also supply a 'local' namespace for its actual content.</note>")
   (|datatype| :range |ContentModel| :multiplicity (1 1)
    :documentation
   "  the ContentModel that describes the actual content of this runtime Element,
  when that is not clear from the .hasModel ElementModel.  This is necessary
  when the ContentModel of the ElementModel is a a choice of SimpleContents
  ('union') and possibly in a few other cases.")
   (|id| :range ID :multiplicity (1 1)
    :documentation
   "  An encoding-specific unique identifier for the Element (instance) within
  the message, when present.  Elements may have additional keys and 'global
  identifiers' that are considered to be ordinary properties.<note>The ID
  value for an Element can be a 'local' XML ID or an ISO 10303-21 'entity
  instance name'. </note>")
   (|model| :range |ElementModel| :multiplicity (1 1)
    :documentation
   "  the schema ElementModel that models the Element and its content.")))


(def-mm-CLASS |ElementModel| :MMM (|Component|)
"  Any Component that is not an XML Attribute.  In particular, an XML Element,
  an ASN.1 element, or any EDI Component -- field, segment, group, transaction."
  ((|nillable| :range |Boolean| :multiplicity (1 1)
    :documentation
   "  True if the Element can appear with empty content (only Attributes); False
  otherwise.")))


(def-mm-CLASS |EnumItem| :MMM (|Value|)
"  A value of an enumeration type (EnumType).  All values are treated as having
  string representations. Each distinct EnumItem must have a unique representation
  within the set of EnumItems that make up the (enumeration) SimpleContent
  model.  But EnumItems of different datatypes may have the same representation."
  ())


(def-mm-CLASS ID :MMM (|Value|)
"  A value of an identifier type, a value that is the local (internal) identifier
  for some Element.An ID is a Value, not just a SimpleValue.  It is the unique
  distinguished string that identifies something, independent of any of its
  occurrences in data.Every ID has a .datatype that is the SimpleContent
  model representing the identifer datatype.However, the ID instances are
  not known at the time of Schema definition -- they are created and used
  'at runtime', i.e. in Messages that correspond to the Schema.  Therefore,an
  ID does not usually have a .owner association."
  ((|refersTo| :range |Element| :multiplicity (1 1)
    :documentation
   "  the Element to which the ID value refers.")))


(def-mm-CLASS |IntegerValue| :MMM (|Value|)
"  A value of an IntegerType."
  ((|value| :range |Integer| :multiplicity (1 1)
    :documentation
   "  The value of the IntegerType expressed as an Integer for purposes of arithmetic
  and comparison.")))


(def-mm-CLASS |Item| :MMM NIL
"  Any lexical item in a message instance, including named/numbered components
  (Elements), distinct values (ValueItems), and Comments."
  ((|inElement| :range |StructuredElement| :multiplicity (1 1))))


(def-mm-CLASS |KeyValue| :MMM NIL
"  specifies a required condition, that the value of the Element corresponding
  to the ElementModel that is the implicit end of the .componentPath is equal
  to the .matchingValue.<note>It follows that the reference ElementModel
  must have a contentModel that is a SimpleContent, and the.matchingValue
  must be a value of the data type modeled by the SimpleContent.</note>When
  the KeyValue is a condition for a PathUse, .componentPath.source must be
  the ElementModel that is the content of the ContentUse to which that PathUse
  refers.The same KeyValue can be a condition on any number of PathUses in
  different Paths."
  ((|keyPath| :range |Path| :multiplicity (1 1)
    :documentation
   "  the Path that identifies the Element whose value is to be compared.")
   (|matchingValue| :range |Value| :multiplicity (1 1)
    :documentation
   "  the required value for the Element referred to by the componentPath.  If
  the Element has that value, the comparison represented by the KeyValue
  is 'satisfied' (true); otherwise the comparison is not 'satisfied' (false).")))


(def-mm-CLASS |ListValue| :MMM (|ValueItem|)
"  A Value that is actually a sequence of SimpleValues or ListValues.  ListValues
  are only considered to exist in runtime occurrences -- they are ad hoc
  sequences of ValueItems.A ListValue is an occurrence of a structure corresponding
  to a StructuredContent model.In XML, a ListValue is a value of type xsd:list
  -- a sequence of simple values separated by spaces.In EXPRESS Clear Text
  Encoding, a ListValue is a value of an aggregation type -- a parenthesized
  sequence of Values separated by commas."
  ((|datatype| :range |StructuredContent| :multiplicity (1 1))
   (|items| :range |ValueItem| :multiplicity (1 -1)
  :is-ordered-p t 
    :documentation
   "  the sequence of ValueItems that nominally contain the Values in the ListValue.<note>The
  .position of the ValueItem may be used to construct the intended ordering,
  or the implementation mechanism may impose the intended ordering.</note>")))


(def-mm-CLASS |LocalNamespace| :MMM (|Namespace|)
"  A Namespace of Names that are defined only within the structure of a given
  ElementModel. The name and/or number values need only be unique within
  that context."
  ((|forModel| :range |ContentModel| :multiplicity (1 1)
    :documentation
   "  the ContentModel that is the scope of the (local) Namespace.")))


(def-mm-CLASS |NSBinding| :MMM NIL
"  A 'namespace binding' -- the association of a part of a name (the .prefix)
  with a Namespace.  This idea exists in both XML Schema and in ASN.1 'external
  names'.Every NSBinding is owned by, and applies to the Names used in, either
  a Schema or a runtime Element.  Exception: In defining forms to be used
  for runtime encoding, a NSBinding for a given SchemaNamespace may be specified
  (as .useBinding) before any corresponding Element is constructed."
  ((|inElement| :range |Element| :multiplicity (1 1)
    :documentation
   "  the runtime Element, if any, for which the namespace binding is created.")
   (|inSchema| :range |Schema| :multiplicity (1 1)
    :documentation
   "  The Schema, if any, to which the NSBinding belongs.")
   (|prefix| :range |String| :multiplicity (1 1)
    :documentation
   "  That part of a Name that indicates the Namespace to which the local part
  of the name belongs.  The prefix is unique within the set of NSBindings
  for a given Schema, or a given runtime Element.In XML Schema, the prefix
  is an XML name.  In ASN.1, the 'prefix' is an external schema number.")
   (|refersTo| :range |SchemaNamespace| :multiplicity (1 1)
    :documentation
   "  The Namespace that is bound to the .prefix by the NSBinding.")))


(def-mm-CLASS |Name| :MMM NIL
"  <p> the reference identifier for a ContentModel.  It is used to refer to
  the ContentModel within the schema definition, , and possibly in runtime
  Messages.</p><p>Technically, Names come in two kinds:<br><ls><li>Local
  name: A Name that is defined in a local namespace, i.e., relative to the
  ElementModel whose structure contains the ContentModel it names.  The name
  and/or number values need only be unique within that context.  The prefix
  is never present for a local name.<li>Qualified name: a Name that is defined
  in a schema Namespace.  The ContentModel named by a QName can be referred
  to anywhere in the Schema that defines it, and in other Schemas that import
  it.  The prefix is always present in a qualified name.</ls>"
  ((|definedIn| :range |Namespace| :multiplicity (1 1)
    :documentation
   "  the Namespace in which the Q(ualified)Name is defined.")
   (|modelKind| :range |ModelKind| :multiplicity (1 1)
    :documentation
   "  The (sub)type of ContentModel that this Name names.Technically, this attribute
  is derived from the nature of the .refersTo ContentModel, but the Name
  may be encountered before the actual ContentModel definition.The namespace
  rules for XML Schema allow two ContentModels of different kinds, e.g. a
  datatype (SimpleContent or StructuredContent) and an element, to have the
  same 'name'.  So XMLSchema Names are distinguished by .name and .modelKind.")
   (|name| :range |String| :multiplicity (1 1)
    :documentation
   "  The string value that is used to name the ContentModel object.  In XML,
  this is the 'local part' of the name, and it is required if the ContentModel
  has a Name.  In ASN.1, this is the 'name' part of the 'name and number'
  form, and is optional.In EDI, this is the 'term' for the element, if any,
  and it is always optional.")
   (|refersTo| :range |ContentModel| :multiplicity (1 1)
    :documentation
   "  the ContentModel to which the Name refers.")))


(def-mm-CLASS |Namespace| :MMM NIL
"  A scope in which a given name string refers to a single object, or a single
  object in a given class.  For purposes of this model, a Namespace is either
  a 'schema namespace' or a 'local namespace'.  A schema namespace is derived
  from a sourceSchema that defines the named objects and has an identifier
  that is a URI.  A local namespace is associated with a specific ContentModel
  (forModel) and contains the Names that are defined only within the scope
  of that ContentModel."
  ((|names| :range |Name| :multiplicity (1 -1))))


(def-mm-CLASS |Path| :MMM NIL
"  A path through the containment model to a specific element (and its content
  model).  A path begins with a source element (which is sometimes implicit)
  and follows a sequence of links of the form:  via contentModel to StructuredElement
  to ContentUse to ElementModel via contentModel to ...A Path is considered
  to end at the ElementModel that is the content of the last ContentUse in
  the sequence.  In some cases, however, the reference is actually to the
  contentModel for that ElementModel.An abstract Path is a route through
  the Component models in the schema, captured as a sequence of PathUses
  that do not involve conditions or references to slots.  An abstract Path
  may be represented solely by an expression."
  ((|endLeg| :range |PathLeg| :multiplicity (1 1)
    :documentation
   "  the last PathLeg in the Path.  It refers indirectly to the ContentModel
  at the end of the Path.")
   (|expression| :range |String| :multiplicity (1 1)
    :documentation
   "  the representation of the path in some formal language, such as an XPath
  or an EDIPath.")
   (|firstLeg| :range |PathLeg| :multiplicity (1 1)
    :documentation
   "  the first of a sequence of PathLegs that define the Path.")
   (|form| :range |PathForm| :multiplicity (1 1)
    :documentation
   "  the notation in which the Path expression, if any, is stated.form is present
  if and only if expression is present.")
   (|source| :range |ElementModel| :multiplicity (1 1)
    :documentation
   "  The ElementModel that is the explicit or implicit starting point for the
  Path.")))


(def-mm-CLASS |PathLeg| :MMM NIL
"  A step/leg on a Path; a reference from a Path to the ContentUse that represents
  that step in the Schema. The Path Leg refers to all occurrences of that
  ContentUse (within the previous constraints on the Path) if it has no attached
  qualifiers.  If qualifiers are attached, it refers only to occurrences
  of the ContentUse that satisfy the .qualifier conditions associated with
  the PathLeg.Every PathLeg is either the first leg of the Path and has the
  .onPath relationship to the Path, or it has some previous leg identified
  by the .lastLeg relationship.<note>This model is made necessary by implementation
  concerns: One wants to navigate the Path forward and backward via the PathLegs
  (as opposed to passing iterators that point to the PathLegs).  And  the
  EMF XMI export rules require every PathLeg to have exactly one owner. 
  And if they are all owned by the Path, that is a different relationship
  from firstLeg or endLeg.</note>"
  ((|lastLeg| :range |PathLeg| :multiplicity (1 1)
    :documentation
   "  the previous PathLeg on the Path, if any.Every PathLeg belongs either to
  a .lastLeg or to the .onPath Path.")
   (|nextLeg| :range |PathLeg| :multiplicity (1 1)
    :documentation
   "  the next PathLeg on the Path, if any.")
   (|onPath| :range |Path| :multiplicity (1 1)
    :documentation
   "  the Path to which this PathLeg belongs.  This relationship is instantiated
  only by the firstLeg; each other Leg nominally belongs to its predecessor.")
   (|qualifiers| :range |KeyValue| :multiplicity (1 -1)
    :documentation
   "  the (set of) conditions (denoted by KeyValues) that identify a given instance
  of the ContentUse which the PathUse selects.  The selected instances are
  those for which *all* of the conditions associated with the PathUse are
  satisfied.")
   (|selects| :range |ContentUse| :multiplicity (1 1)
    :documentation
   "  the ContentUse to which the PathUse refers.")
   (|slot| :range |Integer| :multiplicity (1 1)
    :documentation
   "  specifies a specific position in a ContentUse for which maxOccurs is greater
  than 1 (or unspecified).  It is interpreted as including in the Path only
  the element in that position.<note>This is an alternative to specifying
  .conditions that determine which occurrences are included.</note>")))


(def-mm-CLASS |PathRestriction| :MMM (|Restriction|)
"  <html>  <head>      </head>  <body>    <p>      A restriction that constrains
  the number of occurrences of the path it       applies to. It appliesTo
  a Path with KeyValues on one or more of the       PathUses it involves,
  requiring that the number of occurrences of a Path       with those values
  satisfies:    </p>    <p>      minOccurs &lt;= occurrences &lt;= maxOccurs
  (if specified)    </p>  </body></html>"
  ((|maxOccurs| :range |Integer| :multiplicity (1 1)
    :documentation
   "  the maximum number of appearances of the Path within the source.  In particular,0
  indicates the Path may not appear1 indicates that the Path must be uniquenot
  present (or -1 in C/Java) indicates that the number of occurrences is unbounded.")
   (|minOccurs| :range |Integer| :multiplicity (1 1)
    :documentation
   "  the minimum number of times the path must appear (within the source)")))


(def-mm-CLASS |RepositorySet| :MMM NIL
"  The set of representation schemas for some related set of messages and
  message elements."
  ((|messages| :range |ElementModel| :multiplicity (1 -1)
    :documentation
   "  the 'root' ElementModels that are models of messages.")
   (|name| :range |String| :multiplicity (1 1))
   (|namespaces| :range |SchemaNamespace| :multiplicity (1 -1))
   (|schemas| :range |Schema| :multiplicity (1 -1)
    :documentation
   "  the Schemas that are contained in the repository.Note:  Schemas are said
  to be contained in only one Repository, which is nonsense, but the tooling
  requires the black-diamond nonsense in order to export the M1 model correctly.")))


(def-mm-CLASS |Restriction| :MMM NIL
"  An abstract class representing the specification of one specialization
  in a Configuration.  Every actual Restriction is either a UseRestriction
  or a TypeRestriction.A Restriction may apply to all instances of the associated
  ContentUse or SimpleContent, or it may apply only to occurrences of the
  ContentUse or SimpleContent in specific larger structures.  In the latter
  case, the .appliesTo (Path) relationship specifies the occurrences to which
  the Restriction applies."
  ((|appliesTo| :range |Path| :multiplicity (1 -1)
    :documentation
   "  Specifies the Path that specifies the particular occurrences of the ContentUse
  or SimpleContent to which the Restriction applies.  If appliesTo is not
  present, the Restriction applies to all occurrences of the associated ContentUse
  or SimpleContent within the Message structure.")
   (|owner| :range |Configuration| :multiplicity (1 1)
    :documentation
   "  The Configuration of which this Restriction is a part.<note>In general,
  a model repository may contain multiple Configurations for the same messages.
   This link supports backward reasoning from a ContentUse to its UseRestrictions
  to their Configuration, and similarly from a SimpleContent to its TypeRestrictions
  to their Configuration, to determine whether the particular Restriction
  applies in the active context.</note>")))


(def-mm-CLASS |Schema| :MMM NIL
"  The unit of specification of a representation model -- an XML Schema, an
  ASN.1 schema, an EDI dictionary."
  ((|bindings| :range |NSBinding| :multiplicity (1 -1)
    :documentation
   "  The Namespace Bindings that are present in the Schema, which identify the
  external Schemas that are referred to in ContentModels in the Schema.")
   (|defines| :range |ContentModel| :multiplicity (1 -1)
    :documentation
   "  The ContentModels whose names are defined in the schemaNamespace, i.e.,
  those that are defined 'at the schema level'.")
   (|language| :range |String| :multiplicity (1 1)
    :documentation
   "  The language in which the original Schema was written: XMLSchema, EDI MIG,
  ASN.1, EXPRESS.")
   (|schemaNamespace| :range |SchemaNamespace| :multiplicity (1 1)
    :documentation
   "  The Namespace whose terms are defined in the Schema (the 'target namespace').")))


(def-mm-CLASS |SchemaNamespace| :MMM (|Namespace|)
"  A schema namespace is a Namespace that is derived from a sourceSchema that
  defines the named objects.  It has an identifier that is a URI."
  ((URI :range |String| :multiplicity (1 1)
    :documentation
   "  The Universal Resource Identifier that identifies this Namespace uniquely
  on the Web.  In the case of ASN.1, it is an object-identifier represented
  using the IETF RFC 3406 format.")
   (|sourceSchema| :range |Schema| :multiplicity (1 1)
    :documentation
   "  The Schema, if any, that defines the terms in this Namespace.")
   (|useBinding| :range |NSBinding| :multiplicity (1 1))))

(def-mm-constraint "has_scope" |SchemaNamespace| 
    ""
    :operation-body "exists(self->sourceSchema) OR exists(self->forModel);
A Nmespace must have a scope: either a Schema or a ContentModel.")


(def-mm-CLASS |SimpleContent| :MMM (|ContentModel|)
"  An abstract class representing a category of Values that have common characteristics
  and support a common set of operations.A ContentModel for which the corresponding
  information unit is a (nominally) single datum -- a value of a given DataType
  with a corresponding representation."
  ((|base| :range |DataType| :multiplicity (1 1))
   (|length| :range |Integer| :multiplicity (1 1)
    :documentation
   "  the number of characters used in representing each of the information units
  that correspond to this ContentModel.This value is used only for some EDI
  'fields'.  When it is used, the .separator attribute is not present.")
   (|ownedValues| :range |Value| :multiplicity (1 -1)
    :documentation
   "  The Values associated with the SimpleContent by the Schema, as distinct
  from those associated only by runtime occurrences.")
   (|restrictions| :range |TypeRestriction| :multiplicity (1 -1)
    :documentation
   "  the set of TypeRestrictions, if any, that restrict the parameters of this
  SimpleContent model in certain Configurations.<note> it is possible to
  determine whether the SimpleContent is restricted by examining the .restrictions
  and following the links to their .owners and comparing the owner Configuration
  with the active Configuration.</note>")
   (|values| :range |Value| :multiplicity (1 -1)
    :documentation
   "  The values associated with the SimpleContent model at runtime, i.e., in
  a Message.<note>It is important that this relationship is navigable for
  finding ID values.</note>")))


(def-mm-CLASS |SimpleElement| :MMM (|Element|)
"  An Element that nominally contains a single data value.  (See ListValue
  for the exceptions.)A SimpleElement that has no .hasValue property is 'empty'
  or 'nil'."
  ((|value| :range |SimpleValue| :multiplicity (1 1)
    :documentation
   "  the Value that is the content of the SimpleElement..hasValue shall be present
  if the Element was or is to be represented as having content.  In some
  cases, the Value may be the string of length 0..hasValue shall be absent
  if the Element was or is to be represented as 'empty' or 'nil'.")))


(def-mm-CLASS |SimpleValue| :MMM (|ValueItem|)
"  A single occurrence of a Value of some DataType.  In general, neither the
  (abstract) Value to which the occurrence corresponds nor the datatype of
  the SimpleValue needs to be captured.  The ElementModel or AttributeModel
  conveys the SimpleContent model in most cases."
  ((|datatype| :range |SimpleContent| :multiplicity (1 1)
    :documentation
   "  The datatype used to interpret the SimpleValue representation, when required.<note>Representing
  this relationship is rarely required.</note>")
   (|modelValue| :range |Value| :multiplicity (1 1)
    :documentation
   "  The conceptual Value that is represented in the SimpleValue occurrence.This
  link is only provided when it is necessary to disambiguate the intended
  Value.  In most cases, the intended data type of the Value can be determined
  from the governing Schema and the context of appearance of the SimpleValue,
  and then the intended value can be determined from the representation.")
   (|representation| :range |String| :multiplicity (1 1)
    :documentation
   "  The string of characters that was or is to be used to represent the SimpleValue.")))


(def-mm-CLASS |StructuredContent| :MMM (|ContentModel|)
"  A ContentModel that includes one or more subordinate information units,
  each of which has its own ContentModel.  A StructuredContent has a specific
  'structureKind' that describes the relationship of the subordinate information
  units to the overall ContentModel and to each other."
  ((|constraints| :range |Dependency| :multiplicity (1 -1))
   (|contains| :range |ContentUse| :multiplicity (1 -1)
  :is-ordered-p t 
    :documentation
   "  the ContentUse objects that describe the elements of the structure.  The
  relationship is ordered when the structure (.structureKind) is a sequence.
   (It is therefore modeled as 'ordered', but the order has no meaning when
  the structure is choice or all.)")
   (|contentKind| :range |ContentKind| :multiplicity (1 1)
    :documentation
   "  a value indicating the nature of the content models occurring in the structure:
  elements, attributes, values (SimpleContent) or mixed.")
   (|structureKind| :range |StructureKind| :multiplicity (1 1)
    :documentation
   "  <p>A value denoting the nature of the structure:<br><ls><li>'sequence'
  = a sequence of information units that must occur in the given order<li>'set'
  = a set of information units that may occur in any order<li>'choice' =
  a set of information units of which exactly one occurs in any given instance
  of the structure.</ls>")))


(def-mm-CLASS |StructuredElement| :MMM (|Element|)
"  An Element whose content is a structure of nested lexical Items: Elements,
  Values, and Comments.A StructuredElement that has no .items is 'empty'
  or 'nil'."
  ((|items| :range |Item| :multiplicity (1 -1)
  :is-ordered-p t 
    :documentation
   "  the Items contained in the StructuredElement.  The items are always ordered
  in the sequence in which they were presented (on input) and the sequence
  in which they are to be presented (on output), regardless of the nominal
  structure.")))


(def-mm-CLASS |TypeRestriction| :MMM (|Restriction| |SimpleContent|)
"  <html>  <head>      </head>  <body>    <p>      A Restriction that modifies
  the parameters of a SimpleContent model,       i.e. a data type. The restriction
  can be on the length or values of the       SimpleContent. Technically,
  it can also change the base type, although       consistency with the standard
  would require the new type to be another       String type or another Numeric
  type.    </p>    <p>          </p>    <p>      &lt;note&gt;A TypeRestriction
  can change the allowable values of the       SimpleContent by enumerating
  the ones it allows.&lt;/note&gt;    </p>    <p>          </p>    <p>  
     A TypeRestriction is modeled as a subclass of SimpleContent, so that
  the       TypeRestriction itself has all the properties of a SimpleContent,
  and       can override the corresponding property of the SimpleContent
  it       resricts. It can be distinguished from an &quot;ordinary&quot;
  SimpleContent model       by the presence of the .restricts attribute.
     </p>  </body></html>"
  ((|restricts| :range |SimpleContent| :multiplicity (1 1)
    :documentation
   "  The SimpleContent model that is restricted by the TypeRestriction.")))


(def-mm-CLASS |UseRestriction| :MMM (|Restriction| |ContentUse|)
"  <html>  <head>      </head>  <body>    <p>      A Restriction that alters
  the parameters of a given ContentUse. In       particular, it allows both
  minOccurs and maxOccurs to be changed.       Technically it also allows
  the ContentModel for the ContentUse to be       replaced. The .restricts
  attribute identifies the ContentUse that is       being restricted.   
  </p>    <p>      The form of the UseRestriction is modeled as a &quot;replacement&quot;
  ContentUse.       It is distinguished from an &quot;ordinary&quot; ContentUse
  in two ways:    </p>    <p>      &lt;ls&gt;    </p>    <p>      &lt;li&gt;A
  UseRestriction is not contained in a StructuredContent model per      
  se; and &lt;/li&gt;    </p>    <p>      &lt;li&gt;A UseRestriction always
  has a .restricts value and a .owner       value.&lt;/li&gt;    </p>   
  <p>      &lt;/ls&gt;    </p>    <p>      &lt;note&gt;It is possible that
  UseRestriction sets the maxOccurs value to       zero, which specifies
  that this component of the given structure never       occurs (is unused)
  in the configured Message.&lt;/note&gt;    </p>  </body></html>"
  ((|restricts| :range |ContentUse| :multiplicity (1 1)
    :documentation
   "  the ContentUse whose parameters are restricted by the UseRestriction.")))


(def-mm-CLASS |Value| :MMM NIL
"  A datum -- a specific value of a given data type.Value models the appearance
  of a datatype value in a Schema, and in any other case where the unique
  Value itself, as distinct from its occurrences, is what is meant."
  ((|datatype| :range |SimpleContent| :multiplicity (1 1)
    :documentation
   "  the SimpleContent model (data type) that conveys the intended interpretation
  of the Value.<note>A Value always has a datatype model.  It is here modeled
  as having multiplicity 0..1, because it is not always necessary to capture
  this relationship in the case of IDs, which are runtime instances.</note>")
   (|form| :range |String| :multiplicity (1 1))
   (|owner| :range |SimpleContent| :multiplicity (1 1)
    :documentation
   "  For a value defined or used in a Schema, the SimpleContent model representing
  its datatype.Every Value that appears in the Schema must have an .owner
  that owns it.  The relationship is marked 0..1 because some Values occur
  only at runtime.<note>This association is semantically the same as Value.datatype;
  but it is necessary for the proper XMI export of the Schema.  At the same
  time, it is important that values that become associated with the SimpleContent
  type at runtime (namely IDs) are *not* modeled as part of the Schema.</note>")))


(def-mm-CLASS |ValueItem| :MMM (|Item|)
"  A use or occurrence of a Value."
  ((|encoding| :range |String| :multiplicity (1 1)
    :documentation
   "  The form in which the bits or characters of the Value are encoded into
  octets: UTF-8, UTF-16, base64, hexadecimal, etc.Assuming that any implementation
  of the model has a default encoding, this property is only required for
  values for which the encoding is not the default.")
   (|inList| :range |ListValue| :multiplicity (1 1)
    :documentation
   "  The ListValue in which the ValueItem occurs.")))

(with-slots (mofi::abstract-classes) *model*
    (setf mofi::abstract-classes '(|ContentModel| |Restriction| |Item| |Component| |Namespace| |ValueItem| |Element|))) 

;;; End of Output