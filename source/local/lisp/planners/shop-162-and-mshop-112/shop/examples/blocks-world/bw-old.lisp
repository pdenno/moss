;;; FILE:  blocks-world.lisp
;;; LAST MODIFIED:  28 Feb 1999
;;; AUTHOR:  Dana Nau
;;;
;;; The problems in this file are divided into five different problem sets:
;;; BW-GUPTA, BW-BETTER, BW-INEFFICIENT, BW-WRONG, and BW-KAUTZ.
;;; Once you have loaded both the SHOP planner and this file, you can run
;;; each problem set using the DO-PROBLEMS function.  For example, to run
;;; the BW-KAUTZ problem set, you would type (DO-PROBLEMS 'BW-KAUTZ) in the
;;; Lisp listener.  DO-PROBLEMS also has a number of optional arguments,
;;; which are described in the documentation.
;;; 
;;; The first four problem sets (BW-GUPTA, BW-BETTER, BW-INEFFICIENT, and
;;; BW-WRONG) each use the same set of five block-stacking problems:
;;;    1: the Sussman anomaly,
;;;    2: the task of interchanging two blocks at the top of two stacks,
;;;    3: a simple problem from [Gupta & Nau, 1992].
;;;    4: the task of rotating three blocks in the middle of three stacks,
;;;    5: a less simple problem from [Gupta & Nau, 1992].
;;; However, each of the four problem sets uses a different domain description
;;; (i.e., a different set of axioms, operators, and methods), in order to
;;; illustrate how SHOP's behavior differs depending on the extent to which
;;; the domain description makes use of various ways to prune unpromising
;;; nodes from the search space.  More specifically:
;;;
;;; - BW-GUPTA uses a straightforward adaptation of the block-stacking
;;;   algorithm described in [Gupta & Nau, 1992].
;;;
;;; - BW-BETTER uses an improved version of BW-GUPTA that uses the :FIRST
;;;   keyword in methods to prevent SHOP from considering minor re-orderings
;;;   of the steps of a plan.  This makes little difference if we want SHOP
;;;   to return the first plan it finds, but it drastically improves SHOP's
;;;   efficiency if we tell it to look for multiple plans or optimal plans.
;;;
;;; - BW-INEFFICIENT finds the same solutions as BW-GUPTA, but wherever
;;;   BLOCKS had an IF-THEN-ELSE axiom, BW-INEFFICIENT puts the clauses
;;;   of the IF-THEN-ELSE into separate axioms.  This reduces efficiency
;;;   because it makes SHOP derive the same facts multiple times.
;;;
;;; - BW-WRONG is like BW-INEFFICIENT, except that the methods are
;;;   rewritten to put alternative reductions into separate methods rather
;;;   than using an IF-THEN-ELSE.  This makes SHOP take longer, and also
;;;   changes what plans it finds: it now finds many non-optimal plans
;;;   that the algorithm in [Gupta and Nau] was designed to avoid finding.
;;;
;;; The fifth problem set, BW-KAUTZ, uses the same domain description as
;;; BW-BETTER above, but contains a different set of problems:  the ones that
;;; Henry Kautz included in the Blackbox software distribution.
;;;
;;; Here's the reference cited above:
;;;
;;; [Gupta and Nau, 1992] N. Gupta and D. Nau, On the complexity of blocks-
;;; world planning, Artificial Intelligence 56(2-3):223-254, August 1992.


;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------


(make-domain 'bw-better
  '(
    ;; basic block-stacking operators
    
    (:operator (!pickup ?a)
               ((clear ?a) (on-table ?a))
               ((holding ?a)))
    
    (:operator (!putdown ?b)
               ((holding ?b))
               ((on-table ?b) (clear ?b)))
    
    (:operator (!stack ?c ?d)
               ((holding ?c) (clear ?d))
               ((on ?c ?d) (clear ?c)))
    
    (:operator (!unstack ?e ?f)
               ((clear ?e) (on ?e ?f))
               ((holding ?e) (clear ?f)))
    
    ;; book-keeping methods & ops, to keep track of what needs to be done
    
    (:operator (!assert ?g)
               ()
               ?g
               0 ; use a cost of 0 since this isn't an actual action
               )
    
    (:method (achieve-goals ?goals)
             ()
             '((assert-goals ?goals nil) (move-block nil)))

    (:method (assert-goals (?goal . ?goals) ?out)
             ()
             '((assert-goals ?goals ((goal ?goal) . ?out))))

    (:method (assert-goals nil ?out)
             ()
             '((!assert ?out)))
    
    ;; The methods and operators for doing the actual planning
    
    (:method (move-block ?nomove)
             
             ;; method for moving x from y to z
             (:first (clear ?x) (eval (not (member '?x '?nomove))) (on ?x ?y)
              (goal (on ?x ?z)) (different ?x ?z) (clear ?z) (not (need-to-move ?z)))
             '((!unstack ?x ?y) (!stack ?x ?z) (move-block (?x . ?nomove)))
             
             ;; method for moving x from y to table
             (:first (clear ?x) (eval (not (member '?x '?nomove)))
              (on ?x ?y) (goal (on-table ?x)))
             '((!unstack ?x ?y) (!putdown ?x) (move-block (?x . ?nomove)))
             
             ;; method for moving x from table to y
             (:first (clear ?x) (eval (not (member '?x '?nomove)))
              (on-table ?x) (goal (on ?x ?y)) (clear ?y) (not (need-to-move ?y)))
             '((!pickup ?x) (!stack ?x ?y) (move-block (?x . ?nomove)))
             
             ;; method for moving x out of the way
             ((clear ?x) (eval (not (member '?x  '?nomove)))
              (on ?x ?y) (need-to-move ?x))
             '((!unstack ?x ?y) (!putdown ?x) (move-block ?nomove))
             
             ;; if nothing else matches, then we're done
             nil
             nil)

    ;; state axioms

     (:- (different ?x ?y) ((not (same ?x ?y))))
     (:- (same ?x ?x) nil)
     
     (:- (need-to-move ?x)
         ;; need to move x if x needs to go from one block to another   
         ((on ?x ?y) (goal (on ?x ?z)) (different ?y ?z))         
         ;; need to move x if x needs to go from table to block   
         ((on-table ?x) (goal (on ?x ?z)))         
         ;; need to move x if x needs to go from block to table   
         ((on ?x ?y) (goal (on-table ?x)))         
         ;; need to move x if x is on y and y needs to be clear
         ((on ?x ?y) (goal (clear ?y)))         
         ;; need to move x if x is on z and something else needs to be on z
         ((on ?x ?z) (goal (on ?y ?z)) (different ?x ?y))         
         ;; need to move x if x is on something else that needs to be moved 
         ((on ?x ?w) (need-to-move ?w)))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on ?x ?z))
          (different ?x ?z) (clear ?z) (not (need-to-move ?z)))         
         ((clear ?x) (on ?x ?y) (goal (on-table ?x)))         
         ((clear ?x) (on-table ?x) (goal (on ?x ?y))
          (clear ?y) (not (need-to-move ?z))))
     ))

