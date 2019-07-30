;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- vb-cnostraints.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module VB Constraints
;;;; This module contains the functions regarding constraints on variable
;;;; bindings.

(in-package "UMCP")

(defun eval-veq (tn constraint &optional (positive-flag T))
  "Evaluates the v.b. constraint w.r.t. tn, and returns T, 'F, or
constraint itself, depending on the result."
  (let*((term1 (translate-var tn (second constraint)) )
	(term2 (translate-var tn (third constraint )) )
	(result 
	 (if (constant? term1)       
	     (if (constant? term2)	; both term11 and term2 are constants
		 (if (eq term1 term2) T 'F)
	       (check-vc tn term2 term1)) ; term1:constant,term2: var
	   (if (constant? term2)
	       (check-vc tn term1 term2) ; term1:var term2:constant
	     (check-vv tn term1 term2)	; both are variables
	     ))))
    (compute-constraint result positive-flag)))
 
(defun check-vv (tn v1 v2)
  "eval whether v1 and v2 have same value"
  (cond
   ((eq v1 v2) 'T)
   ((disjoint? (tnet-disjoint-list tn) v1 v2)
     'F)				; in disjoint list
   ( (null (intersection		; no common values
	      (poss-values-for (tnet-variables tn) v1) 
	      (poss-values-for (tnet-variables tn) v2) 
	      :test #'eq))            
      'F )
   ((and (null (cdr (poss-values-for (tnet-variables tn) v1)))
	 (null (cdr (poss-values-for (tnet-variables tn) v2))))
    'T); both have one possible value
   (T (list 'veq v1 v2))))

(defun check-vc (tn v c)
  "eval whether v necessarily has value c"
  (let ((pvalues (poss-values-for (tnet-variables tn) v)))
    (if (member c pvalues)
	(if (null (cdr pvalues)) ;single value
	    'T ;single value
	  (list 'veq c v));multiple values
    'F)));not a member

;--------------------------------------------------------------------------


(defun update-veq (tn constraint &optional (positive-flag T))
"Return a list of task networks where the vb constraint is made true"
(if positive-flag
    (update-veq-pos tn constraint)
    (update-veq-neg tn constraint)))

(defun update-veq-pos (tn constraint)
"Return a list of task networks (refinements of tn) where 
the positive vb. constraint is made true"
(let ((term1 (translate-var tn (second constraint)) )
      (term2 (translate-var tn (third constraint )) ))
    (if (constant? term1)       
	(if (constant? term2) ; both term1 and term2 are constants
	    (if (eq term1 term2)  (list tn) NIL)
	  (update-vc-pos tn term2 term1))
        (if (constant? term2) ; term2 :constant term1: variable
	    (update-vc-pos tn term1  term2)
	    (update-vv-pos tn term1 term2) ; both are variables
))))

(defun update-vv-pos (tn v1 v2)
  "return a list of task networks (refinements of tn) such that
 v1 and v2 have same value"

  (when (eq v1 v2)
	(return-from update-vv-pos (list tn))); already true

  (when (disjoint? (tnet-disjoint-list tn) v1 v2) ; in disjoint list
    (return-from update-vv-pos nil))
     
  (let*( 
	(plist (tnet-variables tn))
	(newposs (intersection                
			 (poss-values-for plist v1) 
			 (poss-values-for plist v2) 
			 :test #'eq))
	(newtn nil))
      (cond 
       ((null newposs) ; no common values
         NIL)
       ( (null (cdr newposs)) ; one common element only
	 (mapcanlist #'update-vc-pos
		     (update-vc-pos tn v1 (car newposs))
		     v2 (car newposs)))
       (T ; multiple common values
	(setq newtn (replace-var-tn
		      (list (cons v1 v2))
		      tn))
	(setf (tnet-variables newtn)
	      (set-poss-values-for (delete-var plist v1)
				   v2
				   newposs))
	(setf (tnet-disjoint-list newtn)
	      (merge-disjoint-var (tnet-disjoint-list tn) v1 v2))
	(push (cons v1 v2) (tnet-var-map newtn))
	(list newtn)))
	)) 

(defun update-vc-pos (tn var c)
  "return a list of task networks (refinements of tn) such that
 v necessarily has value c"
  (let ((pvalues (poss-values-for (tnet-variables tn) var)))
    (if (not (member c pvalues))
	(return-from update-vc-pos nil) ; not a possible value
      (if (null (cdr pvalues))
	  (return-from update-vc-pos (list tn))))) ;single value

  (let* ((plist (tnet-variables tn))
	 (dlist (tnet-disjoint-list tn))
	 (dislist  (assoc var dlist))
	 (clist nil)
	 (vb (list (cons var c))))
    (setq plist (set-poss-values-for plist var (list c)))
    (unless (null dislist)
	    (setq dlist (remove-disjoint-var dlist var)))
    (dolist (x (cdr dislist))		;add the constraints to clist
	    (push (cons x c) clist))
    (update-vc-neg-propagate tn clist plist dlist vb)
    ))
 


(defun update-veq-neg (tn constraint)
"Return a list of task networks (refinements of tn) where 
the negative vb. constraint is made true"
(let ((term1 (translate-var tn (second constraint)) )
      (term2 (translate-var tn (third constraint )) ))
    (if (constant? term1)       
	(if (constant? term2) ; both term1 and term2 are constants
	    (if (eq term1 term2)  NIL (list tn))
	  (update-vc-neg tn  term2 term1))
      (if (constant? term2) ; term2 :constant term1: variable
	  (update-vc-neg tn term1 term2)
	(update-vv-neg tn term1 term2)) ; both are variables
)))
	  
	
(defun update-vv-neg (tn v1 v2)
  "returns a list of tns where v1=v2 is false"
  (let ( (pos1 (poss-values-for (tnet-variables tn) v1))
	 (pos2 (poss-values-for (tnet-variables tn) v2)))
    (cond
     ((eq v1 v2) nil)			; v1 = v2
     ((or 
       (disjoint? (tnet-disjoint-list tn) v1 v2) ; in disjoint list
       (null (intersection pos1 pos2 :test #'eq))) ; no common values
      (list tn))			; the constraint is already true
     ((null (cdr pos1 )) (update-vc-neg tn v2 (car pos1)))
     ((null (cdr pos2 )) (update-vc-neg tn v1 (car pos2)))
     (T
      (list				; return a list of a new tn where v1 v2 is added to disjoint list
       (copy-tnet tn
		  :disjoint-list (add-disjoint (tnet-disjoint-list tn) v1 v2)
		  ))))))   

(defun update-vc-neg (tn v c)
"return a list of tns where v!=c"
 (update-vc-neg-propagate tn 
			  (list (cons v c)) 
			  (tnet-variables tn)
			  (tnet-disjoint-list tn)
			  nil))

(defun update-vc-neg-propagate (tn clist plist dlist vb)
  "clist and vb are lists of variable-constant pairs
 clist stores the negative constraints to be processed,
 where as vb stores the values variables are going to be
 instantiated to. Processing the constraints in clist might
 introduce new constraints into the clist, and new instantiations
 to vb. clist is processed until it is empty"

  (do* ((constraint (pop clist)(pop clist))
	(result)(dislist)
	(var (first constraint)(first constraint))
	(const (cdr constraint)(cdr constraint)))
      ((null constraint)			; done. Do the variable instantiation
       (subst-variables tn plist dlist vb))

     
	(multiple-value-setq (result plist)
			  (remove-poss-value plist var const))
	(cond
	 ((eq result nil)		; no possible value left for var
	 ; (print "no poss value for result")
	  (return-from update-vc-neg-propagate nil))
	 ((null (cdr result))		; one possible values left for var
	  (push (cons var (car result)) vb) ; 
					;get the disjoint list assoc with var
	  (setq dislist (assoc var dlist))
	  (unless (null dislist)
		  (setq dlist (remove-disjoint-var dlist var)))
	  (dolist (x (cdr dislist))	;add the constraints to clist
		  (push (cons x (car result)) clist))))))
	

(defun subst-variables (tn plist dlist vb)
  "return a list containing a task network with the substitutions
in vb done, and the possvalues and disjoint list set"
  (let ( (newtn (replace-var-tn vb tn)))
    (setf (tnet-variables newtn) plist)
    (setf (tnet-disjoint-list newtn) dlist)
    (list newtn)))


(defun propagate-vb (tn)
"Evaluates the non-codesignation constraints in disjoint-list in tn,
and removes the ones that evaluate to true. No futher operation is
necessary, as most of the processing is done at the time a variable
is instantiated with a constant."
(let (v1 newdlist templist)
  (dolist (vlist (tnet-disjoint-list tn))
	  (setq v1 (car vlist))
	  (dolist (v2 (cdr vlist))
		(unless
		 (null (intersection                       ; no common values
			(poss-values-for (tnet-variables tn) v1) 
			(poss-values-for (tnet-variables tn) v2) 
			:test #'eq))
		    (push v2 templist)))
	  (unless (null templist)
		  (push (cons v1 templist) newdlist))
	  (setq templist nil))
  (list (copy-tnet tn :disjoint-list newdlist :var-map nil))))

(defun set-vb-values (tn var vlist)
  "Return a list of tn's where the  possible values 
for var are the constants in vlist"
  (cond 
   ((null vlist) nil) ; no possible value
   ((null (cdr vlist)) ; only one possible value
      (update-vc-pos tn var (first vlist)))
   (T ; multiple poss values
    (setq var (translate-var tn var))
    (list
     (copy-tnet tn :variables 
		(set-poss-values-for 
		 (tnet-variables tn)
		 var vlist))))))
;--------------------------------------------------------------------------

(defun eval-literal (tn l1 l2)
"returns whether literal1 and literal 2 necessarily codesignate"
(eval-formula tn (cons 'and
		       (mapcar #'(lambda(term1 term2)
				   (list 'veq term1 term2))
			       (cdr l1)
			       (cdr l2)))))

(defun update-literal (tn literal1 literal2 &optional (positive-flag T))
"if positive-flag make literal1=literal2. o.w. literal1<>literal2"
(if positive-flag
    (update-literal-pos tn (cdr literal1)(cdr literal2))
  (update-literal-neg tn (cdr literal1)(cdr literal2))))

(defun update-literal-pos (tn literal1 literal2)
(cond
 ( (and (null literal1) (null literal2)) (list tn))
 ( (or  (null literal1) (null literal2)) nil)
 (T (mapcanlist #'update-literal-pos
		(update-veq tn `(veq ,(first literal1),(first literal2)))
		(cdr literal1)(cdr literal2)))))


(defun update-literal-neg (tn literal1 literal2)
(cond
 ( (and (null literal1) (null literal2)) nil)
 ( (or  (null literal1) (null literal2)) (list tn))
 (T (nconc 
     (update-veq tn `(veq ,(car literal1),(car literal2)) nil)
     (mapcanlist #'update-literal-neg
		 (update-veq tn `(veq ,(car literal1),(car literal2)))
		 (cdr literal1)
		 (cdr literal2))))))
      

