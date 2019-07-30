
;;; Copyright 2004, Peter Denno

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

;;;  Author: Peter Denno
;;;  Date: 2006.09.02
;;;  Purpose: Utilities for doing 'HTML things' using Edi Weitz's TBNL

(in-package :pod-utils)

;;; POD Should not be necessary!
;(shadowing-import '(cl-who:with-html-output cl-who:str cl-who:with-html-output-to-string 
;		    cl-who:escape-string))

(defun nist-exit-url (url text)
  "Return argument url wrapped in exit_nist.cgi."
  ;(format nil "<a href='~A'>~A</a>" url text) ; POD 2007-11-01. NIST Exit doesn't work!
  (format nil "<a href='http://www.nist.gov/cgi-bin/exit_nist.cgi?url=~A'>~A</a>" url text))

;(defmacro with-html (&body body)
;  `(with-html-output-to-string (*standard-output* nil :prologue t)
;     ,@body))

;;;==================================================
;;; Stuff about LHS Menu / "div sideBox"
;;;==================================================
(defclass menu-node ()
  ((name :initarg :name :reader name)
   (text :initarg :text :reader text)
   (url  :initarg :url :reader url)   
   (children :initarg :children :reader children :initform nil)))

(defmethod print-object ((obj menu-node) stream)
  (with-slots (name) obj
     (format stream "#<menu-node ~A>" name)))

(eval-when (:compile-toplevel :load-toplevel :execute)
 (defun mk-mnode (name text url &rest children)
   (setf children (remove-if #'null children)) ; because I have conditional code in the list
   (make-instance 'menu-node :name name :text text :url url  :children children))
) ;eval-when

(defvar *sidebox-menu* nil "Set by user code, used in eponomous function")

(defun sidebox-menu (path &key leaf)
  "Boldifies every item along the path of the path. Add leaf items for class name, etc.
   Does not show items below siblings of things on the path."
  (let ((result "") siblings-of-on-path)
    (depth-first-search ; calculate siblings-of-on-path
     *sidebox-menu* #'fail #'children :tracking t
     :do #'(lambda (n) 
	     (unless (member (name n) path) ; not really necessary, but...
	       (when (second (tree-search-path))
		 (when (intersection path (mapcar #'name (children (second (tree-search-path)))))
		   (push n siblings-of-on-path))))))
    (flet ((add (str) (setf result (strcat result str))))
      (depth-first-search 
       *sidebox-menu* #'fail #'children :tracking t
       :do
       #'(lambda (n)
	   (let ((spaces (case (length (tree-search-path)) 
			   ((0 1 2) "") 
			   (3 "&nbsp;&nbsp;&nbsp;") 
			   (4 "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;")
			   (5 "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;")
			   (otherwise "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"))))
	     (unless (eql (name n) :root)
	       (when (or (member (name n) path) ; the node is on path
			 (member n siblings-of-on-path)
			 (eql (last1 path) (name (second (tree-search-path))))) ; child of selected
		  (if (member (name n) path) ; of course this gets botched up on non-unique key components!
		      (progn
			(add (format nil "~%<a href='~A'><strong>~A~A</strong></a>" (url n) spaces (text n)))
			(when  (and (eql (name n) (last1 path)) leaf)
			  (add (format nil "~%<a href='~A'><strong>~A&nbsp;&nbsp;&nbsp;~A</strong></a>" 
				  (car leaf) spaces (second leaf)))))
		    (add (format nil "~%<a href='~A'>~A~A</a>" (url n) spaces (text n)))))))))
      result)))

#+nil(defmacro HVARS (&rest variables)
  `(with-html-output (stream *standard-output*)
      (format stream "<br/>~A"
	 (escape-string
	  (format nil 
           ,(loop with result = ""
                  for var in variables
                  do
                  (setf result
                        (if (and (consp var)
                                 (eq (first var) 'quote))
                            (concatenate 'string result " ~S ")
                          (concatenate 'string result (string-downcase var) " = ~S ")))
                  finally return result)
           ,@variables)))))

(defmacro hformat (format-string &rest args)
  `(with-html-output (stream *standard-output*)
     (format stream "~A"
	     (escape-string (apply #'format nil ,format-string ,args)))))

;;; POD I'm assuming here that if it isn't a string, it isn't uploaded from the user client.
;;; For example, the first element of the list returned from post-parameter can be a
;;; pathname that hunchentoot defines.
(let ((scanner1 (cl-ppcre::create-scanner "script" :case-insensitive-mode t))
      (scanner2 (cl-ppcre::create-scanner "[<,>]")))
(defun xss-attack-p (str)
  "Returns t if the string looks like a cross-site scripting attempt."
  (when (stringp str)
    (when (or (cl-ppcre:scan scanner1 str)
	      (cl-ppcre:scan scanner2 str))
      (tbnl:log-message :warn "Cross-site scripting attempt from ~A" (tbnl:remote-addr))
      t)))
) ; let

;;; Perhaps this should just use escape-string. 
(defun safe-get-parameter (name &optional (request tbnl:*request*))
  "Call tbnl:get-parameter, checking for cross-site-scripting attempt."
  (when-bind (param (tbnl:get-parameter name request))
    (unless (xss-attack-p param) param)))

;;; Perhaps this should just use escape-string. 
(defun safe-post-parameter (name &optional (request tbnl:*request*))
  "Call tbnl:post-parameter, checking for cross-site-scripting attempt."
  (when-bind (params (tbnl:post-parameter name request))
    (unless (some #'xss-attack-p params) params)))

(defun safe-leaf (text)
  "Return a list for sidebox-menu :leaf of for (uri-request text), 
   or nil if uri-request contains XSS vulnerability characters."
  (let ((uri (tbnl:request-uri)))
    (unless (xss-attack-p uri) (list uri text))))

;;; This session-specific object contains information generated as part of a validation. 
(defclass session-vo ()
  (;; models is typically used to bind to *models* for mofi:find-model
   (session-models :accessor session-models :initarg :models :initform nil)
   ;; A Model, the result of loading the file.
   (model-under-test :accessor model-under-test :initform nil)
;   ;; 2nd reference to processing results (first in model-under-test) in case
;   ;; model doesn't get built, and would like to know the fatal error.
;   (processing-results :initarg :processing-results)
   ;; A hash table indexed (typically) by a gensym'ed variable 
   ;; (see object-key-fn in mof-browser.lisp) with a value being the object
   ;; to present when the anchored text is selected. 
   (view-objects :accessor view-objects :initform (make-hash-table :test #'equal))))

(defparameter *spare-session-vo* (make-instance 'session-vo) 
  "Points to a session-vo even when tbnl:*session* in not bound 
   (that's when running at toplevel for debugging).")

(defmacro with-vo ((&rest slots) &body body)
  "Do with-slots on the session-vo, which is either the  *spare-session-vo* or,
   if 'tbnl:*session* is bound, the one on that. (Bindings of dynamic vars is per-thread)."
  (with-gensyms (obj)
    `(let* ((,obj (if (and (boundp 'tbnl:*session*)
			   (tbnl:session-value 'session-vo))
		      (tbnl:session-value 'session-vo)
		   *spare-session-vo*)))
     (with-slots ,slots ,obj ,@body))))

;;;================================
;;; Page wrapping stuff.
;;;================================
(defvar *application-url-prefix* nil 
  "Set by the application to the prefix used in dispatching.")

(defvar *application-title* "NIST Interoperability Worksite"
  "Appears in title of pages unless the app-page-wrapper :view specifies otherwise.")

(defvar *application-authorization-fn* 
    #'(lambda (user pw) (declare (ignore user pw)) 
	      (error "No authorization function provided."))
  "Set to the applications authorization function for page access.")

(defun app-epilogue ()
  (with-html-output (*standard-output*)
   "<br/><br/><br/><hr/><p/>Send questions or comments to 
    <a href='mailto:se-interop@nist.gov'>se-interop@nist.gov</a>.<br/>
    Date Created: April 24, 2006<br/>"
    "Last Modified: " #.(pod-utils:now :form :mdy :pretty-p t)))

(defun div-top ()
  (with-html-output (*standard-output*)
    (:div :id "top")))

(defun div-header (&key url-prefix)
  (with-html-output (*standard-output*)
   (:img :src (str (format nil "~A/image/heading.gif" url-prefix))
	 :width 903 :height 108 :border 0 :usemap "#index_02_Map")
   (:map :name "index_02_Map"
     (:area :shape "rect" :coords "709,4,862,63" :href "http://www.nist.gov/")
     (:AREA :shape "rect" :coords "21,1,375,26"  :href "http://www.nist.gov/msid"))))

(defun div-side-boxes (&key menu url-prefix)
  "The MENU argument here is typically produced by a call to sidebox-menu."
  (with-html-output (*standard-output*)
      (:div :class "sideBox LHS"
	    (:div "Contents")
	    (str menu))
      (:div :class "disclaimer LHS" 
	(:a :href "http://www.nist.gov/public_affairs/privacy.htm" "Privacy Notice")(:br)
	(:a :href "http://www.nist.gov/public_affairs/disclaim.htm" "Disclaimer")(:br)
	(:a :href (str (format nil "~A/software-disclaimer" url-prefix))
	    "Software Disclaimer"))))

(defmacro app-page-wrapper ((&key 
			     (url-prefix *application-url-prefix*)
			     disclaimer-p 
			     view 
			     auth-required 
			     (menu '(sidebox-menu '(:root)))
			     js-tree)
			     &body body)
  "Wrap the raw html with the HTML header, title, css stylesheet reference and LHS menu.
   Run the body in a process and kill it if it takes too long."
  `(progn
    ,(when auth-required `(authorized?))
    (with-html-output-to-string (*standard-output* nil :prologue t)
      (:html
       (:head (:title (str ,(or view '*application-title*)))
	      (:meta :http-equiv "content-type" :content "text/html; charset=iso-8859-1")
	      (:link :rel "stylesheet" 
		     :type "text/css" 
		     :href (str (format nil "~A/static/style.css" ,url-prefix))
		     :title "Stylesheet")
	      ,@(when js-tree '((moss-tree-javascript))))
       (:body
	(div-top)
	(div-header :url-prefix ,url-prefix)
	(div-side-boxes :menu ,menu  :url-prefix ,url-prefix)
	(:div :id "bodyText"
	      ,@body
	      ,@(when disclaimer-p '((software-disclaimer))) 
	      (app-epilogue)))))))

(defun authorized? (&optional (request tbnl:*request*))
  "Call tbnl:authorization which will check the request headers for user/password.
   Check against known users. If not there, send back headers to require authorization. 
   (tbnl:require-authorization)."
    (mvb (user password) (tbnl:authorization request)
      (unless (and 
	       user 
	       password
	       (funcall *application-authorization-fn* user password))
	(tbnl:log-message :info "Failed login attempt user ~A from IP address ~A" user 
			  (tbnl:header-in "remote-ip-addr"))
	(tbnl:require-authorization "Interoperability Project, members-only"))))

(defun moss-tree-javascript ()
  "Javascript for a twistdown tree that I ought to be doing with my own code instead!"
  (with-html-output (*standard-output*)
    (:script :language "JavaScript"
"  var openImg   = new Image();
   var closedImg = new Image();
   openImg.src   = \"/moss/image/open.png\";
   closedImg.src = \"/moss/image/closed.png\";
   
   function showBranch(branch) {
      var objBranch = document.getElementById(branch).style;
      if (objBranch.display==\"block\") objBranch.display=\"none\";
      else objBranch.display=\"block\";
   }
   
   function swapFolder(img) {
      objImg = document.getElementById(img);
      if(objImg.src.indexOf(closedImg.src)>-1) objImg.src = openImg.src;
      else objImg.src = closedImg.src;
   }")))


(defun software-disclaimer ()
  (with-html-output-to-string (s)
   (:h2 "Disclaimer")
   "This software was developed at the National Institute of Standards and Technology by 
    employees of the Federal Government in the course of their official duties. Pursuant 
    to title 17 Section 105 of the United States Code this software is not subject to copyright 
    protection and is in the public domain. It is an experimental system. NIST assumes no 
    responsibility whatsoever for its use by other parties, and makes no guarantees, expressed 
    or implied, about its quality, reliability, or any other characteristic. We would appreciate 
    acknowledgement if the software is used. This software can be redistributed and/or modified 
    freely provided that any derivative works bear some notice that they are derived from it, 
    and any modified versions bear some notice that they have been modified."))




