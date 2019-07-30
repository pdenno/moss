;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- ord-constraints.lisp 
;;; Created by Kutluhan Erol 7/6/95
;;; Bugs in (update-ord-lf) and (propagate-ord) fixed by R. Tsuneto 10/15/96
;;; Bugs in (update-ord-if) and (eval-ord-if) fixed by R. Tsuneto 10/16/96
;;; (eval-ord-lf) modified  by R.Tsuneto 10/17/96
;;; (eval-ord) modified by R.Tsuneto 11/17/96

;;;; ord-constraints.lisp
;;;; contains the evaluation and update constraints for ordering constraints
;;;; ordering constraints are of the form (ord node1 node2)
;;;; where nodei is of the form (first/last label1 label2 ...)

(in-package "UMCP")

(defun eval-ord (tn constraint &optional (positive-flag T))
 "Evaluates the ordering constraint w.r.t. tn, and returns T, 'F, or
a simplified version of the constraint itself."
(let ((node1 (second constraint))
      (node2 (third constraint)))      
  (when (atom node1)
      (setq node1 `(last ,node1)))
  (when (atom node2)
      (setq node2 `(first ,node2)))
  (if positive-flag
      (when (member constraint (tnet-CTBNYR-ord tn) :test #'equal)
	(return-from eval-ord T))
      (when (member (list 'ord node2 node1) (tnet-CTBNYR-ord tn) :test #'equal)
	(return-from eval-ord 'F)))
  (compute-constraint
     (if (eq (first node1) 'first)
       (if (eq (first node2) 'first)
	   (eval-ord-ff tn (rest node1) (rest node2))
         (eval-ord-fl tn (rest node1) (rest node2)))
       (if (eq (first node2) 'first)
	 (eval-ord-lf tn (rest node1) (rest node2))
       (eval-ord-ll tn (rest node1) (rest node2))))
   positive-flag)	
))

;--------------------------------------------------------------------------

(defun propagate-ord (tn)
"Evaluates, simplifies and updates the ordering constraints in CTBNYR-ord,
and returns the resulting list of tasknetworks"
(let ((ordlist (tnet-CTBNYR-ord tn))
      (tn-list (list (copy-tnet tn :CTBNYR-ord nil))))
  (dolist (constraint ordlist tn-list)
    (if (equal (first constraint) 'not)
	(setq tn-list
	      (mapcanlist #'update-ord tn-list (second constraint) nil))
	(setq tn-list
	      (mapcanlist #'update-ord tn-list constraint))))))

(defun update-ord (tn constraint &optional (pflag T) (target nil))
"Return a list of task networks where the ordering constraint is made true"
(let ((node1 (second constraint))
      (node2 (third constraint)))
  (when (atom node1)
      (setq node1 `(last ,node1)))
  (when (atom node2)
      (setq node2 `(first ,node2)))
  (when (and (not pflag)
	     (null (intersection (rest node1)(rest node2))))
	(setq pflag T)
	(let (temp)
	  (setq temp node1)
	  (setq node1 node2)
	  (setq node2 temp)))
  (if (eq (first node1) 'first)
    (if (eq (first node2) 'first)
       (update-ord-ff tn (rest node1) (rest node2) pflag)
       (update-ord-fl tn (rest node1) (rest node2) pflag target))
    (if (eq (first node2) 'first)
       (update-ord-lf tn (rest node1) (rest node2)pflag)
       (update-ord-ll tn (rest node1) (rest node2)pflag target)))))
	
    
;--------------------------------------------------------------------------

(defun eval-ord-ff (tn A0 A1)
(multiple-value-bind (O0 O1) (order-oo tn A0 A1)
		  (cond
		   ((null O1) T )
		   ((null O0) 'F)
		   ((equal O0 O1) 'F)
		   (T `(ord (first ,@O0) (first ,@O1))))))

(defun update-ord-ff (tn A0 A1 pflag)
  (multiple-value-bind 
   (O0 O1) (order-oo tn A0 A1)
   (cond
    ((null O1) 
     (if pflag (list tn) nil) )	; the constraint is already true
    ((or (null O0) 
	 (equal O0 O1))
     (if pflag nil (list tn)))	; the constraint cannot be made true
    ((and pflag 
	  (null (cdr O0))
	  (primitive-label? (first O0) tn))
				 ; put links from (fist O0) to each in O1
     (order-one-before-all tn (first O0) O1))
    ((and (not pflag)
	  (null (cdr O1))
	  (primitive-label? (first O1) tn))
     (list (order-one-before-all tn (first O1) 
				 (remove (first O1) O0))))
    (T	     ; insert the simplified constraint in CTBNYR-ord
     (postpone-ord tn 
		   (compute-constraint 
		    `(ord (first ,@O0) (first ,@O1))
		    pflag))))))

;--------------------------------------------------------------------------

(defun eval-ord-fl (tn A0 A1)
(multiple-value-bind (B0 C1) (order-bc tn A0 A1)
		  (cond
		   ((null B0) 'F )
		   ((null C1) 'F)
		   ((and 
		     (null (cdr B0))
		     (null (cdr c1))
		     (eq (first B0)(first C1))
		     (primitive-label? (first C1) tn))
		    'F)
		   ((before-some? tn B0 C1) T)
		   ;; simplify the formula for single primitive tasks. RT
		   ;((and (not (cdr B0)) (primitive-label? (first B0) tn))
		    ;(if (and (not (cdr c1)) (primitive-label? (first C1) tn))
			;`(ord (last ,@B0) (first ,@C1))
			;`(ord (last ,@B0) (last ,@C1))))
		   ;((and (not (cdr c1)) (primitive-label? (first C1) tn))
			;  `(ord (first ,@B0) (first ,@C1)))
		   (T `(ord (first ,@B0) (last ,@C1))))))

(defun update-ord-fl (tn A0 A1 pflag &optional target)
(multiple-value-bind (B0 C1) (order-bc tn A0 A1)
		  (cond
		   ((or (null B0)
			(null C1)
			(and 
			 (null (cdr B0))
			 (null (cdr c1))
			 (eq (first B0)(first C1))
			 (primitive-label? (first C1) tn)))
		    (if pflag nil (list tn)))
		   ((before-some? tn B0 C1) 
		    (if pflag (list tn) nil))
		   ((and pflag 
			 (null (cdr B0))
			 (null (cdr C1))
			 (primitive-label? (first C1) tn)
			 (primitive-label? (first B0) tn))
		     (order-one-before-one tn (first B0) (first C1)))
		   ((not pflag) 
		    (let ((common (intersection B0 C1)))
		      (cond
		       ((null common) (order-all-before-all tn C1 B0))
		       ((null (cdr common))
			(let ((newtnlist ; B0>= common >= C1
			       (order-one-before-all 
				(first (order-all-before-one 
					tn
					(remove (first common) C1) 
					(first common)))
				(first common)
				(remove (first common) B0))))
			  (if (primitive-label? (first common) tn)
			      newtnlist
			    (postpone-ord (first newtnlist)
					  `(not (ord (first ,(first common))
						     (last  ,(first common))))
					  target)
                            )))
		       (T nil))))
		   (T ; insert the simplified constraint in CTBNYR-ord
		     (postpone-ord tn  
				   (compute-constraint 
				    `(ord (first ,@B0) (last ,@C1))
				    pflag)
				   target))
)))

;--------------------------------------------------------------------------


(defun eval-ord-lf (tn A0 A1)
(multiple-value-bind (C0 B1) (order-cb tn A0 A1)
		  (cond
		   ((null B1) T)
		   ((null C0) T)
		   ((and 
		     (null (cdr B1))
		     (null (cdr c0))
		     (eq (first B1)(first C0))
		     (primitive-label? (first C0) tn))
		    'F)
		   ((before-some? tn B1 C0) 'F)
		   ((intersection A0 A1) 'F) ; fixed by RT 10/16/96
		   (T `(ord (last ,@C0) (first ,@B1)))))
)


(defun update-ord-lf (tn A0 A1 pflag)
(multiple-value-bind (C0 B1) (order-cb tn A0 A1)
		  (cond
		   ((or (null B1)(null C0)) 
		    (if pflag (list tn) nil))
		   ((intersection A0 A1) nil)
		   ((or 
		     (before-some?  tn B1 C0) 
		     (and 
		      (null (cdr B1))
		      (null (cdr c0))
		      (eq (first B1)(first C0))
		      (primitive-label? (first C0) tn)))
		    (if pflag nil (list tn)))
		   (pflag
			(order-all-before-all tn  C0 B1))
		   ((and 
		      (null (cdr B1))
		      (null (cdr c0))
		      (not (eq (first B1)(first C0)))
		      (primitive-label? (first C0) tn)
		      (primitive-label? (first B1) tn))
		    (order-one-before-one tn (first B1)(first C0)))
		   (T (postpone-ord tn `(not (ord 
					      (last ,@C0)
					      (first ,@B1))))))))


;--------------------------------------------------------------------------


(defun eval-ord-ll (tn A0 A1)
(multiple-value-bind (I0 I1) (order-ii tn A0 A1)
		  (cond
		   ((null I0) T )
		   ((null I1) 'F)
		   ((equal I0 I1) 'F)
		   (T `(ord (last ,@I0) (last ,@I1))))))

;--------------------------------------------------------------------------


(defun update-ord-ll (tn A0 A1 pflag &optional target)
(multiple-value-bind (I0 I1) (order-ii tn A0 A1)
		  (cond
		   ((null I0) (if pflag (list tn) nil ))
		   ((or (null I1) (equal I0 I1))
		    (if pflag nil (list tn)))
		   ((and  ; I1 contains a single primitive task
		     pflag
		     (null (cdr I1))
		     (primitive-label? (first I1) tn))
		    (order-all-before-one tn I0 (first I1)))
		   ((and 
		    (not pflag)
		    (null (cdr I0))
		    (primitive-label? (first I0) tn))
		    (list (order-all-before-one tn 
					       (remove (first I0) I1) 
					       (first I0))))
		   (T ; insert the simplified constraint in CTBNYR-ord
		     (postpone-ord tn 
				   (compute-constraint 
				    `(ord (last ,@I0) (last ,@I1))
				    pflag)
				   target)))
))




