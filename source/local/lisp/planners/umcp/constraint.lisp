;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- constraint.lisp 
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Top Constraint Handling
;;;; This module implements the top constraint handling routines

(in-package "UMCP")
;---------------------------------------------------------------
(defun refine-constraint (tn constraints) 
  (simplify-constraint
   (mapcanlist #'propagate-constraint
	       (enforce-constraint tn constraints))))

(defun enforce-constraint (tn constraints) 
  "refine tn by working on the
  constraints. Constraints is of the form ( (c11 c12..)(c21 c22...)...)
  Each cij is an atomic constraint. refine-constraint computes a list
  of task networks by updating tn according to c11 c12 ..., another
  list of task networks according to c21 c22 ... it finally merges
  the resulting set of task networks. Then it runs constraint
  propagation and simplification on those task networks. It returns
  the resulting list of task networks."



  (mapcan #'(lambda(x)
	      (handle-constraints (list tn) x))
	  constraints))


(defun handle-constraints (tn-list constraint-list)

  "For each task-network in tn-list, make the necessary updates to
satisfy the constraints in the constraint list, and return the
resulting list of task networks. constraint-list is of the form (c1 c2
c3...)"

(cond
 ((null tn-list) nil)
 ((null constraint-list) tn-list)
 (T (handle-constraints 
     ;update for c1, and make a recursive call for the remaining constraints
     (mapcanlist #'update-constraint tn-list (first constraint-list))
     (rest constraint-list)))))

;---------------------------------------------------------------

(defun update-constraint (tn constraint)
"Returns a new list of task networks which are refinements of tn
that constraint is necessarily true."
(let ((positive-flag T))
  (when (eq (first constraint) 'not)
	(setq positive-flag NIL)
	(setq constraint (second constraint)))
  (case (first constraint)
      (veq (update-veq tn constraint positive-flag)  )
      (ord (update-ord tn constraint positive-flag)  )
      (initially  (update-initially tn constraint positive-flag)     )
      (before   (update-before tn constraint positive-flag)    )
      (after    (update-after tn constraint positive-flag)   )
      (between  (update-between tn constraint positive-flag)     )
      (protect  (update-protect tn constraint positive-flag)     )
      (T (error "~A is an unknown constraint type" constraint)))))


(defun eval-constraint (tn constraint)
"Evaluates constraint in tn and returns either T, 'F, or a
simplified form of constraint."
(let ((positive-flag T))
  (when (eq (first constraint) 'not)
	(setq positive-flag NIL)
	(setq constraint (second constraint)))
  (case (first constraint)
      (veq (eval-veq tn constraint positive-flag)  )
      (ord (eval-ord tn constraint positive-flag)  )
      (initially  (eval-initially tn constraint positive-flag)     )
      (before   (eval-before tn constraint positive-flag)    )
      (after    (eval-after tn constraint positive-flag)   )
      (between  (eval-between tn constraint positive-flag)     )
      (protect  (eval-protect tn constraint positive-flag)     )
      (T (error "~A is an unknown constraint type" constraint)))))




(defun eval-formula (tn formula)
"Return a simplified version of  formula  based on the information in tn"
 (case formula
      ((F T) formula) ; 
      (T ; otherwise
       (case (first formula)
	     (and (eval-connective tn (rest formula) 'and T 'F))
	     (or  (eval-connective tn (rest formula) 'or 'F T ))
	     (T (eval-constraint tn formula)))))); atomic constraint

(defun eval-connective (tn formulalist connective val1 val2)
"Simplifies the formulae in formulalist and combines them with
the connective (either <and> or <or>) val1=T val2='F for <and>,
val1='F, val2=T for <or>"
(let 
    ((result nil)(val nil))
  (dolist (formula  formulalist
		    (cond ; compute the result to be returned here
		     ((null result) val1)
		     ((null (cdr result)) (first result))
		     (T (cons connective (nreverse result)))))

	  (setq val (eval-formula tn formula))
	  (if (eq val val2)
	      (return val2)
	      (unless (eq val val1)
		  (if (and (listp val) (eq (first val) connective))
		      (setq result 
			    (append (cdr val) result))
		    (push val result)))))))
	  
(defun simplify-constraint (tnlist)
"Simplifies the constraint formulae of the task networks in tnlist
and filters out the task networks whose formula eval to false"
(let ((newformula nil)(result nil))
  (dolist (tn tnlist result)
    (setq newformula (eval-formula tn (tnet-formula tn)))
    (when (not (eq newformula 'F))
          (setf (tnet-formula tn) newformula)
	  (push tn result)))))

 


(defun propagate-constraint (tn)
					;do constraint propagation on tn
  (do*
      ((inlist (list tn))
       (outlist nil)
       (d nil)
       (temp nil)
       (change-flag nil)
       (tnlist nil)
       )
      ((null inlist) outlist)
      (setq d (first inlist))
      (setq inlist (cdr inlist))

      (setq temp (mapcanlist #'propagate-ord (propagate-vb d)))
      (dolist (x temp)
	      (multiple-value-setq (tnlist change-flag)
				   (propagate-state x))
	    ;  (format T "tnlist:~A~%flag~A" (length tnlist) change-flag)
	      (if change-flag 
		  (setq inlist (append tnlist inlist))
		(setq outlist (append tnlist outlist))))
 
      )

  )










