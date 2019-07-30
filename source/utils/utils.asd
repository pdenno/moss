;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :utils
  :depends-on (:pod-utils :html-utils :xml-utils :cl-ppcre)
  :components 
  ((:file "project-utils")))














