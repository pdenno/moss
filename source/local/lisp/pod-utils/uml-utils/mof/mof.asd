;;; -*- Mode: Lisp; -*-

(in-package :user-system)

(defsystem :mof
  :depends-on (:pod-utils 
	       :parsing-utils
	       :xml-utils
	       :html-utils
	       :trie
	       #+iface-http :cl-who
	       #+iface-http :hunchentoot
	       #:closer-mop)

  :serial t
  :components
  ((:file "package")
   (:file "model")
   (:file "mof")
   (:file "mof-types")
   (:module :essential-models)
   (:file "conditions")
   (:file "validate")          ; stuff used in xxx-constraints.lisp
   (:file "ppclos")            ; write MOF/MOP lisp forms from tries: def-mm-class, defmethod ocl-constraints, etc.
  ;(:file "cmof2clos")         ; read CMOF to tries. Thus not usually loaded.
   (:file "uml2clos")          ; read uml class diagram info to MOF/MOP tries.
  ;(:file "uml12clos")         ; read uml class diagram XMI 1.1 info to MOF/MOP tries. (for MEXICO).
   (:file "instance-reader")   ; reading XMI 2.1, create instances based on a MOF/MOP model.
   (:file "m1-writer")         ; write instances based on a MOF/MOP model to XMI2.1 (not well tested).
  ;(:file "profile-reader")    ; read profiles to tries. Not yet migrated to mof:model architecture
  ;(:file "resource-models")   ; read profiles, like the UML Standard profile
   ))










