;;; -*- Mode: Lisp -*-

;;; unification.asd --
;;; ASDF system file.

(asdf:defsystem unification
		:author "Marco Antoniotti"
		:serial t
		:components ((:file "unification-package")
			     (:file "variables")
			     (:file "substitutions")
			     (:file "lambda-list-parsing")
			     (:file "templates-hierarchy")
			     (:file "unifier")
			     (:file "match-block")))

;;; end of file -- unification.asd --
