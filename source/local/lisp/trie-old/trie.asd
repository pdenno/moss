;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :trie
  :serial t
  :depends-on (:utils)
  :components
  ((:file "trie-utils")
   (:file "uno-utils")
   (:file "trie")
   (:file "test-trie")
   (:file "unify")))





