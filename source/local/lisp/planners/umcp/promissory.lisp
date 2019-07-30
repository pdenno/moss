;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- promissory.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module Promissory
;;;; This module contains the functions that implement the storage of
;;;; auxiliary state constraints in the promissory listimplements the
;;;; handling of auxilary constraints.

(in-package "UMCP")

;structure: ( (predicate constraint* )* )

(defun insert-promissory (prom constraint)
"returns a new promissory list where constraint is recorded as an aux."
(let ( (pred (absolute-pred (first (second constraint)))))
  (insert-alist pred constraint prom)))

(defun remove-promissory (prom constraint)
"returns a new promissory list where constraint is removed"
(let ( (pred (absolute-pred (first (second constraint)))))
  (remove-alist pred constraint prom)))



(defun find-promissory (prom pred)
  "return the list of constraints associated with pred"
  (rest (assoc (absolute-pred pred) prom)))

(defun expand-promissory (prom oldlabel newlabels)
  "Return a new prom where oldlabel is replaced with newlabels"
  (mapcar #'(lambda (x)
	      (cons (first x)
		    (mapcarlist #'expand-formula (cdr x) oldlabel newlabels))
	      )
	  prom))


(defun empty-promissory? (prom)
 "return if the promissory list is empty"
 (null prom))

