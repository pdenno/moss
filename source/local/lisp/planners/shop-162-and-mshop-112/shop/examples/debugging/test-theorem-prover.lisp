;;; Here is some test data for the theorem prover and its subroutines.  It
;;; certainly doesn't test everything, but I found it useful for basic debugging
;;; of the theorem prover.  To run it, type (TEST-THEOREM-PROVER).  You can also
;;; give *VERBOSE* as an optional argument. 
;;; 
;;; - Dana Nau, 12/10/98


;;; ------------------------------------------------------------------------
;;; First, some functions to evaluate arbitrary Lisp expressions and compare
;;; them to specified results. 
;;; ------------------------------------------------------------------------

(defun eval-and-test (expression &rest tests)
  "Evaluate EXPRESSION, perform tests on the returned values, and print out the
   results as a table.  In the expression (EVAL-AND-TEST EXPRESSION T1 T2 ... Tn),
   each Ti is a predicate to invoke on the i'th value returned by EXPRESSION"
  (let ((expr-copy (mapcar #'(lambda (x) (copy-tree (eval x))) (cdr expression)))
        results
        (*print-pretty* t))
    (format t "~%  -------------------------")
    (format t "~%  Evaluate and test the following expression:")
    (format t "~%      ~s" expression)
    
    (setq results (multiple-value-list (eval expression)))
    (setq expression (mapcar #'(lambda (x) (eval x)) (cdr expression)))
    (do ((exp1 expression (cdr exp1))
         (exp2 expr-copy (cdr exp2)))
        ((null exp1))
      (unless (equal exp1 exp2)
        (format t "~%* The function modified its input arguments.  It shouldn't do that!")
        (return nil)))
    (do ((num 1 (1+ num))
         (tes tests (cdr tes))
         (res results (cdr res)))
        ((and (null tes) (null res)))
      (cond ((null tes)
             (format t "~%  v~s not tested:  ~s" num (first res)))
            ((null res)
             (format t "~%* v~s is missing!" num))
            ((funcall (first tes) (first res))
             (format t "~%  v~s is correct:  ~s" num (first res)))
            (t
             (format t "~%* v~s  is  wrong:  ~s" num (first res)))))))

(defun permutationp (exp1 exp2 &key (test #'equal))
  "Test whether or not two lists contain the same elements (possibly reordered)."
  (and (consp exp1)
       (consp exp2)
       (subsetp exp1 exp2 :test test)
       (subsetp exp2 exp1 :test test)
       (equal (length exp1) (length exp2))))

(defun equal-to (expression)
  "(EQUAL-TO EXPRESSION) creates a predicate that returns true iff its argument
   is equal to EXPRESSION"
  (lambda (x) (equal x expression)))

(defun member-of (expression)
  "(MEMBER-OF EXPRESSION) creates a predicate that returns true iff its argument
   is a member of EXPRESSION"
  (lambda (x) (member x expression :test #'equal)))

(defun permutation-of (expression)
  "(PERMUTATION-OF EXPRESSION) creates a predicate that returns true iff its
   argument is a permutation of EXPRESSION"
  (lambda (x) (permutationp x expression)))

;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------

;;; various axioms for testing find-satisfiers 
(defparameter *test-axioms*
  '((:- (like-each-other) ((likes alan eileen) (likes eileen alan)))
    (:- (both-like ?x) ((likes eileen ?x) (likes alan ?x)))
    (:- (first-both-like ?x) (:first (likes eileen ?x) (likes alan ?x)))
    (:- (append nil ?z ?z) nil)
    (:- (append (?x . ?z1) ?z2 (?x . ?z3)) ((append ?z1 ?z2 ?z3)))
    (:- (different ?x ?y) ((not (same ?x ?y))))
    (:- (same ?x ?x) nil)))

(defparameter *test-state*
  '((likes eileen dancing)
    (likes eileen food)
    (likes alan food)
    (likes alan music)
    (likes eileen music)
    (likes alan eileen)))

;;; ------------------------------------------------------------------------
;;; Run the tests
;;; ------------------------------------------------------------------------

(defun test-theorem-prover (&optional (*verbose* 1))
  (let ((*axioms* *test-axioms*))
    
    ;; Test variablep
    
    (setq *inference-count* 0)
    
    (eval-and-test '(variablep '?variable) (equal-to t))
    (eval-and-test '(variablep 'other-symbol) #'null)
    (eval-and-test '(variablep "character-string") #'null)
    (eval-and-test '(variablep '(this is a list)) #'null)
    
    
    ;; Test UNIFY
    
    (eval-and-test '(unify '(p ?x) '(foo b))
                   (equal-to 'fail))
    
    (eval-and-test '(unify '(p ?x) '(p b))
                   (equal-to '((?x . b))))
    
    (eval-and-test '(unify '(p a ?x ?x) '(p ?v (f ?v) ?y))
                   (permutation-of '((?v . a) (?x f a) (?y f a))))
    
    (eval-and-test '(unify '(p ?u ?x ?x) '(p ?v (f ?v) ?y)))
    
    (format t "~%  The above test should have returned something similar to this:
  ((?u . #:?01) (?v . #:?01) (?x f #:?01) (?y f #:?01) ... other stuff ...)")
    
    ;; Test FIND-SATISFIERS.  For this to work, it is important that the variable
    ;; symbols given below are different from the ones in the axioms!
    
    (eval-and-test '(find-satisfiers '((likes eileen ?u) (likes alan ?u)) *test-state*)
                   (permutation-of '(((?u . MUSIC)) ((?u . FOOD)))))    
    
    (eval-and-test '(find-satisfiers '(:first (likes eileen ?u) (likes alan ?u)) *test-state*)
                   (equal-to '(((?u . FOOD)))))
    
    (eval-and-test '(find-satisfiers '((both-like ?u)) *test-state*)
                   (permutation-of '(((?u . MUSIC)) ((?u . FOOD)))))
    
    (eval-and-test '(find-satisfiers '((first-both-like ?u)) *test-state*)
                   (equal-to '(((?u . FOOD)))))
    
    (eval-and-test '(find-satisfiers '((not (both-like ?u))) *test-state*)
                   #'null)
    
    (eval-and-test '(find-satisfiers '((not (first-both-like ?u))) *test-state*)
                   #'null)
    
    (eval-and-test '(find-satisfiers '((like-each-other)) *test-state*)
                   #'null)
    
    (eval-and-test '(find-satisfiers '((not (same a b))) *test-state*) (equal-to '(nil)))

    (eval-and-test '(find-satisfiers '((not (same ?u b))) *test-state*) #'null)
    
    (eval-and-test '(find-satisfiers '((different a b)) *test-state*)
                   (equal-to '(nil)))
    
    (eval-and-test '(find-satisfiers '((different a ?v)) *test-state*) #'null)
    
    (eval-and-test '(find-satisfiers '((append ?u ?v (a b))) *test-state*)
                   (permutation-of '(((?u A) (?v B)) ((?u A B) (?v)) ((?u) (?v A B)))))
    ))
