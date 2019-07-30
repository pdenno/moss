;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- aux.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module aux
;;;; This module implements the handling of auxilary constraints.

(in-package "UMCP")

(defun find-effectors (tn l destination)
"return the unshadowed effectors for literal at destination,
excluding the initial state.
n-a: list of nec assert
p-a: list of poss assert 
n-d: list of nec deniers
p-d: list of pos deniers"
					
(let (n-a p-a n-d p-d place unify)
  (dolist (task (tnet-tasklist tn)) ; compute the effectors from tasks
     (setq place (eval-ord tn 
		       `(ord (first ,(tasknode-label task)) ,destination )))
     (unless (eq place 'F)
       (cond
	   ;NON-PRIMITIVE TASKS
	   ((non-primitive-tasknode? task)
	      (if (member (first l) ;candidate for p-a
			  (possible-effects (tasknode-task-symbol task)))
		  (multiple-value-setq (n-a p-a n-d p-d)
				       (insert-poss-effector 
					tn 
					`(compound  ,l ,(tasknode-label task))
					n-a p-a n-d p-d)))
	      (if (member (negation-of (first l)) ;candidate for p-d
			  (possible-effects (tasknode-task-symbol task)))
		  (multiple-value-setq (n-d p-d n-a p-a )
				       (insert-poss-effector 
					tn 
					`(compound  ,l ,(tasknode-label task))
					 n-d p-d n-a p-a))))

	     (T				;PRIMITIVE TASKS
	      (dolist (effect (second (get-op (tasknode-task-symbol task)
						     (tasknode-args task))))
			      (unless (eq 'F (setq unify (eval-literal tn l effect)))
				      (if (and (eq place 'T)(eq unify 'T))
					  (cond
					   ((eq (first l)(first effect));same sign
					    (multiple-value-setq (n-a p-a n-d p-d)
						       (insert-nec-effector 
							tn 
							`(primitive ,effect ,(tasknode-label task)) 
							n-a p-a n-d p-d)))
					   ((eq (first l)(negation-of (first effect)))
					    (multiple-value-setq (n-d p-d n-a p-a)
							(insert-nec-effector 
							 tn 
							 `(primitive ,effect ,(tasknode-label task))
							 n-d p-d n-a p-a))))
					;else possible effector
					(cond
					 ((eq (first l)(first effect)) ;same sign
					    (multiple-value-setq (n-a p-a n-d p-d)
						       (insert-poss-effector 
							  tn 
							 `(primitive ,effect ,(tasknode-label task))
							  n-a p-a n-d p-d)))
					 ((eq (first l)(negation-of (first effect)))
					  (multiple-value-setq (n-d p-d n-a p-a)
						      (insert-poss-effector 
							 tn 
							 `(primitive ,effect ,(tasknode-label task))
							  n-d p-d n-a p-a))))))  ))	      )))
; AFTER CONSTRAINTS
  (dolist (aux-cons  (find-promissory (tnet-promissory tn) (first l)))
     (unless 
      (or (not (eq (first aux-cons) 'after)) ;not an after constraint
	  (eq 'F  
	      (setq place ; located too late
		    (eval-ord tn `(ord ,(third aux-cons) ,destination))))
	  (eq 'F ; effect does not unify
	       (setq unify (eval-literal tn l (second aux-cons)))))
      (if (and (eq place 'T)(eq unify 'T)) ; nec effector
	  (if (eq (first l)(first (second aux-cons)));same sign
	      (multiple-value-setq (n-a p-a n-d p-d)
				   (insert-nec-effector 
					tn aux-cons n-a p-a n-d p-d))
	    (multiple-value-setq (n-d p-d n-a p-a)
				   (insert-nec-effector 
					tn aux-cons n-d p-d n-a p-a)))
	;else possible effector
	(if (eq (first l)(first (second aux-cons)));same sign
	      (multiple-value-setq (n-a p-a n-d p-d)
				   (insert-poss-effector 
					tn aux-cons n-a p-a n-d p-d))
	    (multiple-value-setq (n-d p-d n-a p-a)
				   (insert-poss-effector 
					tn aux-cons n-d p-d n-a p-a))))))
  (values n-a p-a n-d p-d)))


