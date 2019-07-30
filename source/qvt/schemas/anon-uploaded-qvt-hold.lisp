
;;; Generated 2008-04-09 17:20:50 using qvt2lisp. 

(in-package "deljit2cm")

(DEFMETHOD QVT-GO
  ((TRANS (EQL '|deljit2cm|)))
  "Toplevel method to execute all top relations"
  (LET ((*MODEL* (FIND-MODEL :NAME "deljit2cm")))
    (RELATION-EXECUTOR '|DELJITtoMOSScm| NIL)))

(DEFUN GET-KEY-INFO (CLASS &KEY OBJECT-SET)
  "Returns a list of key properties for the argument CLASS."
  (IF OBJECT-SET
      '(|Consignee| |PartyID| |Party|)
    (CASE CLASS
      (|Consignee| '((|playedBy|)))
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
          AND COLLECT (BINDS-KEEP-ONLY COMBINED '(?DJID ?STPARTY))))

(DEFMETHOD WHEN-WHERE
  ((REL (EQL '|DELJITtoMOSScm|)) BINDINGS)
  "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
  (WITH-BINDINGS ((?DJID) BINDINGS :EXCEPTION :UNBOUND)
    (UNLESS (AND (QVT-BOUNDP ?DJID))
      (VARS ?DJID)
      (ERROR "Insufficient specification to when-where DELJITtoMOSScm"))
    (LET ((?STPARTY +QVT-UNBOUND+)
          (?ID +QVT-UNBOUND+)
          (SELF +QVT-UNBOUND+))
      (DECLARE (IGNORABLE SELF))
      (WITH-WHEN (|DELJITtoMOSScm|))
      (LET ((KEYS
             (KEY-COMPLETER '|DELJITtoMOSScm|
                            (APPEND-BINDS BINDINGS
                                          (BIND-VARS ?ID
                                                     ?DJID
                                                     ?STPARTY)))))
        (WITH-WHERE (|DELJITtoMOSScm|)
          (SETF ?ID (EDIFACT:%VALUE ?DJID)))
        (APPEND-BINDS KEYS (BIND-VARS ?ID ?DJID ?STPARTY))))))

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
  (WITH-BINDINGS ((?ID ?PID ?P ?STPARTY) BINDINGS :EXCEPTION :ERROR)
    (WITH-TRIE-DB ('|MOSScm|::|cm|)
      (TRIE-ADD ` (|MOSScm|:|Consignee| , ?STPARTY))
      (TRIE-ADD ` (|MOSScm|::|Consignee.playedBy| , ?STPARTY , ?P))
      (TRIE-ADD ` (|MOSScm|:|Party| , ?P))
      (TRIE-ADD ` (|MOSScm|::|Party.partyID| , ?P , ?PID))
      (TRIE-ADD ` (|MOSScm|:|PartyID| , ?PID))
      (TRIE-ADD ` (|MOSScm|::|PartyID.idString| , ?PID , ?ID)))))

(DEFMETHOD KEY-COMPLETER
  ((REL (EQL '|DELJITtoMOSScm|)) BINDINGS)
  "Produces additional bindings (and target objects!) as enabled by information about keys."
  (WITH-BINDINGS ((?STPARTY ?P ?PID ?ID) BINDINGS :EXCEPTION :UNBOUND)
    (LET ((?STPARTY-P (QVT-BOUNDP ?STPARTY))
          (?P-P (QVT-BOUNDP ?P))
          (?PID-P (QVT-BOUNDP ?PID))
          (?ID-P (QVT-BOUNDP ?ID)))
      (WHEN (AND (QVT-UNBOUNDP ?STPARTY) (QVT-BOUNDP ?P))
        (SETF ?STPARTY
              (ENSURE-PROXY-OBJ :CLASS
                                '|MOSScm|:|Consignee|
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
      (IF (OR (AND (QVT-BOUNDP ?STPARTY) (NOT ?STPARTY-P))
              (AND (QVT-BOUNDP ?P) (NOT ?P-P))
              (AND (QVT-BOUNDP ?PID) (NOT ?PID-P))
              (AND (QVT-BOUNDP ?ID) (NOT ?ID-P)))
          (KEY-COMPLETER '|DELJITtoMOSScm|
                         (BIND-VARS ?STPARTY ?P ?PID ?ID))
        (REMOVE-IF #'QVT-UNBOUNDP
                   (LIST (CONS '?STPARTY ?STPARTY)
                         (CONS '?P ?P)
                         (CONS '?PID ?PID)
                         (CONS '?ID ?ID))
                   :KEY
                   #'CDR)))))

;;; End of file.