(make-domain 'bw-gupta
  '(
    ;; basic block-stacking operators
    
    (:operator (!pickup ?a)
               ((clear ?a) (on-table ?a))
               ((holding ?a)))
    
    (:operator (!putdown ?b)
               ((holding ?b))
               ((on-table ?b) (clear ?b)))
    
    (:operator (!stack ?c ?d)
               ((holding ?c) (clear ?d))
               ((on ?c ?d) (clear ?c)))
    
    (:operator (!unstack ?e ?f)
               ((clear ?e) (on ?e ?f))
               ((holding ?e) (clear ?f)))
    
    ;; book-keeping methods & ops, to keep track of what needs to be done
    
    (:operator (!assert ?g)
               ()
               ?g)
    
    (:method (achieve-goals ?goals)
             ()
             '((assert-goals ?goals nil) (move-block nil)))

    (:method (assert-goals (?goal . ?goals) ?out)
             ()
             '((assert-goals ?goals ((goal ?goal) . ?out))))

    (:method (assert-goals nil ?out)
             ()
             '((!assert ?out)))
    
    ;; The methods and operators for doing the actual planning
    
    (:method (move-block ?nomove)
             
             ;; method for moving x from y to z
             ((clear ?x) (eval (not (member '?x '?nomove))) (on ?x ?y)
              (goal (on ?x ?z)) (different ?x ?z) (clear ?z) (not (need-to-move ?z)))
             '((!unstack ?x ?y) (!stack ?x ?z) (move-block (?x . ?nomove)))
             
             ;; method for moving x from y to table
             ((clear ?x) (eval (not (member '?x '?nomove)))
              (on ?x ?y) (goal (on-table ?x)))
             '((!unstack ?x ?y) (!putdown ?x) (move-block (?x . ?nomove)))
             
             ;; method for moving x from table to y
             ((clear ?x) (eval (not (member '?x '?nomove)))
              (on-table ?x) (goal (on ?x ?y)) (clear ?y) (not (need-to-move ?y)))
             '((!pickup ?x) (!stack ?x ?y) (move-block (?x . ?nomove)))
             
             ;; method for moving x out of the way
             ((clear ?x) (eval (not (member '?x  '?nomove)))
              (on ?x ?y) (need-to-move ?x))
             '((!unstack ?x ?y) (!putdown ?x) (move-block ?nomove))
             
             ;; if nothing else matches, then we're done
             nil
             nil)

    ;; state axioms

     (:- (different ?x ?y) ((not (same ?x ?y))))
     (:- (same ?x ?x) nil)
     
     (:- (need-to-move ?x)
         ;; need to move x if x needs to go from one block to another   
         ((on ?x ?y) (goal (on ?x ?z)) (different ?y ?z))         
         ;; need to move x if x needs to go from table to block   
         ((on-table ?x) (goal (on ?x ?z)))         
         ;; need to move x if x needs to go from block to table   
         ((on ?x ?y) (goal (on-table ?x)))         
         ;; need to move x if x is on y and y needs to be clear
         ((on ?x ?y) (goal (clear ?y)))         
         ;; need to move x if x is on z and something else needs to be on z
         ((on ?x ?z) (goal (on ?y ?z)) (different ?x ?y))         
         ;; need to move x if x is on something else that needs to be moved 
         ((on ?x ?w) (need-to-move ?w)))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on ?x ?z))
          (different ?x ?z) (clear ?z) (not (need-to-move ?z)))         
         ((clear ?x) (on ?x ?y) (goal (on-table ?x)))         
         ((clear ?x) (on-table ?x) (goal (on ?x ?y))
          (clear ?y) (not (need-to-move ?z))))
     ))

