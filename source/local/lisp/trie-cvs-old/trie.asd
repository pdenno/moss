;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :trie
  :serial t
  :depends-on (:utils)
  :components
  ((:file "trie-utils")
   (:file "trie")
   #+nil (:file "test-trie"))) ; suo...






