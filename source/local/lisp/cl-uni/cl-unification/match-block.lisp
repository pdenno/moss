;;; -*- Mode: Lisp -*-

(in-package "UNIFY")

(defun clean-unify-var-name (v)
  (assert (variablep v))
  (intern (subseq (symbol-name v) 1)
          (symbol-package v)))


(defmacro match ((template object
                           &key
                           (substitution (make-empty-environment))
                           (errorp t)
                           (error-value nil))
                 &body forms)
  "Sets up a lexical environment to evaluate FORMS after a unification operation.
MATCH unifies a TEMPLATE and an OBJECT and then sets up a lexical
environment where the variables present in the template are bound
lexically.  Note that both variable names '?FOO' and 'FOO' are bound
for convenience.

The MATCH form returns the values returned by the evaluation of the
last of the FORMS.

If ERRORP is non-NIL (the default) then the form raises a
UNIFICATION-FAILURE, otherwise the result of evaluating ERROR-VALUE,
whose default is NIL is returned. (Note that UNIFICATION-FAILUREs
raising from the evaluation of FORMS will also be caught and handled
according to ERRORP settings.)
"
  (let ((template-vars (collect-template-vars template))
        (env-var (gensym "UNIFICATION-ENV-"))
        )
    (flet ((generate-var-bindings ()
             (loop for v in template-vars
                   nconc (list `(,v (find-variable-value ',v ,env-var))
                               `(,(clean-unify-var-name v) ,v))))
           )
      `(block nil
         (handler-case
             (let* ((,env-var (unify ',template ,object ,substitution))
                    ,@(generate-var-bindings)
                    )
	       (declare (ignorable ,@(mapcar #'first (generate-var-bindings))))
               ,@forms)
           
           ;; Yes.  The above is sligthly wasteful.

           (unification-failure (uf)
                                (if ,errorp
                                    (signal uf)
                                    ,error-value))
           )))))



(define-condition unification-non-exhaustive (unification-failure)
  ())


(defmacro matching ((&key errorp
                          (default-substitution (make-empty-environment)))
                    &rest match-clauses)
  "MATCHING sets up a COND-like environment for multiple template matching clauses.
The syntax of MATCHING comprises a number of clauses of the form

  <clause> ::= <regular-clause> | <default-clause>
  <regular-clause> ::= ((<template> <form>) &body <forms>)
  <default-clause> ::= (t &body <forms>)
                   |   (otherwise &body <forms>)
<form> and <forms> are regular Common Lisp forms.
<template> is a unification template.

The full syntax of MATCHING is

  matching (&key errorp default-substitution) <clauses>

Each clause evaluates its forms in an environment where the variables
present in the template are bound lexically.  Note that both variable
names '?FOO' and 'FOO' are bound for convenience.

The values returned by the MATCHING form are those of the last form in
the first clause that satisfies the match test.

If ERRORP is non-NIL then if none of the regular clauses matches, then
an error of type UNIFICATION-NON-EXAUSTIVE is signalled, regardless of
any default clause.  Otherwise, the default clause behaves as a
standard COND default clause.  The default value of ERRORP is NIL.
"
  (declare (ignore default-substitution)) ; For the time being.
  (labels ((%%match%% (clause-var template object forms substitution)
             (let ((template-vars (collect-template-vars template)))
               (flet ((generate-var-bindings ()
                        (loop for v in template-vars
                              nconc (list `(,v (find-variable-value
						',v
						,clause-var))
                                          `(,(clean-unify-var-name v) ,v))))
                      )
                 `((setf ,clause-var
                         (ignore-errors (unify ',template
					       ,object
					       ,substitution)))
                   (let* (,@(generate-var-bindings))
                     ,@forms))
                 )))

           (build-match-clause (match-clause match-env-var)
             (destructuring-bind ((template object) &body forms)
                 match-clause
               (%%match%% match-env-var
			  template
			  object
			  forms
			  '(make-empty-environment))))
           )
    (when (or (and (find t match-clauses :key #'first)
		   (find 'otherwise match-clauses :key #'first))
	      (> (count t match-clauses :key #'first) 1)
              (> (count 'otherwise match-clauses :key #'first) 1))
      (error 'program-error))
    (let* ((default-clause (or (find t match-clauses :key #'first)
                               (find 'otherwise match-clauses :key #'first)))
           (match-clauses (delete default-clause match-clauses)) ; EQL test suffices.
           )
    `(block matching
       (cond ,@(mapcar (lambda (match-clause match-clause-env-var)
                         (build-match-clause match-clause match-clause-env-var))
                       match-clauses
                       (mapcar (lambda (mc)
                                 (declare (ignore mc))
                                 (gensym "UNIFICATION-ENV-")
                                 )
                               match-clauses))
             (,errorp
              (error 'unification-non-exhaustive
                     :format-control "Non exhaustive matching."))
             ,@(when default-clause (list default-clause)))))
    ))



;;; match-case --
;;; Implementation provided by Peter Scott.

(defmacro match-case ((object &key errorp default-substitution) &rest clauses)
  "MATCH-CASE sets up a CASE-like environment for multiple template matching clauses.
The syntax of MATCH-CASE comprises a number of clauses of the form

  <clause> ::= <regular-clause> | <default-clause>
  <regular-clause> ::= (<template> &body <forms>)
  <default-clause> ::= (t &body <forms>)
                   |   (otherwise &body <forms>)
<form> and <forms> are regular Common Lisp forms.
<template> is a unification template.

The full syntax of MATCHING is

  match-case <object> (&key errorp default-substitution) <clauses>

Each clause evaluates its forms in an environment where the variables
present in the template are bound lexically.  Note that both variable
names '?FOO' and 'FOO' are bound for convenience.

The values returned by the MATCHING form are those of the last form in
the first clause that satisfies the match test.

If ERRORP is non-NIL then if none of the regular clauses matches, then
an error of type UNIFICATION-NON-EXAUSTIVE is signalled, regardless of
any default clause.  Otherwise, the default clause behaves as a
standard CASE default clause.  The default value of ERRORP is NIL.
"
  (declare (ignore default-substitution)) ; For the time being.
  (let* ((object-var (gensym "OBJECT-VAR-"))
         (otherwise-clause-present-p
          (member (caar (last clauses)) '(t otherwise)))
	 (non-otherwise-clauses
          (if otherwise-clause-present-p
              (butlast clauses)
              clauses))
	 (otherwise-clause
          (if otherwise-clause-present-p
              (first (last clauses))
              (when errorp
                `(error 'unification-non-exhaustive
                        :format-control "Non exhaustive matching."))))
         )
    (labels ((generate-matchers (clauses)
	       (if (null clauses)
		   otherwise-clause
		   (destructuring-bind (pattern &rest body)
		       (car clauses)
		     `(handler-case (match (,pattern ,object-var)
				      ,@body)
		        (unification-failure ()
			                     ,(generate-matchers (cdr clauses))))))))
      `(let ((,object-var ,object))
	 ,(generate-matchers non-otherwise-clauses)))))


;;; end of file -- math-blocks.lisp --
