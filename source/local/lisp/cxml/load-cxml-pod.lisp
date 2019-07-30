(in-package :cl-user)

;;; To use:
;;; (1) (cd "/local/lisp/cxml")
;;; (2) (load "load-cxml-pod")
;;; (3) At stack overflow run this:
;;;     (big-stack (load (compile-file "/local/lisp/cxml/cxml-patch-357/xml/xml-name-rune-p.lisp")))

;;; (cxml:parse-file "/home/pdenno/bbig.xml" (dom:make-dom-builder))

(load "/local/lisp/cxml/utils.ufsl")
(load "/local/lisp/asdf/asdf.ufsl"))
(cd "/local/lisp/puri/current/")
(asdf:operate 'asdf:load-op :puri)
(cd "/local/lisp/cxml/current/")
(asdf:operate 'asdf:load-op :cxml)


