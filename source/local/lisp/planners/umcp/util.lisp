;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- util.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module UTILITY
;;;; This module implements some utility functions used in UMCP implementation.

(in-package "UMCP")

(defun maxlist (l &key (val #'identity))
"returns the element with highest value in list l"
(when (null l) 
      (return-from maxlist nil))
(let* ( temp 
	(best (first l))
	(bestval (funcall val best)))
  (dolist (x (cdr l) best)
	  (setq temp (funcall val x))
	  (when (> temp bestval)
		(setq bestval temp)
		(setq best x)))))
	  

(defun mapcanlist (fn flist &rest args)
"runs fn with the first argument iterating over flist, the rest of the
arguments taken from args. fn must be a function that returns lists.
The resulting lists are nconc'ed and returned. "
 (mapcan #'(lambda (x)
	      (apply fn (cons x args)))
	 flist))

(defun mapcarlist (fn flist &rest args)
"runs fn with the first argument iterating over flist, the rest of the
arguments taken from args. Returns a list of result values."
 (mapcar #'(lambda (x)
	      (apply fn (cons x args)))
	 flist))

(defun update-alist (key datum alist)
  " No one calls this function
Returns an assoc-list that contains (key  datum)"
(if (assoc key alist)
    ;update to new value
    (mapcar #'(lambda (x)
		(if (eq (car x) key)
		    (list key datum)
		    x))
	    alist)
        ;else 
    (cons (cons key datum) alist)))

(defun insert-alist (key datum alist)
"Adds datum to the list of elements associated with key"
(if (assoc key alist)
    ;update to new value
    (mapcar #'(lambda (x)
		(if (and (eq (car x) key)
			 (not (member datum (cdr x) :test #'equal)))
		    (cons key (cons datum (cdr x)))
		    x))
	    alist)
        ;else 
    (cons (list key datum) alist)))

(defun remove-alist (key datum alist)
  "No one calls this function.
Removes datum from the list of elements associated with key"
  (mapcan #'(lambda (x)
	       (if (eq (car x) key)
		   (let ((newlist (remove datum (cdr x) :test #'equal)))
		     (if (null newlist) nil (list (cons key newlist))))
		 (list x)))
	  alist))
 

(defun remap-variable (var alist)
  (do
      (
       (newval (cdr (assoc var alist))(cdr (assoc var alist)))
       )
      ((null newval) var)
    (setq var newval)))