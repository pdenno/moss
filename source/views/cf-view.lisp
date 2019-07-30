;;; Copyright (c) 2007, Peter Denno.  All rights reserved.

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

(in-package :views)

;;; /moss/moss-views/cf-view
(defun moss-cf-view ()
  "Toplevel html page generation for the Current/Future State Matrices."
  (app-page-wrapper (:menu (sidebox-menu '(:root :moss-views :moss-cf))
		      :view "Current/Future State Matrix")
    (:h1 "MOSS Current / Future State Matrices")
    "Each MOSS Current / Future State Matrix describes the 
     current and future state messaging responsibilities of one party, and provides
     links to describe MOSS recommended message information content."(:p)
     (:strong 
      (fmt 
       "Currently, MOSS message structures are only defined for the messages ~{~A~^, ~}. 
        Links to other message here reference the corresponding EDIFACT message."
       (loop for key being the hash-key of readers:*container-plans* collect key)))
      (:p)
     (with-trie-db (:bp)
       (loop for actor in (sort (mapcar #'second (trie-query-all `(bp-actor ?x)))
				#'< :key #'readers::bp-actor-order)
	     for html = ""
	     do (strcat html "<br/><br/>" (cf-matrix actor))
	     finally (return html)))))

(defparameter *cf-colors*
  '((c-dark . "#FFF159")
    (c-emp . "#FDFDA2")
    (c-cell . "#FDFDD8")
    (f-dark . "#09CCFF")
    (f-emp . "#95EAFF")
    (f-cell . "#E4FAFF")
    (hilite-diff . "#FFCECE")))

(defun cf-matrix (actor)
  "Generates html for one Current/Future State Matrix (for ACTOR)."
  (flet ((clr (key) (cdr (assoc key *cf-colors*))))
    (with-html-output (*standard-output*)
      (htm
       (:h2 (str (format nil "~A Messaging Responsibilities" 
			 (string-capitalize (substitute #\Space #\- (subseq (string actor) 3))))))
       (:table :border 1 :cellpadding 2 :cellspacing 0
        (str (cf-matrix-header))
	(str (cf-matrix-rows actor)))))))


; (BP-ACTION BP-RECEIVES-PAPER BP-3PL BP-CURRENT "Invoice" 3)
;;; The 'key' of a cell is (actor,action,state,row).
;;; That is                (<table>,<column-1><column-2>,<row>)
(defun cf-matrix-rows (actor)
  "Create all the 'data' rows of the table for the argument ACTOR"
  (let ((stream (make-string-output-stream)))
    (loop for row from 1 to (apply #'max (mapcar #'sixth 
						 (trie-query-all 
						  `(bp-action ?act ,actor ?c/f ?msg ?row))))
	  do
	  (princ "<tr>" stream)
	  (loop for state in '(bp-current bp-future) do
	    (loop for act in '(bp-receives-edi bp-creates-edi bp-receives-paper 
			       bp-creates-paper bp-creates-track) 
		  for color = (bg-color actor act state row) 
		  unless (and (eql act 'bp-creates-track) (eql state 'bp-current)) do
		  (with-html-output (stream)
		   (htm (:td :bgcolor color
			     (str (format nil "~{~A~^, ~}" 
					  (mapcar #'(lambda (x) (bp-element2html x state))
						  (mapcar #'fifth
							  (trie-query-all 
							   `(bp-action ,act ,actor ,state ?msg ,row)))))))))))
	  (princ "</tr>" stream)
	  finally (return (get-output-stream-string stream)))))

(defun bp-element2html (elem state)
  "Some cell values should point to messages, others are just text,
   some have a pesky 'x12-' in front of them. This cleans them up.
   ELEM is a string, state is either bp-future or bp-current."
  (declare (ignore state)) ; POD don't have future state messages yet.
  (if (or (null elem) (numberp elem))
      elem
      (let ((str (string elem)))
	(cond ((< (length str) 4) elem)
	      ((string-equal "X12-" (subseq (string elem) 0 4))
	       (subseq (string elem) 4))
	      ((trie-query `(edifact-msg ,elem))
	       (url-edifact-msg elem :override-with-moss t))
	      (t elem)))))

(defun bg-color (actor act state row)
  "Return the appropriate color value for the argument situation."
  (flet ((clr (key) (cdr (assoc key *cf-colors*))))
    (cond ((eql act 'bp-creates-track) (clr 'f-cell))
	  ((set-difference
	    (mapcar #'fifth (trie-query-all `(bp-action ,act ,actor bp-current ?msg ,row)))
	    (mapcar #'fifth (trie-query-all `(bp-action ,act ,actor bp-future  ?msg ,row)))
	    :test #'equal)
	   (clr 'hilite-diff))
	   ((eql state 'bp-current) (clr 'c-cell))
	   (t (clr 'f-cell)))))

(defun cf-matrix-header ()
  "Generates header  for one Current/Future State Matrix (for ACTOR)."
   (flet ((clr (key) (cdr (assoc key *cf-colors*))))
     (let ((stream (make-string-output-stream)))
       (with-html-output (stream)
	 (htm
	  (:tr 
	   (:td :align "center" :bgcolor (clr 'c-dark) :colspan 4 "Current State")
	   (:td :align "center" :bgcolor (clr 'f-dark) :colspan 5 "Future State"))
	  (:tr 
	   (:td :bgcolor (clr 'c-emp) "Receives EDI")
	   (:td :bgcolor (clr 'c-emp) "Creates EDI")
	   (:td :bgcolor (clr 'c-emp) "Receives Paper")
	   (:td :bgcolor (clr 'c-emp) "Creates Paper")
	   ;; -- future
	   (:td :bgcolor (clr 'f-emp) "Receives EDI") 
	   (:td :bgcolor (clr 'f-emp) "Creates EDI")
	   (:td :bgcolor (clr 'f-emp) "Receives Paper") 
	   (:td :bgcolor (clr 'f-emp) "Creates Paper") 
	   (:td :bgcolor (clr 'f-emp) "Tracking"))))
       (get-output-stream-string stream))))



