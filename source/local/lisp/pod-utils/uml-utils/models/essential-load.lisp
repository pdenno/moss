
(in-package :mofi)

;;; Purpose: A central collection of model declarations. 

(ensure-model :ocl
  :force t :verbose t
  :features '(:always)
  :model-class 'essential-lexical-model
  :package-use-list '(:cl :closer-mop :pod :ocl :mofi)
  ;:classes-path #P"lisplib:pod-utils;uml-utils;ocl;ocl-mm.lisp"
  :postload-path #P"lisplib:pod-utils;uml-utils;ocl;types.lisp"
  :reserved-words ; Clause 7.4.9
  '("and"
    "attr" 
    "context" 
    "def" 
    "else" 
    "endif" 
    "endpackage" 
    "if" 
    "implies"
    "in"
    "inv"
    "let" 
    "not"
    "oper" 
    "or"
    "package"
    "post"
    "pre"
    "then"
    "self"
    "xor")
  :constant-strings
  '("false" 
    "self" 
    "true")
  :operator-strings
  '("abs" ; this intentionally does not include infix operators
    "allInstances" 
    "any"
    "append" 
    "asBag" 
    "asOrderedSet" 
    "asSequence" 
    "asSet" 
    "at" 
    "collect" 
    "collectNested" 
    "concat" 
    "count" 
    "div" 
    "excludes" 
    "excludesAll" 
    "excluding" 
    "exists" 
    "first" 
    "flatten" 
    "floor" 
    "forAll" 
    "in" 
    "includes" 
    "includesAll" 
    "including" 
    "indexOf" 
    "insertAt" 
    "intersection" 
    "intesection" 
    "invalid" 
    "isEmpty" 
    "isOperationCall" 
    "isSignalSent" 
    "isUnique" 
    "iterate" 
    "last" 
    "max" 
    "min" 
    "mod" 
    "not" 
    "notEmpty" 
    "oclAsType" 
    "oclIsInState" 
    "oclIsInvalid" 
    "oclIsKindOf" 
    "oclIsNew" 
    "oclIsTypeOf" 
    "oclIsUndefined" 
    "oclType" 
    "one" 
    "prepend" 
    "product" 
    "reject" 
;    "result" 2008-08-16
    "round" 
    "select" 
    "size" 
    "sortedBy" 
    "subOrderedSet" 
    "subsequence" 
    "substring" 
    "sum" 
    "symmetricDifference" 
    "toInteger" 
    "toReal" 
    "union"))

