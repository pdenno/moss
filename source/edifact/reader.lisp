
(in-package :EDIFACTP)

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

(defparameter *EDIFACT-READTABLE* (copy-readtable))
(defparameter *EDIFACT-PKG* (find-package :edifact))

;;;
;;; Purpose: Read from a stream containing ISO 9735-1 syntax data; create tokens.
;;; Limitations: Written to use the default service characters. These are:
;;;    : - compound data element separator -- for the DEs of a composite.
;;;    + - data element separator -- used for stand-alone and composites
;;;    ' - segment terminator
;;;    * - repetition separator
;;;    ? - release character.  

(defvar *compound-de-sep* #\:)
(defvar *data-element-sep* #\+)
(defvar *segment-terminator* #\')
(defvar *repetition-sep* #\*)
(defvar *release-char* #\?)

;;; Read data content, mindful of the release character. 
(defun EDIFACT-DATA (stream char)
  (with-output-to-string (s)
    (let ((released-p (eql char #\?)))
      (unless released-p (write-char char s))
      (loop for peek = (peek-char nil stream nil :eof)
	    when (and released-p (eql peek :eof)) do (error "End of file while reading release character.")
	    when (eql peek :eof) return nil 
	    when (and (not released-p) (member peek '(#\: #\+ #\* #\') :test #'char=)) return nil
	    do 
	    (cond (released-p (write-char (read-char stream) s) (setf released-p nil))
		  ((eql peek #\?) (setq released-p t) (read-char stream)) ; throw away
		  (t (write-char (read-char stream) s)))))))

(defun EDIFACT-NEWLINE (stream char)
  (declare (ignore char stream))
  (values))

(defun EDIFACT-COMPOUND-SEP (stream char)
  (declare (ignore char stream))
  :cp-sep)

(defun EDIFACT-DATA-ELEM-SEP (stream char)
  (declare (ignore char stream))
  :de-sep)

(defun EDIFACT-REPETITION-SEP (stream char)
  (declare (ignore char stream))
  :rp-sep)

(defun EDIFACT-SEGMENT-TERMINATOR (stream char)
  (declare (ignore char stream))
  (incf *line-number*)
  :seg-term)

;; Modify the characters
(let ((*readtable* *edifact-readtable*))

  ;; Some of these will be reset, below.
  (loop for i from 0 to 255   ; 32 to 126 are typical
	for ch = (code-char i)
	do (set-macro-character ch #'edifact-data))

;;;    : - compound data element separator -- for the DEs of a composite.
;;;    + - data element separator -- used for stand-alone and composites
;;;    ' - segment terminator
;;;    * - repetition separator

  (set-macro-character #\: #'edifact-compound-sep)
  (set-macro-character #\+ #'edifact-data-elem-sep)
  (set-macro-character #\* #'edifact-repetition-sep)
  (set-macro-character #\' #'edifact-segment-terminator)
  (set-macro-character #\Newline #'edifact-newline)
)


(defun edifact-read (&rest args)
  (let ((*package* *edifact-pkg*)
        (*readtable* *edifact-readtable*))
    (let ((result (apply #'read args))
	  (stream (car args)))
      (with-slots (recent-token-positions) *token-stream*
	(setf (gethash (string result) recent-token-positions)
	      (file-position stream)))
      result)))
  
(defun edifact-read-from-string (string &rest args)
  (let ((*package* *edifact-pkg*)
	(*readtable* *edifact-readtable*))
    (apply #'read-from-string string args)))



