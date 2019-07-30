;;; Here's a planning domain with no axioms, no operators, and no methods.
;;; I found this useful for debugging the iterative-deepening code.
;;; 
;;; - Dana Nau, 12/27/98


;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------

(make-domain 'null '())

(make-problem 'null1 'null nil nil)
(make-problem 'null2 'null nil '((something)))

;;; ------------------------------------------------------------------------
;;; Run the planner on the problems
;;; ------------------------------------------------------------------------

(make-problem-set 'null '(null1 null2))