(ensure-model :mof 
	      :force t :verbose t
	      :features '(:always)
	      :model-class 'essential-compiled-model
	      :package-use-list '(:cl :pod :ocl :mofi)
	      :classes-path #P"lisplib:pod-utils;uml-utils;models;mof-mm.lisp"
	      :postload-path #P"lisplib:pod-utils;uml-utils;models;mof-postload.lisp")

(ensure-model 
  :MEXICO :force t
  :features '(:plugfest)
  :model-class 'mofi:essential-lexical-model
  :package-use-list '(:cl :pod :ocl :mofi)
  :shadow-list '(ocl:|Variable|)
  :shadowing-import-list '(ocl:value)
  :classes-path #P"lisplib:pod-utils;uml-utils;models;mexico.lisp"
  :reserved-words '("ABSTRACT" "ANDOR" "AS" "BASED_ON" "BY" "CONTEXT" "DERIVE"
		    "END_CONTEXT" "END_LOCAL" "END_MODEL" "EXTENSIBLE" 
		    "ENUMERATION" "FIXED" "FOR" "FROM" "INVERSE" "LOCAL" "MODEL"
		    "NOT" "OF" "ONEOF" "OPTIONAL" "OTHERWISE" "QUERY" "REFERENCE" 
		    "RENAMED" "SELECT" "SUBTYPE" "SUPERTYPE" "THEN" "TO" "UNIQUE" 
		    "UNTIL" "USE" "VAR" "WHERE" "WHILE" "WITH" 
		    ;; declarations
		    "CONSTANT" "ENTITY" "FUNCTION" "PROCEDURE" "RULE" "SCHEMA" "TYPE"
		    "END_CONSTANT" "END_ENTITY" "END_FUNCTION" "END_PROCEDURE" "END_RULE"
		    "END_SCHEMA" "END_TYPE" "SUBTYPE_CONSTRAINT" "END_SUBTYPE_CONSTRAINT"
		    ;; statements
		    "ALIAS" "END_ALIAS" "CASE" "END_CASE" "BEGIN" "END" "ESCAPE" "IF" 
		    "ELSE" "END_IF" "REPEAT" "END_REPEAT" "RETURN" "SKIP"
		    ;; from Express-X
		    "EACH" "ELSIF" "IDENTIFIED_BY" "INDEXING" "ORDERED_BY" "PARTITION"
		    "SOURCE" "TARGET" "DEPENDENT_MAP" "MAP" "SCHEMA_MAP" "SCHEMA_VIEW" 
		    "VIEW" "EXTENT" "END_DEPENDENT_MAP" "END_MAP" "END_SCHEMA_MAP"
		    "END_SCHEMA_VIEW" "END_VIEW"
		    ;; constant strings
		    "CONST_E" "PI" "SELF" "FALSE" "TRUE" "UNKNOWN"
		    ;; operator strings
		    "ABS" "ACOS" "ASIN" "ATAN" "BLENGTH" "COS" "EXISTS" "EXP" "FORMAT" 
		    "HIBOUND" "HIINDEX" "LENGTH" "LOBOUND" "LOINDEX" "LOG" "LOG2" "LOG10" 
		    "NVL" "ODD" "ROLESOF" "SIN" "SIZEOF" "SQRT" "TAN" "TYPEOF" "USEDIN" 
		    "VALUE" "VALUE_IN" "VALUE_UNIQUE" "IN" "LIKE" "OR" "XOR" "DIV" "MOD" 
		    "AND" "INSERT" "REMOVE"
		    ;; type strings 
		    "AGGREGATE" "ARRAY" "BAG" "BINARY" "BOOLEAN" "GENERIC" "GENERIC_ENTITY" 
		    "INTEGER" "LIST" "LOGICAL" "NUMBER" "REAL" "SET" "STRING")
  :constant-strings '("CONST_E" "PI" "SELF" "FALSE" "TRUE" "UNKNOWN")
  :operator-strings '("ABS" "ACOS" "ASIN" "ATAN" "BLENGTH" "COS" "EXISTS" "EXP" "FORMAT" 
		      "HIBOUND" "HIINDEX" "LENGTH" "LOBOUND" "LOINDEX" "LOG" "LOG2" "LOG10" 
		      "NVL" "ODD" "ROLESOF" "SIN" "SIZEOF" "SQRT" "TAN" "TYPEOF" "USEDIN" 
		      "VALUE" "VALUE_IN" "VALUE_UNIQUE" "IN" "LIKE" "OR" "XOR" "DIV" "MOD" 
		      "AND" "INSERT" "REMOVE"))

