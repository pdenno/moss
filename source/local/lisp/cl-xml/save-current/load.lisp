;;; -*- Mode: lisp; Syntax: ansi-common-lisp; Base: 10; Package: cl-user; -*-

(in-package :CL-USER)

;;; load configuration without CL-HTTP and with name symbols:

#+(AND LispWorks Linux)(setf *load-binary-pathname-types* '(ufasl)) ;<--------- 5.0

#+CL-HTTP
(cerror "continue load."
        "this is intended to load a configuration without CL-HTTP, yet CL-HTTP is present.")

(load (merge-pathnames (make-pathname :name "define-system" :directory '(:relative "library"))
                       *load-pathname*))

(register-system-definition :xparser (merge-pathnames (make-pathname :name "sysdcl") *load-pathname*))


(pushnew :xml-symbols *features*)
(setf *features* (remove :nameset-tokenizer *features*))
(execute-system-operations :xparser '(:compile :load))
;(execute-system-operations :xpath '(:compile :load)) ;pod added

(format *trace-output* "~%cl xml loaded:~%~s" *features*)

;(execute-system-operations :xtests '( :load))

:EOF
