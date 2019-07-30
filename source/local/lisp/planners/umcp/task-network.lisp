;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- task-network.lisp 
;;; Created by Kutluhan Erol 7/6/95
;;; (remove-do-nothing ) added by RT 10/16/96
;;; (influence-of) modified to return pos-denies by RT 11/12/96

;;;; Module Task-network
;;;; It contains the functions on task nodes and task-networks
;;;;

(in-package "UMCP")

;; The argument depth is not used but needs to be bounded. 
(defun print-task(task stream depth) 
(format stream "~%~5,A: ~A~20,:A"   
(tasknode-label task)
(tasknode-task-symbol task)
(tasknode-args task))
(format stream "~%    Before: ~a"
	(tasknode-before task))
(format stream "~%    After : ~a"
	(tasknode-after task)))

(defstruct (tasknode (:print-function print-task)
		     (:copier nil))
 "data structure for task nodes in task networks"
 (label nil) ; task label
  (task-symbol 'DO-NOTHING); task symbol
  (args nil) ; a list of arguments 
  (before nil) ; a list of task labels ordered before this task
  (after nil)) ; a list of task labels ordered after this task



(defun copy-tasknode (tnode &key 
			         (label (tasknode-label tnode))
			         (task-symbol(tasknode-task-symbol tnode))
				 (args  (copy-list (tasknode-args tnode)))
				 (before(copy-list(tasknode-before tnode)))
				 (after (copy-list (tasknode-after tnode)))
				 )
  "Returns a new (non-overlapping) copy of tnode, with optional changes"
  (make-tasknode
   :label        label 
   :task-symbol  task-symbol
   :args         args 
   :before       before
   :after        after))

(defun non-primitive-tasknode? (node)
  (if (primitive-task-symbol?   (tasknode-task-symbol node)) NIL node))


(defun variables-in-tlist (tlist)
"Returns the set of variables in task list tlist"
(let (vars)
  (dolist (node tlist vars)
	  (dolist (arg (tasknode-args node)) 
		  (if (var? arg) (setq vars (adjoin arg vars)))))))

(defun subst-variables-in-tlist (subslist tlist)
"Returns a new task list where the substitutions are made"
(mapcar #'(lambda (tnode)
	    (copy-tasknode tnode 
			   :args (sublis subslist (tasknode-args tnode))))
        tlist))


;------------------------------------------------------------------
(defstruct (tnet (:copier nil))
"datastructure for task-networks: list of tasks, constraint formula, and
the number of non-primitive tasks"
    (tasklist nil) ; list of task nodes
    (formula T)    ; the constraint formula
    (variables nil); possible values for variables 
    (disjoint-list (create-disjoint)); pairs of variables which are not equal
    (CTBNYR-ord nil) ; postponed ordering constraints.
    (promissory nil) ; postponed state constraints.
    (var-map    nil) 
    (name "tn")
    (last-refinement nil) ; the refinement performed on the parent to derive this tn
    (NumNonPrimitive  0)) ; number of non-primitive tasks

;--------------------------------------------------------------------

(defvar *vdisplay T)

