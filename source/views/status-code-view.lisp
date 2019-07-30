
;;; Copyright (c) 2005, Peter Denno.  All rights reserved.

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


;;; "/moss/tools/rec24
(defun rec24-dsp ()
  (app-page-wrapper (:view "Status Codes" :js-tree t :menu (sidebox-menu '(:root :reference-views :tools :rec24)))
     (:h1 "CEFACT Trade and Transport Status Codes")
     "The codes below are defined in \"Trade and Transport Status Codes\" Rec 24 CEFACT/IGC/2004/IC006.<br/>
      The decomposition presented has been developed by the MOSS project.
      It is designed to help the user find the correct code quickly. It is <strong>not</strong> a taxonomy.<p/>"
     (with-trie-db (:transport)
       (status-code-build-tree))))

(defun p-order-sort (things)
  (with-trie-db (:transport)
    (sort things 
	  #'(lambda (c1 c2)
	      (<
	       (third (trie-query `(status-code-p-order ,c1 ?x)))
	       (third (trie-query `(status-code-p-order ,c2 ?x))))))))

(defun status-subclasses (class)
  "Return the subclasses of CLASS in presentation order."
  (let ((children (mapcar #'third (trie-query-all `(status-code-superclass ,class ?subclass)))))
    (p-order-sort children)))

(defun status-individuals (class)
  "Return the immediate instances (just the code number) of CLASS in presentation order."
  (with-trie-db (:transport)
    (let ((instances (mapcar #'cdr (trie-query-all `(status-code-instance ,class ?x)))))
      (mapcar #'cadadr (p-order-sort instances)))))

(defun status-code-build-tree ()
  (status-code-build-tree-aux 'status-code))

(defun status-code-build-tree-aux (name)
  (when name
    (with-trie-db (:transport)
     (with-html-output (*standard-output*)
      (:div :class "trigger" 
	     :onclick (str (format nil "showBranch(\"branch-~A\");swapFolder(\"folder-~A\")" name name))
	     (:img :src "/moss/image/closed.png" :border "0" :id (str (format nil "folder-~A" name)))
	     (str (strcat " " (substitute #\Space #\- (symbol-name name)))))
      (:span :class "branch" :id (str (format nil "branch-~A" name))
	     (loop for i in (status-individuals name) do
		   (with-html-output (*standard-output*)
		       (:img :src "/moss/image/doc.png") " "
		       (:a :href (format nil "/moss/tools/rec24/code?code=~A" i)
			   (str (strcat "  " (third (trie-query `(status-code.name ,i ?name))))))
		       (:br)))
	     (loop for c in (status-subclasses name) 
		   collect (status-code-build-tree-aux c)))))))

;;; "/moss/status-codes/desc?code=123"
(defun rec24-code-dsp ()
  (with-trie-db (:transport)
    (app-page-wrapper (:js-tree t :view "Status Codes" :menu (sidebox-menu '(:root :reference-views :tools :rec24)))
      (:h2 "CEFACT Trade and Transport Status Codes")
      "The code below is defined in \"Trade and Transport Status Codes\" Rec 24 CEFACT/IGC/2004/IC006.<p/>"
      (when-bind (code (read-from-string (safe-get-parameter "code")))
	(when (numberp code)
	  (with-html-output (*standard-output*)
	    (:p) 
	    (:h3 (str (third (trie-query `(status-code.name ,code ?name)))))
	    (str (format nil "Code value: ~A" code)) (:br)
	    (str (format nil "Description: ~A" 
			 (third (trie-query `(status-code.desc ,code ?desc))))) (:br)))))))

