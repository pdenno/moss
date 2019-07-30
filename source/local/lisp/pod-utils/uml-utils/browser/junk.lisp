
(in-package :cl-user)

(defun hello ()
  (setf *zippy* 'hello))

(defun compile-me (arg)
  (etypecase arg 
    (style-warning 'hello)))