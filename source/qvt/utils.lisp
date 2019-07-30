
;;; Purpose: Utilities for the QVT code.

(in-package :qvt)

(defstruct qvt-unbound) 
(defstruct comma)
(defmethod print-object ((obj comma) stream) (format stream ","))
(defstruct backquote)
(defmethod print-object ((obj backquote) stream) (format stream "`"))
(defparameter +cm+ (make-comma) "Used in printing to get commas into output lisp expressions.")
(defparameter +bq+ (make-backquote) "Used in printing to get backquotes into output lisp expressions.")

;;; A population of instances of QVT classes, from compiling QVT. Unlike typical populations,
;;; this one defines its own lisp package. 
(defclass qvt-population (mofi:population mofi::interning-model-mixin %%scope)
  ((mofi:operator-strings :initarg :operator-strings :accessor mofi:operator-strings :initform nil)
   (source-model :reader source-model :initarg :source-model :initform nil)
   (target-model :reader target-model :initarg :target-model :initform nil)))

(defun qvt-file2model (&key (source-file #P"moss:qvt;examples;uml2rdbms;example.qvt"))
  "Translate, a QVT source file, returning its qvt-population instance."
  (setf *line-number* 1)
  (setf *tags-trace* nil)
  (setf oclp:*in-scope-models* (list (mofi:find-model :name :ocl)
				     (mofi:find-model :name :qvt))) ; pod7 adding qvt here.
  (with-vo (session-models)
    (let ((strm (open source-file :direction :input))
	  (mofi:*models* session-models)
	  (mofi:*model* (mofi:find-model :name :qvt))
	  (qvt-pop nil))
      (unwind-protect
	   (progn
	     (setf *token-stream* (make-instance 'qvt-stream :stream strm))
	     (let ((*population* 
		    ;(with-debugging (:parser 5) 
		      ;(with-debugging (:lexer 5)
		      (setf qvt-pop (parse-data *token-stream* '|topLevel0|))));))
	       (format t "~%=-=-=-=-=-=-=-=-=-=-=- Pass 2 population = ~S." *population*)
	       (close strm)
	       (setf strm (open source-file :direction :input))
	       (when *population* 
		 (push *population* oclp:*in-scope-models*)
		 (setf *line-number* 1)
		 (with-slots (pod::stream pod::hold-stream) *token-stream*
		   (setf pod::stream strm pod::hold-stream strm))
		 ;;(with-debugging (:parser 5)
		 ;;  (with-debugging (:lexer 5)
		 (parse-data *token-stream* '|topLevel|))));))
	(close strm))
      (setf *zippy* qvt-pop)
      (when qvt-pop (mofi:load-model qvt-pop)))))

;;; This is an :around method so that none of the other mofi:load-model methods run.
(defmethod mofi:load-model :around ((model qvt-population) &key)
  "Generate the lisp source corresponding to the QVTToplevel object OBJ."
  ;;(mofi:validate-mof) ; Make connections that were not made in parsing.... later!
  (with-slots (mofi:members) model
    (if-bind (top-level (loop for i across mofi:members when (typep i '|QVTToplevel|) return i))
	     (progn
	       (with-open-file (s #P"moss:qvt;schemas;anon-uploaded-qvt.lisp"
				  :direction :output :if-exists :supersede)
		 (qvt2lisp top-level :stream s))
	       (load (compile-file #P"moss:qvt;schemas;anon-uploaded-qvt.lisp")))
	     (error "Could not find QVTToplevel object in model.")))
  model)