(defun find-effectors-between (tn l p1 p2)
"return the nec/pos deniers for literal between p1 and p2
 do not consider after constraints as effectors here!!!"

#| n-d: primitive tasks  ordered between p1 and p2 and assert not l
   p-d: prim/compound tasks possibly ordered between p1 and p2 and possibly
        assert not l
|#
 (let (n-d p-d place)
    (dolist (task (tnet-tasklist tn)) ; compute the effectors from tasks
	    (cond
	     ;ignore if ordered after p2 or before p1
	     ((eq 'F (setq place  
			   (eval-formula tn
				      `(and 
					(ord ,p1 (last ,(tasknode-label task)))
					(ord (first ,(tasknode-label task)) ,p2)))))
	      nil)
	     ((non-primitive-tasknode? task)
	      (when  (member (negation-of (first l)) ;candidate for p-d
			     (possible-effects (tasknode-task-symbol task)))
		     (push `(compound  ,(negate-literal l)
				       ,(tasknode-label task))
			   p-d)))
	     (T				;primitive task
	      (dolist (eff (second (get-op (tasknode-task-symbol task)
					   (tasknode-args task))))
		      (when (eq (first eff) (negation-of (first l))) ; potential denier
			    (let ((unify? (eval-literal tn l eff)))
			      (cond 
			       ((and (eq unify? 'T) (eq place 'T));nec denier
				(push `(primitive  ,eff
						   ,(tasknode-label task))
				      n-d))
			       ((not (eq unify? 'F))  ;possible denier
				(push `(primitive ,eff ,(tasknode-label task)
						  ) p-d))))))

	      )))
(values n-d p-d)))

;------------------------------------------------------------------------

