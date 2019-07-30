
(in-package :cl-user)

;;; To use:
;;; (1) (cd "/local/lisp/cxml")
;;; (2) (load "load-cxml-pod")
;;; (3) At stack overflow run this:
;;;     (big-stack (load (compile-file "/local/lisp/cxml/cxml-patch-357/xml/xml-name-rune-p.lisp")))

(load (compile-file "/local/lisp/cxml/utils.lisp"))

(load (compile-file "/local/lisp/asdf/asdf.lisp"))

(cd "/local/lisp/puri/current/")

(asdf:operate 'asdf:load-op :puri)

(cd "/local/lisp/cxml/current/")

(asdf:operate 'asdf:load-op :cxml)


