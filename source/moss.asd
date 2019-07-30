;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :moss
  :depends-on (:hunchentoot :trie :readers :views :uml-utils #-moss.exe :qvt :edir :edocs #-moss.exe :ooffice) 
  :components 
  (#|(:system :readers)
     (:system :views)|#))

















