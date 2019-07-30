;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- disjoint.lisp 
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Disjoint 
;;;; This module implements the operations on disjoint list
;;;; stores the pairs of variables that must have different values
;;;; (i.e. not codesignate).NO destructive operations are allowed!
;;;; structured as an assoc-list (var disjoint-vars)

(in-package "UMCP")

(defun create-disjoint ()
"Returns a new empty disjoint list"
NIL
)

(defun copy-dlist (dlist)
"Returns a new! copy of the dlist"
 (copy-tree dlist)
)

(defun empty-disjoint? (dlist)
"returns whether dlist is empty"
(null dlist)
)

(defun disjoint? (dlist v1 v2)
"returns whether (v1 v2) is in disjoint list"
(member v1 (cdr (assoc v2 dlist)))
)


(defun add-disjoint (dlist v1 v2)
"returns a new disjoint list, where (v1 v2) is added to dlist"
(let ((newdlist nil))
  (dolist (x dlist)
	  (cond
	   ( (eq (first x) v1)
	     (push (cons v1 (adjoin v2 (cdr x))) newdlist))
	   ((eq (first x) v2)
	     (push (cons v2 (adjoin v1 (cdr x))) newdlist))
	   (T (push x newdlist))))
  (when (null (assoc v1 newdlist)) (push (list v1 v2) newdlist))
  (when (null (assoc v2 newdlist)) (push (list v2 v1) newdlist))
  newdlist))

(defun remove-disjoint (dlist v1 v2)
"returns a new disjoint list, where (v1 v2) is removed from dlist"
(let (newdlist temp)
  (dolist (x dlist newdlist)
	  (cond
	   ( (eq (first x) v1)
	     (setq temp (remove v2 (cdr x)))
	     (unless (null temp)
		     (push (cons v1 temp) newdlist)))
	   ((eq (first x) v2)
	    (setq temp (remove v1 (cdr x)))
	    (unless (null temp)
		     (push (cons v2 temp) newdlist)))
	   (T (push x newdlist))))))

(defun remove-disjoint-var (dlist v)
"remove variable v from dlist entirely"
(when (null (assoc v dlist))
      (return-from remove-disjoint-var dlist))
(let (newdlist temp)
  (dolist (x dlist newdlist)
	  (unless (eq (first x) v)
		  (setq temp (remove v (cdr x)))
		  (unless (null temp)
			  (push (cons (first x) temp ) newdlist))))))

(defun merge-disjoint-var (dlist v1 v2)
"returns a new disjoint list where the disjoint variables for v1 are added
to those for v2, and v1 is removed. v1 and v2 must not be disjoint variables "
(let ( (disvals (cdr (assoc v1 dlist))))
  (cond
   ((null disvals) dlist)
   ((member v2 disvals) (error "merging two disjoint variables"))
   (T 
    (setq dlist (remove-disjoint-var dlist v1))
    (dolist (x disvals dlist)
	    (setq dlist (add-disjoint dlist v2 x)))))))

