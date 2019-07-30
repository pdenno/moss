;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :readers
  :depends-on (:pod-utils :utils :trie :essential-models)
  :serial t
  :components 
  ((:file "wco2-reader")
   (:file "edifact-reader")
   #-moss.exe(:file "x12-reader")
   (:file "untded-reader")
   (:file "status-code-reader")
   (:file "moss-bp-reader")
   (:file "mig-reader")
;   (:file "example-xml")
   #+nil(:file "mmm2mig"))) ; ifdef might be temporary.
;   #-moss.exe(:file "mmm2mig"))) ; ifdef might be temporary.













