
;;; Generated 2008-04-17 19:43:17 using qvt2lisp. 

(in-package "deljit2cm")

(DEFMETHOD QVT-GO
  ((TRANS (EQL '|deljit2cm|)))
  "Toplevel method to execute all top relations"
  (LET ((*MODEL* (FIND-MODEL :NAME "deljit2cm")))
    (RELATION-EXECUTOR '|shipTo2Consignee| NIL)
    (RELATION-EXECUTOR '|shipFrom2Supplier| NIL)))

(DEFUN GET-KEY-INFO (CLASS &KEY OBJECT-SET)
  "Returns a list of key properties for the argument CLASS."
  (IF OBJECT-SET
      '(|Consignee| |PartyID| |Party|)
    (CASE CLASS
      (|Consignee| '((|playedBy|)))
      (|PartyID| '((|idString|)))
      (|Party| '((|partyID|))))))

;;; ========== Relation shipTo2Consignee  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|shipTo2Consignee|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|shipTo2Consignee| '|deljit| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|shipTo2Consignee|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|shipTo2Consignee|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|shipTo2Consignee| '|cm| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED
                                       '(?STPARTY ?CONSIGNEE))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|shipTo2Consignee|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?STPARTY) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?STPARTY))
      (VARS ?STPARTY)
      (ERROR "Insufficient specification to when-where shipTo2Consignee"))
    (LET ((?CONSIGNEE +QVT-UNBOUND+) (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|shipTo2Consignee|))
      (LET ((KEYS
             (KEY-COMPLETER '|shipTo2Consignee|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?STPARTY
                                                     ?CONSIGNEE)))))
        (WITH-WHERE (|shipTo2Consignee|)
          (QVT-SETQ-WHERE ((?STPARTY ?NAD) (?CONSIGNEE ?ROLE))
                          (RELATION-EXECUTOR '|NAD2Role|
                                             (APPEND-BINDS KEYS
                                                           (BIND-VARS-TO '?NAD
                                                                         ?STPARTY
                                                                         '?ROLE
                                                                         ?CONSIGNEE)))))
        (APPEND-BINDS KEYS (BIND-VARS ?STPARTY ?CONSIGNEE))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|shipTo2Consignee|)) (DOM (EQL '|deljit|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?STPARTY) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|deljit|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (DELJIT:|ShipToParty_NAD| , ?STPARTY))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|shipTo2Consignee|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?CONSIGNEE) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Consignee| , ?CONSIGNEE)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|shipTo2Consignee|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?CONSIGNEE) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?CONSIGNEE-P (QVT-BOUNDP ?CONSIGNEE)))
      (IF (OR (AND (QVT-BOUNDP ?CONSIGNEE) (NOT ?CONSIGNEE-P)))
          (KEY-COMPLETER '|shipTo2Consignee| (BIND-VARS ?CONSIGNEE))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?CONSIGNEE ?CONSIGNEE))
                   :KEY
                   #'CDR)))))

;;; ========== Relation shipFrom2Supplier  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|shipFrom2Supplier|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|shipFrom2Supplier| '|deljit| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|shipFrom2Supplier|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|shipFrom2Supplier|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|shipFrom2Supplier| '|cm| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?SFPARTY ?SUPPLIER))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|shipFrom2Supplier|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?SFPARTY) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?SFPARTY))
      (VARS ?SFPARTY)
      (ERROR "Insufficient specification to when-where shipFrom2Supplier"))
    (LET ((?SUPPLIER +QVT-UNBOUND+) (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|shipFrom2Supplier|))
      (LET ((KEYS
             (KEY-COMPLETER '|shipFrom2Supplier|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?SFPARTY
                                                     ?SUPPLIER)))))
        (WITH-WHERE (|shipFrom2Supplier|)
          (QVT-SETQ-WHERE ((?SFPARTY ?NAD) (?SUPPLIER ?ROLE))
                          (RELATION-EXECUTOR '|NAD2Role|
                                             (APPEND-BINDS KEYS
                                                           (BIND-VARS-TO '?NAD
                                                                         ?SFPARTY
                                                                         '?ROLE
                                                                         ?SUPPLIER)))))
        (APPEND-BINDS KEYS (BIND-VARS ?SFPARTY ?SUPPLIER))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|shipFrom2Supplier|)) (DOM (EQL '|deljit|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?SFPARTY) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|deljit|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (DELJIT:|ShipFromParty_NAD| , ?SFPARTY))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|shipFrom2Supplier|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?SUPPLIER) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Supplier| , ?SUPPLIER)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|shipFrom2Supplier|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?SUPPLIER) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?SUPPLIER-P (QVT-BOUNDP ?SUPPLIER)))
      (IF (OR (AND (QVT-BOUNDP ?SUPPLIER) (NOT ?SUPPLIER-P)))
          (KEY-COMPLETER '|shipFrom2Supplier| (BIND-VARS ?SUPPLIER))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?SUPPLIER ?SUPPLIER))
                   :KEY
                   #'CDR)))))

;;; ========== Relation NAD2Role  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|NAD2Role|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|NAD2Role| '|deljit| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|NAD2Role|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|NAD2Role|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|NAD2Role| '|cm| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?NAD ?ROLE))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|NAD2Role|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?NAD) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?NAD))
      (VARS ?NAD)
      (ERROR "Insufficient specification to when-where NAD2Role"))
    (LET ((?ROLE +QVT-UNBOUND+)
          (?CITYNAMEELEM +QVT-UNBOUND+)
          (?CITYNAME +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|NAD2Role|))
      (LET ((KEYS
             (KEY-COMPLETER '|NAD2Role|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?CITYNAME
                                                     ?CITYNAMEELEM
                                                     ?NAD
                                                     ?ROLE)))))
        (WITH-WHERE (|NAD2Role|)
          (SETF ?CITYNAME (EDIFACT:%VALUE ?CITYNAMEELEM)))
        (APPEND-BINDS KEYS
                      (BIND-VARS ?CITYNAME
                                 ?CITYNAMEELEM
                                 ?NAD
                                 ?ROLE))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|deljit|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?CITYNAMEELEM ?VAR92799 ?NAD)
                  BINDINGS
                  :EXCEPTION
                  :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|deljit|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (EDIFACT:|SegmentContainer| , ?NAD)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?NAD
                         ,
                         ?VAR92799)
                        `
                        (EDIFACT:|Container| , ?VAR92799)
                        `
                        (EDIFACT:|ElementContainer| , ?CITYNAMEELEM)
                        `
                        (DELJIT::|ElementContainer.elementName|
                         ,
                         ?CITYNAMEELEM
                         ,
                         :E3164))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?CITYNAME ?VAR92802 ?VAR92801 ?VAR92800 ?ROLE)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Role| , ?ROLE))
      (TRIE-ADD ` (|MOSScm|::|Role.playedBy| , ?ROLE , ?VAR92800))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?VAR92800))
      (TRIE-ADD ` (|MOSScm|::|Party.facility| , ?VAR92800 , ?VAR92801))
      (TRIE-ADD ` (|MOSScm|:|Facility| , ?VAR92801))
      (TRIE-ADD `
                (|MOSScm|::|Facility.locationAddress|
                 ,
                 ?VAR92801
                 ,
                 ?VAR92802))
      (TRIE-ADD ` (|MOSScm|:|LocationStyleStreet| , ?VAR92802))
      (TRIE-ADD `
                (|MOSScm|::|LocationStyleStreet.city|
                 ,
                 ?VAR92802
                 ,
                 ?CITYNAME)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|NAD2Role|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?ROLE ?VAR92800 ?VAR92801 ?VAR92802 ?CITYNAME)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?ROLE-P (QVT-BOUNDP ?ROLE))
          (?VAR92800-P (QVT-BOUNDP ?VAR92800))
          (?VAR92801-P (QVT-BOUNDP ?VAR92801))
          (?VAR92802-P (QVT-BOUNDP ?VAR92802))
          (?CITYNAME-P (QVT-BOUNDP ?CITYNAME)))
      (IF (OR (AND (QVT-BOUNDP ?ROLE) (NOT ?ROLE-P))
              (AND (QVT-BOUNDP ?VAR92800) (NOT ?VAR92800-P))
              (AND (QVT-BOUNDP ?VAR92801) (NOT ?VAR92801-P))
              (AND (QVT-BOUNDP ?VAR92802) (NOT ?VAR92802-P))
              (AND (QVT-BOUNDP ?CITYNAME) (NOT ?CITYNAME-P)))
          (KEY-COMPLETER '|NAD2Role|
                         (BIND-VARS ?ROLE
                                    ?VAR92800
                                    ?VAR92801
                                    ?VAR92802
                                    ?CITYNAME))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?ROLE ?ROLE)
                         (CONS '?VAR92800 ?VAR92800)
                         (CONS '?VAR92801 ?VAR92801)
                         (CONS '?VAR92802 ?VAR92802)
                         (CONS '?CITYNAME ?CITYNAME))
                   :KEY
                   #'CDR)))))

;;; End of file.