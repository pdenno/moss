;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :edocs
  :depends-on (:pod-utils :xml-utils :readers)
  :components 
  ((:file "packages")
   (:file "gen-edocs")))













