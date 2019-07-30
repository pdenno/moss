
(in-package :EDIR)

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

(defparameter *X12-READTABLE* (copy-readtable))
(defparameter *X12-PKG* (find-package :edir))

;;;
;;; Purpose: Read from a stream containing ISO 9735-1 syntax data; create tokens.
;;; Limitations: Written to use the default service characters. These are:
;;;    : - compound data element separator -- for the DEs of a composite.
;;;    * - data element separator -- used for stand-alone and composites
;;;    ^ - segment terminator
;;;    ? - release character.  


;;; Read data content, mindful of the release character. 
(defun X12-DATA (stream char)
  (with-output-to-string (s)
    (let ((released-p (eql char #\?)))
      (unless released-p (write-char char s))
      (loop for peek = (peek-char nil stream nil :eof)
	    when (and released-p (eql peek :eof)) do (error "End of file while reading release character.")
	    when (eql peek :eof) return nil 
	    when (and (not released-p) (member peek '(#\: #\* #\^ #\Newline) :test #'char=)) return nil
	    do 
	    (cond (released-p (write-char (read-char stream) s) (setf released-p nil))
		  ((eql peek #\?) (setq released-p t) (read-char stream)) ; throw away
		  (t (write-char (read-char stream) s)))))))

;(defun X12-NEWLINE (stream char)
;  (declare (ignore char stream))
;  (values))

(defun X12-COMPOUND-SEP (stream char)
  (declare (ignore char stream))
  :cp-sep)

(defun X12-DATA-ELEM-SEP (stream char)
  (declare (ignore char stream))
  :de-sep)

(defun X12-REPETITION-SEP (stream char)
  (declare (ignore char stream))
  :rp-sep)

(defun X12-SEGMENT-TERMINATOR (stream char)
  (declare (ignore char stream))
  (incf *line-number*)
  :seg-term)

;; Modify the characters
(let ((*readtable* *x12-readtable*))

  ;; Some of these will be reset, below.
  (loop for i from 0 to 255   ; 32 to 126 are typical
	for ch = (code-char i)
	do (set-macro-character ch #'x12-data))

;;;    : - compound data element separator -- for the DEs of a composite.
;;;    * - data element separator -- used for stand-alone and composites
;;;    #/Newline - segment terminator
;;;    ^ - repetition separator

  (set-macro-character #\: #'x12-compound-sep)
  (set-macro-character #\* #'x12-data-elem-sep)
;  (set-macro-character #\^ #'x12-segment-terminator)
;  (set-macro-character #\Newline #'x12-newline)
  (set-macro-character #\Newline #'x12-segment-terminator)
)


(defun x12-read (&rest args)
  (let ((*package* *x12-pkg*)
        (*readtable* *x12-readtable*))
    (let ((result (apply #'read args))
	  (stream (car args)))
      (with-slots (recent-token-positions) *token-stream*
	(setf (gethash (string result) recent-token-positions)
	      (file-position stream)))
      result)))
  
(defun x12-read-from-string (string &rest args)
  (let ((*package* *x12-pkg*)
	(*readtable* *x12-readtable*))
    (apply #'read-from-string string args)))