#| This is the experimental UML 2.2
(mofi:ensure-model 
 :uml :force t  :verbose t
 :features '(:plugfest)
 :depends-on-models '(:ocl)
 :shadow-list '("Boolean" "String" "Integer" "UnlimitedNatural")
 :documentation "http://www.omg.org/cgi-bin/doc?ptc/08-05-12
Document -- ptc/08-05-12 (UML 2.2 machine readable file - Superstructure XMI)
Contact: Mr. Kenneth Hussey
The document is available in the following formats:
XMI_file 	(1510529 bytes) 	alternate"
 :model-class 'mofi:essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;uml-2.2.lisp"
 :postload-path #P"lisplib:pod-utils;uml-utils;models;uml-postload.lisp")
|#

(mofi:ensure-model 
 :uml :force t  :verbose t ; note that package is already defined in mof/packages.lisp!
 :features '(:plugfest)
 :depends-on-models '(:ocl)
 :shadow-list '("Boolean" "String" "Integer" "UnlimitedNatural")
 :documentation "Using 2007-04-05 16:21:58 compiled UML 2.1.1 with patches as described
                 by the <a href='http://syseng.nist.gov/se-interop/plugfest/tools/changelog'>ChangeLog</a>.
                 This is now CVS 1.17, I think (called 'alphabetical')"
 :model-class 'mofi:essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;uml.lisp"
 :postload-path #P"lisplib:pod-utils;uml-utils;models;uml-postload.lisp")


#+plugfest
(load (compile-file #P"lisplib:pod-utils;uml-utils;mof;diff.lisp"))

;;;==========================================
;;; Plugfest exercise reference files.
;;;==========================================
(mofi:ensure-model 
 :exercise1 :force t :verbose t
 :features '(:plugfest)
 :documentation "MIG Plugfest model 'Figure 7_3-v1_0.xmi' from Kenn Hussey email to MIG, dated 2009-02-10."
 :model-class 'mofi:population
 :source-file #P"lisplib:pod-utils;uml-utils;models;exercise1.xmi"
 :model-n+1 #+plugfest(find-model :name :uml) #-plugfest nil
 :suppress-load t)

#|
(mofi:ensure-model 
 :uml :force t  :verbose t
 :features '(:plugfest)
 :depends-on-models '(:ocl)
 :shadow-list '("Boolean" "String" "Integer" "UnlimitedNatural")
 :documentation "Using OMG document 2008-11-01 UML 2.2 with patches as described
                 by the <a href='http://syseng.nist.gov/se-interop/plugfest/tools/changelog'>ChangeLog</a>."
 :model-class 'mofi:essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;uml22.lisp"
 :postload-path #P"lisplib:pod-utils;uml-utils;models;uml-postload.lisp")
|#


(mofi:ensure-model 
 "UML Standard Profile" :force t  :verbose t
 :features '(:plugfest)
 :documentation "Written by hand and only includes stereotypes used by SysML (Trace)"
 :model-class 'mofi::profile
 :classes-path #P"lisplib:pod-utils;uml-utils;models;uml-std-profile.lisp")

(mofi:ensure-model 
 "SysML" :force t  :verbose t
 :features '(:plugfest)
 :model-class 'mofi::profile
 :depends-on-models '(:ocl :uml)
 ;;  note that the following doesn't do anything anyway ;;; 2008-06-05 ????
 :package-use-list '(:cl :pod :mofi :uml :|UML Standard Profile|)
 :classes-path #P"lisplib:pod-utils;uml-utils;models;sysml-profile.lisp")

#+ap233
(mofi:ensure-model 
 :ap233 :force t  :verbose t
 :features '(:plugfest)
 :shadow-list '("Variable")
 :documentation "Created from uml2clos using AP233 ARM from David Price email, dated 2009-01-28"
 :model-class 'mofi:essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;ap233.lisp")


#-moss.exe
(mofi:ensure-model 
 :qvt :force t :verbose t
 :features '(:moss)
 :model-class 'mofi:essential-lexical-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;qvt-mm.lisp"
 :postload-path #P"lisplib:pod-utils;uml-utils;models;qvt-postload.lisp"
 :reserved-words
  '("checkonly"  ; Clause 7.13.2
    "domain" 
    "enforce" 
    "extends"
    "function" ; pod added this one
    "implementedby"
    "import" 
    "key"   ; ...and their example violates the rule that they can't be used as identifers??? 
    "overrides"
    "primitive" 
    "query"
    "relation"
    "top"
    "transformation"
    "when"
    "where"))

#-moss.exe
(ensure-model 
 "MOSScm" :force t :verbose t
 :features '(:moss)
 :documentation "From the 2008-08-09 compilation."
 :model-class 'mofi:essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;moss-cm.lisp")

;;;===========================================
;;; EDI
;;;===========================================
(ensure-model
 :edi :force t :verbose t
 :features '(:moss)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;edi.lisp"
 :postload-path #P"lisplib:pod-utils;uml-utils;models;edi-postload.lisp")

;;; MossDataElements - 
(ensure-model
 :|MossDataElements| :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;moss-de-ctrs.lisp")

;;; ORDERS
(ensure-model
 :orders :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;orders.lisp")

;;; DELJIT
(ensure-model
 :deljit :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;deljit.lisp")

;;; DESADV
(ensure-model
 :desadv :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;desadv.lisp")

;;; INVOIC
(ensure-model
 :invoic :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;invoic.lisp")

;;; IFTMIN
(ensure-model
 :iftmin :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;iftmin.lisp")

;;; IFTMBF
(ensure-model
 :iftmbf :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;iftmbf.lisp")

;;; IFTMBC
(ensure-model
 :iftmbc :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;iftmbc.lisp")

;;; IFTMCS
(ensure-model
 :iftmcs :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;iftmcs.lisp")

;;; CUSCAR
#-pilot
(ensure-model
 :cuscar :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;cuscar.lisp")

(ensure-model
 :309 :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;x12-309.lisp")

;;; IFTMAN
(ensure-model
 :iftman :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;iftman.lisp")

;;; RECADV
(ensure-model
 :recadv :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;recadv.lisp")

(ensure-model
 :315 :force t :verbose t
 :features '(:moss)
 :package-use-list '(:cl :pod :ocl :mofi :edi #:|MossDataElements|)
 :inherit-from '(#:|MossDataElements| :edi)
 :model-class 'essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;x12-315.lisp")


;;; ===============================================================================

;;; MMM
#-moss.exe
(mofi:ensure-model 
 :mmm :force t :verbose t
 :features '(:moss)
; :documentation "Built from MM_MessageConcepts0515a.mdxml compiled 2008-06-01 12:01:35"
 :documentation "Built from MM_MessageConcepts081103.mdzip compiled 2008-12-04 14:19:52"
 :model-class 'mofi:essential-compiled-model
 :classes-path #P"lisplib:pod-utils;uml-utils;models;mmm-new.lisp"
 :postload-path #P"lisplib:pod-utils;uml-utils;models;mmm-postload.lisp")


