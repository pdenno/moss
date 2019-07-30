;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- poss-values.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Poss Values
;;;; This module contains the operations on the list that contain set of
;;;; possible values for each variable in a task network.
;;;; NO destructive operations are allowed!
;;;; poss values list is implemented as an assoc list.

(in-package "UMCP")

(defun create-poss-values (vlist)
"Returns a datastructure that associates each variable in vlist
with its set of possible values"
(let (plist)
  (dolist (v vlist plist)
	  (push (list* v (length *CONSTANT-LIST*) *CONSTANT-LIST*) plist))))


(defun delete-var (plist v)
"returns a new plist where v is removed"
(let ((newplist nil))
  (dolist (var plist newplist)
	  (if (not (eq (first var) v))
	      (push var newplist)))))

(defun add-var (plist v posslist) 
"Returs a new plist where v is added to plist with posslist as list of
poss. values" 
(cons (cons v posslist)
      plist)
)

(defun add-vars (plist vlist)
"Returns a  plist where variables in vlist are added as brand
new variables with no restrictions"
(let ((newplist plist))
  (dolist (v vlist newplist)
	  (push (list* v (length *CONSTANT-LIST*) *CONSTANT-LIST*)
		newplist))))

(defun poss-values-for (plist v)
"Return the list of possible values for v in plist
Returns (list v) when v is a constant"
(if (constant? v) 
    (list v)
  (cddr (assoc v plist))))
			 
(defun set-poss-values-for (plist v posslist)
  "Returns a new plist where v has posslist as list of poss. values
   v must already exist in plist"
(let (newplist)
  (dolist (var plist newplist)
	  (if (not (eq (first var) v))
	      (push var newplist)
	      (push (list* v (length posslist) posslist) newplist )))))

(defun poss-value? (plist v c)
"Returns whether c is a possible value for v in plist"
(member c (poss-values-for plist v)))

(defun remove-poss-value (plist v c)
"Returns multiple values:
 - the list of remaining possible values for v
 - a new plist where c is removed from the poss values for v"
(let (newplist newv)
  (dolist (var plist)
	  (cond
	   ((not (eq (first var) v))  (push var newplist))
	   (T (setq newv (remove c (cddr var)))
	      (push (list* v (length newv) newv) newplist ))))
  (values newv newplist )))

(defun number-of-posses (plist v)
  (second (assoc v plist)))





