;;; -*- Mode: common-lisp -*-

;;; sbcl.lisp --
;;; SBCL implementation dependencies.

;;; Copyright (c) 2000-2004 Marco Antoniotti, all rights reserved.
;;; This software is released under the terms of the GNU Lesser General
;;; Public License (LGPL, see file COPYING for details).

(in-package "CL.ENV")

;;; Directory utilities

(defmethod current-directory-pathname ((cl-implementation cl.env:sbcl))
  ; pod (pathname (ext:default-directory))
  (namestring *default-pathname-defaults*))

(defmethod change-current-directory ((cl-implementation cl.env:sbcl)
				     (new-dir string))
  (change-current-directory cl-implementation
			    (parse-namestring new-dir)))


(defmethod change-current-directory ((cl-implementation cl.env:sbcl)
				     (new-dir pathname))
  (setf *default-pathname-defaults* (truename (merge-pathnames new-dir)))
  (namestring *default-pathname-defaults*)) ; pod from slime/swank-backend.lisp

; pod old  (pathname (setf (ext:default-directory) new-dir)


;;; end of file -- sbcl.lisp --
