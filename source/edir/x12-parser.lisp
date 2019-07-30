
(in-package :EDIR)

;;; Purpose: Parse X12 content into low-level, message-neutral objects.
;;; Note that there is no name collision with edifact defparse because specialized by x12-stream
(defmacro defparse (tag (&rest keys) &body body)
   "Defines a parse-data eql method on TAG. The method macrolets parse."
   `(defmethod parse-data ((stream x12-stream) (tag (eql ',tag)) &key ,@keys)
      (macrolet ((parse (tag &rest keys) 
			`(parse-data stream ',tag ,@keys)))
	,@body)))

(defclass x12-stream (token-stream) 
  ((read-fn :initform 'x12-read)))

(defun x12-process-instance (&key 
				 (source-file #P"/home/pdenno/moss/svn/trunk/example-data/pilot/309.edi"))
  "Read the X12 file into a message-neutral structure and post-process 
   that into instances of the associated meta-model."
  (let ((msg-neutral-msg (x12-read-instance :source-file source-file)))
    (edi-post-process msg-neutral-msg)))

;#+nil
(defun tryme ()
  (x12-process-instance 
   :source-file 
   #P"/home/pdenno/moss/svn/trunk/example-data/pilot/315.edi"))

(defun x12-read-instance (&key source-file)
  "Read the ISO 9735-1 file into a message-neutral structure."
  (setf *line-number* 1)
  (setf *tags-trace* nil)
  (let ((strm (open source-file :direction :input)) 
	(result nil))
    (unwind-protect
	 (progn
	   (setf *token-stream* (make-instance 'x12-stream :stream strm :buffer-string nil))
	   ;(with-debugging (:parser 5)
	       (setf result (parse-data *token-stream* '|X12message|))) ;)
      (close strm))
    (with-slots (payload-segments) result
      (loop for sublis on payload-segments
	    when (cdr sublis) do (setf (slot-value (car sublis) 'mn-next) (cadr sublis))))
    (setf *zippy* result)
    result))

(defvar *zippy* nil "diagnostics")

(defmethod parse-data :around ((stream x12-stream) tag &rest args)
  (push tag *tags-trace*)
  (dbg-message :parser 5 "~%Entering ~S(~S) peek=~S line = ~A~%" tag args (peek-token stream) *line-number*)
  (let ((result (call-next-method)))
    (dbg-message :parser 5 "~%Exiting ~S with value ~S line = ~A~%" tag result *line-number*)
    (force-output *debug-stream*)
    result))

(defvar *def* nil "Dynamically bound to the current with-instance object.")

(defmacro with-instance ((type &rest init-args) &body body)
  "A macro that creates an object and provides with-slots to use it." 
  (let ((slot-names (mapcar #'closer-mop:slot-definition-name (closer-mop:class-slots (find-class type)))))
    `(let ((*def* (make-instance ',type ,@init-args)))
      (with-slots ,slot-names *def*
	(declare (ignorable ,@slot-names))
	,@body
	*def*))))

;;;  :cp-sep
;;;  :de-sep
;;;  :rp-sep
;;; <EDIMessage> ::= <header-segments> <payload-segments> <trailer-segments>
(defparse |X12message| ()
  (with-instance (msg-neutral-msg)
    (setf header-segments (parse |HeaderSegments|))
    (setf payload-segments 
	  (loop for i from 1 to 10000
		until (string= (peek-token stream) "SE") 
		collect (parse |PayloadSegment|)
		finally do (when (>= i 10000) (error "Over 10000 segments?"))))
    (setf trailer-segments (parse |X12TrailerSegments|))))

(defparse |HeaderSegments| ()
  (list
   (parse |ISAsegment|)
   (parse |GSsegment|)))

(defparse |ISAsegment| ()
  (with-instance (mn-header-isa)
    (assert-token-str "ISA" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (or (eql :seg-term tkn) (eql :eof tkn))
	  return nil
	  finally do (error "ISAsegment"))))

(defparse |GSsegment| ()
  (with-instance (mn-header-gs)
    (assert-token-str "GS" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (or (eql :seg-term tkn) (eql :eof tkn))
	  return nil
	  finally do (error "GSsegment"))))

;;; This removes separators and adds place-holder values where necessary.
(defparse |PayloadSegment| ()
  (with-instance (x12-mn-segment)
    (setf mn-tag (parse |Tag|))
    (setf line-number *line-number*)
    (case (read-token stream)
    ;; You can't tell whether a data value is stand-alone or component
    ;; without looking at the x12 segment position!
      (:de-sep
       (let (result)
	 (loop for i from 1 to 10000
	       for tkn = (read-token stream)
	       with pos-in-seg = 1
	       with pos-in-celem = 1
	       until (eql :seg-term tkn) do
	       (cond ((eql :de-sep tkn) 
		      (when (or (null result) (typep (car result) 'sa-mn-de))
			(push (make-instance 'sa-mn-de :val :ignore :pos-in-seg pos-in-seg) result))
		      (setf pos-in-celem 1)
		      (incf pos-in-seg 1))
		     ((eql :cp-sep tkn)
		      (push (make-instance 'cp-mn-de :val :ignore :pos-in-celem pos-in-celem 
					   :pos-in-seg pos-in-seg) result)
		      (incf pos-in-celem))
		     (t
		      (if (not (readers:edifact-composite-p mn-tag pos-in-seg))
			  (progn (push (make-instance 'sa-mn-de :val tkn :pos-in-seg pos-in-seg) result)
				 (incf pos-in-seg)
				 (when (eql :de-sep (peek-token stream)) (read-token stream)))
			  (progn (push (make-instance 'cp-mn-de :val tkn :pos-in-seg pos-in-seg
						      :pos-in-celem pos-in-celem) result)
				 (incf pos-in-celem)
				 (when (eql :cp-sep (peek-token stream)) (read-token stream))))))
	       finally (when (= i 10000) (error "Payload Segment")))
	 (setf mn-content (nreverse result))))
      (:seg-term nil)
      (t (error "Line ~A: Expected data element separator or segment terminator." line-number)))))

(defparse |X12TrailerSegments| ()
  (parse |SEsegment|)
  (parse |GEsegment|))


;;; POD NYI
(defparse |SEsegment| ()
  (with-instance (mn-trailer-se)
    (assert-token-str "SE" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (eql :seg-term tkn) 
	  return nil
	  finally do (error "SEsegment"))))


;;; POD NYI
(defparse |GEsegment| ()
  (with-instance (mn-trailer-ge)
    (assert-token-str "GE" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (eql :seg-term tkn) 
	  return nil
	  finally do (error "GEsegment"))))

(defparse |Tag| ()
  (kintern (read-token stream)))