(make-domain 'bw-inefficient
  '(
    ;; basic block-stacking operators
    
    (:operator (!pickup ?a)
               ((clear ?a) (on-table ?a))
               ((holding ?a)))
    
    (:operator (!putdown ?b)
               ((holding ?b))
               ((on-table ?b) (clear ?b)))
    
    (:operator (!stack ?c ?d)
               ((holding ?c) (clear ?d))
               ((on ?c ?d) (clear ?c)))
    
    (:operator (!unstack ?e ?f)
               ((clear ?e) (on ?e ?f))
               ((holding ?e) (clear ?f)))
    
    ;; book-keeping methods & ops, to keep track of what needs to be done
    
    (:operator (!assert ?g)
               ()
               ?g)
    
    (:method (achieve-goals ?goals)
             ()
             '((assert-goals ?goals nil) (move-block nil)))

    (:method (assert-goals (?goal . ?goals) ?out)
             ()
             '((assert-goals ?goals ((goal ?goal) . ?out))))

    (:method (assert-goals nil ?out)
             ()
             '((!assert ?out)))
    
    ;; The methods and operators for doing the actual planning
    
    (:method (move-block ?nomove)
             
             ;; method for moving x from y to z
             ((clear ?x) (eval (not (member '?x '?nomove))) (on ?x ?y)
              (goal (on ?x ?z)) (different ?x ?z) (clear ?z) (not (need-to-move ?z)))
             '((!unstack ?x ?y)
               (!stack ?x ?z)
               (move-block (?x . ?nomove)))
             
             ;; method for moving x from y to table
             ((clear ?x) (eval (not (member '?x '?nomove)))
              (on ?x ?y) (goal (on-table ?x)))
             '((!unstack ?x ?y) (!putdown ?x) (move-block (?x . ?nomove)))
             
             ;; method for moving x from table to y
             ((clear ?x) (eval (not (member '?x '?nomove)))
              (on-table ?x) (goal (on ?x ?y)) (clear ?y) (not (need-to-move ?y)))
             '((!pickup ?x) (!stack ?x ?y) (move-block (?x . ?nomove)))
             
             ;; method for moving x out of the way
             ((clear ?x) (eval (not (member '?x  '?nomove)))
              (on ?x ?y) (need-to-move ?x))
             '((!unstack ?x ?y) (!putdown ?x) (move-block ?nomove))
             
             ;; if nothing else matches, then we're done
             nil
             nil)

    ;; state axioms

     (:- (different ?x ?y) ((not (same ?x ?y))))
     (:- (same ?x ?x) nil)
     
     ;; need to move x if x needs to go from one block to another   
     (:- (need-to-move ?x)
         ((on ?x ?y) (goal (on ?x ?z)) (different ?y ?z)))
     
     ;; need to move x if x needs to go from table to block   
     (:- (need-to-move ?x)
         ((on-table ?x) (goal (on ?x ?z))))
     
     ;; need to move x if x needs to go from block to table   
     (:- (need-to-move ?x)
         ((on ?x ?y) (goal (on-table ?x))))
     
     ;; need to move w if w is on x and x needs to be clear
     (:- (need-to-move ?w)
         ((on ?w ?x) (goal (clear ?x))))
     
     ;; need to move w if w is on x and something else needs to be on x
     (:- (need-to-move ?w)
         ((on ?w ?x) (goal (on ?v ?x)) (different ?v ?w)))
     
     ;; need to move w if w is on something else that needs to be moved 
     (:- (need-to-move ?v)
         ((on ?v ?w) (need-to-move ?w)))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on ?x ?z)) (different ?x ?z) (clear ?z) (not (need-to-move ?z))))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on-table ?x))))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on-table ?x) (goal (on ?x ?y)) (clear ?y) (not (need-to-move ?z))))
     ))


