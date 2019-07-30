
;;; Generated 2008-04-29 14:40:55 using qvt2lisp. 

(in-package "umlToRdbms")

(DEFMETHOD QVT-GO
  ((TRANS (EQL '|umlToRdbms|)))
  "Toplevel method to execute all top relations"
  (LET ((*MODEL* (FIND-MODEL :NAME "umlToRdbms")))
    (RELATION-EXECUTOR '|PackageToSchema| NIL)
    (RELATION-EXECUTOR '|ClassToTable| NIL)
    (RELATION-EXECUTOR '|AssocToFKey| NIL)))

(DEFUN GET-KEY-INFO (CLASS &KEY OBJECT-SET)
  "Returns a list of key properties for the argument CLASS."
  (IF OBJECT-SET
      '(|ForeignKey| |Schema| |Column| |Key| |Table|)
    (CASE CLASS
      (|ForeignKey| '((|name| |owner|)))
      (|Schema| '((|name|)))
      (|Column| '((|name| |owner|)))
      (|Key| '((|name| |owner|)))
      (|Table| '((|name| |schema|))))))

;;; ========== Relation PackageToSchema  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|PackageToSchema|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|PackageToSchema| '|uml| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|PackageToSchema|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|PackageToSchema|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|PackageToSchema| '|rdbms| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?P ?S))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|PackageToSchema|)) (DOM (EQL '|uml|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?PN ?P) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('|SimpleUML|::|uml|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (|SimpleUML|:|Package| , ?P)
                        `
                        (|SimpleUML|::|NamedElement.name|
                         ,
                         ?P
                         ,
                         ?PN))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|PackageToSchema|)) (DOM (EQL '|rdbms|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?PN ?S) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|SimpleRDBMS|::|rdbms|)
      (TRIE-ADD ` (|SimpleRDBMS|:|Schema| , ?S))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?S
                 ,
                 ?PN)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|PackageToSchema|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?S ?PN) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?S-P (QVT-BOUNDP ?S)) (?PN-P (QVT-BOUNDP ?PN)))
      (WHEN (AND (QVT-UNBOUNDP ?S) (QVT-BOUNDP ?PN))
        (SETF ?S
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|Schema|
                                :PROPERTIES
                                '(|name|)
                                :VALUES
                                (LIST ?PN))))
      (IF (OR (AND (QVT-BOUNDP ?S) (NOT ?S-P))
              (AND (QVT-BOUNDP ?PN) (NOT ?PN-P)))
          (KEY-COMPLETER '|PackageToSchema| (BIND-VARS ?S ?PN))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?S ?S) (CONS '?PN ?PN))
                   :KEY
                   #'CDR)))))

;;; ========== Relation ClassToTable  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|ClassToTable|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|ClassToTable| '|uml| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|ClassToTable|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|ClassToTable|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|ClassToTable| '|rdbms| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?C ?T))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|ClassToTable|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?C ?A ?P) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?C) (QVT-BOUNDP ?A) (QVT-BOUNDP ?P))
      (VARS ?C ?A ?P)
      (ERROR "Insufficient specification to when-where ClassToTable"))
    (LET ((?T +QVT-UNBOUND+)
          (?PREFIX +QVT-UNBOUND+)
          (?S +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|ClassToTable|)
        (QVT-SETQ-WHEN ((?P ?P) (?S ?S))
                       (RELATION-EXECUTOR '|PackageToSchema|
                                          (BIND-VARS-TO '?P
                                                        ?P
                                                        '?S
                                                        ?S))))
      (LET ((KEYS
             (KEY-COMPLETER '|ClassToTable|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?P
                                                     ?S
                                                     ?A
                                                     ?PREFIX
                                                     ?C
                                                     ?T)))))
        (WITH-WHERE (|ClassToTable|)
          (SETF ?PREFIX "")
          (QVT-SETQ-WHERE ((?A ?A) (?T ?T) (?PREFIX ?PREFIX))
                          (RELATION-EXECUTOR '|AttributeToColumn|
                                             (APPEND-BINDS KEYS
                                                           (BIND-VARS-TO '?A
                                                                         ?A
                                                                         '?T
                                                                         ?T
                                                                         '?PREFIX
                                                                         ?PREFIX)))))
        (APPEND-BINDS KEYS (BIND-VARS ?P ?S ?A ?PREFIX ?C ?T))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|ClassToTable|)) (DOM (EQL '|uml|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?CN ?A ?P ?C) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('|SimpleUML|::|uml|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (|SimpleUML|:|Class| , ?C)
                        `
                        (|SimpleUML|::|PackageElement.namespace|
                         ,
                         ?C
                         ,
                         ?P)
                        `
                        (|SimpleUML|:|Package| , ?P)
                        `
                        (|SimpleUML|::|Class.attribute| , ?C , ?A)
                        `
                        (|SimpleUML|:|Attribute| , ?A)
                        `
                        (|SimpleUML|::|UMLModelElement.kind|
                         ,
                         ?C
                         "Persistent")
                        `
                        (|SimpleUML|::|NamedElement.name|
                         ,
                         ?C
                         ,
                         ?CN))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|ClassToTable|)) (DOM (EQL '|rdbms|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?K ?CL ?CN ?S ?T) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|SimpleRDBMS|::|rdbms|)
      (TRIE-ADD ` (|SimpleRDBMS|:|Table| , ?T))
      (TRIE-ADD ` (|SimpleRDBMS|::|Table.schema| , ?T , ?S))
      (TRIE-ADD ` (|SimpleRDBMS|:|Schema| , ?S))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?T
                 ,
                 ?CN))
      (TRIE-ADD ` (|SimpleRDBMS|::|Table.column| , ?T , ?CL))
      (TRIE-ADD ` (|SimpleRDBMS|:|Column| , ?CL))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?CL
                 ,
                 (OCL-+ ?CN "_tid")))
      (TRIE-ADD ` (|SimpleRDBMS|::|Column.type| , ?CL "NUMBER"))
      (TRIE-ADD ` (|SimpleRDBMS|::|Column.owner| , ?CL , ?T))
      (TRIE-ADD ` (|SimpleRDBMS|::|Table.key| , ?T , ?K))
      (TRIE-ADD ` (|SimpleRDBMS|:|Key| , ?K))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?K
                 ,
                 (OCL-+ ?CN "_pk")))
      (TRIE-ADD ` (|SimpleRDBMS|::|Key.owner| , ?K , ?CL)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|ClassToTable|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?S ?T ?K ?CN ?CL) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?S-P (QVT-BOUNDP ?S))
          (?T-P (QVT-BOUNDP ?T))
          (?K-P (QVT-BOUNDP ?K))
          (?CN-P (QVT-BOUNDP ?CN))
          (?CL-P (QVT-BOUNDP ?CL)))
      (WHEN (AND (QVT-UNBOUNDP ?T) (QVT-BOUNDP ?CN) (QVT-BOUNDP ?S))
        (SETF ?T
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|Table|
                                :PROPERTIES
                                '(|name| |schema|)
                                :VALUES
                                (LIST ?CN ?S))))
      (WHEN (AND (QVT-UNBOUNDP ?CL) (QVT-BOUNDP ?CN) (QVT-BOUNDP ?T))
        (SETF ?CL
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|Column|
                                :PROPERTIES
                                '(|name| |owner|)
                                :VALUES
                                (LIST (OCL-+ ?CN "_tid") ?T))))
      (WHEN (AND (QVT-UNBOUNDP ?K) (QVT-BOUNDP ?CN) (QVT-BOUNDP ?CL))
        (SETF ?K
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|Key|
                                :PROPERTIES
                                '(|name| |owner|)
                                :VALUES
                                (LIST (OCL-+ ?CN "_pk") ?CL))))
      (IF (OR (AND (QVT-BOUNDP ?S) (NOT ?S-P))
              (AND (QVT-BOUNDP ?T) (NOT ?T-P))
              (AND (QVT-BOUNDP ?K) (NOT ?K-P))
              (AND (QVT-BOUNDP ?CN) (NOT ?CN-P))
              (AND (QVT-BOUNDP ?CL) (NOT ?CL-P)))
          (KEY-COMPLETER '|ClassToTable| (BIND-VARS ?S ?T ?K ?CN ?CL))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?S ?S)
                         (CONS '?T ?T)
                         (CONS '?K ?K)
                         (CONS '?CN ?CN)
                         (CONS '?CL ?CL))
                   :KEY
                   #'CDR)))))

;;; ========== Relation AttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|AttributeToColumn|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|AttributeToColumn| '|uml| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|AttributeToColumn|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|AttributeToColumn|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|AttributeToColumn| '|rdbms| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?A ?T ?PREFIX))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|AttributeToColumn|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?PREFIX ?A) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?PREFIX) (QVT-BOUNDP ?A))
      (VARS ?PREFIX ?A)
      (ERROR "Insufficient specification to when-where AttributeToColumn"))
    (LET ((?T +QVT-UNBOUND+) (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|AttributeToColumn|))
      (LET ((KEYS
             (KEY-COMPLETER '|AttributeToColumn|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?A ?T ?PREFIX)))))
        (WITH-WHERE (|AttributeToColumn|)
          (QVT-SETQ-WHERE ((?A ?A) (?T ?T) (?PREFIX ?PREFIX))
                          (RELATION-EXECUTOR '|PrimitiveAttributeToColumn|
                                             (APPEND-BINDS KEYS
                                                           (BIND-VARS-TO '?A
                                                                         ?A
                                                                         '?T
                                                                         ?T
                                                                         '?PREFIX
                                                                         ?PREFIX))))
          (QVT-SETQ-WHERE ((?A ?A) (?T ?T) (?PREFIX ?PREFIX))
                          (RELATION-EXECUTOR '|ComplexAttributeToColumn|
                                             (APPEND-BINDS KEYS
                                                           (BIND-VARS-TO '?A
                                                                         ?A
                                                                         '?T
                                                                         ?T
                                                                         '?PREFIX
                                                                         ?PREFIX)))))
        (APPEND-BINDS KEYS (BIND-VARS ?A ?T ?PREFIX))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|AttributeToColumn|)) (DOM (EQL '|uml|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?A) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('|SimpleUML|::|uml|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS ` (|SimpleUML|:|Attribute| , ?A))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|AttributeToColumn|)) (DOM (EQL '|rdbms|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?T) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|SimpleRDBMS|::|rdbms|)
      (TRIE-ADD ` (|SimpleRDBMS|:|Table| , ?T)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|AttributeToColumn|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?T) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?T-P (QVT-BOUNDP ?T)))
      (IF (OR (AND (QVT-BOUNDP ?T) (NOT ?T-P)))
          (KEY-COMPLETER '|AttributeToColumn| (BIND-VARS ?T))
        (REMOVE-IF #'QVT-UNBOUNDP (LIST (CONS '?T ?T)) :KEY #'CDR)))))

;;; ========== Relation PrimitiveAttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|PrimitiveAttributeToColumn|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|PrimitiveAttributeToColumn|
                              '|uml|
                              BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|PrimitiveAttributeToColumn|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|PrimitiveAttributeToColumn|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|PrimitiveAttributeToColumn|
                               '|rdbms|
                               COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?A ?T ?PREFIX))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|PrimitiveAttributeToColumn|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?PREFIX ?A ?PN ?AN) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?PREFIX)
                 (QVT-BOUNDP ?A)
                 (QVT-BOUNDP ?PN)
                 (QVT-BOUNDP ?AN))
      (VARS ?PREFIX ?A ?PN ?AN)
      (ERROR "Insufficient specification to when-where PrimitiveAttributeToColumn"))
    (LET ((?T +QVT-UNBOUND+)
          (?SQLTYPE +QVT-UNBOUND+)
          (?CN +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|PrimitiveAttributeToColumn|))
      (LET ((KEYS
             (KEY-COMPLETER '|PrimitiveAttributeToColumn|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?CN
                                                     ?AN
                                                     ?SQLTYPE
                                                     ?PN
                                                     ?A
                                                     ?T
                                                     ?PREFIX)))))
        (WITH-WHERE (|PrimitiveAttributeToColumn|)
          (SETF ?CN
                (OCL-IF (OCL-= ?PREFIX "")
                        ?AN
                        (OCL-+ (OCL-+ ?PREFIX "_") ?AN)))
          (SETF ?SQLTYPE
                (|umlToRdbms|::PRIMITIVE-TYPE-TO-SQL-TYPE SELF ?PN)))
        (APPEND-BINDS KEYS
                      (BIND-VARS ?CN
                                 ?AN
                                 ?SQLTYPE
                                 ?PN
                                 ?A
                                 ?T
                                 ?PREFIX))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   (DOM (EQL '|uml|))
   BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?PN ?P ?AN ?A) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('|SimpleUML|::|uml|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (|SimpleUML|:|Attribute| , ?A)
                        `
                        (|SimpleUML|::|NamedElement.name| , ?A , ?AN)
                        `
                        (|SimpleUML|::|Attribute.type| , ?A , ?P)
                        `
                        (|SimpleUML|:|PrimitiveDataType| , ?P)
                        `
                        (|SimpleUML|::|NamedElement.name|
                         ,
                         ?P
                         ,
                         ?PN))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?SQLTYPE ?CN ?CL ?T) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|SimpleRDBMS|::|rdbms|)
      (TRIE-ADD ` (|SimpleRDBMS|:|Table| , ?T))
      (TRIE-ADD ` (|SimpleRDBMS|::|Table.column| , ?T , ?CL))
      (TRIE-ADD ` (|SimpleRDBMS|:|Column| , ?CL))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?CL
                 ,
                 ?CN))
      (TRIE-ADD ` (|SimpleRDBMS|::|Column.type| , ?CL , ?SQLTYPE))
      (TRIE-ADD ` (|SimpleRDBMS|::|Column.owner| , ?CL , ?T)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|PrimitiveAttributeToColumn|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?CL ?CN ?SQLTYPE ?T) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?CL-P (QVT-BOUNDP ?CL))
          (?CN-P (QVT-BOUNDP ?CN))
          (?SQLTYPE-P (QVT-BOUNDP ?SQLTYPE))
          (?T-P (QVT-BOUNDP ?T)))
      (WHEN (AND (QVT-UNBOUNDP ?CL) (QVT-BOUNDP ?CN) (QVT-BOUNDP ?T))
        (SETF ?CL
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|Column|
                                :PROPERTIES
                                '(|name| |owner|)
                                :VALUES
                                (LIST ?CN ?T))))
      (IF (OR (AND (QVT-BOUNDP ?CL) (NOT ?CL-P))
              (AND (QVT-BOUNDP ?CN) (NOT ?CN-P))
              (AND (QVT-BOUNDP ?SQLTYPE) (NOT ?SQLTYPE-P))
              (AND (QVT-BOUNDP ?T) (NOT ?T-P)))
          (KEY-COMPLETER '|PrimitiveAttributeToColumn|
                         (BIND-VARS ?CL ?CN ?SQLTYPE ?T))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?CL ?CL)
                         (CONS '?CN ?CN)
                         (CONS '?SQLTYPE ?SQLTYPE)
                         (CONS '?T ?T))
                   :KEY
                   #'CDR)))))

;;; ========== Relation ComplexAttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|ComplexAttributeToColumn|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|ComplexAttributeToColumn|
                              '|uml|
                              BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|ComplexAttributeToColumn|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|ComplexAttributeToColumn|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|ComplexAttributeToColumn|
                               '|rdbms|
                               COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?A ?T ?PREFIX))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|ComplexAttributeToColumn|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?PREFIX ?A ?TC ?AN) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?PREFIX)
                 (QVT-BOUNDP ?A)
                 (QVT-BOUNDP ?TC)
                 (QVT-BOUNDP ?AN))
      (VARS ?PREFIX ?A ?TC ?AN)
      (ERROR "Insufficient specification to when-where ComplexAttributeToColumn"))
    (LET ((?T +QVT-UNBOUND+)
          (?NEWPREFIX +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|ComplexAttributeToColumn|))
      (LET ((KEYS
             (KEY-COMPLETER '|ComplexAttributeToColumn|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?AN
                                                     ?TC
                                                     ?NEWPREFIX
                                                     ?A
                                                     ?T
                                                     ?PREFIX)))))
        (WITH-WHERE (|ComplexAttributeToColumn|)
          (SETF ?NEWPREFIX (OCL-+ (OCL-+ ?PREFIX "_") ?AN))
          (QVT-SETQ-WHERE ((?TC ?A) (?T ?T) (?NEWPREFIX ?PREFIX))
                          (RELATION-EXECUTOR '|AttributeToColumn|
                                             (APPEND-BINDS KEYS
                                                           (BIND-VARS-TO '?A
                                                                         ?TC
                                                                         '?T
                                                                         ?T
                                                                         '?PREFIX
                                                                         ?NEWPREFIX)))))
        (APPEND-BINDS KEYS
                      (BIND-VARS ?AN ?TC ?NEWPREFIX ?A ?T ?PREFIX))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|ComplexAttributeToColumn|)) (DOM (EQL '|uml|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?TC ?AN ?A) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('|SimpleUML|::|uml|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (|SimpleUML|:|Attribute| , ?A)
                        `
                        (|SimpleUML|::|NamedElement.name| , ?A , ?AN)
                        `
                        (|SimpleUML|::|Attribute.type| , ?A , ?TC)
                        `
                        (|SimpleUML|:|Class| , ?TC))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|ComplexAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?T) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|SimpleRDBMS|::|rdbms|)
      (TRIE-ADD ` (|SimpleRDBMS|:|Table| , ?T)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|ComplexAttributeToColumn|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?T) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?T-P (QVT-BOUNDP ?T)))
      (IF (OR (AND (QVT-BOUNDP ?T) (NOT ?T-P)))
          (KEY-COMPLETER '|ComplexAttributeToColumn| (BIND-VARS ?T))
        (REMOVE-IF #'QVT-UNBOUNDP (LIST (CONS '?T ?T)) :KEY #'CDR)))))

;;; ========== Relation AssocToFKey  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|AssocToFKey|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|AssocToFKey| '|uml| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|AssocToFKey|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|AssocToFKey|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|AssocToFKey| '|rdbms| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?A ?FK))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|AssocToFKey|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?A ?DCN ?AN ?SCN ?DC ?SC ?P)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?A)
                 (QVT-BOUNDP ?DCN)
                 (QVT-BOUNDP ?AN)
                 (QVT-BOUNDP ?SCN)
                 (QVT-BOUNDP ?DC)
                 (QVT-BOUNDP ?SC)
                 (QVT-BOUNDP ?P))
      (VARS ?A ?DCN ?AN ?SCN ?DC ?SC ?P)
      (ERROR "Insufficient specification to when-where AssocToFKey"))
    (LET ((?FK +QVT-UNBOUND+)
          (?FKN +QVT-UNBOUND+)
          (?FCN +QVT-UNBOUND+)
          (?DESTTBL +QVT-UNBOUND+)
          (?PKEY +QVT-UNBOUND+)
          (?SRCTBL +QVT-UNBOUND+)
          (?S +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|AssocToFKey|)
        (QVT-SETQ-WHEN ((?P ?P) (?S ?S))
                       (RELATION-EXECUTOR '|PackageToSchema|
                                          (BIND-VARS-TO '?P
                                                        ?P
                                                        '?S
                                                        ?S)))
        (QVT-SETQ-WHEN ((?SC ?C) (?SRCTBL ?T))
                       (RELATION-EXECUTOR '|ClassToTable|
                                          (BIND-VARS-TO '?C
                                                        ?SC
                                                        '?T
                                                        ?SRCTBL)))
        (QVT-SETQ-WHEN ((?DC ?C) (?DESTTBL ?T))
                       (RELATION-EXECUTOR '|ClassToTable|
                                          (BIND-VARS-TO '?C
                                                        ?DC
                                                        '?T
                                                        ?DESTTBL)))
        (SETF ?PKEY (|SimpleRDBMS|:%KEY ?DESTTBL)))
      (LET ((KEYS
             (KEY-COMPLETER '|AssocToFKey|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?P
                                                     ?S
                                                     ?SC
                                                     ?SRCTBL
                                                     ?DC
                                                     ?PKEY
                                                     ?DESTTBL
                                                     ?SCN
                                                     ?AN
                                                     ?DCN
                                                     ?FCN
                                                     ?FKN
                                                     ?A
                                                     ?FK)))))
        (WITH-WHERE (|AssocToFKey|)
          (SETF ?FKN
                (OCL-+ (OCL-+ (OCL-+ (OCL-+ ?SCN "_") ?AN) "_") ?DCN))
          (SETF ?FCN (OCL-+ ?FKN "_tid")))
        (APPEND-BINDS KEYS
                      (BIND-VARS ?P
                                 ?S
                                 ?SC
                                 ?SRCTBL
                                 ?DC
                                 ?PKEY
                                 ?DESTTBL
                                 ?SCN
                                 ?AN
                                 ?DCN
                                 ?FCN
                                 ?FKN
                                 ?A
                                 ?FK))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|AssocToFKey|)) (DOM (EQL '|uml|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?DCN ?DC ?SCN ?SC ?AN ?P ?A)
                  BINDINGS
                  :EXCEPTION
                  :SYMBOL)
    (WITH-TRIE-DB ('|SimpleUML|::|uml|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (|SimpleUML|:|Association| , ?A)
                        `
                        (|SimpleUML|::|PackageElement.namespace|
                         ,
                         ?A
                         ,
                         ?P)
                        `
                        (|SimpleUML|:|Package| , ?P)
                        `
                        (|SimpleUML|::|NamedElement.name| , ?A , ?AN)
                        `
                        (|SimpleUML|::|Association.source| , ?A , ?SC)
                        `
                        (|SimpleUML|:|Class| , ?SC)
                        `
                        (|SimpleUML|::|UMLModelElement.kind|
                         ,
                         ?SC
                         "Persistent")
                        `
                        (|SimpleUML|::|NamedElement.name| , ?SC , ?SCN)
                        `
                        (|SimpleUML|::|Association.destination|
                         ,
                         ?A
                         ,
                         ?DC)
                        `
                        (|SimpleUML|:|Class| , ?DC)
                        `
                        (|SimpleUML|::|UMLModelElement.kind|
                         ,
                         ?DC
                         "Persistent")
                        `
                        (|SimpleUML|::|NamedElement.name|
                         ,
                         ?DC
                         ,
                         ?DCN))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|AssocToFKey|)) (DOM (EQL '|rdbms|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?PKEY ?FCN ?FC ?SRCTBL ?FKN ?FK)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|SimpleRDBMS|::|rdbms|)
      (TRIE-ADD ` (|SimpleRDBMS|:|ForeignKey| , ?FK))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?FK
                 ,
                 ?FKN))
      (TRIE-ADD ` (|SimpleRDBMS|::|ForeignKey.owner| , ?FK , ?SRCTBL))
      (TRIE-ADD ` (|SimpleRDBMS|::|ForeignKey.column| , ?FK , ?FC))
      (TRIE-ADD ` (|SimpleRDBMS|:|Column| , ?FC))
      (TRIE-ADD `
                (|SimpleRDBMS|::|RelationalModelElement.name|
                 ,
                 ?FC
                 ,
                 ?FCN))
      (TRIE-ADD ` (|SimpleRDBMS|::|Column.type| , ?FC "NUMBER"))
      (TRIE-ADD ` (|SimpleRDBMS|::|Column.owner| , ?FC , ?SRCTBL))
      (TRIE-ADD `
                (|SimpleRDBMS|::|ForeignKey.refersTo| , ?FK , ?PKEY)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|AssocToFKey|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?FK ?FKN ?FC ?FCN ?SRCTBL ?PKEY)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?FK-P (QVT-BOUNDP ?FK))
          (?FKN-P (QVT-BOUNDP ?FKN))
          (?FC-P (QVT-BOUNDP ?FC))
          (?FCN-P (QVT-BOUNDP ?FCN))
          (?SRCTBL-P (QVT-BOUNDP ?SRCTBL))
          (?PKEY-P (QVT-BOUNDP ?PKEY)))
      (WHEN (AND (QVT-UNBOUNDP ?FK)
                 (QVT-BOUNDP ?FKN)
                 (QVT-BOUNDP ?SRCTBL))
        (SETF ?FK
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|ForeignKey|
                                :PROPERTIES
                                '(|name| |owner|)
                                :VALUES
                                (LIST ?FKN ?SRCTBL))))
      (WHEN (AND (QVT-UNBOUNDP ?FC)
                 (QVT-BOUNDP ?FCN)
                 (QVT-BOUNDP ?SRCTBL))
        (SETF ?FC
              (ENSURE-PROXY-OBJ :CLASS
                                '|SimpleRDBMS|:|Column|
                                :PROPERTIES
                                '(|name| |owner|)
                                :VALUES
                                (LIST ?FCN ?SRCTBL))))
      (IF (OR (AND (QVT-BOUNDP ?FK) (NOT ?FK-P))
              (AND (QVT-BOUNDP ?FKN) (NOT ?FKN-P))
              (AND (QVT-BOUNDP ?FC) (NOT ?FC-P))
              (AND (QVT-BOUNDP ?FCN) (NOT ?FCN-P))
              (AND (QVT-BOUNDP ?SRCTBL) (NOT ?SRCTBL-P))
              (AND (QVT-BOUNDP ?PKEY) (NOT ?PKEY-P)))
          (KEY-COMPLETER '|AssocToFKey|
                         (BIND-VARS ?FK ?FKN ?FC ?FCN ?SRCTBL ?PKEY))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?FK ?FK)
                         (CONS '?FKN ?FKN)
                         (CONS '?FC ?FC)
                         (CONS '?FCN ?FCN)
                         (CONS '?SRCTBL ?SRCTBL)
                         (CONS '?PKEY ?PKEY))
                   :KEY
                   #'CDR)))))

(DEFUN PRIMITIVE-TYPE-TO-SQL-TYPE (SELF ?PRIMITIVETYPE)
  (DECLARE (IGNORE SELF))
  (OCL-IF (OCL-= ?PRIMITIVETYPE "INTEGER")
          "NUMBER"
          (OCL-IF (OCL-= ?PRIMITIVETYPE "BOOLEAN")
                  "BOOLEAN"
                  "VARCHAR")))

;;; End of file.