(defun remove-neg-threat (tn threat literal p1 p2 &optional target)
;(format T "remove-neg-threat:
;           threat: ~A
;           literal:~A
;           p1:~A
;           p2:~A" threat literal p1 p2)
(unless (member (first threat) '(primitive after before))
	(error "invalid threat"))
(let* ((location (third threat))
       (tliteral (second threat))
       (tlist1 (update-literal tn literal tliteral nil))
       (tlist2 (update-literal tn literal tliteral )))
  (nconc
    tlist1
    (mapcanlist #'update-ord tlist2 `(ord ,location ,p1) T target)
    (mapcanlist #'update-ord tlist2 `(ord ,location ,p2) nil target)
    ))
)


(defun remove-poss-neg-threats (tn literal p-d p1 p2 &optional target)
(do*        ; remove each threat
     ((threat-list p-d (cdr threat-list))
      (threat (car threat-list) (car threat-list))
      (compound-threat nil)
      (result-list (list tn))
      )
     ((or (null result-list) (null threat-list))
      result-list)
     (if (eq (car threat) 'compound) ; record if the first compound threat
         (unless compound-threat
		 (setq compound-threat T)
		 (setq result-list 
		       (mapcanlist #'insert-ctb-state 
				   result-list
				   `(protect ,literal ,p1 ,p2))))
	 (setq result-list 
	       (mapcanlist #'remove-neg-threat result-list threat literal p1 p2 target)))))


(defun remove-nec-neg-threats (tn literal n-d p1 p2 &optional target)
(do*        ; remove each threat
     ((threat-list n-d (cdr threat-list))
      (threat (car threat-list) (car threat-list))
      (compound-threat nil)
      (result-list (list tn))
      )
     ((or (null result-list) (null threat-list))
      result-list)
     (if (eq (car threat) 'compound) ; record if the first compound threat
         (unless compound-threat
		 (setq compound-threat T)
		 (setq result-list 
		       (mapcanlist #'insert-ctb-state 
				   result-list
				   `(protect ,literal ,p1 ,p2))))
	 (setq result-list 
	       (mapcanlist #'update-ord 
			   result-list 
			   `(ord ,(third threat) ,p1)
			   T target)))))


(defun establish-nec (tn literal destination establisher n-a p-a n-d p-d
			 &optional target)
;add remove positive  threats
  (let ((est-node (simplify-position tn (third establisher))))
(mapcanlist #'remove-poss-neg-threats
	    (remove-nec-neg-threats tn literal n-d 
				    est-node  destination target) 
	    literal 
	    p-d
	    est-node  destination target))
)

(defun establish-pos (tn literal destination establisher n-a p-a n-d p-d)
(mapcanlist #'establish-nec
	    (mapcanlist #'update-literal; make the effect unify
			(update-ord tn ;make the establisher before destination
				    `(ord ,(third establisher) ,destination))
			(second establisher)
			literal)
	    literal
	    destination
	    establisher
	    n-a p-a n-d p-d))

(defun check-aux-before (tn literal destination)
"checks the auxiliary constraints to see whether there is a protection
interval that spans destination or a before constraint with the
same literal"
(dolist (aux-cons (find-promissory (tnet-promissory tn) (first literal)))
	(cond
	 ((member (first aux-cons) '(after not-protect)) 
	  NIL) ;ignore after/not-protect aux constraints
	 ((not (eq  T (eval-literal tn literal (second aux-cons))))
	  NIL) ; ignore those whose args do not match
	 ((and (eq (first aux-cons) 'before)
	       (equal destination (third aux-cons)))
	  (if  (eq (first literal) (first (second aux-cons)))
	      (return-from check-aux-before 'T)
	    (return-from check-aux-before 'F)))
	 ((and (eq (first aux-cons) 'protect)
	       (eq T (eval-formula tn 
				 `(and (not 
				         (ord ,(fourth aux-cons) ,destination))
				       (ord ,(third aux-cons),destination)
					  ))))
	  (if  (eq (first literal) (first (second aux-cons)))
	      (return-from check-aux-before 'T)
	    (return-from check-aux-before 'F)))))
'U; return unknown otherwise 
)

(defun check-aux-after (tn literal destination)
"checks the auxiliary constraints to see whether there is a protection
interval that spans destination or a before constraint with the
same literal"
(dolist (aux-cons (find-promissory (tnet-promissory tn) (first literal)))
	(cond
	 ((member (first aux-cons) '(before not-protect)) 
	  NIL) ;ignore after/not-protect aux constraints
	 ((not (eq  T (eval-literal tn literal (second aux-cons))))
	  NIL) ; ignore those whose args do not match
	 ((and (eq (first aux-cons) 'after)
	       (equal destination (third aux-cons)))
	  (if  (eq (first literal) (first (second aux-cons)))
	      (return-from check-aux-after 'T)
	    (return-from check-aux-after 'F)))
	 ((and (eq (first aux-cons) 'protect)
	       (eq T (eval-formula tn 
				   `(and (ord ,destination ,(fourth aux-cons))
				         (ord ,(third aux-cons) ,destination))
					  )))
	  (if  (eq (first literal) (first (second aux-cons)))
	      (return-from check-aux-after 'T)
	    (return-from check-aux-after 'F)))))
'U; return unknown otherwise 
)


(defun check-aux-protect (tn literal p1 p2)
#|
if (p1 p2) is contained in a protection interval for l THEN
  TRUE

if (p1 p2) overlaps a protection interval for not l, THEN
  FALSE

if (p1 p2) contains a not-protection interval for l, THEN
  FALSE
|#
"checks the auxiliary constraints to see whether there is a protection
interval that spans destination or a before constraint with the
same literal"
(dolist (aux-cons (find-promissory (tnet-promissory tn) (first literal)))
	(cond
	 ((not (eq  T (eval-literal tn literal (second aux-cons))))
	  NIL) ; ignore those whose args do not match
	 ((and (eq (first aux-cons) 'before)
	       (eq (negation-of (first literal)) (first (second aux-cons)))
	       (eq T (eval-formula tn 
				   `(and (not (ord ,p2 ,(third aux-cons)))
				         (ord ,p1 ,(third aux-cons))) )))
	  (return-from check-aux-protect 'F))
	 ((and (eq (first aux-cons) 'after)
	       (eq (negation-of (first literal)) (first (second aux-cons)))
	       (eq T (eval-formula tn 
				   `(and (not (ord ,(third aux-cons) ,p1))
				         (ord ,(third aux-cons) ,p2)) )))
	  (return-from check-aux-protect 'F))
	 ((eq (first aux-cons) 'protect)
	  (if (eq (first literal) (first (second aux-cons)))
	      (if (eq T (eval-formula tn 
				   `(and (not (ord ,p1 ,(third aux-cons)))
				         (not (ord ,(fourth aux-cons) ,p2))
					  )))
		  (return-from check-aux-protect 'T)); covered by a positive protection interval
	     (if (eq T (eval-formula tn 
				   `(and (ord ,p1 ,(fourth aux-cons))
				         (ord ,(third aux-cons) ,p2)) ))
		  (return-from check-aux-protect 'F)))); overlaps a negative protection interval
	 ((and (eq (first aux-cons) 'not-protect)
	       (eq (first literal) (first (second aux-cons)))
	       (eq T (eval-formula tn 
				   `(and (not (ord  ,(third aux-cons) ,p1))
				         (not (ord ,p2 ,(fourth aux-cons) ))
					  ))))
	    (return-from check-aux-protect 'F)))); contains a positive not-protect interval
'U; return unknown otherwise 
)

(defun do-aux-before (tn literal destination)
"Checks if destination lies in a protection interval for the literal,
or if a similar constraint exists in the promissory list.
It returns two values: The first is 'T if before constraint is already
true in tn, 'F if it already false, and 'U otherwise.
When the first value is 'U, the second value is a list of task networks
such that the threats from protection intervals are removed"
(values 'U (list tn))
)
(defun do-aux-after (tn literal destination)
"Checks if destination lies in a protection interval for the literal,
or if a similar constraint exists in the promissory list.
It returns two values: The first is 'T if before constraint is already
true in tn, 'F if it already false, and 'U otherwise.
When the first value is 'U, the second value is a list of task networks
such that the threats from protection intervals are removed"
(values 'U (list tn))
)

(defun do-aux-protect (tn literal p1 p2)
"Checks if destination lies in a protection interval for the literal,
or if a similar constraint exists in the promissory list.
It returns two values: The first is 'T if before constraint is already
true in tn, 'F if it already false, and 'U otherwise.
When the first value is 'U, the second value is a list of task networks
such that the threats from protection intervals are removed"
(values 'U (list tn))
) 






