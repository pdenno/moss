;;; -*- Mode: Lisp; Syntax: ANSI-Common-Lisp; -*-

(in-package :user-system)

(defsystem :views
    :serial t
    :depends-on (:cl-ppcre
		 :pod-utils 
		 :html-utils
		 :mof-browser
		 :utils 
		 :trie 
		 :essential-models)
    :components
    ((:file "package")
     (:file "dispatch")
     (:file "homepage")
     (:file "tools-homepage")
     (:file "wco-view")
     (:file "edi-view")
     #-moss.exe(:file "x12-view")
     (:file "untded-view")
     (:file "moss-views")
     (:file "cf-view")
     (:file "status-code-view")
     (:file "search")
     #+lispworks(:file "svn")
     #-moss.exe(:file "developers")
     (:file "cl-xml-adds")
     (:file "conform-testing")
     (:file "dm-view")))





