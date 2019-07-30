(IN-PACKAGE "BNF-PARSER") 
(DEFUN XML-PARSER::|Choice| (INDEX &AUX (XML-PARSER::|Cp| NIL))
  "{49} Choice ::= (S* '|' S* Cp)+
(|Cp|)"
  (DECLARE (SPECIAL XML-PARSER::|Choice-INDEX|))
  (DECLARE (TYPE FIXNUM INDEX XML-PARSER::|Choice-INDEX| *ATN-LEVEL))
  (DECLARE (OPTIMIZE (SPEED 1) (SAFETY 0)))
  (IF (< XML-PARSER::|Choice-INDEX| INDEX)
      (LET ((XML-PARSER::|Choice-INDEX| INDEX) (*ATN-LEVEL (1+ *ATN-LEVEL)) (*ATN-STACK (CONS 'XML-PARSER::|Choice| *ATN-STACK)))
        (DECLARE (SPECIAL XML-PARSER::|Choice-INDEX|))
        (DECLARE (DYNAMIC-EXTENT *ATN-STACK))
        (DECLARE (TYPE CONS *ATN-STACK))
        (SYMBOL-MACROLET ((|item| (XML-PARSER::INPUT-REFERENCE INDEX)))
          (%ATN-BLOCK XML-PARSER::|Choice|
                      (LABELS ((SUCCEED (INDEX RESULT)
                                 (SETF *ATN-TERM* 'XML-PARSER::|Choice|)
                                 (RETURN-FROM XML-PARSER::|Choice| (VALUES RESULT INDEX T)))
                               (FAIL (INDEX)
                                 (RETURN-FROM XML-PARSER::|Choice| (VALUES NIL INDEX NIL)))
                               (XML-PARSER::|Choice.10| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice.10|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.10| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.8| INDEX))))))
                               (XML-PARSER::|Choice.15| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice.15|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.15| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.12| INDEX))))))
                               (XML-PARSER::|Choice.16| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice.16|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.16| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.14| INDEX))))))
                               (XML-PARSER::|Choice.2| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice.2|
                                                  (%ATN-EDGE-BLOCK (POP XML-PARSER::|Choice|)
                                                                   (WHEN T
                                                                     (SETF *ATN-TERM* 'XML-PARSER::|Choice|)
                                                                     (%ATN-TRACE " [***/~a @ ~s reduce structure: ~a"
                                                                                 'XML-PARSER::|Choice|
                                                                                 INDEX
                                                                                 (LIST 'XML-PARSER::|Cp| XML-PARSER::|Cp|))
                                                                     (LET ((RESULT-STRUCTURE
                                                                            (IF (EQ *ATN-REDUCE* T)
                                                                                (XML-PARSER::|Choice-Constructor| XML-PARSER::|Cp|)
                                                                                (IF (EQ *ATN-REDUCE* 'CONS)
                                                                                    (CONS 'XML-PARSER::|Choice|
                                                                                          (DELETE NIL (LIST XML-PARSER::|Cp|)))
                                                                                    'XML-PARSER::|Choice|))))
                                                                       (SUCCEED INDEX RESULT-STRUCTURE))))))
                               (XML-PARSER::|Choice.4| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice.4|
                                                  (%ATN-EDGE-BLOCK (JUMP XML-PARSER::|Choice/Choice.4.5|)
                                                                   (CALL-EDGE XML-PARSER::|Choice/Choice.4.5| INDEX))
                                                  (%ATN-EDGE-BLOCK (JUMP XML-PARSER::|Choice.2|)
                                                                   (CALL-EDGE XML-PARSER::|Choice.2| INDEX))))
                               (XML-PARSER::|Choice.9| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice.9|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.9| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                      (funcall (identity #'XML-PARSER::|Choice/Choice.4.6|) INDEX))))))
                               (XML-PARSER::|Choice/Choice.4.11| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.11|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.15| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.12| INDEX))))))
                               (XML-PARSER::|Choice/Choice.4.12| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.12|
                                                  (%ATN-EDGE-BLOCK (WORD |xml|:|\||)
                                                                   (COND
                                                                    ((EQ |item| '|xml|:|\||) (SETF *ATN-TERM* '|xml|:|\||)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.13| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* '|xml|:|\||) NIL)))))
                               (XML-PARSER::|Choice/Choice.4.13| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.13|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.16| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.14| INDEX))))))
                               (XML-PARSER::|Choice/Choice.4.14| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.14|
                                                  (%ATN-EDGE-BLOCK (PUSH XML-PARSER::|Cp|)
                                                                   (MULTIPLE-VALUE-BIND
                                                                       (RESULT RESULT-INDEX SUCCESS)
                                                                       (XML-PARSER::|Cp| INDEX)
                                                                     (COND
                                                                      (SUCCESS
                                                                       (WHEN RESULT
                                                                         (SETF XML-PARSER::|Cp| (CONS RESULT XML-PARSER::|Cp|)))
                                                                       (CALL-EDGE XML-PARSER::|Choice.4| RESULT-INDEX))
                                                                      (T (SETF *ATN-TERM?* 'XML-PARSER::|Cp|) NIL))))))
                               (XML-PARSER::|Choice/Choice.4.5| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.5|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.9| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.6| INDEX))))))
                               (XML-PARSER::|Choice/Choice.4.6| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.6|
                                                  (%ATN-EDGE-BLOCK (WORD |xml|:|\||)
                                                                   (COND
                                                                    ((EQ |item| '|xml|:|\||) (SETF *ATN-TERM* '|xml|:|\||)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.7| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* '|xml|:|\||) NIL)))))
                               (XML-PARSER::|Choice/Choice.4.7| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.7|
                                                  (%ATN-EDGE-BLOCK (TEST XML-PARSER::S)
                                                                   (COND
                                                                    ((XML-PARSER::IS-S |item|) (SETF *ATN-TERM* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice.10| (1+ INDEX)))
                                                                    (T (SETF *ATN-TERM?* 'XML-PARSER::S)
                                                                     (CALL-EDGE XML-PARSER::|Choice/Choice.4.8| INDEX))))))
                               (XML-PARSER::|Choice/Choice.4.8| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/Choice.4.8|
                                                  (%ATN-EDGE-BLOCK (PUSH XML-PARSER::|Cp|)
                                                                   (MULTIPLE-VALUE-BIND
                                                                       (RESULT RESULT-INDEX SUCCESS)
                                                                       (XML-PARSER::|Cp| INDEX)
                                                                     (COND
                                                                      (SUCCESS
                                                                       (WHEN RESULT
                                                                         (SETF XML-PARSER::|Cp| (CONS RESULT XML-PARSER::|Cp|)))
                                                                       (CALL-EDGE XML-PARSER::|Choice.4| RESULT-INDEX))
                                                                      (T (SETF *ATN-TERM?* 'XML-PARSER::|Cp|) NIL))))))
                               (XML-PARSER::|Choice/fail.3| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/fail.3| (PROGN (FAIL INDEX))))
                               (XML-PARSER::|Choice/start.1| (INDEX)
                                 (%ATN-NODE-BLOCK XML-PARSER::|Choice/start.1|
                                                  (%ATN-EDGE-BLOCK (JUMP XML-PARSER::|Choice/Choice.4.11|)
                                                                   (CALL-EDGE XML-PARSER::|Choice/Choice.4.11| INDEX))
                                                  (%ATN-EDGE-BLOCK (JUMP XML-PARSER::|Choice/fail.3|)
                                                                   (CALL-EDGE XML-PARSER::|Choice/fail.3| INDEX)))))
                        (DECLARE (INLINE SUCCEED FAIL))
                        (CALL-EDGE XML-PARSER::|Choice/start.1| INDEX)
                        (SETF *ATN-NODE NIL)
                        NIL
                        (FAIL INDEX)))))))

