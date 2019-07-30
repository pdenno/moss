;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- partial-order-graph.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Partial order graph
;;;; This module implements the low level functions on the ordering of tasks.

(in-package "UMCP")

;NO destructive operations are allowed!

(defun simplify-position (tn position)
  "return a simplified position based on the ordering constraints in tn"
  (when (atom position)
    (setq position (list 'last position)))
(cons (first position)
      (case (first position)
	    (last 
	     (remove-if  #'(lambda(x)
			     (intersection
				    (cdr position)
				    (tasknode-after (find-node x tn))))
			 (cdr position)))
	    (first 
	     (remove-if  #'(lambda(x)
			     (intersection 
				    (cdr position)
				    (tasknode-before (find-node x tn))))
			 (cdr position))))))

(defun order-oo (tn A0 A1)
  "Returns two sets, O_0 and O_1"
 (let (list)
   (dolist (n A0)
     (setq list (union list (tasknode-after (find-node n tn)))))
   (dolist (n A1)
     (setq list (union list (tasknode-after (find-node n tn)))))
   (values (set-difference A0 list)
	   (set-difference A1 list))))

(defun order-ii (tn A0 A1)
  "Returns two sets, I_0 and I_1"
  (let ((list nil))
    (dolist (n A0)
      (setq list (union list (tasknode-before (find-node n tn)))))
    (dolist (n A1)
      (setq list (union list (tasknode-before (find-node n tn)))))
    (values (set-difference A0 list)
	    (set-difference A1 list))))

(defun order-bc (tn A0 A1)
  "Returns two sets, B_0 and C_1"
   (let (b0 c1 temp)
    (dolist (n A0)
	    (setq temp (tasknode-before (find-node n tn)))
	    (unless 
	     (or
	      (intersection A0 temp)
	      (subsetp A1 temp))
	     (push n b0)))
    (dolist (n A1)
	    (setq temp (tasknode-after (find-node n tn)))
	    (unless 
	     (or
	      (intersection A1 temp)
	      (subsetp A0 temp))
	     (push n c1)))
    (values b0 c1)))


(defun order-cb (tn A0 A1)
  "Returns two sets, C_0 and B_1"
  (let (c0 b1 temp)
    (dolist (n A0)
	    (setq temp (tasknode-after (find-node n tn)))
	    (unless 
	     (or
	      (intersection A0 temp)
	      (subsetp A1 temp))
	     (push n c0)))
    (dolist (n A1)
	    (setq temp (tasknode-before (find-node n tn)))
	    (unless 
	     (or
	      (intersection A1 temp)
	      (subsetp A0 temp))
	     (push n b1)))
    (values c0 b1)))

(defun before-some? (tn A0 A1)
"Returns whether some node in A0 is ordered before one in A1"
  (some #'(lambda(n0)
	    (some #'(lambda(n1)
		      (member n0 (tasknode-before (find-node n1 tn))))
		  A1))
	A0))

(defun order-one-before-one (tn node1 node2)
"return a new tn, where node1 is ordered before node2"
(order-all-before-all tn (list node1) (list node2)))

(defun order-one-before-all (tn node nodelist)
"return a new tn, where node is ordered before all nodes in nodelist"
(order-all-before-all tn (list node) nodelist))

(defun order-all-before-all (tn nodelist1 nodelist2)
"return a new tn, where nodes in nodelist1  is
 ordered before all nodes in nodelist2"
(if (or (intersection nodelist1 nodelist2)
	(before-some? tn nodelist2 nodelist1))
    nil
    (let ((newtasklist (copy-list (tnet-tasklist tn))))
      (dolist (n1 nodelist1)
	(dolist (n2 nodelist2)
	  (add-before-after newtasklist
			    (get-task n1 newtasklist)
			    (get-task n2 newtasklist))))
      (list (copy-tnet tn :tasklist newtasklist)))))

(defun get-task (node-label tasklist)
  (find-if #'(lambda(x) (eq node-label (tasknode-label x))) tasklist))

(defun add-before-after (tasklist task1 task2)
  "Assert order of n1 comes before n2. Destructively modifying tasklist, but
not modifying each tasknode."
  (let ((nodes-before (cons (tasknode-label task1)
			    (tasknode-before task1)))
	(nodes-after (cons (tasknode-label task2)
			   (tasknode-after task2))))
    (dolist (node nodes-before)
      (let ((newtask (copy-tasknode (get-task node tasklist))))
	(setf (tasknode-after newtask)(union (tasknode-after newtask)
					     nodes-after))
	(nsubstitute newtask (get-task node tasklist) tasklist)))
    (dolist (node nodes-after)
      (let ((newtask (copy-tasknode (get-task node tasklist))))
	(setf (tasknode-before newtask)(union (tasknode-before newtask)
					      nodes-before))
	(nsubstitute newtask (get-task node tasklist) tasklist)))
    tasklist))
  

(defun order-all-before-one (tn nodelist1 node2)
"return a new tn, where nodes in nodelist1  is ordered before node2"
(order-all-before-all tn nodelist1 (list node2)))

(defun postpone-ord (tn constraint &optional target)
"Returns a list containing a new tn where constraint is added to CTBNYR-ord"
  (if target
     (list (copy-tnet tn
		       :CTBNYR-ord (cons constraint (tnet-CTBNYR-ord tn))
		       :promissory (insert-promissory (tnet-promissory tn)
						      target)))
      (list (copy-tnet tn
		:CTBNYR-ord (cons constraint (tnet-CTBNYR-ord tn)))))))

(defun expand-CTBNYR-ord (CTB oldnode newnodes)
"returns a new! copy of CTB where oldnode has been expanded to newnodes"
(mapcarlist  #'expand-formula CTB oldnode newnodes))

(defun empty-CTBNYR-ord? (CTB)
"Returns true if no pending ordering constraints remain"
(null CTB))
