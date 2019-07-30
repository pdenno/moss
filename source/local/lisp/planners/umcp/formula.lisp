;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- formula.lisp 
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Formula
;;;; This module implements the operations on constraint formula.

(in-package "UMCP")

(defun combine-formula (f1 f2)
"creates a conjuct of f1 and f2. If one formula has value true,
it returns the other. If either of the formulae starts with <and>
that <and> is deleted since the combination already starts with and"
     (cond 
        ( (eq f1 T) f2)
        ( (eq f2 T) f1)
        (T `(and ,@(if (and(listp f1)(equal (first f1) 'and))(cdr f1)(list f1))
                 ,@(if (and(listp f2)(equal (first f2) 'and))(cdr f2)(list f2)) ))))


;--------------------------------------------------------------------

(defun expand-formula (formula node-label label-list)
  "Return a copy of the formula by replacing node-label with label list and 
return the resulting formula"
  (if (atom formula) 
      formula
    (case (first formula)
      ((veq initially) formula)
      ((and or not ord before after between protect not-protect) 
       (cons (first formula) 
	     (mapcarlist #'expand-formula 
			 (rest formula) node-label label-list)))
      ((first last) ; these are the expressions where node-label may appear
       (if (member node-label (cdr formula))
	   (cons (first formula)
		 (append (remove node-label (cdr formula)) label-list))
	   formula))
      (T formula))))   ; The only remaining possibility is predicates
       
 

(defun reformat-formula (formula &optional (positive-flag T))
  "Reformats formula so that <not> appears only before atomic constraints,
node labels are always enclosed in first/last expressions properly.
Returns the resulting formula"
  (cond
   ((eq formula 'F) (if positive-flag 'F T))
   ((eq formula T)  (if positive-flag T 'F))
   (T ; otherwise
       (case (first formula)
	 (and (if positive-flag 
		 (cons 'and (mapcarlist #'reformat-formula (cdr formula)))
	         (cons 'or (mapcarlist  #'reformat-formula (cdr formula) NIL))))
	 (or (if positive-flag 
		 (cons 'or  (mapcarlist #'reformat-formula (cdr formula) T))
	         (cons 'and (mapcarlist #'reformat-formula (cdr formula) nil))))
	 (not (reformat-formula (second formula) (not positive-flag)))
	 (T (reformat-constraint formula positive-flag))))))

(defun reformat-constraint (constraint &optional (positive-flag T))
  (case (first constraint)
    (veq  (if positive-flag constraint (list 'not constraint)))
    (ord (let (	; enclose node labels in first/last appropriately
	       (n1	(second constraint))
	       (n2	(third constraint)))
	   (if (atom n1) (setq n1 (list 'last n1)))
	   (if (atom n2) (setq n2 (list 'first n2)))
	   (if positive-flag
	       (list 'ord n1 n2)
	     (list 'not (list 'ord n1 n2)))))
    (initially (if positive-flag constraint (list 'initially 
						  (negate-literal
						   (second constraint)))))
    (before (let(
		 (n1 (third constraint)))
	      (if (atom n1) (setq n1 (list 'first n1)))
	      (if positive-flag
		(list 'before (second constraint) n1)
		(list 'before (negate-literal (second constraint)) n1))))
    (after (let(
		(n1 (third constraint)))
	     (if (atom n1) (setq n1 (list 'last n1)))  
	     (if positive-flag 
		 (list 'after (second constraint) n1)
	         (list 'after (negate-literal (second constraint)) n1))))
    (protect (let(
		  (n1 (third constraint))(n2 (fourth constraint)))
	       (if (atom n1) (setq n1 (list 'last n1)))
	       (if (atom n2) (setq n2 (list 'first n2)))
	       (if positive-flag
		   `(protect ,(second constraint),n1 ,n2)
		 `(not-protect ,(second constraint) ,n1 ,n2))))
    (not-protect (let(
		  (n1 (third constraint))(n2 (fourth constraint)))
	       (if (atom n1) (setq n1 (list 'last n1)))
	       (if (atom n2) (setq n2 (list 'first n2)))
	       (if positive-flag
		   `(not-protect ,(second constraint),n1 ,n2)
		 `(protect ,(second constraint) ,n1 ,n2))))
    (between (let(
		  (n1 (third constraint))(n2 (fourth constraint)))
	       (if (atom n1) (setq n1 (list 'last n1)))
	       (if (atom n2) (setq n2 (list 'first n2)))
	       (if positive-flag
		   `(between ,(second constraint),n1 ,n2)
		 `(not (between ,(second constraint) ,n1 ,n2)))))))

