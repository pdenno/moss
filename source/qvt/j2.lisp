;;; Generated 2007-12-03 08:09:45 using qvt2lisp. 

(in-package :qvt)


(DEFUN GET-KEY-INFO (OBJ &KEY OBJECT-SET)
  (IF OBJECT-SET
      '(|Table| |Key| |Column| |Schema|)
    (CASE OBJ
      (|Table| '((|name| |schema|)))
      (|Key| '((|name| |owner|)))
      (|Column| '((|name| |owner|)))
      (|Schema| '((|name|))))))

;;; ========== Relation PackageToSchema  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|PackageToSchema|)) &KEY (?P '?P ?P-P) (?S '?S ?S-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?P ?P ?P-P)
                                (LIST :?S ?S ?S-P)))))
    (LOOP FOR CHECK-SET IN
              (APPLY #'RELATION-CHECK
                     '|PackageToSchema|
                     '|uml|
                     SUPPLIED-P)
          FOR KEY-COMPLETED =
              (KEY-COMPLETER '|PackageToSchema|
                             (QVT-APPEND-BIND CHECK-SET SUPPLIED-P))
          DO (APPLY #'RELATION-ENFORCE
                    '|PackageToSchema|
                    '|rdbms|
                    (DOT2KEYARGS KEY-COMPLETED)))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|PackageToSchema|))
   (DOM (EQL '|uml|))
   &KEY
   (?PN '?PN ?PN-P)
   (?P '?P ?P-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT
           (QVT-QUERY-AUX `
                          (|Package| , ?P)
                          `
                          (|Package.name| , ?P , ?PN))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly PackageToSchema.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|PackageToSchema|)) (DOM (EQL '|rdbms|)) &KEY ?PN ?S)
  (UNLESS (AND ?PN ?S)
    (VARS ?PN ?S)
    (ERROR "Insufficient specification for enforcement on PackageToSchema.rdbms."))
  (WITH-TRIE-DB ('|rdbms|)
    (TRIE-ADD ` (|Schema| , ?S))
    (TRIE-ADD ` (|Schema.name| , ?S , ?PN))))

;;; ========== Relation ClassToTable  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|ClassToTable|)) &KEY (?C '?C ?C-P) (?T '?T ?T-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?C ?C ?C-P)
                                (LIST :?T ?T ?T-P)))))
    (LET ((WHEN-BINDINGS
           (QVT-QUERY-AUX (RELATION-EXECUTOR '|PackageToSchema|))))
      (LOOP FOR BINDING-SET IN WHEN-BINDINGS
            DO (LOOP FOR CHECK-SET IN
                         (APPLY #'RELATION-CHECK
                                '|ClassToTable|
                                '|uml|
                                (QVT-APPEND-ARGS
                                 SUPPLIED-P
                                 (DOT2KEYARGS BINDING-SET)))
                     FOR KEY-COMPLETED =
                         (KEY-COMPLETER '|ClassToTable|
                                        (QVT-APPEND-BIND
                                         CHECK-SET
                                         SUPPLIED-P))
                     DO (APPLY #'RELATION-ENFORCE
                               '|ClassToTable|
                               '|rdbms|
                               (DOT2KEYARGS KEY-COMPLETED)))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|ClassToTable|))
   (DOM (EQL '|uml|))
   &KEY
   (?CN '?CN ?CN-P)
   (?P '?P ?P-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT
           (QVT-QUERY-AUX `
                          (|Class| , ?C)
                          `
                          (|Class.namespace| , ?C , ?P)
                          `
                          (|Package| , ?P)
                          `
                          (|Class.kind| , ?C "Persistent")
                          `
                          (|Class.name| , ?C , ?CN))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly ClassToTable.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|ClassToTable|))
   (DOM (EQL '|rdbms|))
   &KEY
   ?K
   ?CL
   ?CN
   ?S
   ?T)
  (UNLESS (AND ?K ?CL ?CN ?S ?T)
    (VARS ?K ?CL ?CN ?S ?T)
    (ERROR "Insufficient specification for enforcement on ClassToTable.rdbms."))
  (WITH-TRIE-DB ('|rdbms|)
    (TRIE-ADD ` (|Table| , ?T))
    (TRIE-ADD ` (|Table.schema| , ?T , ?S))
    (TRIE-ADD ` (|Schema| , ?S))
    (TRIE-ADD ` (|Table.name| , ?T , ?CN))
    (TRIE-ADD ` (|Table.column| , ?T , ?CL))
    (TRIE-ADD ` (|Column| , ?CL))
    (TRIE-ADD ` (|Column.name| , ?CL , (OCL-+ ?CN "_tid")))
    (TRIE-ADD ` (|Column.type| , ?CL "NUMBER"))
    (TRIE-ADD ` (|Table.key| , ?T , ?K))
    (TRIE-ADD ` (|Key| , ?K))
    (TRIE-ADD ` (|Key.name| , ?K , (OCL-+ ?CN "_pk")))
    (TRIE-ADD ` (|Key.owner| , ?K , ?CL))))

;;; ========== Relation AttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|AttributeToColumn|))
   &KEY
   (?C '?C ?C-P)
   (?T '?T ?T-P)
   (PREFIX 'PREFIX PREFIX-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?C ?C ?C-P)
                                (LIST :?T ?T ?T-P)
                                (LIST :PREFIX PREFIX PREFIX-P)))))
    (LOOP FOR CHECK-SET IN
              (APPLY #'RELATION-CHECK
                     '|AttributeToColumn|
                     '|uml|
                     SUPPLIED-P)
          FOR KEY-COMPLETED =
              (KEY-COMPLETER '|AttributeToColumn|
                             (QVT-APPEND-BIND CHECK-SET SUPPLIED-P))
          DO (APPLY #'RELATION-ENFORCE
                    '|AttributeToColumn|
                    '|rdbms|
                    (DOT2KEYARGS KEY-COMPLETED)))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|AttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT (QVT-QUERY-AUX ` (|Class| , ?C))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly AttributeToColumn.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|AttributeToColumn|)) (DOM (EQL '|rdbms|)) &KEY ?T)
  (UNLESS (AND ?T)
    (VARS ?T)
    (ERROR "Insufficient specification for enforcement on AttributeToColumn.rdbms."))
  (WITH-TRIE-DB ('|rdbms|) (TRIE-ADD ` (|Table| , ?T))))

;;; ========== Relation PrimitiveAttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   &KEY
   (?C '?C ?C-P)
   (?T '?T ?T-P)
   (PREFIX 'PREFIX PREFIX-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?C ?C ?C-P)
                                (LIST :?T ?T ?T-P)
                                (LIST :PREFIX PREFIX PREFIX-P)))))
    (LOOP FOR CHECK-SET IN
              (APPLY #'RELATION-CHECK
                     '|PrimitiveAttributeToColumn|
                     '|uml|
                     SUPPLIED-P)
          FOR KEY-COMPLETED =
              (KEY-COMPLETER '|PrimitiveAttributeToColumn|
                             (QVT-APPEND-BIND CHECK-SET SUPPLIED-P))
          DO (APPLY #'RELATION-ENFORCE
                    '|PrimitiveAttributeToColumn|
                    '|rdbms|
                    (DOT2KEYARGS KEY-COMPLETED)))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?PN '?PN ?PN-P)
   (?P '?P ?P-P)
   (?AN '?AN ?AN-P)
   (?A '?A ?A-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT
           (QVT-QUERY-AUX `
                          (|Class| , ?C)
                          `
                          (|Class.attribute| , ?C , ?A)
                          `
                          (|Attribute| , ?A)
                          `
                          (|Attribute.name| , ?A , ?AN)
                          `
                          (|Attribute.type| , ?A , ?P)
                          `
                          (|PrimitiveDataType| , ?P)
                          `
                          (|PrimitiveDataType.name| , ?P , ?PN))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly PrimitiveAttributeToColumn.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   &KEY
   ?SQLTYPE
   ?CN
   ?CL
   ?T)
  (UNLESS (AND ?SQLTYPE ?CN ?CL ?T)
    (VARS ?SQLTYPE ?CN ?CL ?T)
    (ERROR "Insufficient specification for enforcement on PrimitiveAttributeToColumn.rdbms."))
  (WITH-TRIE-DB ('|rdbms|)
    (TRIE-ADD ` (|Table| , ?T))
    (TRIE-ADD ` (|Table.column| , ?T , ?CL))
    (TRIE-ADD ` (|Column| , ?CL))
    (TRIE-ADD ` (|Column.name| , ?CL , ?CN))
    (TRIE-ADD ` (|Column.type| , ?CL , ?SQLTYPE))))

;;; ========== Relation ComplexAttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|ComplexAttributeToColumn|))
   &KEY
   (?C '?C ?C-P)
   (?T '?T ?T-P)
   (PREFIX 'PREFIX PREFIX-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?C ?C ?C-P)
                                (LIST :?T ?T ?T-P)
                                (LIST :PREFIX PREFIX PREFIX-P)))))
    (LOOP FOR CHECK-SET IN
              (APPLY #'RELATION-CHECK
                     '|ComplexAttributeToColumn|
                     '|uml|
                     SUPPLIED-P)
          FOR KEY-COMPLETED =
              (KEY-COMPLETER '|ComplexAttributeToColumn|
                             (QVT-APPEND-BIND CHECK-SET SUPPLIED-P))
          DO (APPLY #'RELATION-ENFORCE
                    '|ComplexAttributeToColumn|
                    '|rdbms|
                    (DOT2KEYARGS KEY-COMPLETED)))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|ComplexAttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?TC '?TC ?TC-P)
   (?AN '?AN ?AN-P)
   (?A '?A ?A-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT
           (QVT-QUERY-AUX `
                          (|Class| , ?C)
                          `
                          (|Class.attribute| , ?C , ?A)
                          `
                          (|Attribute| , ?A)
                          `
                          (|Attribute.name| , ?A , ?AN)
                          `
                          (|Attribute.type| , ?A , ?TC)
                          `
                          (|Class| , ?TC))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly ComplexAttributeToColumn.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|ComplexAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   &KEY
   ?T)
  (UNLESS (AND ?T)
    (VARS ?T)
    (ERROR "Insufficient specification for enforcement on ComplexAttributeToColumn.rdbms."))
  (WITH-TRIE-DB ('|rdbms|) (TRIE-ADD ` (|Table| , ?T))))

;;; ========== Relation SuperAttributeToColumn  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|SuperAttributeToColumn|))
   &KEY
   (?C '?C ?C-P)
   (?T '?T ?T-P)
   (PREFIX 'PREFIX PREFIX-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?C ?C ?C-P)
                                (LIST :?T ?T ?T-P)
                                (LIST :PREFIX PREFIX PREFIX-P)))))
    (LOOP FOR CHECK-SET IN
              (APPLY #'RELATION-CHECK
                     '|SuperAttributeToColumn|
                     '|uml|
                     SUPPLIED-P)
          FOR KEY-COMPLETED =
              (KEY-COMPLETER '|SuperAttributeToColumn|
                             (QVT-APPEND-BIND CHECK-SET SUPPLIED-P))
          DO (APPLY #'RELATION-ENFORCE
                    '|SuperAttributeToColumn|
                    '|rdbms|
                    (DOT2KEYARGS KEY-COMPLETED)))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|SuperAttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?SC '?SC ?SC-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT
           (QVT-QUERY-AUX `
                          (|Class| , ?C)
                          `
                          (|Class.general| , ?C , ?SC)
                          `
                          (|Class| , ?SC))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly SuperAttributeToColumn.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|SuperAttributeToColumn|)) (DOM (EQL '|rdbms|)) &KEY ?T)
  (UNLESS (AND ?T)
    (VARS ?T)
    (ERROR "Insufficient specification for enforcement on SuperAttributeToColumn.rdbms."))
  (WITH-TRIE-DB ('|rdbms|) (TRIE-ADD ` (|Table| , ?T))))

;;; ========== Relation AssocToFKey  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|AssocToFKey|)) &KEY (?A '?A ?A-P) (?FK '?FK ?FK-P))
  (LET ((SUPPLIED-P
         (SUPPLIED-P-ONLY (LIST (LIST :?A ?A ?A-P)
                                (LIST :?FK ?FK ?FK-P)))))
    (LET ((WHEN-BINDINGS
           (QVT-QUERY-AUX (RELATION-EXECUTOR '|PackageToSchema|)
                          (RELATION-EXECUTOR '|ClassToTable|)
                          (RELATION-EXECUTOR '|ClassToTable|)
                          (IDENTITY (LIST
                                     (CONS
                                      'PKEY
                                      (OCLU::%KEY
                                       OCLU::|?destTbl|)))))))
      (LOOP FOR BINDING-SET IN WHEN-BINDINGS
            DO (LOOP FOR CHECK-SET IN
                         (APPLY #'RELATION-CHECK
                                '|AssocToFKey|
                                '|uml|
                                (QVT-APPEND-ARGS
                                 SUPPLIED-P
                                 (DOT2KEYARGS BINDING-SET)))
                     FOR KEY-COMPLETED =
                         (KEY-COMPLETER '|AssocToFKey|
                                        (QVT-APPEND-BIND
                                         CHECK-SET
                                         SUPPLIED-P))
                     DO (APPLY #'RELATION-ENFORCE
                               '|AssocToFKey|
                               '|rdbms|
                               (DOT2KEYARGS KEY-COMPLETED)))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|AssocToFKey|))
   (DOM (EQL '|uml|))
   &KEY
   (?DCN '?DCN ?DCN-P)
   (?DC '?DC ?DC-P)
   (?SCN '?SCN ?SCN-P)
   (?SC '?SC ?SC-P)
   (?AN '?AN ?AN-P)
   (?P '?P ?P-P)
   (?A '?A ?A-P))
  (WITH-TRIE-DB ('|uml|)
    (LET ((RESULT
           (QVT-QUERY-AUX `
                          (|Association| , ?A)
                          `
                          (|Association.namespace| , ?A , ?P)
                          `
                          (|Package| , ?P)
                          `
                          (|Association.name| , ?A , ?AN)
                          `
                          (|Association.source| , ?A , ?SC)
                          `
                          (|Class| , ?SC)
                          `
                          (|Class.kind| , ?SC "Persistent")
                          `
                          (|Class.name| , ?SC , ?SCN)
                          `
                          (|Association.destination| , ?A , ?DC)
                          `
                          (|Class| , ?DC)
                          `
                          (|Class.kind| , ?DC "Persistent")
                          `
                          (|Class.name| , ?DC , ?DCN))))
      (WHEN (CDR RESULT)
        (WARN "Checkonly AssocToFKey.uml returning multiple binding sets."))
      RESULT)))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|AssocToFKey|))
   (DOM (EQL '|rdbms|))
   &KEY
   ?PKEY
   ?FCN
   ?FC
   ?SRCTBL
   ?FKN
   ?S
   ?FK)
  (UNLESS (AND ?PKEY ?FCN ?FC ?SRCTBL ?FKN ?S ?FK)
    (VARS ?PKEY ?FCN ?FC ?SRCTBL ?FKN ?S ?FK)
    (ERROR "Insufficient specification for enforcement on AssocToFKey.rdbms."))
  (WITH-TRIE-DB ('|rdbms|)
    (TRIE-ADD ` (|ForeignKey| , ?FK))
    (TRIE-ADD ` (|ForeignKey.schema| , ?FK , ?S))
    (TRIE-ADD ` (|Schema| , ?S))
    (TRIE-ADD ` (|ForeignKey.name| , ?FK , ?FKN))
    (TRIE-ADD ` (|ForeignKey.owner| , ?FK , ?SRCTBL))
    (TRIE-ADD ` (|ForeignKey.column| , ?FK , ?FC))
    (TRIE-ADD ` (|Column| , ?FC))
    (TRIE-ADD ` (|Column.name| , ?FC , ?FCN))
    (TRIE-ADD ` (|Column.type| , ?FC "NUMBER"))
    (TRIE-ADD ` (|Column.owner| , ?FC , ?SRCTBL))
    (TRIE-ADD ` (|ForeignKey.refersTo| , ?FK , ?PKEY))))

;;; End of file.