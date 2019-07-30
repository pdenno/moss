;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- umcp-misc.lisp
;;; Created by Reiko Tsuneto 11/3/97

;;;; Miscellaneous functions for UMCP
;;;;

(in-package "UMCP")

(defun find-tn (tn-name &optional (seq *closed-list*))
  "Find the task-network in the *closed-list* (or any list of task-networks ) from the tnet-name, and return the position in the list."
  (position tn-name seq
            :test #'(lambda(x y)
                      (equal x (tnet-name y)))))

(defun get-tn (position &optional (seq *closed-list*))
  "Return the task-network in the *closed-list* (or any list of task-networks) found at the position specified."
  (elt seq position))

(defun poss-v(position var-symbol &optional (seq *closed-list*))
  (print (poss-values-for (tnet-variables (elt seq position))
                          var-symbol)))

(defun lprint-tn (tn)
  "Linearlize the tasks in the task-network and print the tasks and the constraint formula."
  (let ((ltn (linearlize tn)))
    (print (tnet-tasklist ltn))
    (format t "~%Formula: ~a" (tnet-formula ltn))
    (format t "")))

(defun get-sol (&optional (sol (first *solutions*)))
  "Returns linearlized solution task-network where all the do-nothing operators are removed."
   (linearlize (remove-do-nothing sol)))

(defun reconstruct-expansion-tree(&optional final-tn)
  "Re-construct and display the expansion tree for the solution (if exists, if not, the last element looked at by UMCP, i.e. (first *closed-list*)) "
  (if (null *closed-list*)
      (print "Closed-list is empty.")
      (let (f-tn-name c-tn subtasks expansion-list c-tasks)
	(unless final-tn
	  (if *solutions*
	      (setq final-tn (first *solutions*))
	      (setq final-tn (first *closed-list*))))
	(setq f-tn-name (tnet-name final-tn))
	;; Initilization
	(setq c-tn (car (last *closed-list*)))
	(setq c-tasks (mapcar #'tasknode-label (tnet-tasklist c-tn)))
	(push (cons 'GOAL
		    (mapcar #'(lambda (task)
				(cons (tasknode-label task)
				      (cons (tasknode-task-symbol task)
					    (tasknode-args task))))
			    (tnet-tasklist c-tn)))
	      expansion-list)
	;; Iterate using the f-tn-name
	(dotimes (i (- (/ (length f-tn-name) 2) 2))
	  (setq subtasks nil)
	  (setq c-tn (find-if
		      #'(lambda(x)
			  (equal (tnet-name x)
				 (subseq f-tn-name 0 (+ 4 (* 2 i)))))
		      *closed-list*))
	  (when (eq 6 (first (tnet-last-refinement c-tn)))
	    (setq c-tasks (remove (second (tnet-last-refinement c-tn))
				  c-tasks :test #'equal))
	    (dolist (task (tnet-tasklist c-tn))
	      (unless (member (tasknode-label task) c-tasks :test #'equal)
		(push (tasknode-label task) c-tasks)
		(push (cons (tasknode-label task)
			    (cons (tasknode-task-symbol task)
				  (tasknode-args task)))
		      subtasks)))
	    (push (cons (second (tnet-last-refinement c-tn))
			subtasks)
		  expansion-list)))
	(when (eq 6 (first (tnet-last-refinement final-tn)))
	  (setq c-tasks (remove (second (tnet-last-refinement final-tn))
				c-tasks :test #'equal))
	  (dolist (task (tnet-tasklist final-tn))
	    (unless (member (tasknode-label task) c-tasks :test #'equal)
	      (push (tasknode-label task) c-tasks)
	      (push (cons (tasknode-label task)
			  (cons (tasknode-task-symbol task)
				(tasknode-args task)))
		    subtasks))))
	;; Print the expansions
	(format t "~% ---- Here are the expansions ---- ~%")
	(format t "[GOAL]~%")
	(print-expansion expansion-list 'goal 1))))

(defun print-expansion(expansion-list label level)
  (dolist (task (rest (assoc label expansion-list)))
    (dotimes (i level) (format t "  "))
    (cond
      ((primitive-task-symbol? (second task))
       (format t "~a ~a ~a~%" (first task) (second task) (cddr task)))
      (T (format t "~a [~a ~a]~%" (first task) (second task) (cddr task))
	 (print-expansion expansion-list (first task) (1+ level))))))


  
  



