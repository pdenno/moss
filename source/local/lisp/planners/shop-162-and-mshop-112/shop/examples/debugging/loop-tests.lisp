;;; Here's a blocks-world domain for testing the *check-for-loops* global variable.
;;; It just moves blocks around at random, so it generates plenty of states that
;;; have already been seen before.
;;; 
;;; - Dana Nau, 6/24/2000


;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------

(make-domain 'loop-test
  '(
    (:operator (!pickup ?a)
               ((clear ?a) (on-table ?a) (handempty))
               ((holding ?a)))
    
    (:operator (!putdown ?b)
               ((holding ?b))
               ((on-table ?b) (clear ?b) (handempty)))
    
    (:operator (!stack ?c ?d)
               ((holding ?c) (clear ?d))
               ((on ?c ?d) (clear ?c) (handempty)))
    
    (:operator (!unstack ?e ?f)
               ((clear ?e) (on ?e ?f) (handempty))
               ((holding ?e) (clear ?f)))
 
    (:method (move-blocks ?goals)
             ?goals
             nil)

    (:method (move-blocks ?goals)
             ((handempty) (clear ?x) (on-table ?x))
             '((!pickup ?x) (move-blocks ?goals)))

    (:method (move-blocks ?goals)
             ((holding ?x))
             '((!putdown ?x) (move-blocks ?goals)))

    (:method (move-blocks ?goals)
             ((handempty) (clear ?x) (on ?x ?y))
             '((!unstack ?x ?y) (move-blocks ?goals)))

    (:method (move-blocks ?goals)
             ((holding ?x) (clear ?y))
             '((!stack ?x ?y) (move-blocks ?goals)))
                    ))

(make-problem 'simple
              'loop-test
              '((clear a) (on a b) (on b c) (on-table c) (handempty))
              '((move-blocks ((on b a)))))

(make-problem 'impossible
              'loop-test
              '((clear a) (on a b) (on b c) (on-table c) (handempty))
              '((move-blocks ((on a d)))))

;;; ------------------------------------------------------------------------
;;; Run the planner on the problems.  There are four solutions to the first
;;; problem, and no solutions to the second problem.
;;; ------------------------------------------------------------------------

(make-problem-set 'loop-tests '(simple impossible))
(setq *check-for-loops* t)
(DO-PROBLEMS 'LOOP-TESTS :VERBOSE 3 :which :all)