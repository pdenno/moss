;;; -*- Mode: Lisp; Syntax: ANSI-Common-Lisp; Package: Engine; -*-

;;; Copyright (c) 2004 Peter Denno
;;;
;;; Permission is hereby granted, free of charge, to any person
;;; obtaining a copy of this software and associated documentation
;;; files (the "Software"), to deal in the Software without restriction,
;;; including without limitation the rights to use, copy, modify,
;;; merge, publish, distribute, sublicense, and/or sell copies of the
;;; Software, and to permit persons to whom the Software is furnished
;;; to do so, subject to the following conditions:
;;;
;;; The above copyright notice and this permission notice shall be
;;; included in all copies or substantial portions of the Software.
;;;
;;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
;;; EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
;;; MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
;;; IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR
;;; ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF
;;; CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
;;; WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
;;;-----------------------------------------------------------------------

;;;
;;; Peter Denno
;;;  Date: 2004-10-06 


(in-package :trie)

(defstruct (clause (:print-function print-clause))
  val     ; the actual lisp list representing the clause
  weight  ; symbol count
  index   ; unique identifier
  line)   ; its formula index (line in file at which the formula was written). 

(defun print-clause (object stream depth)
  (declare (ignore depth))
  (format stream "[~{~A~^ ~}]" (clause-val object)))

(defvar *clause-index* 0 "Provides a unique clause index.")

(defmacro new-clause (&rest args)
  `(make-clause ,@args :index (incf *clause-index*)))

