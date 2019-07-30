

(in-package :cl-user)

;;; Most things exported are the 'atoms' of trie queries, for use in the views package.

(defpackage :ooffice
  (:use :cl :pod-utils :trie)
  (:export 
   #:write-model
   #:update-text))