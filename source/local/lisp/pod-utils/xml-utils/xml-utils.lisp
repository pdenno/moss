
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
;;;  Date: 2002.09.18
;;;  Purpose: Utilities for reading the various XML model files. Relies on James Anderson's cl-xml.

(in-package :pod-utils)

(declaim (inline xcar))
(defun xcar (elem)
  "CAR of xqdm:children of ELEM."
  (car (xqdm:children elem)))

(declaim (inline xnth))
(defun xnth (n elem)
  "NTHof xqdm:children of ELEM."
  (nth n (xqdm:children elem)))

(defmethod xml-find-child ((type string) (children list) &key (error-p nil))
  (if-bind (child (find type children :key #'(lambda (x) (xqdm:local-part (xqdm:name x))) :test #'string-equal))
           child
           (when error-p (error "No child element ~A" type))))

(defmethod xml-find-child ((type string) (elem xqdm:elem-node) &key (error-p nil))
  (xml-find-child type (xqdm:children elem) :error-p error-p))

(defmethod xml-find-child ((type string) (elem xqdm:doc-node) &key (error-p nil))
  (xml-find-child type (xqdm:root elem) :error-p error-p))

(defmethod xml-find-children ((type string) (elem xqdm:elem-node))
  (xml-find-children type (xqdm:children elem)))

(defmethod xml-find-children ((type string) (children list))
  (loop for child in children
        when (string-equal (xqdm:local-part (xqdm:name child)) type)
        collect child))

(defun xml-find-cdata-child (elem)
  (when elem
    (when-bind (str (loop for child in (xqdm:children elem)
                       when (stringp child) return child))
      (loop for pos from 0 to (1- (length str))
         when (alphanumericp (char str pos)) return str))))

;;; Deprecated!
(declaim (inline xml-find-string-child))
(defun xml-find-string-child (elem)
  (xml-find-cdata-child elem))

(defmethod dtd-find-child ((type string) (elem xqdm::ext-subset-node) &key (error-p t))
  (if-bind (child (find type (xqdm:children elem) :key #'(lambda (x) (xqdm:local-part (xqdm:name x))) :test #'string-equal))
           child
           (when error-p (error "No child element ~A" type))))

(defun xml-siblings (node)
  (xqdm:children (xqdm:parent node)))

(proclaim '(inline xml-elem-name))
(defun xml-elem-name (elem)
  (xqdm:local-part (xqdm:name elem)))

(proclaim '(inline xml-elem-namespace))
(defun xml-elem-namespace (elem)
  (slot-value (xqdm:name elem) 'xqdm:prefix))

;;; Should have been called xml-get-attr-value
(defun xml-get-attr (elem attr-name &key ns)
  "Get the value of the attribute ATTR-NAME, a string."
  (flet ((ns-test (attr)
           (let ((name (xqdm:name attr)))
             (and (string-equal attr-name (xqdm:local-part name)) 
                  (when-bind (prefix (xqdm:prefix name)) ; pod no other choice.
                    (string-equal ns prefix)))))
         (simple-test (attr) (string-equal attr-name (xqdm:local-part (xqdm:name attr)))))
    (let ((test (if ns #'ns-test #'simple-test)))
      (when-bind (attr (find-if test (xqdm:attributes elem)))
	(values (first (xqdm:children attr)) attr)))))

(proclaim '(inline xml-typep))
(defun xml-typep (elem type)
  "Like typep, except TYPE is a string tested against ELEM.name.local-part."
  (and (xqdm:element-p elem)
       (string-equal type (xqdm:local-part (xqdm:name elem)))))

(proclaim '(inline xml-typep-2))
(defun xml-typep-2 (elem ns type)
  (and (xqdm:element-p elem)
       (let ((name (xqdm:name elem)))
	 (and (string-equal type (xqdm:local-part name))
	      (string-equal ns (xqdm:prefix name))))))

(defun xml-make-node (document parent name children &key (type 'xqdm:string-attr-node))
  "Create a node of TYPE for DOCUMENT with ROOT (xqdm concept?) and NAME. 
   (NAME is either an attribute name, an element name, of if a xqdm:comment-node nil).
    NIL is often provided for CHILDREN, which can be set later."
  (if (eql type 'xqdm:comment-node)
      (make-instance type
		     :document document :parent parent 
		     :children (if (listp children) children (list children)))
    (make-instance type
		   :name name
		   :document document :parent parent 
		   :children (if (listp children) children (list children)))))

;;; Inspired by Vasilis M.'s cells-gtk/widgets.lisp (in the sense that it has 'subtypes').
(defmacro def-parse (method-name pass-downward (type &rest binds) &body body)
  (let* ((aux (cdr (member '&aux binds))) ; can't use dbind, not same idea.
         (keys (cdr (member '&key binds)))
         (keys (subseq keys 0 (position '&aux keys)))
         (attrs (subseq binds 0 (position '&key binds))) action)
    (with-gensyms (chilun c sint?)
      `(defmethod ,method-name ((elem-type (eql ,type)) dself &key ,pass-downward ,@keys)
         (declare (ignorable dself ,pass-downward))
         (let* ((,sint? nil)
		(,chilun (xqdm::children dself))
                ,@(loop #:for attr #:in attrs #:collect
			`(,(intern (string-upcase (c-name2lisp attr)))
			  (or (string-integer-p (setq ,sint? (xml-get-attr dself ,attr))) 
			      (and ,sint? (intern ,sint?)))))
                ,@aux)
           (declare (ignorable ,chilun ,sint?))
           ,@(loop for bod in body collect
                  (dbind (term &rest action/args) bod
                    (setf action '#:do)
                    (cond ((eql :self term)
                            `(progn ,@action/args))
                          (t
                            (unless (stringp term) ; then adjust the args...
                              (case term 
                                (:collect (setq action 'collect))
                                (:append  (setq action 'append))
                                (t (error "Unknown def-parse action: ~A" term)))
                              (setf term (first action/args) action/args (second action/args)))
                            `(loop #:for ,c #:in ,chilun 
				   #:when (xml-typep ,c ,term) ,action
                                  (,method-name ,(kintern (c-name2lisp term)) ,c 
                                                ,(kintern pass-downward) ,pass-downward ,@action/args)))))))))))

(defmacro with-xml-attrs (attrs elem &body body)
  (with-gensyms (e)
  `(let* ((,e ,elem)
	  ,@(mapcar #'(lambda (x) (list (intern (string-upcase (c-name2lisp x)))
					`(xml-get-attr ,e ,x))) 
		    attrs))
     ,@body)))

(defmemo spaces (n)
  (if (<= n 0) ""
    (format nil "~%~A" (loop for i from 1 to n with result = ""
			     do (setf result (strcat result "  "))
			     finally (return result)))))

(defun xml-follow-back (node path-back &optional accum)
  "Follow the xqdm:parent link from node back through the types (strings)
   of the list PATH-BACK. Return the object at the end of the list or nil
   if at some navigation the correct elem isn't found."
  (cond ((null path-back) (nreverse accum))
	(t (let ((parent (xqdm:parent node)))
	     (when (xml-typep parent (car path-back))
	       (xml-follow-back parent (cdr path-back) (push parent accum)))))))

;;; This doesn't balance the etag (they trail like in well-written lisp ;^)
;;; This is useless??? Use *print-pretty* with cl-xml.
(defun xml-indent (elem) 
  (depth-first-search 
   elem #'fail #'xqdm:children :tracking t
   :do 
   #'(lambda (node)
       (when (xqdm:element-p node)
	 (let* ((depth (length (tree-search-path)))
		(spaces (spaces depth)))
	   (setf (xqdm:children node)
		 (loop for c in (xqdm:children node)
		       when (xqdm:element-p c) collect spaces
		       collect c)))))))


