;;; -*- Mode: Lisp; -*-

;;; Purpose: Utilities for the reasoning engine.
;;; Date: 2004-08-27
;;; Copyright 2004, Peter Denno

(in-package :trie)

(declaim (inline poslit-p neglit-p))
(defun poslit-p (literal) (not (not-p literal)))
(defun neglit-p (literal) (not-p literal))
(defun unit-clause-p (clause) (not (second clause)))
  
(declaim (inline predicate))
(defun predicate (relation) (first relation))
  
(defun literal-mvb (literal)
  "Returns values (the literal's predicate,  T if it is positive)."
  (if (neglit-p literal) (values (caadr literal) nil)
    (values (car literal) t)))

(defmacro with-literal ((pred pol) lit &body body)
  "Macro for getting the predicate and polarity of a literal"
  (with-gensyms (litval) 
    `(let ((,litval ,lit))            
       (multiple-value-bind (,pred ,pol) 
           (progn (if (neglit-p ,litval)
                      (values (caadr ,litval) nil)
                    (values (car ,litval) t)))
     ,@body))))

(eval-when (:compile-toplevel :load-toplevel)
  (defstruct trie
    (value nil :type list) 
    (clauses nil :type list)
    (arcs nil :type (or list hash-table))))

(defconstant +free-tries+ (pod::new-reslist 10000 :element-type 'trie :stock-fn #'make-trie :resize 1000))
(defconstant +using-tries+ (pod::new-reslist 10000 :element-type 'trie :resize 5000))
(defconstant +trie-hts+ (pod::new-reslist 50 :element-type 'hash-table :stock-fn #'make-hash-table :resize 50))


  





