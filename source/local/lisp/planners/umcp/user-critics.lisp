;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- user-critics.lisp
;;; Created by Kutluhan Erol 7/6/95

;;;; Module User Critics 
;;;; This module contains the domain-specific critics function
;;;;
;;;; The CRITICS function should take a task-network as an argument and
;;;; return a list of task-networks. Task-networks returned should be
;;;; different objects.

(in-package "UMCP")

(defun critics (tn)
"Default Domain-dependent, user-specified critics function.
 Returns a set of task-networks, by default containing only tn"
  (list (copy-tnet tn)))    
  

