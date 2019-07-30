
(in-package :qvt)

(define-condition qvt-error (error) ())

;;; ==================
;;; QVT Parse Errors
;;; ==================
(define-condition qvt-parse-error (qvt-error)
  ((tag :initarg :tag :initform nil)
   (expected :initarg :expected)
   (actual :initarg :actual))
  (:report 
   (lambda (err stream)
     (with-slots (tag expected actual) err
       (format stream "Line ~A: In ~A : expected ~A, got '~A'"
	       *line-number*
	       (or tag (car *tags-trace*))
	       (if (stringp expected) expected (format nil "'~A'" expected))
	       actual)
       (format stream "<br/>Parse Stack:<ul>~{~%<li>~A</li>~}</ul>" *tags-trace*)))))
