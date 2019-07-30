;;; This file contains an HTN adaptation of the block-stacking algorithm in
;;; [Gupta & Nau], along with several example problems:
;;; 1: the Sussman anomaly,
;;; 2: the task of interchanging two blocks at the top of two stacks,
;;; 3: a simple problem from [Gupta & Nau].
;;; 4: the task of rotating three blocks in the middle of three stacks,
;;; 5: a less simple problem from [Gupta & Nau].
;;;
;;; The problems in this file are divided into four different problem sets:
;;; BLOCKS-NORMAL, BLOCKS-EFFICIENT, BLOCKS-INEFFICIENT, and BLOCKS-WRONG.
;;; Each problem set can be run using the DO-PROBLEMS function (which is
;;; described in the documentation).
;;; 
;;; The four different problem sets illustrate how the planner's behavior
;;; differs depending on the extent to which you make use of the various ways
;;; in which the planner can prune unpromising nodes from the search space.
;;;
;;; BLOCKS-NORMAL is a straightforward adaptation of the block-stacking
;;; algorithm described in [Gupta & Nau].
;;;
;;; BLOCKS-EFFICIENT is an improved version of BLOCKS-NORMAL that uses the
;;; :FIRST keyword in methods to prevent the planner from considering minor
;;; re-orderings of the steps of a plan.  This makes little difference if we
;;; want the planner to return the first plan it finds, but it drastically
;;; improves the planner's efficiency if we tell it to look for multiple
;;; plans or optimal plans.
;;;
;;; BLOCKS-INEFFICIENT finds the same solutions as BLOCKS, but wherever
;;; BLOCKS had an IF-THEN-ELSE axiom, BLOCKS-INEFFICIENT puts the clauses
;;; of the IF-THEN-ELSE into separate axioms.  This reduces efficiency
;;; because it makes the planner derive the same facts multiple times.
;;;
;;; BLOCKS-WRONG is like BLOCKS-INEFFICIENT, except that the methods are
;;; rewritten to put alternative reductions into separate methods rather
;;; than using an IF-THEN-ELSE.  This makes the planner take longer, and
;;; also changes what plans it finds: it now finds many non-optimal plans
;;; that the algorithm in [Gupta and Nau] was designed to avoid finding.
;;;
;;; Here's the reference cited above:
;;;
;;; [Gupta and Nau] N. Gupta and D. Nau, On the complexity of blocks-world
;;; planning, Artificial Intelligence 56(2-3):223-254, August 1992.
;;; 
;;; - Dana Nau, 12/23/98


;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------



(make-domain 'blocks-normal
  '(
    ;; basic block-stacking operators
    
    (:operator (!pickup ?a)
               ((clear ?a) (on-table ?a) (arm-empty))
               ((holding ?a)))
    
    (:operator (!putdown ?b)
               ((holding ?b))
               ((on-table ?b) (clear ?b) (arm-empty)))
    
    (:operator (!stack ?c ?d)
               ((holding ?c) (clear ?d))
               ((on ?c ?d) (clear ?c) (arm-empty)))
    
    (:operator (!unstack ?e ?f)
               ((clear ?e) (on ?e ?f) (arm-empty))
               ((holding ?e) (clear ?f)))
    
    ;; book-keeping methods & ops, to keep track of what needs to be done
    
    (:operator (!assert ?g)
               ()
               ?g
	       0)

    (:operator (!do-nothing)
	       ()
	       ()
	       0)
    
    (:operator (!add-protection ?g)
	       ()
	       ((:protection ?g))
	       0)

    (:operator (!delete-protection ?g)
	       ((:protection ?g))
	       ()
	       0)

;;;------------------------------------------------------------
    
    (:method (on ?x ?y)
             ()
             '((:immediate !assert ((goal (on ?x ?y))))
	       (do-move-on ?x ?y)))

    (:method (on-table ?x)
	     ()
	    '((:immediate !assert ((goal (on-table ?x))))
	      (do-move-on-table ?x)))

    (:method (clear ?x)
	     ()
	    '((:immediate !assert ((goal (clear ?x))))
	      (do-move-clear ?x)))

    ;; The methods and operators for doing the actual planning
    
    (:method (do-move-clear ?x)
	     ((clear ?x) (not (need-to-move ?x)))
	    '((:immediate !add-protection (clear ?x)))

             ;; method for moving some block out of the way
             ((clear ?b1)
              (on ?b1 ?b2) (need-to-move ?b1))
            '((:immediate !unstack ?b1 ?b2) 
	      (:immediate !putdown ?b1)
	      (do-move-clear ?x)))
	     
    (:method (do-move-on-table ?x)
	     ((on-table ?x))
	    '((:immediate !add-protection (on-table ?x)))

	     (:first (clear ?x) (on ?x ?y)
	      (goal (on-table ?x)))
	    '((:immediate !unstack ?x ?y)
	      (:immediate !putdown ?x)
	      (:immediate !add-protection (on-table ?x)))

             ;; method for moving some block out of the way
             ((clear ?b1)
              (on ?b1 ?b2) (need-to-move ?b1))
            '((:immediate !unstack ?b1 ?b2) 
	      (:immediate !putdown ?b1)
	      (do-move-on-table ?x)))


    (:method (do-move-on ?x ?z)
             ((on ?x ?z) (not (need-to-move ?z)))
	    '((:immediate !add-protection (on ?x ?z)))
	     
	     ;;; ?x is on ?y, move it onto ?z 
	     (:first (clear ?x) (not (need-to-move ?z))
	      (clear ?z) (on ?x ?y))
	    '((:immediate !unstack ?x ?y)
	      (:immediate !stack ?x ?z)
	      (:immediate !add-protection (on ?x ?z)))

	     ;;; ?x is on the table, move it onto ?z
	     (:first (clear ?x) (not (need-to-move ?z))
	      (clear ?z) (on ?x ?y))
	    '((:immediate !pickup ?x)
	      (:immediate !stack ?x ?z)
	      (:immediate !add-protection (on ?x ?z)))

	     ;;; method for moving x from table to z
             (:first (clear ?x) (on-table ?x) (goal (on ?x ?z)) 
	      (clear ?z) (not (need-to-move ?z)))
            '((:immediate !pickup ?x) 
	      (:immediate !stack ?x ?z) 
	      (:immediate !add-protection (on ?x ?z)))
             
             ;; method for moving some block out of the way
             ((clear ?b1) 
              (on ?b1 ?b2) (need-to-move ?b1))
            '((:immediate !unstack ?b1 ?b2) 
	      (:immediate !putdown ?b1)
	      (do-move-on ?x ?z)))
             

    ;; state axioms

     (:- (different ?x ?y) ((not (same ?x ?y))))
     (:- (same ?x ?x) nil)
     
     (:- (above ?x ?y)
	 ((on ?x ?y))
	 ((on ?x ?z) (above ?z ?y)))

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
	 ;; need to move x if x is on y and y needs to be clear
	 ((on ?x ?y) (goal (clear ?y)))
         ;; need to move x if x is on something else that needs to be moved 
         ((on ?x ?w) (need-to-move ?w)))
     
     (:- (moveable-to-goal ?x)
         ((clear ?x) (on ?x ?y) (goal (on ?x ?z))
          (different ?x ?z) (clear ?z) (not (need-to-move ?z)))         
         ((clear ?x) (on ?x ?y) (goal (on-table ?x)))         
         ((clear ?x) (on-table ?x) (goal (on ?x ?y))
          (clear ?y) (not (need-to-move ?z))))
     ))


