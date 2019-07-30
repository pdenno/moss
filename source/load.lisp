;;; -*- Mode: Lisp; -*-
;;;
;;; Author: Peter Denno, National Institute of Standards and Technology 
;;;         peter.denno@nist.gov
;;;
;;; Development of this software was funded by the United States Government,
;;; and is not subject to copyright.

;;;
;;; Peter Denno
;;;  Date: 2006-02-20
;;;
(in-package :cl-user)

(pushnew :moss *features*)
(pushnew :pilot *features*)
(pushnew :iface-http *features*)
#+sbcl(pushnew :hunchentoot-no-ssl *features*)

(let ((path (truename ".")))
  (setf (logical-pathname-translations "moss")
	`(("root;*.*.*"
	   ,(make-pathname
	     :name :wild :type :wild :version :wild
	     :defaults path))
	  ("**;*.*.*"
	   ,(merge-pathnames
	     (make-pathname
	      :directory '(:relative :wild-inferiors)
	      :name :wild :type :wild :version :wild
	      :defaults path)
	     path)))))

(let ((path #P"/local/lisp/"))
  (setf (logical-pathname-translations "lisplib")
	`(("root;*.*.*"
	   ,(make-pathname
	     :name :wild :type :wild :version :wild
	     :defaults path))
	  ("**;*.*.*"
	   ,(merge-pathnames
	     (make-pathname
	      :directory '(:relative :wild-inferiors)
	      :name :wild :type :wild :version :wild
	      :defaults path)
	     path)))))

#+SBCL
(progn
  (setf *compile-verbose* nil)
  (setf *compile-print* nil)
  #-asdf (require :asdf))

(defparameter *load-source-pathname-types* '("lisp" nil))
(defparameter *load-binary-pathname-types* 
  #+ANSI-CL `(,(pathname-type (compile-file-pathname "foo.lisp")))
  #-(or ANSI-CL)
  (error "Can't find binary file type for ~A" (lisp-implementation-type)))

#-SBCL
(progn
  (ensure-directories-exist "moss:binary;asdf;")
  (let ((apath (make-pathname :type (car *load-binary-pathname-types*)
                              :defaults (translate-logical-pathname
                                         "moss:binary;asdf;asdf"))))
    (unless (probe-file apath)
      (compile-file "moss:asdf;asdf" :output-file apath))
    (load apath)))

;;;======================================================
;;; Application-specific stuff
;;;======================================================
#+:sbcl(load "lisplib:closer;current;pcl;closer-mop-packages.lisp")
#+:lispworks(load "lisplib:closer;current;lispworks;closer-mop-packages.lisp")

;;; Load package files....
(load "lisplib:rfc2388;current;packages.lisp")
(load "lisplib:url-rewrite;current;packages.lisp")
(load "lisplib:cl-who;current;packages.lisp")
(load "lisplib:cl-ppcre;current;packages.lisp")
(load "lisplib:trivial-gray-streams;current;trivial-gray-streams.asd")  ;defines trivial-gray-streams-system package
(load "lisplib:trivial-gray-streams;current;package.lisp")
(load "lisplib:flexi-streams;current;packages.lisp")
(load "lisplib:cl-fad;current;packages.lisp")
(load "lisplib:chunga;current;packages.lisp")
(load "lisplib:hunchentoot;current;hunchentoot.asd")
(load "lisplib:hunchentoot;current;packages.lisp")
(load "lisplib:pod-utils;packages.lisp")
(load "lisplib:pod-utils;trie;package.lisp")
(load "lisplib:pod-utils;uml-utils;ocl;package.lisp")
(load "lisplib:pod-utils;uml-utils;mof;package.lisp")
(load "lisplib:pod-utils;uml-utils;browser;packages.lisp")
(load "lisplib:pod-utils;uml-utils;models;packages.lisp")

(load "moss:readers;package.lisp")
(load "moss:qvt;package.lisp")
(load "moss:views;package.lisp")
(load "moss:edir;packages.lisp")
(load "moss:edocs;packages.lisp")
;(load "moss:ooffice;packages.lisp")

(setf pod-utils:*application-url-prefix* "/moss")

(defpackage :user-system
  (:use :cl :asdf :pod-utils))

(in-package :user-system)

(defparameter *moss-registry*
  (list #P"moss:"
	#P"moss:readers;"
	#P"moss:views;"
	#P"moss:utils;"
	#P"moss:qvt;"
	#P"moss:edir;"
	#P"moss:edocs;"
	#P"moss:ooffice;"
        #P"lisplib:pod-utils;"
	#P"lisplib:pod-utils;trie;"
	#P"lisplib:pod-utils;xml-utils;"
	#P"lisplib:pod-utils;html-utils;"
	#P"lisplib:pod-utils;parsing-utils;"
	#P"lisplib:pod-utils;uml-utils;"
	#P"lisplib:pod-utils;uml-utils;mof;"
	#P"lisplib:pod-utils;uml-utils;ocl;"
	#P"lisplib:pod-utils;uml-utils;models;"
	#P"lisplib:pod-utils;uml-utils;browser;"
	#P"lisplib:md5;current;"
	#P"lisplib:closer;current;"
	#P"lisplib:trivial-gray-streams;current;" 
	#P"lisplib:flexi-streams;current;" 
	#P"lisplib:cl-fad;current;"
	#P"lisplib:chunga;current;" 
	#P"lisplib:hunchentoot;current;" 
	#P"lisplib:cl-base64;current;"
	#P"lisplib:rfc2388;current;"
	#P"lisplib:cl-ppcre;current;"
	#P"lisplib:url-rewrite;current;"
	#P"lisplib:cl-who;current;"
	#P"lisplib:html-template;current;"))

(let ((asdf:*central-registry* *moss-registry*))
  #+lispworks(asdf:oos 'asdf:load-op :hunchentoot)
  (asdf:oos 'asdf:load-op :moss))

(unless (member :moss.exe *features*) ; Avoid doing this while delivering.
  (views:moss-start))


