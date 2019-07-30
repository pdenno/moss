;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :qvt
  :depends-on (:pod-utils :uml-utils :parsing-utils :essential-models)
  :serial t
  :components
  ((:file "package")
   (:file "utils")
   (:file "reader")
   (:file "conditions")  
   (:file "parser")
   (:file "0parser")
   (:file "generate")
   (:file "engine")))












