
;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :edir ; EDI reader
  :depends-on (:pod-utils :parsing-utils :views :essential-models :readers)
  :serial t
  :components
  ((:file "packages")
   (:file "edifact-reader")
   (:file "mm")
   (:file "conditions")
   (:file "edifact-parser")
   (:file "x12-reader")
   (:file "x12-parser")
   (:file "post-process")))