(defun print-tn (tn)
  "print tn"
  (format t "~%-------------------------~% NAME:~A" (tnet-name tn))
  (print-tn-tasks tn)
  (format t "~%last refinement: ~A
formula:~A
poss-values: ~A
disjoint variables:~A
postponed ordering constraints:~A 
postponed state constraints:~A
var-map: ~A
Number of NonPrimitive tasks:~A~%"
  
  (tnet-name tn) 
  (tnet-last-refinement tn)
  (tnet-formula tn)
  (mapcar #'(lambda (x)
	    (cond 
	     ((not *vdisplay) (first x))
	     ((eq (cdr x) *constant-list*)
	      (list (first x) 'all))
	     (T x)))
	(tnet-variables tn))
  (tnet-disjoint-list tn)
  (tnet-CTBNYR-ord tn)(tnet-promissory tn)(tnet-var-map tn)
  (tnet-NumNonPrimitive tn)))

(defun print-tn-tasks(&optional (sol (first *solutions*)))
  "linealize and print tasks in the task-network"
  (let ((sol (linearlize sol)))
    (dolist (task (tnet-tasklist sol))
      (print task))))

(defun print-tn-tasks-simple(&optional (sol (first *solutions*)))
  "linealize and print tasks in the task-network without ordering info."
  (let ((sol (linearlize sol)))
     (dolist (task (tnet-tasklist sol))
       (format t "~a - ~a ~a~%" (tasknode-label task) 
         (tasknode-task-symbol task) (tasknode-args task)))))


(defun copy-tnet (tn &key (tasklist  (tnet-tasklist tn))
		          (formula   (tnet-formula tn))
			  (variables (tnet-variables tn))
			  (disjoint-list (tnet-disjoint-list tn))
			  (CTBNYR-ord (tnet-CTBNYR-ord tn))
			  (promissory (tnet-promissory tn))
			  (var-map (tnet-var-map tn))
			  (last-refinement (tnet-last-refinement tn))
			  (name (tnet-name tn))
	       		  (NumNonPrimitive(tnet-NumNonPrimitive tn)))
"Return a copy of tn that by default shares all fields of tn"
(make-tnet
 :tasklist tasklist
 :formula formula
 :variables variables
 :disjoint-list disjoint-list
 :CTBNYR-ord CTBNYR-ord
 :promissory promissory
 :var-map var-map
 :NumNonPrimitive NumNonPrimitive
))

(defun primitive-tn? (tn)
"Returns whether tn contains only primitive tasks"
  (zerop (tnet-numnonprimitive tn)))

(defun find-node (node-label tn)
"Returns the task node associated with node-label in tn"
(dolist (x  (tnet-tasklist tn) nil)
	(if (eq node-label (tasknode-label x)) (return x))))

(defun primitive-label? (node-label tn)
"Returns whether node-label labels a primitive task node"
(not
 (non-primitive-tasknode? (find-node node-label  tn)
)))

;--------------------------------------------------------------------

(defmacro create-tn (formula &rest tlist)
 ` (let (newtlist)
     (setq newtlist (mapcar #'(lambda (x)
				 (make-tasknode
				  :label (first x)
				  :task-symbol (second x)
				  :args   (cddr  x)
			          :before '(I)))
			     ',tlist))
      (push (make-tasknode
	     :label 'I
	     :task-symbol 'do-nothing
	     :args nil
	     :after (mapcar #'first ',tlist))
	    newtlist)
      (make-tnet
           :formula (reformat-formula ',formula)
           :tasklist  newtlist
           :variables (create-poss-values 
		       (union
			(variables-in-tlist newtlist)
			(variables-in ',formula)))
           :NumNonPrimitive (count-if  #'non-primitive-tasknode? newtlist))))


  
(defun replace-var-tn ( subslist tn)
"Returns a task network where variable substitutions 
in sublist are applied to the formula and tasklist in tn.
Do not touch :variables or :disjoint-list"
(copy-tnet tn
           :formula (sublis subslist (tnet-formula tn))
           :tasklist  (subst-variables-in-tlist subslist (tnet-tasklist tn))
	   :promissory (sublis subslist (tnet-promissory tn))
))




(defun solution? (tn)
"Returns T if no committed-to but-not-yet-satisfied constraints
remain in tn. Returns NIL otherwise.
Add the state constraints later???"
(and   (primitive-tn? tn) 
       (eq (tnet-formula tn) T)
       (empty-disjoint? (tnet-disjoint-list tn))
       (empty-promissory? (tnet-promissory tn))
       (empty-CTBNYR-ord?    (tnet-CTBNYR-ord tn)))
)



(defun translate-var (tn var)
"var is a variable possibly instantiated to some other variable
in tn. this function returns the variable it is instantiated to"
 (remap-variable var (tnet-var-map tn)))



(defun insert-ctb-state (tn constraint)
"returns a list of tn's where the constraint is recorded in
the promissory list"
(list
 (copy-tnet tn
	    :promissory (insert-promissory (tnet-promissory tn)
					   constraint))))


(defun influence-of (tn task l)
  "returns whether the primitive task has an effect corresponding to literal
nec-asserts/nec-denies/no-influence"
  (let (unify n-as p-as n-de p-de
	      (pos-pred (first l))
	      (neg-pred (negation-of (first l)))
	      )

					;iterate over effects    
    (dolist (effect (second (get-op (tasknode-task-symbol task)
				    (tasknode-args task))))
	    (if (eq (first effect) pos-pred)
		(case (eval-literal tn l effect)
		      ('T (setq n-as T))
		      ('F nil)
		      (T (setq p-as T)))
	      (if (eq (first effect) neg-pred)
		  (case (eval-literal tn l effect)
			('T (setq n-de T))
			('F nil)
			(T (setq p-de T))))))

    (if (negated? neg-pred)		; positive effect overrides
	(cond 
	 (n-as 'nec-asserts)
	 ((and n-de (not p-as)) 'nec-denies)
	 ((and (not n-de)(not p-de)(not p-as)) 'no-influence)
	 (p-de 'pos-denies) ; added 11/12/96
	 (T nil))
					;neg effect overidden
      (cond 
       (n-de 'nec-denies)
       ((and n-as (not p-de))
	'nec-asserts
	)
       ((and (not n-as)(not p-de)(not p-as))
	'no-influence)
       (T nil)))))


;;--------Utility functions-----------------


(defun remove-do-nothing (tn)
  "cleans up the tasklist in a solution tn by removing do-nothing tasks
   10/16/96 RT"
  (if (solution? tn)
      (let (new-tasklist
	    do-n-tasks)
	(dolist (node (tnet-tasklist tn))
	  (when (equal (tasknode-task-symbol node) 'do-nothing)
	    (push (tasknode-label node) do-n-tasks)))
	(dolist (node (tnet-tasklist tn))
	  (unless (equal (tasknode-task-symbol node) 'do-nothing)
	    (push (copy-tasknode node
				 :before (set-difference (tasknode-before node)
							 do-n-tasks)
				 :after (set-difference (tasknode-after node)
							do-n-tasks))
		  new-tasklist)))
	(copy-tnet tn :tasklist new-tasklist))))

(defun linearlize(tn)
  (let (done
	(yet (copy-list (tnet-tasklist tn))))
    (do ((curr nil nil))
	((null yet) done)
      (setq curr nil)
      (dolist (n yet)
	(when (null (set-difference (tasknode-after n) done
				    :test #'(lambda(x y)
					      (equal x (tasknode-label y)))))
	  (push n done)
	  (setq yet (delete n yet)))))
    (copy-tnet tn :tasklist done)))
	      

(defun print-solution (tn)
  (format t "~a" (linearlize (remove-do-nothing tn))))