(make-domain 'bw-wrong
   '(
     ;; basic block-stacking operators
     
     (:operator (!pickup ?x)
                ((clear ?x) (on-table ?x))
                ((holding ?x)))
     
     (:operator (!putdown ?x)
                ((holding ?x))
                ((on-table ?x) (clear ?x)))
     
     (:operator (!stack ?x ?y)
                ((holding ?x) (clear ?y))
                ((on ?x ?y) (clear ?x)))
     
     (:operator (!unstack ?x ?y)
                ((clear ?x) (on ?x ?y))
                ((holding ?x) (clear ?y)))
     
    ;; book-keeping methods & ops, to keep track of what needs to be done
    
    (:operator (!assert ?g)
               ()
               ?g)
    
    (:method (achieve-goals ?goals)
             ()
             '((assert-goals ?goals nil) (move-block nil)))

    (:method (assert-goals (?goal . ?goals) ?out)
             ()
             '((assert-goals ?goals ((goal ?goal) . ?out))))

    (:method (assert-goals nil ?out)
             ()
             '((!assert ?out)))
    
     ;; The methods and operators for doing the actual planning
     
     ;; method for moving x from y to z
     (:method (move-block ?goals ?nomove)
              ((clear ?x) (on ?x ?y) (goal (on ?x ?z)) (different ?x ?z)
               (clear ?z) (eval (not (member '?x '?nomove))))
              '((!unstack ?x ?y)
                (!stack ?x ?z)
                (move-block ?goals (?x . ?nomove))))
     
     ;; method for moving x from y to table
     (:method (move-block ?goals ?nomove)
              ((clear ?x) (on ?x ?y) (goal (on-table ?x))
               (eval (not (member '?x '?nomove))))
              '((!unstack ?x ?y) (!putdown ?x) (move-block ?goals (?x . ?nomove))))
     
     ;; method for moving x from table to y
     (:method (move-block ?goals ?nomove)
              ((clear ?x) (on-table ?x) (goal (on ?x ?y)) (clear ?y)
               (eval (not (member '?x '?nomove))))
              '((!pickup ?x) (!stack ?x ?y) (move-block ?goals (?x . ?nomove))))
     
     ;; method for moving x out of the way
     (:method (move-block ?goals ?nomove)
              ((clear ?x) (on ?x ?y) (need-to-move ?x)
               (eval (not (member '?x  '?nomove))))
              '((!unstack ?x ?y) (!putdown ?x) (move-block ?goals ?nomove)))
     
     ;; if all goals are achieved, then we're done
     (:method (move-block ?goals ?nomove)
              ?goals
              ())

     (:- (different ?x ?y) ((not (same ?x ?y))))
     (:- (same ?x ?x) nil)
     
     ;; need to move x if x needs to go from one block to another   
     (:- (need-to-move ?x)
         ((on ?x ?y) (goal (on ?x ?z)) (different ?y ?z)))
     
     ;; need to move x if x needs to go from table to block   
     (:- (need-to-move ?x)
         ((on-table ?x) (goal (on ?x ?z))))
     
     ;; need to move x if x needs to go from block to table   
     (:- (need-to-move ?x)
         ((on ?x ?y) (goal (on-table ?x))))
     
     ;; need to move w if w is on x and x needs to be clear
     (:- (need-to-move ?w)
         ((on ?w ?x) (goal (clear ?x))))
     
     ;; need to move w if w is on x and something else needs to be on x
     (:- (need-to-move ?w)
         ((on ?w ?x) (goal (on ?v ?x)) (different ?v ?w)))
     
     ;; need to move w if w is on something else that needs to be moved 
     (:- (need-to-move ?v)
         ((on ?v ?w) (need-to-move ?w)))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on ?x ?z)) (different ?x ?z) (clear ?z) (not (need-to-move ?z))))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on-table ?x))))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on-table ?x) (goal (on ?x ?y)) (clear ?y) (not (need-to-move ?z))))
     ))

