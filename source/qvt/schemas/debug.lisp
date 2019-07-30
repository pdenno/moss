
;;; Generated 2008-03-31 11:09:01 using qvt2lisp. 

(in-package "deljit2cm")

(DEFMETHOD QVT-GO
  ((TRANS (EQL '|deljit2cm|)))
  "Toplevel method to execute all top relations"
  (LET ((*MODEL* (FIND-MODEL :NAME "deljit2cm")))
    (RELATION-EXECUTOR '|DELJITtoMOSScm| NIL)))

(DEFUN GET-KEY-INFO (CLASS &KEY OBJECT-SET)
  "Returns a list of key properties for the argument CLASS."
  (IF OBJECT-SET
      '(|ShipToParty| |PartyID| |Party|)
    (CASE CLASS
      (|ShipToParty| '((|playedBy|)))
      (|PartyID| '((|idString|)))
      (|Party| '((|partyID|))))))

;;; ========== Relation DELJITtoMOSScm  ==========

(DEFMETHOD RELATION-EXECUTOR
  ((REL (EQL '|DELJITtoMOSScm|)) BINDINGS)
  "The mapping function of the relation, returns a list of binding sets for the argument variables."
  (LOOP FOR CHECKSET IN
            (CATCH :NO-MATCH
              (RELATION-CHECK '|DELJITtoMOSScm| '|dj| BINDINGS))
        FOR WHENBINDS =
            (CATCH :WHEN-FAILED
              (WHEN-WHERE '|DELJITtoMOSScm|
                          (APPEND-BINDS BINDINGS CHECKSET)))
        FOR KEY-COMPLETED =
            (WHEN WHENBINDS
              (KEY-COMPLETER '|DELJITtoMOSScm|
                             (APPEND-BINDS BINDINGS
                                           CHECKSET
                                           WHENBINDS)))
        FOR COMBINED =
            (WHEN WHENBINDS
              (APPEND-BINDS BINDINGS CHECKSET WHENBINDS KEY-COMPLETED))
        WHEN WHENBINDS
          DO (RELATION-ENFORCE '|DELJITtoMOSScm| '|cm| COMBINED)
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?DJID ?SHIPTOPARTY))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|DELJITtoMOSScm|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?DJID) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?DJID))
      (VARS ?DJID)
      (ERROR "Insufficient specification to when-where DELJITtoMOSScm"))
    (LET ((?SHIPTOPARTY +QVT-UNBOUND+)
          (?ID +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|DELJITtoMOSScm|))
      (LET ((KEYS
             (KEY-COMPLETER '|DELJITtoMOSScm|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?ID
                                                     ?DJID
                                                     ?SHIPTOPARTY)))))
        (WITH-WHERE (|DELJITtoMOSScm|)
          (SETF ?ID (edifact:%VALUE ?DJID)))
        (APPEND-BINDS KEYS (BIND-VARS ?ID ?DJID ?SHIPTOPARTY))))))

(DEFMETHOD RELATION-CHECK
  ((REL (EQL '|DELJITtoMOSScm|)) (DOM (EQL '|dj|)) BINDINGS)
  "Returns binding sets for a checked relation."
  (WITH-BINDINGS ((?DJID) BINDINGS :EXCEPTION :SYMBOL)
    (WITH-TRIE-DB ('DELJIT::|dj|)
      (LET ((RESULT
             (QVT-QUERY BINDINGS
                        `
                        (|MossDataElements|:|ShipToPartyID| , ?DJID))))
        (IF (EQL RESULT :FAIL) (THROW :NO-MATCH NIL) RESULT)))))

(DEFMETHOD RELATION-ENFORCE
  ((REL (EQL '|DELJITtoMOSScm|)) (DOM (EQL '|cm|)) BINDINGS)
  "Updates trie-db as prescribed by the bindings of an enforced domain template"
  (WITH-BINDINGS ((?ID ?PID ?P ?SHIPTOPARTY)
                  BINDINGS
                  :EXCEPTION
                  :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|ShipToParty| , ?SHIPTOPARTY))
      (TRIE-ADD `
                (|MOSScm|::|ShipToParty.playedBy| , ?SHIPTOPARTY , ?P))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?P))
      (TRIE-ADD ` (|MOSScm|::|Party.partyID| , ?P , ?PID))
      (TRIE-ADD ` (|MOSScm|:|PartyID| , ?PID))
      (TRIE-ADD ` (|MOSScm|::|PartyID.idString| , ?PID , ?ID)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|DELJITtoMOSScm|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?SHIPTOPARTY ?P ?PID ?ID)
                  BINDINGS
                  :EXCEPTION
                  :UNBOUND)
    (LET ((?SHIPTOPARTY-P (QVT-BOUNDP ?SHIPTOPARTY))
          (?P-P (QVT-BOUNDP ?P))
          (?PID-P (QVT-BOUNDP ?PID))
          (?ID-P (QVT-BOUNDP ?ID)))
      (WHEN (AND (QVT-UNBOUNDP ?SHIPTOPARTY) (QVT-BOUNDP ?P))
        (SETF ?SHIPTOPARTY
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|ShipToParty|
                                :PROPERTIES
                                '(|playedBy|)
                                :VALUES
                                (LIST ?P))))
      (WHEN (AND (QVT-UNBOUNDP ?P) (QVT-BOUNDP ?PID))
        (SETF ?P
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Party|
                                :PROPERTIES
                                '(|partyID|)
                                :VALUES
                                (LIST ?PID))))
      (WHEN (AND (QVT-UNBOUNDP ?PID) (QVT-BOUNDP ?ID))
        (SETF ?PID
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|PartyID|
                                :PROPERTIES
                                '(|idString|)
                                :VALUES
                                (LIST ?ID))))
      (IF (OR (AND (QVT-BOUNDP ?SHIPTOPARTY) (NOT ?SHIPTOPARTY-P))
              (AND (QVT-BOUNDP ?P) (NOT ?P-P))
              (AND (QVT-BOUNDP ?PID) (NOT ?PID-P))
              (AND (QVT-BOUNDP ?ID) (NOT ?ID-P)))
          (KEY-COMPLETER '|DELJITtoMOSScm|
                         (BIND-VARS ?SHIPTOPARTY ?P ?PID ?ID))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?SHIPTOPARTY ?SHIPTOPARTY)
                         (CONS '?P ?P)
                         (CONS '?PID ?PID)
                         (CONS '?ID ?ID))
                   :KEY
                   #'CDR)))))

;;; End of file.