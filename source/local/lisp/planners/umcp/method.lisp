;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- method.lisp 
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Method
;;;; This module implements the operations on method and method table. 

(in-package "UMCP") 
;Initialize *METHOD-TABLE*

(defvar *task-label-number* 0)

(defun clear-method-table()
(setq *METHOD-TABLE* (make-hash-table :size 30 :rehash-threshold 0.5)))

;------------------------------------------------------------------

(defstruct meth
"data structure for methods in method table."
  (args NIL); arguments of the task associated with the method
  (vars NIL); variables appearing in the method
  (node-labels NIL) ; node labels appearing in the method
  (tn nil)) ; the task network associated with the method.


(defmacro declare-method (Task-sym Args &key (Expansion nil) (Formula T))
  "insert before constraints for the preconditions of the primitive tasks"
  `(let ((new-formula ',Formula))
    (dolist (task ',Expansion)
      (when (primitive-task-symbol? (second task))
        (dolist (prec (first (get-op (second task) (cddr task))))
          (unless (precond-checked? prec (first task) ',Formula)
            (setq new-formula
                  (combine-formula
                   (list 'before prec (first task)) new-formula))))))

   (push 
    (make-meth
     :args ',ARGS
     :vars (set-difference 
            (union (variables-in new-formula)
                   (variables-in ',expansion))
            ',ARGS)
     :tn  (make-tnet 
           :tasklist (mapcar #'(lambda (tnode)
                                 (make-tasknode
                                  :label (first tnode)
                                  :task-symbol (second tnode)
                                  :args (cddr tnode)))
                             ',EXPANSION)
           :formula (reformat-formula new-formula)
           :numnonprimitive (count-if-not #'(lambda (tt)
                                          (primitive-task-symbol? (second tt)))
                                      ',EXPANSION)))
    (gethash ',TASK-sym *METHOD-TABLE*))))

(defun precond-checked? (prec label formula)
  "see the precondition check is already in the formula."
  (when (eq formula 'T)
    (return-from precond-checked? nil))
  (case (first formula)
    (and (some #'(lambda(f)
                   (precond-checked? prec  label f))
               (rest formula)))
    (or (every #'(lambda(f)
                   (precond-checked? prec label f))
               (rest formula)))
    (before (and (equal prec (second formula)) (equal label (third formula))))
    (otherwise nil)))




;------------------------------------------------------------------

(defun get-methods (TASK)
"return the list of instantiated methods  associated with  TASK,
instantiating parameters, renaming variables and node labels.
Each item in the output list consists of
 the task network, the list of new variables and the list of
new node labels.
Each method must be brand new (no memory overlap)"
(let (result)
  (dolist (m  (gethash (tasknode-task-symbol TASK) *METHOD-TABLE*) result)
    (push (instantiate-method m task) result))))

;(mapcarlist #'instantiate-method (gethash (tasknode-task-symbol TASK) *METHOD-TABLE*) TASK))

;------------------------------------------------------------------

(defun instantiate-method (mm task)
    "Given a single method mm and a task, creates a new task-network by
instantiating the method with the correct arguments, and renamed
variable and node-labels. returns a list of the new tn, new vars, and new labels"
    (let*( 
	  (m-tn   (meth-tn mm))
	  (tlist   (mapcar #'copy-tasknode (tnet-tasklist m-tn)))
	  (newvars nil)
	  (temp-var nil)
	  (new-labels nil)
	  (temp-label nil)
	  (theta  (mapcar #'cons (meth-args mm) 
			  (tasknode-args TASK)))); subs for args

     
      (dolist (oldvar (meth-vars mm)) ;add subs for variables in task network
	(setq temp-var (make-var (gentemp (string oldvar))))
	(push temp-var newvars)
	(push (cons oldvar temp-var) theta))

     
      (dolist (tnode tlist); substitute variables and labels in tlist
	(setq temp-label  (gen-new-label))
	(push temp-label new-labels)
	(push (cons (tasknode-label tnode) temp-label) theta)
	(setf (tasknode-label tnode) temp-label);rename node-label
	(nsublis theta (tasknode-args tnode) ); rename vars in args
	(setf (tasknode-after tnode) (tasknode-after task))
	(setf (tasknode-before tnode) (tasknode-before task)))

      (make-meth
       :vars newvars
       :node-labels new-labels
       :tn (make-tnet 
	    :tasklist tlist 
	    :formula  (sublis theta (tnet-formula  m-tn))
	    :numnonprimitive (tnet-numnonprimitive m-tn))
      )))

(defun gen-new-label()
  "creat new task label"
  ;; used to be (gentemp (string (tasknode-label tnode)))
  (incf *task-label-number*)
  (intern (format nil ":N~a" *task-label-number*)))



