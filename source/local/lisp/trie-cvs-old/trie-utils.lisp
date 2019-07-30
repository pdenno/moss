;;; -*- Mode: Lisp; -*-

;;; Purpose: Utilities for the reasoning engine.
;;; Date: 2004-08-27
;;; Copyright 2004, Peter Denno

(in-package :trie)

(eval-when (:compile-toplevel :load-toplevel)
  (defstruct trie
    (value nil :type list) 
    (clauses nil :type list)
    (arcs nil :type (or list hash-table))))

(defconstant +free-tries+ (pod::new-reslist 10000 :element-type 'trie :stock-fn #'make-trie :resize 1000))
(defconstant +using-tries+ (pod::new-reslist 10000 :element-type 'trie :resize 5000))
(defconstant +trie-hts+ (pod::new-reslist 50 :element-type 'hash-table :stock-fn #'make-hash-table :resize 50))


  





