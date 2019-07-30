
;;; Generated 2009-03-23 16:46:26 using qvt2lisp. 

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
      '(|Consignee|
        |PartyID|
        |Facility|
        |Party|
        |Supplier|
        |LocationStyleStreet|)
    (CASE CLASS
      (|Consignee| '((|playedBy|)))
      (|PartyID| '((|idString|)))
      (|Facility| '((|locationAddress|)))
      (|Party| '((|partyID|)))
      (|Supplier| '((|playedBy|)))
      (|LocationStyleStreet| '((|city|))))))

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
    (LET ((?CONSIGNEE +QVT-UNBOUND+)
          (?DUNSID +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|shipTo2Consignee|)
        (SETF ?DUNSID (|deljit2cm|::DUNS-I-DFN SELF ?STPARTY)))
      (LET ((KEYS
             (KEY-COMPLETER '|shipTo2Consignee|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?DUNSID
                                                     ?STPARTY
                                                     ?CONSIGNEE)))))
        (WITH-WHERE (|shipTo2Consignee|)
          (WITH-BINDINGS ((?CONSIGNEE) KEYS :EXCEPTION :UNBOUND)
            (DECLARE (IGNORABLE ?CONSIGNEE))
            (QVT-SETQ-WHERE ((?STPARTY ?NAD) (?CONSIGNEE ?ROLE))
                            (RELATION-EXECUTOR '|NAD2Role|
                                               (APPEND-BINDS KEYS
                                                             (BIND-VARS-TO '?NAD
                                                                           ?STPARTY
                                                                           '?ROLE
                                                                           ?CONSIGNEE))))))
        (APPEND-BINDS KEYS (BIND-VARS ?DUNSID ?STPARTY ?CONSIGNEE))))))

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
  (WITH-BINDINGS ((?DUNSID ?VAR555521 ?VAR555520 ?CONSIGNEE)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Consignee| , ?CONSIGNEE))
      (TRIE-ADD `
                (|MOSScm|::|Role.playedBy| , ?CONSIGNEE , ?VAR555520))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?VAR555520))
      (TRIE-ADD `
                (|MOSScm|::|Party.partyID| , ?VAR555520 , ?VAR555521))
      (TRIE-ADD ` (|MOSScm|:|PartyID| , ?VAR555521))
      (TRIE-ADD `
                (|MOSScm|::|PartyID.idString|
                 ,
                 ?VAR555521
                 ,
                 ?DUNSID)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|shipTo2Consignee|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?CONSIGNEE ?VAR555520 ?VAR555521 ?DUNSID)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?CONSIGNEE-P (QVT-BOUNDP ?CONSIGNEE))
          (?VAR555520-P (QVT-BOUNDP ?VAR555520))
          (?VAR555521-P (QVT-BOUNDP ?VAR555521))
          (?DUNSID-P (QVT-BOUNDP ?DUNSID)))
      (WHEN (AND (QVT-UNBOUNDP ?CONSIGNEE) (QVT-BOUNDP ?VAR555520))
        (SETF ?CONSIGNEE
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Consignee|
                                :PROPERTIES
                                '(|playedBy|)
                                :VALUES
                                (LIST ?VAR555520))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555520) (QVT-BOUNDP ?VAR555521))
        (SETF ?VAR555520
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Party|
                                :PROPERTIES
                                '(|partyID|)
                                :VALUES
                                (LIST ?VAR555521))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555521) (QVT-BOUNDP ?DUNSID))
        (SETF ?VAR555521
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|PartyID|
                                :PROPERTIES
                                '(|idString|)
                                :VALUES
                                (LIST ?DUNSID))))
      (IF (OR (AND (QVT-BOUNDP ?CONSIGNEE) (NOT ?CONSIGNEE-P))
              (AND (QVT-BOUNDP ?VAR555520) (NOT ?VAR555520-P))
              (AND (QVT-BOUNDP ?VAR555521) (NOT ?VAR555521-P))
              (AND (QVT-BOUNDP ?DUNSID) (NOT ?DUNSID-P)))
          (KEY-COMPLETER '|shipTo2Consignee|
                         (BIND-VARS ?CONSIGNEE
                                    ?VAR555520
                                    ?VAR555521
                                    ?DUNSID))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?CONSIGNEE ?CONSIGNEE)
                         (CONS '?VAR555520 ?VAR555520)
                         (CONS '?VAR555521 ?VAR555521)
                         (CONS '?DUNSID ?DUNSID))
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
    (LET ((?SUPPLIER +QVT-UNBOUND+)
          (?DUNSID +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|shipFrom2Supplier|)
        (SETF ?DUNSID (|deljit2cm|::DUNS-I-DFN SELF ?SFPARTY)))
      (LET ((KEYS
             (KEY-COMPLETER '|shipFrom2Supplier|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?DUNSID
                                                     ?SFPARTY
                                                     ?SUPPLIER)))))
        (WITH-WHERE (|shipFrom2Supplier|)
          (WITH-BINDINGS ((?SUPPLIER) KEYS :EXCEPTION :UNBOUND)
            (DECLARE (IGNORABLE ?SUPPLIER))
            (QVT-SETQ-WHERE ((?SFPARTY ?NAD) (?SUPPLIER ?ROLE))
                            (RELATION-EXECUTOR '|NAD2Role|
                                               (APPEND-BINDS KEYS
                                                             (BIND-VARS-TO '?NAD
                                                                           ?SFPARTY
                                                                           '?ROLE
                                                                           ?SUPPLIER))))))
        (APPEND-BINDS KEYS (BIND-VARS ?DUNSID ?SFPARTY ?SUPPLIER))))))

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
  (WITH-BINDINGS ((?DUNSID ?VAR555523 ?VAR555522 ?SUPPLIER)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Supplier| , ?SUPPLIER))
      (TRIE-ADD ` (|MOSScm|::|Role.playedBy| , ?SUPPLIER , ?VAR555522))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?VAR555522))
      (TRIE-ADD `
                (|MOSScm|::|Party.partyID| , ?VAR555522 , ?VAR555523))
      (TRIE-ADD ` (|MOSScm|:|PartyID| , ?VAR555523))
      (TRIE-ADD `
                (|MOSScm|::|PartyID.idString|
                 ,
                 ?VAR555523
                 ,
                 ?DUNSID)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|shipFrom2Supplier|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?SUPPLIER ?VAR555522 ?VAR555523 ?DUNSID)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?SUPPLIER-P (QVT-BOUNDP ?SUPPLIER))
          (?VAR555522-P (QVT-BOUNDP ?VAR555522))
          (?VAR555523-P (QVT-BOUNDP ?VAR555523))
          (?DUNSID-P (QVT-BOUNDP ?DUNSID)))
      (WHEN (AND (QVT-UNBOUNDP ?SUPPLIER) (QVT-BOUNDP ?VAR555522))
        (SETF ?SUPPLIER
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Supplier|
                                :PROPERTIES
                                '(|playedBy|)
                                :VALUES
                                (LIST ?VAR555522))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555522) (QVT-BOUNDP ?VAR555523))
        (SETF ?VAR555522
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Party|
                                :PROPERTIES
                                '(|partyID|)
                                :VALUES
                                (LIST ?VAR555523))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555523) (QVT-BOUNDP ?DUNSID))
        (SETF ?VAR555523
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|PartyID|
                                :PROPERTIES
                                '(|idString|)
                                :VALUES
                                (LIST ?DUNSID))))
      (IF (OR (AND (QVT-BOUNDP ?SUPPLIER) (NOT ?SUPPLIER-P))
              (AND (QVT-BOUNDP ?VAR555522) (NOT ?VAR555522-P))
              (AND (QVT-BOUNDP ?VAR555523) (NOT ?VAR555523-P))
              (AND (QVT-BOUNDP ?DUNSID) (NOT ?DUNSID-P)))
          (KEY-COMPLETER '|shipFrom2Supplier|
                         (BIND-VARS ?SUPPLIER
                                    ?VAR555522
                                    ?VAR555523
                                    ?DUNSID))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?SUPPLIER ?SUPPLIER)
                         (CONS '?VAR555522 ?VAR555522)
                         (CONS '?VAR555523 ?VAR555523)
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
          (?PARTYIDELEM +QVT-UNBOUND+)
          (?PARTYID +QVT-UNBOUND+)
          (?PARTYNAMEELEM +QVT-UNBOUND+)
          (?PARTYNAME +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|NAD2Role|))
      (LET ((KEYS
             (KEY-COMPLETER '|NAD2Role|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?PARTYNAME
                                                     ?PARTYNAMEELEM
                                                     ?PARTYID
                                                     ?PARTYIDELEM
                                                     ?CITYNAME
                                                     ?CITYNAMEELEM
                                                     ?NAD
                                                     ?ROLE)))))
        (WITH-WHERE (|NAD2Role|)
          (WITH-BINDINGS ((?ROLE) KEYS :EXCEPTION :UNBOUND)
            (DECLARE (IGNORABLE ?ROLE))
            (QVT-SETQ ((APPEND-BINDS KEYS BINDINGS) (?PARTYNAMEELEM))
              (SETF ?PARTYNAME (EDI:%VALUE ?PARTYNAMEELEM)))
            (QVT-SETQ ((APPEND-BINDS KEYS BINDINGS) (?PARTYIDELEM))
              (SETF ?PARTYID (EDI:%VALUE ?PARTYIDELEM)))
            (QVT-SETQ ((APPEND-BINDS KEYS BINDINGS) (?CITYNAMEELEM))
              (SETF ?CITYNAME (EDI:%VALUE ?CITYNAMEELEM)))))
        (APPEND-BINDS KEYS
                      (BIND-VARS ?PARTYNAME
                                 ?PARTYNAMEELEM
                                 ?PARTYID
                                 ?PARTYIDELEM
                                 ?CITYNAME
                                 ?CITYNAMEELEM
                                 ?NAD
                                 ?ROLE))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|deljit|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?CITYNAMEELEM
                   ?PARTYNAMEELEM
                   ?VAR555525
                   ?PARTYIDELEM
                   ?VAR555524
                   ?NAD)
                  BINDINGS
                  :EXCEPTION
                  :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|deljit|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (EDI:|SegmentContainer| , ?NAD)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?NAD
                         ,
                         ?VAR555524)
                        `
                        (EDI:|CompositeContainer| , ?VAR555524)
                        `
                        (DELJIT::|CompositeContainer.compositeName|
                         ,
                         ?VAR555524
                         :C082)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?VAR555524
                         ,
                         ?PARTYIDELEM)
                        `
                        (EDI:|ElementContainer| , ?PARTYIDELEM)
                        `
                        (DELJIT::|ElementContainer.elementName|
                         ,
                         ?PARTYIDELEM
                         :E3039)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?NAD
                         ,
                         ?VAR555525)
                        `
                        (EDI:|CompositeContainer| , ?VAR555525)
                        `
                        (DELJIT::|CompositeContainer.compositeName|
                         ,
                         ?VAR555525
                         :C080)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?VAR555525
                         ,
                         ?PARTYNAMEELEM)
                        `
                        (EDI:|ElementContainer| , ?PARTYNAMEELEM)
                        `
                        (DELJIT::|ElementContainer.elementName|
                         ,
                         ?PARTYNAMEELEM
                         :E3036)
                        `
                        (DELJIT::|Element.ownedElement|
                         ,
                         ?NAD
                         ,
                         ?CITYNAMEELEM)
                        `
                        (EDI:|ElementContainer| , ?CITYNAMEELEM)
                        `
                        (DELJIT::|ElementContainer.elementName|
                         ,
                         ?CITYNAMEELEM
                         :E3164))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|NAD2Role|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?CITYNAME
                   ?VAR555529
                   ?VAR555528
                   ?PARTYID
                   ?VAR555527
                   ?PARTYNAME
                   ?VAR555526
                   ?ROLE)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Role| , ?ROLE))
      (TRIE-ADD ` (|MOSScm|::|Role.playedBy| , ?ROLE , ?VAR555526))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?VAR555526))
      (TRIE-ADD ` (|MOSScm|::|Party.name| , ?VAR555526 , ?PARTYNAME))
      (TRIE-ADD `
                (|MOSScm|::|Party.partyID| , ?VAR555526 , ?VAR555527))
      (TRIE-ADD ` (|MOSScm|:|PartyID| , ?VAR555527))
      (TRIE-ADD `
                (|MOSScm|::|PartyID.idString| , ?VAR555527 , ?PARTYID))
      (TRIE-ADD `
                (|MOSScm|::|Party.facility| , ?VAR555526 , ?VAR555528))
      (TRIE-ADD ` (|MOSScm|:|Facility| , ?VAR555528))
      (TRIE-ADD `
                (|MOSScm|::|Facility.locationAddress|
                 ,
                 ?VAR555528
                 ,
                 ?VAR555529))
      (TRIE-ADD ` (|MOSScm|:|LocationStyleStreet| , ?VAR555529))
      (TRIE-ADD `
                (|MOSScm|::|LocationStyleStreet.city|
                 ,
                 ?VAR555529
                 ,
                 ?CITYNAME)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|NAD2Role|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?ROLE
                   ?VAR555526
                   ?PARTYNAME
                   ?VAR555527
                   ?PARTYID
                   ?VAR555528
                   ?VAR555529
                   ?CITYNAME)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?ROLE-P (QVT-BOUNDP ?ROLE))
          (?VAR555526-P (QVT-BOUNDP ?VAR555526))
          (?PARTYNAME-P (QVT-BOUNDP ?PARTYNAME))
          (?VAR555527-P (QVT-BOUNDP ?VAR555527))
          (?PARTYID-P (QVT-BOUNDP ?PARTYID))
          (?VAR555528-P (QVT-BOUNDP ?VAR555528))
          (?VAR555529-P (QVT-BOUNDP ?VAR555529))
          (?CITYNAME-P (QVT-BOUNDP ?CITYNAME)))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555526) (QVT-BOUNDP ?VAR555527))
        (SETF ?VAR555526
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Party|
                                :PROPERTIES
                                '(|partyID|)
                                :VALUES
                                (LIST ?VAR555527))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555527) (QVT-BOUNDP ?PARTYID))
        (SETF ?VAR555527
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|PartyID|
                                :PROPERTIES
                                '(|idString|)
                                :VALUES
                                (LIST ?PARTYID))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555528) (QVT-BOUNDP ?VAR555529))
        (SETF ?VAR555528
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Facility|
                                :PROPERTIES
                                '(|locationAddress|)
                                :VALUES
                                (LIST ?VAR555529))))
      (WHEN (AND (QVT-UNBOUNDP ?VAR555529) (QVT-BOUNDP ?CITYNAME))
        (SETF ?VAR555529
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|LocationStyleStreet|
                                :PROPERTIES
                                '(|city|)
                                :VALUES
                                (LIST ?CITYNAME))))
      (IF (OR (AND (QVT-BOUNDP ?ROLE) (NOT ?ROLE-P))
              (AND (QVT-BOUNDP ?VAR555526) (NOT ?VAR555526-P))
              (AND (QVT-BOUNDP ?PARTYNAME) (NOT ?PARTYNAME-P))
              (AND (QVT-BOUNDP ?VAR555527) (NOT ?VAR555527-P))
              (AND (QVT-BOUNDP ?PARTYID) (NOT ?PARTYID-P))
              (AND (QVT-BOUNDP ?VAR555528) (NOT ?VAR555528-P))
              (AND (QVT-BOUNDP ?VAR555529) (NOT ?VAR555529-P))
              (AND (QVT-BOUNDP ?CITYNAME) (NOT ?CITYNAME-P)))
          (KEY-COMPLETER '|NAD2Role|
                         (BIND-VARS ?ROLE
                                    ?VAR555526
                                    ?PARTYNAME
                                    ?VAR555527
                                    ?PARTYID
                                    ?VAR555528
                                    ?VAR555529
                                    ?CITYNAME))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?ROLE ?ROLE)
                         (CONS '?VAR555526 ?VAR555526)
                         (CONS '?PARTYNAME ?PARTYNAME)
                         (CONS '?VAR555527 ?VAR555527)
                         (CONS '?PARTYID ?PARTYID)
                         (CONS '?VAR555528 ?VAR555528)
                         (CONS '?VAR555529 ?VAR555529)
                         (CONS '?CITYNAME ?CITYNAME))
                   :KEY
                   #'CDR)))))

(DEFUN DUNS-I-DFN (SELF ?NAD)
  (DECLARE (IGNORE SELF))
  (%VALUE (OCL-ANY (%OWNED-ELEMENT (OCL-ANY (%OWNED-ELEMENT ?NAD)
                                            #'(LAMBDA (?C)
                                                (OCL-AND (OCL-IS-KIND-OF ?C
                                                                         (FIND-CLASS 'EDI:|CompositeContainer|))
                                                         (OCL-= (%COMPOSITE-NAME
                                                                 ?C)
                                                                :C082)))))
                   #'(LAMBDA (?E)
                       (OCL-AND (OCL-IS-KIND-OF ?E
                                                (FIND-CLASS 'EDI:|ElementContainer|))
                                (OCL-= (%ELEMENT-NAME ?E) :E3039))))))

;;; End of file.