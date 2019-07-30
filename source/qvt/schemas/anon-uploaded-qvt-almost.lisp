
;;; Generated 2008-04-29 12:37:43 using qvt2lisp. 

(in-package "deljit2cm")

(DEFMETHOD QVT-GO
  ((TRANS (EQL '|deljit2cm|)))
  "Toplevel method to execute all top relations"
  (LET ((*MODEL* (FIND-MODEL :NAME "deljit2cm")))
    (RELATION-EXECUTOR '|shipTo2Consignee| NIL)))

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
  (WITH-BINDINGS ((?DUNSID ?OE2 ?OE1 ?STPARTY)
                  BINDINGS
                  :EXCEPTION
                  :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|deljit|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (DELJIT:|ShipToParty_NAD| , ?STPARTY)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?STPARTY
                         ,
                         ?OE1)
                        `
                        (EDIFACT:|CompositeContainer| , ?OE1)
                        `
                        (DELJIT::|CompositeContainer.compositeName|
                         ,
                         ?OE1
                         :C082)
                        `
                        (DELJIT::|Element.ownedElement| , ?OE1 , ?OE2)
                        `
                        (EDIFACT:|ElementContainer| , ?OE2)
                        `
                        (DELJIT::|ElementContainer.elementName|
                         ,
                         ?OE2
                         :E3039)
                        `
                        (DELJIT::|ElementContainer.value|
                         ,
                         ?OE2
                         ,
                         ?DUNSID))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|shipTo2Consignee|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?DUNSID ?VAR214038 ?VAR214037 ?CONSIGNEE)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Consignee| , ?CONSIGNEE))
      (TRIE-ADD `
                (|MOSScm|::|Role.playedBy| , ?CONSIGNEE , ?VAR214037))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?VAR214037))
      (TRIE-ADD `
                (|MOSScm|::|Party.partyID| , ?VAR214037 , ?VAR214038))
      (TRIE-ADD ` (|MOSScm|:|PartyID| , ?VAR214038))
      (TRIE-ADD `
                (|MOSScm|::|PartyID.idString|
                 ,
                 ?VAR214038
                 ,
                 ?DUNSID)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|shipTo2Consignee|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?CONSIGNEE ?VAR214037 ?VAR214038 ?DUNSID)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?CONSIGNEE-P (QVT-BOUNDP ?CONSIGNEE))
          (?VAR214037-P (QVT-BOUNDP ?VAR214037))
          (?VAR214038-P (QVT-BOUNDP ?VAR214038))
          (?DUNSID-P (QVT-BOUNDP ?DUNSID)))
      (WHEN (AND (QVT-UNBOUNDP ?CONSIGNEE) (QVT-BOUNDP ?VAR214037))
        (SETF ?CONSIGNEE
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Consignee|
                                :PROPERTIES
                                '(|playedBy|)
                                :VALUES
                                (LIST ?VAR214037))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR214037) (QVT-BOUNDP ?VAR214038))
        (SETF ?VAR214037
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Party|
                                :PROPERTIES
                                '(|partyID|)
                                :VALUES
                                (LIST ?VAR214038))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR214038) (QVT-BOUNDP ?DUNSID))
        (SETF ?VAR214038
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|PartyID|
                                :PROPERTIES
                                '(|idString|)
                                :VALUES
                                (LIST ?DUNSID))))
      (IF (OR (AND (QVT-BOUNDP ?CONSIGNEE) (NOT ?CONSIGNEE-P))
              (AND (QVT-BOUNDP ?VAR214037) (NOT ?VAR214037-P))
              (AND (QVT-BOUNDP ?VAR214038) (NOT ?VAR214038-P))
              (AND (QVT-BOUNDP ?DUNSID) (NOT ?DUNSID-P)))
          (KEY-COMPLETER '|shipTo2Consignee|
                         (BIND-VARS ?CONSIGNEE
                                    ?VAR214037
                                    ?VAR214038
                                    ?DUNSID))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?CONSIGNEE ?CONSIGNEE)
                         (CONS '?VAR214037 ?VAR214037)
                         (CONS '?VAR214038 ?VAR214038)
                         (CONS '?DUNSID ?DUNSID))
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
  (WITH-BINDINGS ((?CITYNAMEELEM ?NAD) BINDINGS :EXCEPTION :SYMBOL)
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
                         ?CITYNAMEELEM)
                        `
                        (EDIFACT:|ElementContainer| , ?CITYNAMEELEM)
                        `
                        (DELJIT::|ElementContainer.elementName|
                         ,
                         ?CITYNAMEELEM
                         :E3164))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?CITYNAME ?VAR214041 ?VAR214040 ?VAR214039 ?ROLE)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Role| , ?ROLE))
      (TRIE-ADD ` (|MOSScm|::|Role.playedBy| , ?ROLE , ?VAR214039))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?VAR214039))
      (TRIE-ADD `
                (|MOSScm|::|Party.facility| , ?VAR214039 , ?VAR214040))
      (TRIE-ADD ` (|MOSScm|:|Facility| , ?VAR214040))
      (TRIE-ADD `
                (|MOSScm|::|Facility.locationAddress|
                 ,
                 ?VAR214040
                 ,
                 ?VAR214041))
      (TRIE-ADD ` (|MOSScm|:|LocationStyleStreet| , ?VAR214041))
      (TRIE-ADD `
                (|MOSScm|::|LocationStyleStreet.city|
                 ,
                 ?VAR214041
                 ,
                 ?CITYNAME)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|NAD2Role|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?ROLE ?VAR214039 ?VAR214040 ?VAR214041 ?CITYNAME)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?ROLE-P (QVT-BOUNDP ?ROLE))
          (?VAR214039-P (QVT-BOUNDP ?VAR214039))
          (?VAR214040-P (QVT-BOUNDP ?VAR214040))
          (?VAR214041-P (QVT-BOUNDP ?VAR214041))
          (?CITYNAME-P (QVT-BOUNDP ?CITYNAME)))
      (IF (OR (AND (QVT-BOUNDP ?ROLE) (NOT ?ROLE-P))
              (AND (QVT-BOUNDP ?VAR214039) (NOT ?VAR214039-P))
              (AND (QVT-BOUNDP ?VAR214040) (NOT ?VAR214040-P))
              (AND (QVT-BOUNDP ?VAR214041) (NOT ?VAR214041-P))
              (AND (QVT-BOUNDP ?CITYNAME) (NOT ?CITYNAME-P)))
          (KEY-COMPLETER '|NAD2Role|
                         (BIND-VARS ?ROLE
                                    ?VAR214039
                                    ?VAR214040
                                    ?VAR214041
                                    ?CITYNAME))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?ROLE ?ROLE)
                         (CONS '?VAR214039 ?VAR214039)
                         (CONS '?VAR214040 ?VAR214040)
                         (CONS '?VAR214041 ?VAR214041)
                         (CONS '?CITYNAME ?CITYNAME))
                   :KEY
                   #'CDR)))))

;;; End of file.