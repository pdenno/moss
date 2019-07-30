;;; -*- Mode: Lisp; Syntax: ANSI-Common-Lisp; Package: CL-USER; Base: 10 -*-
;;;
;;; Author: Peter Denno, National Institute of Standards and Technology 
;;;         peter.denno@nist.gov
;;;
;;; Development of this software was funded by the United States Government,
;;; and is not subject to copyright.

;;;
;;; Peter Denno
;;;  Date: 2002-08-09
;;;
(in-package :cl-user)

;;;--------------- Pathnames --------------------------
;; Load development logical host "xml". 
;; cl-xml.hst should be the only file you need to modify to make cl-xml.
;; See instructions in that file.
(load "cl-xml.hst")

;;;--------------- Suffixes --------------------------
#+CMU(defparameter *load-source-pathname-types* nil)
#+CMU(defparameter *load-binary-pathname-types* nil)
(setq *load-source-pathname-types* '("lisp" nil))
(setq *load-binary-pathname-types* 
      #+Allegro   '("fasl")
      #+CMU       '("x86f")
      #+CLisp     `(,(pathname-type (first custom:*compiled-file-types*)))
      #+LispWorks `(,sys:*binary-file-type*))

(ensure-directories-exist "xml:bin;")
(ensure-directories-exist "xml:bin;defsys;")
(unless (find :mk-defsystem *features*)
  (unless (probe-file (format nil "xml:bin;defsys;defsystem.~A" (car *load-binary-pathname-types*)))
    (compile-file "xml:defsys;defsystem" :output-file "xml:bin;defsys;defsystem")
    (load "xml:bin;defsys;defsystem")))

;;; Load system definitions
(load "xml:cl-xml.system")

#+:LispWorks(require "comm")

;;; load package files 
(load "bnfp:atn-parser;code;atn-package.lisp")
(load "xml:code;base;package.lisp")
(load "xml:code;xhtml;package.lisp")
(load "xml:define-system.lisp") ; use original conditional-compile in xml-parser

;;; POD !
#+:CMU(load "xml:validate-classes-fix.lisp") ; now in image...

;;; POD - my debugging stuff. If you are not me, you can remove this. 
(load "/home/pdenno/lisp/utils.lisp")
(use-package :utils (find-package :xqdm))
(use-package :utils (find-package :xmlp))
(use-package :utils (find-package :xq))
(use-package :utils (find-package :xql))
(use-package :utils (find-package :bnfp))
(use-package :utils (find-package :xml-utils))

(setf bnf-parser::*atn-trace* t)

(defun compile-it ()
  (mk:compile-system "cl-xml")
  ;; Next two files cannot be compiled including :byte-compile and (optimize (speed 0) (safety 3)).
  #+:CMU(load "xml:cmu-compat-post.lisp")
  #+:CMU(load "xml:code;atn-lib;xml-grammar.lisp"))

(defun doit ()
  (xml-parser:document-parser "/home/pdenno/expresso/servers/syseng/code-fragments/spreadsheet/content.xml"))

#|
(defun doit ()
  (xml-parser:document-parser "<?xml version='1.0' encoding='UTF-8' ?>
<library>
  <!-- the isbn could have been an element -->
  <book isbn='0-312-85172-3'>
    <title>Aristoi</title>
    <author>Walter Jon Williams</author>
  </book>
  <book isbn='0-812-51349-5'>
    <title>Enders Game</title>
    <author>Orson Scott Card</author>
 </book>
</library>"))
|#

;(ext:save-lisp "/usr/local/lisp/bin/clxml-2002-09-17.core")

