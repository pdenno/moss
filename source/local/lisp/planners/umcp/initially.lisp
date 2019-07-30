;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- initially.lisp 
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Initially 
;;;; This module implements the functions for creating the initial state,
;;;; and handling (initially l) type of constraints.

;Data-structure: Use a discrimination tree.

;Operations: 

;initialize-initial-state
;Initial state must initially be empty.

;insert-atom 
;insert the new atom (must be ground) into the initial state

;eval-atom
;Check whether all ground instances of input atom that is consistent
;with variable commitments (posslists, disjoint list) is in (out for
;neg. case) the initial state. Returns true, false or unknown.

;update-atom
;Make the input literal necessarily true by putting restrictions
;on variable bindings.
(in-package "UMCP")

(defun clear-initial-state ()
 (setq *INITIAL-STATE* (make-hash-table :size 25 :rehash-threshold 0.4)))

(defmacro initially-true (&rest atomlist)
"insert the atoms in atomlist into initial-state"
`(dolist (a ',atomlist)
	 (if (positive-ground-atom? a)
	     (insert-table a)
	   (error "invalid atom in initial state declaration: ~A" a))))
	 

(defun insert-table (tuple &optional (i-table *INITIAL-STATE*) &aux nexttable)
  (setq nexttable (gethash (first tuple) i-table))
  (cond
   ( (NULL (rest tuple)) ; tuple contains one element only
     (cond
      ( (eq nexttable T) (error "tuple exists"))
      ( (NULL nexttable) (setf (gethash (first tuple) i-table) T) 
                         "tuple inserted")
      (T (error "too few arguments"))))
   ( (NULL nexttable) ;we need to create a new table at this level
     (setq nexttable (make-hash-table :size 10 :rehash-threshold 0.5))
     (setf (gethash (first tuple) i-table) nexttable)
     (insert-table (cdr tuple) nexttable))
   ((eq nexttable T) (error "too many arguments"))
   (T (insert-table (cdr tuple) nexttable))))



(defun check-table (tuple &optional (i-table *INITIAL-STATE*) &aux nexttable)
"returns whether a tuple exists in the initial state."
  (setq nexttable (gethash (first tuple) i-table))
  (cond
   ((NULL nexttable) NIL)
   ((eq nexttable T) (NULL (cdr tuple)))
   ((NULL (cdr tuple)) NIL)
   (T (check-table (cdr tuple) nexttable))))

(defun eval-initially (tn constraint &optional (positive-flag T))
"Evaluates/simplifies and returns the literal"
(let* (
       (literal  (second constraint))
       (pred (first literal))
       (args (cdr literal))
       (result nil))
  (when (negated? pred) ;negative literal
      (setq positive-flag (not positive-flag))
      (setq pred (negation-of pred)))
  (setq result (eval-initially-atom tn 
				    args 
				    (gethash pred *initial-state*)))
  (when (eq result 'U)
	(setq result (list 'initially (cons pred args))))
  (compute-constraint result positive-flag)))


(defun eval-initially-atom (tn atom dtree)
"Returns whether all instances of atom are in dtree, which is a 
discrimination tree."
(if (null dtree) (return-from eval-initially-atom 'F))
(if (eq dtree T) 
    (if (null atom)
	(return-from eval-initially-atom T )
        (return-from eval-initially-atom 'F))) ; too many items in atom
(if (null atom) (return-from eval-initially-atom 'F)) ; two few items in atom

(let ((p (translate-var tn (first atom))))
  (if (constant? p) 
      (eval-initially-atom tn (cdr atom) (gethash p dtree))
      (eval3 #'(lambda (a)
		   (eval-initially-atom tn 
					(substitute a p (cdr atom))
					(gethash a dtree)))   
	     (poss-values-for (tnet-variables tn) p)))))

(defun update-initially (tn constraint  &optional (positive-flag T))
"Returns a list of task networks where variables are restricted
to make literal true/false in the initial state"	
(let ((literal  (second constraint)))
  (when (negated? (first literal)) ;negative literal
      (setq positive-flag (not positive-flag))
      (setq literal (negate-literal literal)))
  (tlist-vbdec (list tn)      
	       (update-initially-atom tn literal)
	       positive-flag)))

(defun tlist-vbdec (tnlist  vbdec positive-flag)
  "Returns a list of task networks by applying  vb restrictions in vbdec
to task networks in tnlist"
  (cond 
   ((null tnlist) NIL)			; previous change was impossible
   ((eq vbdec T) 
    (if positive-flag tnlist NIL))
   ((eq vbdec 'F) 
    (if positive-flag NIL tnlist)) 
   (T (let ((v (first vbdec)))
	(mapcan #'(lambda (x)
		    (when (or (and positive-flag 
				   (not (eq (first x) 'F)))
			      (and (not positive-flag)
				   (not (eq (first x) 'T))))
			  (tlist-vbdec 
			   (mapcanlist #'set-vb-values tnlist v (cdr x)) 
				      (first x) 
				      positive-flag)))
		(cdr vbdec))))))


(defun update-initially-atom  (tn atom &optional (dtree *initial-state*))
"returns vb. decisions necessary and sufficient
to make atom necessarily true in the dtree.
vbdec is similar to an assoc-list, whose contents are recursively vbdec's
vbdec ::= T | 'F
vbdec ::= (v (vbdec1 val11 val12...)
             (vbdec2 val21 val22...) ...)
interpretation: if v has val vali1 or vali2 or ..
                  and vbdeci is followed, then 
                 atom is necessarily true in dtree.  "
;base cases
(if (null dtree) (return-from update-initially-atom 'F)) ; tree is empty
(if (eq dtree T) 
    (if (null atom)
	(return-from update-initially-atom T )
        (return-from update-initially-atom 'F))) ; too many items in atom
(if (null atom) (return-from update-initially-atom 'F)) ; two few items in atom

(let ((p (translate-var tn (first atom))))
  (if (not (var? p))
      (update-initially-atom tn (cdr atom)(gethash p dtree))
      (compute-vbdec tn 
		     p 
		     (poss-values-for (tnet-variables tn) p)
		     (cdr atom) dtree)))
)

(defun compute-vbdec (tn v vals atom2 dtree)
(let (result res found)
;result is an assoc list of the form ( (vbdec1 c11 c12)(vbdec2 c21 c22..)..)
;res is the vbdec computed for each poss value for v.
;res is incorporated into result.
  (dolist (c vals)
        (setq res (update-initially-atom tn 
					 (substitute c v atom2) 
					 (gethash c dtree)))
	(if (setq found (assoc res result :test #'equalp))
	    (rplacd found (cons c (cdr found)))
           (push (list res c) result)))
	
  (if (null (cdr result));result contains one res only
      (first (first result))
      (cons v result))))

(defun eval3 (predicate arglist &key (true T)(false 'F)(res 'U))
"If the predicate evaluates to true for all elements in arglist return true,
 if the predicate evaluates to false for all elements in arglist return false,
 otherwise return unknown"
 (let ((status 'initial) (val nil))
   (dolist (item arglist status)
     (setq val (funcall predicate item))
     (cond
      ((eq val true)  
       (cond 
	((eq status false) (return  res ))
	((eq status 'initial)     (setq status true))))
      ((eq val false) 
                  (cond 
		   ((eq status true) (return res))
		   ((eq status 'initial) (setq status false))))
        (T  (return res))))))

