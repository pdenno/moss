;;; This file contains an HTN adaptation of the block-stacking algorithm in
;;; [Gupta & Nau], along with several example problems:
;;; 1: the Sussman anomaly,
;;; 2: the task of interchanging two blocks at the top of two stacks,
;;; 3: a simple problem from [Gupta & Nau].
;;; 4: the task of rotating three blocks in the middle of three stacks,
;;; 5: a less simple problem from [Gupta & Nau].
;;;
;;; 
;;; - Dana Nau, 12/23/98


;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------


(make-domain 'blocks-normal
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
	       0)

    (:operator (!do-nothing)
			()
			()
			0)
    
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
             ()
            '((!do-nothing)))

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













