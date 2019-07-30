;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- effectors.lisp 
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Effectors
;;;; This module implements the operations on effectors (i.e. the tasks which
;;;; produce desired effects.) 

(in-package "UMCP")

;effector format (type literal location)
; type::=  primitive|compound|after

(defun insert-poss-effector (tn eff n-a p-a n-d p-d)
"returns a new effectors lists where eff is added to p-a
unless it is shadowed"

(dolist (oldeff n-d)
	(when (eq (compare-effectors tn oldeff eff) 'shadows)
	      (return-from insert-poss-effector (values n-a p-a n-d p-d))))
(dolist (oldeff n-a)
	(when (eq (compare-effectors tn oldeff eff) 'shadows)
	      (return-from insert-poss-effector (values n-a p-a n-d p-d))))

(values n-a (cons eff p-a) n-d p-d))

(defun insert-nec-effector (tn eff n-a p-a n-d p-d)
"returns a new effectors lists where eff is added to n-a
unless it is shadowed. Those effectors shadowed by eff are pruned"
(let (new-n-a new-n-d new-p-a new-p-d)
  (dolist (oldeff n-d)
	(case (compare-effectors tn oldeff eff) 
	      ('shadows
	       (return-from insert-nec-effector (values n-a p-a n-d p-d)))
	      ('shadowed nil); the oldeff is shadowed, skip it
	      (T (push oldeff new-n-d))))

 (dolist (oldeff n-a)
	(case (compare-effectors tn oldeff eff) 
	      ('shadows
	       (return-from insert-nec-effector (values n-a p-a n-d p-d)))
	      ('shadowed nil); the oldeff is shadowed, skip it
	      (T (push oldeff new-n-a))))

 (dolist (oldeff p-a)
	 (unless (eq  (compare-effectors tn eff oldeff) 'shadows)
		 (push oldeff new-p-a)))

 (dolist (oldeff p-d)
	 (unless (eq  (compare-effectors tn eff oldeff) 'shadows)
		 (push oldeff new-p-d)))

(values (push eff new-n-a) new-p-a new-n-d new-p-d)))

(defun compare-effectors (tn neceff eff)
"returns
  'shadows if the neceff shadows eff;
  'shadowed if the eff shadows neceff;
  nil otherwise."

;x shadows y if y <= x unless x and y are the same primitive action  and 
; x uses a positive effect, y uses a negative effect. "

(if (eq (third neceff) (third eff))
;same node
    (if (and (eq 'primitive (first neceff))
	     (eq 'primitive (first eff)))
	;negative wins
	(cond
	 ((negative-literal? (second eff)) 'shadows)
	 ((negative-literal? (second neceff)) 'shadowed)
	 (T 'shadows))
	;else
	'shadows)
;different nodes
  (case (eval-ord tn `(ord ,(third neceff) ,(third eff)))
	('F 'shadows)
	('T 'shadowed)
	(T nil))))
