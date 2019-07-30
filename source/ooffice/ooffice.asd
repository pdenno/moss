;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :ooffice
  :depends-on (:pod-utils :utils :trie :essential-models)
  :serial t
  :components 
  #-moss.exe
  ((:file "packages")
   #+lispworks(:file "uml-to-odt")
   #+nil(:file "xml-printer")
   ))












