;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- poss-effects-table.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Poss Table
;;;; This module contains the functions for loading the poss-table, which
;;;; contains the set of literals that can be influenced by each non-prim
;;;; taskimplements the handling of auxilary constraints.

(in-package "UMCP")
					;
(defun load-poss-effects-table ()
"The function for loading the poss-table, which contains
 the set of literals that can be influenced by each non-prim task"
(setq *POSS-EFFECTS-TABLE* (make-hash-table :size 30 :rehash-threshold 0.5))
(do
  ( (templist (init-templist)  ))
  ( (not (iterate-transitive templist)) (insert-poss-table templist)) ))


(defun init-templist ()
"returns an assoc list that contains the set of tasks each non-prim
task can expand to"
(let (templist tlist)
  (maphash #'(lambda (task methodlist)
		 (setq tlist nil)
		 (dolist (m methodlist)
		   (dolist (subtask (mapcar #'tasknode-task-symbol 
					      (tnet-tasklist (meth-tn m))))
		     (setq tlist (adjoin subtask tlist))))
		 (push (cons task tlist) templist))
	   *METHOD-TABLE*)
  templist))

(defun iterate-transitive (templist)
"Destructively computes the transitive closure (one iteration) 
returns if any change has occured"
(let (change-occured)
  (dolist (x templist)
    (dolist (subtask (cdr x))
      (dolist (subsubtask (cdr (assoc subtask templist)))
	(unless (member subsubtask (cdr x))
	   (setq change-occured T)
	   (push subsubtask (cdr x))))))
  change-occured))
 

(defun insert-poss-table (templist)
"inserts the entrees in templist to a hash table"
(setq *POSS-EFFECTS-TABLE* (make-hash-table :size (length templist) :rehash-threshold 0.5))
(dolist (x templist)
	(let (effects)
	  (dolist (task (cdr x))
		  (when (primitive-task-symbol? task)
			(dolist (eff-pred (get-effect-preds task))
				(setq effects (adjoin eff-pred effects)))))
	  (setf (gethash (first x) *POSS-EFFECTS-TABLE*) effects))))




(defun possible-effects (task-symbol)
"return the list of predicates task-symbol might affect"
(gethash task-symbol *POSS-EFFECTS-TABLE*))



