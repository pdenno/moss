
;;; Copyright (c) 2006, Peter Denno.  All rights reserved.

;;; Redistribution and use in source and binary forms, with or without
;;; modification, are permitted provided that the following conditions
;;; are met:

;;;   * Redistributions of source code must retain the above copyright
;;;     notice, this list of conditions and the following disclaimer.

;;;   * Redistributions in binary form must reproduce the above
;;;     copyright notice, this list of conditions and the following
;;;     disclaimer in the documentation and/or other materials
;;;     provided with the distribution.

;;; THIS SOFTWARE IS PROVIDED BY THE AUTHOR 'AS IS' AND ANY EXPRESSED
;;; OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
;;; WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
;;; ARE DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
;;; DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
;;; DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE
;;; GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
;;; INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
;;; WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
;;; NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
;;; SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

;;; Purpose: Read "Trade and Transport Status Codes" CEFACT Rec 24, CEFACT/IGC/2004/IC006
;;;          and the code classification ("menu") that I defined on it. 

(in-package :readers)

(defparameter *presentation-order* 0 "Precedence order in which items should be displayed")

(defun read-status-codes ()
  (read-status-codes-menu)
  (read-status-codes-numeric))

(defun read-status-codes-menu ()
  (setf *presentation-order* 0)
  (with-open-file (stream #P"moss:data;status-codes-menu.txt")
    (let ((class-at-level (make-array 9)))
      (setf (aref class-at-level 0) 'status-code)
      (loop for line = (read-line stream nil :eof)
	    until (eql line :eof)
	    unless (or (moss-scan "^\\s*;" line) (moss-scan "^\\s*$" line)) do 
	    (incf *presentation-order*)
	    (vbind (class-name+ instances)
	     (moss-scan-to-strings "^([^0-9]+)([0-9,\\,\\s]*)$" line)
	     (vbind (level class-name)
		(moss-scan-to-strings "^\\s*(\\-*)([a-z,A-Z,\\s\\,(,\\),\\/]+)" class-name+)
		(let ((class-name (intern (substitute #\- #\Space (trim class-name)))))
		  (setf (aref class-at-level (1+ (length level))) class-name)
		  (trie-add `(status-code-superclass ,(aref class-at-level (length level)) ,class-name))
		  (trie-add `(status-code-p-order ,class-name ,(incf *presentation-order*)))
		  (loop for instance in (mapcar #'read-from-string (split instances #\,)) do
			(trie-add `(status-code-instance ,class-name (code-val ,instance)))
			(trie-add `(status-code-p-order (,class-name (code-val ,instance)) 
							,(incf *presentation-order*)))))))))))

(defun read-status-codes-numeric ()
  (with-open-file (stream #P"moss:data;status-codes-numeric.txt")
      (loop for line = (read-line stream nil :eof)
	    until (eql line :eof)
	    when (moss-scan "^[0-9]+" line) do 
	    (vbind (cval name)
	       (moss-scan-to-strings "^([0-9]+)\\s+(.+)$" line)
	       (let ((code-val (read-from-string cval)))
		 (trie-add `(status-code.name ,code-val ,(trim name)))
		 (trie-add `(status-code.desc ,code-val ,(trim (read-line stream nil "")))))))))
		  
						   
		
	  
	  