(make-problem 'sussman-1992 'bw-gupta
              `((clear c) (on c a) (on-table a)
                (clear b) (on-table b))
              '((achieve-goals ((on b c) (on a b)))))

(make-problem 'sussman-better 'bw-better
              (get-state 'sussman-1992) (get-tasks 'sussman-1992))

(make-problem 'sussman-worse 'bw-inefficient
              (get-state 'sussman-1992) (get-tasks 'sussman-1992))

(make-problem 'sussman-wrong 'bw-wrong
              (get-state 'sussman-1992) (get-tasks 'sussman-1992))

(make-problem 'interchange-1992 'bw-gupta
  `((clear a1) (on a1 a2) (on-table a2)
    (clear b1) (on b1 b2) (on-table b2))
  '((achieve-goals ((on a1 b2) (on b1 a2)))))

(make-problem 'interchange-better 'bw-better
              (get-state 'interchange-1992) (get-tasks 'interchange-1992))

(make-problem 'interchange-worse 'bw-inefficient
              (get-state 'interchange-1992) (get-tasks 'interchange-1992))

(make-problem 'interchange-wrong 'bw-wrong
              (get-state 'interchange-1992) (get-tasks 'interchange-1992))

(make-problem 'five-blocks-gupta 'bw-gupta
  `((clear a) (on a b) (on b c) (on-table c)
    (clear d) (on d e) (on-table e))
  '((achieve-goals ((on d c) (on a e) (on e b)))))

(make-problem 'five-blocks-better 'bw-better
              (get-state 'five-blocks-gupta) (get-tasks 'five-blocks-gupta))

(make-problem 'five-blocks-inefficient 'bw-inefficient
              (get-state 'five-blocks-gupta) (get-tasks 'five-blocks-gupta))

(make-problem 'five-blocks-wrong 'bw-wrong
              (get-state 'five-blocks-gupta) (get-tasks 'five-blocks-gupta))

(make-problem 'nine-blocks-gupta 'bw-gupta
  `((clear a) (on a b) (on b c) (on-table c)
    (clear d) (on d e) (on e f) (on-table f)
    (clear g) (on g h) (on h i) (on-table i))
  '((achieve-goals
     ((on a h) (on h c)
      (on d b) (on b f)
      (on g e) (on e i)))))

(make-problem 'nine-blocks-better 'bw-better
              (get-state 'nine-blocks-gupta) (get-tasks 'nine-blocks-gupta))

(make-problem 'nine-blocks-inefficient 'bw-inefficient
              (get-state 'nine-blocks-gupta) (get-tasks 'nine-blocks-gupta))

(make-problem 'nine-blocks-wrong 'bw-wrong
              (get-state 'nine-blocks-gupta) (get-tasks 'nine-blocks-gupta))

