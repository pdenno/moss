
;;; Generated 2008-04-17 10:05:22 using qvt2lisp. 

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
      '(|PartyID| |Party| |Consignee|)
    (CASE CLASS
      (|PartyID| '((|idString|)))
      (|Party| '((|partyID|)))
      (|Consignee| '((|playedBy|))))))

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
          (?PARTYNAMEELEM +QVT-UNBOUND+)
          (?PARTYNAME +QVT-UNBOUND+)
          (?PARTYIDELEM +QVT-UNBOUND+)
          (?PARTYID +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|NAD2Role|))
      (LET ((KEYS
             (KEY-COMPLETER '|NAD2Role|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?PARTYID
                                                     ?PARTYIDELEM
                                                     ?PARTYNAME
                                                     ?PARTYNAMEELEM
                                                     ?CITYNAME
                                                     ?CITYNAMEELEM
                                                     ?NAD
                                                     ?ROLE)))))
        (WITH-WHERE (|NAD2Role|)
          (SETF ?PARTYID (EDIFACT:%VALUE ?PARTYIDELEM))
          (SETF ?PARTYNAME (EDIFACT:%VALUE ?PARTYNAMEELEM))
          (SETF ?CITYNAME (EDIFACT:%VALUE ?CITYNAMEELEM)))
        (APPEND-BINDS KEYS
                      (BIND-VARS ?PARTYID
                                 ?PARTYIDELEM
                                 ?PARTYNAME
                                 ?PARTYNAMEELEM
                                 ?CITYNAME
                                 ?CITYNAMEELEM
                                 ?NAD
                                 ?ROLE))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|deljit|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?citynameelem ?NAD) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|deljit|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `(EDIFACT:|SegmentContainer| ,?NAD)
                        `(DELJIT::|SegmentContainer.ownedElement| ,?NAD ,?citynameelem) ; one for each member
                        `(EDIFACT:|ElementContainer| ,?citynameelem)
                        `(EDIFACT:|ElementContainer.elementName| ,?citynameelem MOSSEementNumber::E3164))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?CITYNAME
                   ?VAR39727
                   ?VAR39726
                   ?PARTYID
                   ?VAR39725
                   ?PARTYNAME
                   ?VAR39724
                   ?ROLE)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD `(|MOSScm|:|Role| , ?ROLE))
      (TRIE-ADD `(|MOSScm|::|Role.playedBy| , ?ROLE , ?VAR39724))
      (TRIE-ADD `(|MOSScm|:|Party| , ?VAR39724))
      (TRIE-ADD `(|MOSScm|::|Party.name| , ?VAR39724 , ?PARTYNAME))
      (TRIE-ADD `(|MOSScm|::|Party.partyID| , ?VAR39724 , ?VAR39725))
      (TRIE-ADD `(|MOSScm|:|PartyID| , ?VAR39725))
      (TRIE-ADD `(|MOSScm|::|PartyID.idString| , ?VAR39725 , ?PARTYID))
      (TRIE-ADD `(|MOSScm|::|Party.facility| , ?VAR39724 , ?VAR39726))
      (TRIE-ADD `(|MOSScm|:|Facility| , ?VAR39726))
      (TRIE-ADD `(|MOSScm|::|Facility.locationAddress| ,?VAR39726 ,?VAR39727))
      (TRIE-ADD `(|MOSScm|:|LocationStyleStreet| , ?VAR39727))
      (TRIE-ADD `(|MOSScm|::|LocationStyleStreet.city| ,?VAR39727 ,?CITYNAME)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|NAD2Role|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?ROLE
                   ?VAR39724
                   ?PARTYNAME
                   ?VAR39725
                   ?PARTYID
                   ?VAR39726
                   ?VAR39727
                   ?CITYNAME)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?ROLE-P (QVT-BOUNDP ?ROLE))
          (?VAR39724-P (QVT-BOUNDP ?VAR39724))
          (?PARTYNAME-P (QVT-BOUNDP ?PARTYNAME))
          (?VAR39725-P (QVT-BOUNDP ?VAR39725))
          (?PARTYID-P (QVT-BOUNDP ?PARTYID))
          (?VAR39726-P (QVT-BOUNDP ?VAR39726))
          (?VAR39727-P (QVT-BOUNDP ?VAR39727))
          (?CITYNAME-P (QVT-BOUNDP ?CITYNAME)))
      (WHEN (AND (QVT-UNBOUNDP ?VAR39724) (QVT-BOUNDP ?VAR39725))
        (SETF ?VAR39724
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Party|
                                :PROPERTIES
                                '(|partyID|)
                                :VALUES
                                (LIST ?VAR39725))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR39725) (QVT-BOUNDP ?PARTYID))
        (SETF ?VAR39725
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|PartyID|
                                :PROPERTIES
                                '(|idString|)
                                :VALUES
                                (LIST ?PARTYID))))
      (IF (OR (AND (QVT-BOUNDP ?ROLE) (NOT ?ROLE-P))
              (AND (QVT-BOUNDP ?VAR39724) (NOT ?VAR39724-P))
              (AND (QVT-BOUNDP ?PARTYNAME) (NOT ?PARTYNAME-P))
              (AND (QVT-BOUNDP ?VAR39725) (NOT ?VAR39725-P))
              (AND (QVT-BOUNDP ?PARTYID) (NOT ?PARTYID-P))
              (AND (QVT-BOUNDP ?VAR39726) (NOT ?VAR39726-P))
              (AND (QVT-BOUNDP ?VAR39727) (NOT ?VAR39727-P))
              (AND (QVT-BOUNDP ?CITYNAME) (NOT ?CITYNAME-P)))
          (KEY-COMPLETER '|NAD2Role|
                         (BIND-VARS ?ROLE
                                    ?VAR39724
                                    ?PARTYNAME
                                    ?VAR39725
                                    ?PARTYID
                                    ?VAR39726
                                    ?VAR39727
                                    ?CITYNAME))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?ROLE ?ROLE)
                         (CONS '?VAR39724 ?VAR39724)
                         (CONS '?PARTYNAME ?PARTYNAME)
                         (CONS '?VAR39725 ?VAR39725)
                         (CONS '?PARTYID ?PARTYID)
                         (CONS '?VAR39726 ?VAR39726)
                         (CONS '?VAR39727 ?VAR39727)
                         (CONS '?CITYNAME ?CITYNAME))
                   :KEY
                   #'CDR)))))

;;; End of file.