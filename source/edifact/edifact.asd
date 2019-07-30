
;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :edifact
  :depends-on (:pod-utils :parsing-utils :views :essential-models :readers)
  :serial t
  :components
  ((:file "packages")
   (:file "reader")
   (:file "conditions")
   (:file "parser")
   (:file "post-process")))