(make-problem 'thirteen-blocks-gupta 'bw-gupta
  `((clear a)  (on a b) (on b c) (on-table c)
    (clear d) (on d e) (on e f) (on-table f)
    (clear g) (on g h) (on h i) (on-table i)
    (clear j) (on j k) (on k l) (on l m) (on-table m))
  '((achieve-goals
     ((on a k) (on k b)
      (on d l) (on l e)
      (on g m) (on m h)
      (on j c) (on c f) (on f i)))))

(make-problem 'thirteen-blocks-better 'bw-better
              (get-state 'thirteen-blocks-gupta) (get-tasks 'thirteen-blocks-gupta))

(make-problem 'thirteen-blocks-inefficient 'bw-inefficient
              (get-state 'thirteen-blocks-gupta) (get-tasks 'thirteen-blocks-gupta))

(make-problem 'thirteen-blocks-wrong 'bw-wrong
              (get-state 'thirteen-blocks-gupta) (get-tasks 'thirteen-blocks-gupta))


(make-problem-set 'bw-gupta '(sussman-1992 interchange-1992 five-blocks-gupta nine-blocks-gupta thirteen-blocks-gupta))
(make-problem-set 'bw-better '(sussman-better interchange-better five-blocks-better nine-blocks-better thirteen-blocks-better))
(make-problem-set 'bw-inefficient '(sussman-worse interchange-worse five-blocks-inefficient nine-blocks-inefficient thirteen-blocks-inefficient))
(make-problem-set 'bw-wrong '(sussman-wrong interchange-wrong five-blocks-wrong nine-blocks-wrong thirteen-blocks-wrong))

(make-problem 'bw-12step 'bw-better
              '((on-table A) (clear A)
                (on-table B) (clear B)
                (on-table G)
                (on F G)
                (on E F)
                (on D E)
                (on C D) (clear C)
                (arm-empty))
              '((achieve-goals ((on B C) (on-table A) (on F A) (on C D)))))

(make-problem 'bw-large-a 'bw-better
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 5)
                (clear 9))
              '((achieve-goals
                 ((on 1 5) (on-table 5)
                  (on 8 9) (on 9 4) (on-table 4)
                  (on 2 3) (on 3 7) (on 7 6) (on-table 6)
                  (clear 1)
                  (clear 8)
                  (clear 2)))))

(make-problem 'bw-large-b 'bw-better
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 11 10) (on 10 5) (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 11)
                (clear 9))
              '((achieve-goals 
                 ((on 1 5) (on 5 10) (on-table 10)
                  (on 8 9) (on 9 4) (on-table 4)
                  (on 2 3) (on 3 11) (on 11 7) (on 7 6) (on-table 6)
                  (clear 1)
                  (clear 8)
                  (clear 2)))))

(make-problem 'bw-large-c 'bw-better
              '((arm-empty)
                (on 3 2) (on 2 1) (on 1 12) (on 12 13) (on-table 13)
                (on 11 10) (on 10 5) (on 5 4) (on 4 14) (on 14 15) (on-table 15)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 11)
                (clear 9))
              '((achieve-goals 
                 ((on 14 1) (on 1 5) (on 5 10) (on-table 10)
                  (on 15 13) (on 13 8) (on 8 9) (on 9 4) (on-table 4)
                  (on 12 2) (on 2 3) (on 3 11) (on 11 7) (on 7 6) (on-table 6)
                  (clear 14)
                  (clear 15)
                  (clear 12)))))

(make-problem 'bw-large-d 'bw-better
              '((arm-empty)
                (on 1 12) (on 12 13) (on-table 13)
                (on 11 10) (on 10 5) (on 5 4) (on 4 14) (on 14 15) (on-table 15)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (on 19 18) (on 18 17) (on 17 16) (on 16 3) (on 3 2) (on-table 2)
                (clear 1)
                (clear 11)
                (clear 9)
                (clear 19))
              '((achieve-goals 
                 ((on 17 18) (on 18 19) (on 19 14) (on 14 1) (on 1 5) (on 5 10) (on-table 10)
                  (on 15 13) (on 13 8) (on 8 9) (on 9 4) (on-table 4)
                  (on 12 2) (on 2 3) (on 3 16) (on 16 11) (on 11 7) (on 7 6) (on-table 6)
                  (clear 17)
                  (clear 15)
                  (clear 12)))))

(make-problem 'bw-reversal4a 'bw-better
              '((arm-empty)
                (on a b) (on b c) (on c d) (on-table d)
                (clear a))
              '((achieve-goals 
                 ((on d c) (on c b) (on b a) (on-table a)
                  (clear d)))))

(make-problem 'bw-reversal4b 'bw-better
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 5)
                (clear 9))
              '((achieve-goals 
                 ((on 1 5) (on-table 5)
                  (on 8 9) (on 9 4) (on-table 4) (on 2 3) (on 3 7) (on 7 6) (on-table 6)
                  (clear 1)
                  (clear 8)
                  (clear 2)
                  ))))

(make-problem 'bw-simple 'bw-better
              '((clear a) (arm-empty) (on a b) (on-table b))
              '((achieve-goals ((on-table a) (clear b)))))

(make-problem 'bw-sussman 'bw-better
              '((on-table a) (on-table b) (on c a)
                (clear b) (clear c) (arm-empty))
              '((achieve-goals ((on a b) (on b c)))))

(make-problem-set 'bw-kautz
                  '(bw-simple
                    bw-sussman
                    bw-reversal4a
                    bw-reversal4b
                    bw-12step
                    bw-large-a
                    bw-large-b
                    bw-large-c
                    bw-large-d))
