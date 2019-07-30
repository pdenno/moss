
(in-package :EDIFACTP)

;;; Purpose: Parse ISO 9735-1 content into low-level, message-neutral objects.
(defmacro defparse (tag (&rest keys) &body body)
   "Defines a parse-data eql method on TAG. The method macrolets parse."
   `(defmethod parse-data ((stream edifact-stream) (tag (eql ',tag)) &key ,@keys)
      (macrolet ((parse (tag &rest keys) 
			`(parse-data stream ',tag ,@keys)))
	,@body)))

(defclass edifact-stream (token-stream) 
  ((read-fn :initform 'edifact-read)))

;				 (source-file #P"moss:data;instance-data;invoic-small.edi")
;				 (msg-type :invoic)

;;;=============================
;;; Cheezy EDIFACT Metamodel:
;;;=============================
(defclass msg-neutral-msg ()
  ((header-segments :initform nil)
   (payload-segments :reader payload-segments :initform nil)
   (trailer-segments :initform nil)))

(defmethod print-object ((obj msg-neutral-msg) stream)
  (with-slots (header-segments payload-segments) obj
    (if-bind (unh (car (just-type 'mn-header-unh header-segments)))
      (with-slots (msg-type) unh
	(format stream "#<msg-neural-msg (~A segs) ~A>" 
		(length payload-segments) msg-type))
	(format stream "#<msg-neural-msg no-type!>"))))

(defclass mn-header-una () ())
(defclass mn-trailer-unt () ())
(defclass mn-trailer-unz () ())

(defclass mn-header-unb ()
  ((sender-id)
   (receiver-id)
   (msg-date)
   (msg-time)))

(defclass mn-header-unh ()
  ((msg-ref-num)
   (msg-type)
   (directory-version)))

(defclass mn-segment ()
  ((mn-tag :reader mn-tag :initform nil)
   (mn-content :reader mn-content :initform nil)
   (mn-next :reader mn-next :initform nil)
   (mn-prev :reader mn-prev :initform nil)
   (line-number :reader line-number :initform nil)
   (assigned-ctr :accessor assigned-ctr :initform nil)))

(defmethod print-object ((obj mn-segment) stream)
  (with-slots (line-number) obj
    (format stream "#<mn-segment (~A) ~A>" 
	    line-number
	    (elip (mn-segment-string obj) 60))))

(defclass mn-de ()
  ((mn-de-val :reader mn-de-val :initarg :val)
   (pos-in-seg :reader pos-in-seg :initarg :pos-in-seg)
   (pos-in-celem :reader pos-in-celem :initarg :pos-in-celem :initform 0)))

(defclass sa-mn-de (mn-de) ())  ;; sa = 'stand-alone'
(defclass cp-mn-de (mn-de) ())  ;; cp = 'component'

(defmethod print-object ((obj sa-mn-de) stream)
  (with-slots (mn-de-val pos-in-seg) obj
    (format stream "#<sa-mn-de ~A (x:~A)>" mn-de-val pos-in-seg)))

(defmethod print-object ((obj cp-mn-de) stream)
  (with-slots (mn-de-val pos-in-seg pos-in-celem) obj
    (format stream "#<cp-mn-de ~A (x:~A:~A)>" mn-de-val pos-in-seg pos-in-celem)))

;;; Got debugging problems? Try this one instead.
#+nil(defun mn-segment-string (mn-segment) "")


#|

pos-in-seg starts at 0. The tag is in position 0.     '+' before first content. 
pos-in-celem starts at 1, not 0.                      '+' before first content.
If the element is a sa-mn-de, the pos-in-celem should be 1 ??? 
|#
(defun mn-segment-string (mn-segment)
  "Return a string in ISO 9735-1 form, of mn-segment (an EDIFACT segment)."
  (with-slots (mn-tag mn-content) mn-segment
    (if mn-content
	(format nil "~A~A'" 
		mn-tag 
		(with-output-to-string (s)
		  (loop for i from 10 to (pos-in-seg (car mn-content)) by 10 do (write-char #\+ s))
		  (loop for i from 1 to (1- (pos-in-celem (car mn-content))) do (write-char #\: s))
		  (let ((val (mn-de-val (car mn-content))))
		    (unless (eql val :ignore) (princ val s)))
		  (loop for elems on mn-content 
			for prev = (first elems)
			for elem = (second elems)
;			for next = (third elems)
			for val = (and elem (mn-de-val elem))
			when elem do
			;; skip over to whatever element we are now on.
			(loop for i from (+ 10 (pos-in-seg prev)) to (pos-in-seg elem) by 10 do (write-char #\+ s))
			(loop for i from (+ 1 (if (typep prev 'sa-mn-de) 1 (pos-in-celem prev)))
			      to (pos-in-celem elem) do (write-char #\: s))
			(unless (eql :ignore val) 
			  (format s "~A" val)))))
	  (format nil "~A'" mn-tag))))

(defun edifact-process-instance (&key 
				 (source-file #P"/home/pdenno/moss/svn/trunk/example-data/invoic.edi"))
  "Read the ISO 9735-1 file into a message-neutral structure and post-process 
   that into instances of the associated meta-model."
  (let ((msg-neutral-msg (edifact-read-instance :source-file source-file)))
    (edifact-post-process msg-neutral-msg)))

#+nil
(defun bad-deljit () 
	    (edifact-process-instance 
	     :source-file 
	     #P"/home/pdenno/moss/svn/trunk/exercise-data/exercise1/deljit.edi"))

#+nil
(defun bad-advice () 
  (with-debugging (:post 5)
    (edifact-process-instance 
     :source-file 
     #P"/home/pdenno/moss/svn/trunk/exercise-data/junho.txt")))

#+nil
(defun bad-invoic () 
  (with-debugging (:post 5)
    (edifact-process-instance 
     :source-file 
     #P"/home/pdenno/moss/svn/trunk/example-data/pilot/invoic.edi")))

(defun bad-orders () 
  (with-debugging (:post 5)
    (edifact-process-instance 
     :source-file 
     #P"/home/pdenno/moss/svn/trunk/example-data/pilot/orders.edi")))

#+nil
(defun bad-small () 
  (with-debugging (:post 5)
    (edifact-process-instance 
     :source-file #P"moss:edifact;small.edi")))

#+nil
(defun tryme ()
  (edifact-read-instance 
   :source-file 
   #P"/home/pdenno/moss/svn/trunk/example-data/pilot/invoic.edi"))


#+nil
(defun bad-iftmin () 
  (with-debugging (:post 5)
    (edifact-process-instance 
     :source-file 
     #P"/home/pdenno/moss/svn/trunk/example-data/bad-iftmin.edi")))

#+nil
(defun k-line-iftmin () 
  (with-debugging (:post 5)
    (edifact-process-instance 
     :source-file 
     #P"/home/pdenno/projects/moss/source/data/an-iftmin-private.txt")))


#+nil
(defun bad-iftmbf () 
	    (edifact-process-instance 
	     :source-file 
	     #P"/home/pdenno/moss/svn/trunk/example-data/bad-iftmbf.edi"))


(defun bad-iftmcs () 
	    (edifact-process-instance 
	     :source-file 
	     #P"/home/pdenno/moss/svn/trunk/example-data/pilot/iftmcs.edi"))

#+nil
(defun bad-cuscar () 
	    (edifact-process-instance 
	     :source-file 
	     #P"/home/pdenno/moss/svn/trunk/exercise-data/exercise2/cuscar.edi"))


(defun edifact-read-instance (&key source-file)
  "Read the ISO 9735-1 file into a message-neutral structure."
  (setf *line-number* 1)
  (setf *tags-trace* nil)
  (let ((strm (open source-file :direction :input)) 
	(result nil))
    (unwind-protect
	 (progn
	   (setf *token-stream* (make-instance 'edifact-stream :stream strm :buffer-string nil))
	   ;(with-debugging (:parser 5)
	       (setf result (parse-data *token-stream* '|EDImessage|))) ;)
      (close strm))
    (with-slots (payload-segments) result
      (loop for sublis on payload-segments
	    when (cdr sublis) do (setf (slot-value (car sublis) 'mn-next) (cadr sublis))))
    result))

(defvar *zippy* nil "diagnostics")

(defmethod parse-data :around ((stream edifact-stream) tag &rest args)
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
(defparse |EDImessage| ()
  (with-instance (msg-neutral-msg)
    (setf header-segments (parse |HeaderSegments|))
    (setf payload-segments 
	  (loop for i from 1 to 10000
		until (string= (peek-token stream) "UNT") 
		collect (parse |PayloadSegment|)
		finally do (when (>= i 10000) (error "Over 10000 segments?"))))
    (setf trailer-segments (parse |TrailerSegments|))))

(defparse |HeaderSegments| ()
  (list
   (parse |UNAsegment|)
   (parse |UNBsegment|)
   (parse |UNHsegment|)))

(defparse |UNAsegment| ()
  (with-instance (mn-header-una)
    (assert-token-str "UNA" stream)
    ;; Expect :+.? '
    (let (service-char)
      (unless (eql #\: (setf service-char (read-char (token-stream-stream stream))))
	(warn "Non-conforming (MOSS) component data element separator: '~A'" service-char))
      (unless (eql #\+ (setf service-char (read-char (token-stream-stream stream))))
	(warn "Non-conforming (MOSS) data element separator: '~A'" service-char))
      (unless (eql #\. (setf service-char (read-char (token-stream-stream stream))))
	(warn "Non-conforming (MOSS) decimal point character: '~A'" service-char))
      (unless (eql #\? (setf service-char (read-char (token-stream-stream stream))))
	(warn "Non-conforming (MOSS) release service-character: '~A'" service-char))
      (unless (eql #\* (setf service-char (read-char (token-stream-stream stream))))
	(warn "Non-conforming (MOSS) repetition service character: '~A'" service-char))
      (unless (eql #\' (setf service-char (read-char (token-stream-stream stream))))
	(warn "Non-conforming (MOSS) segment terminator: '~A'" service-char)))))
  
;;; POD NYI
(defparse |UNBsegment| ()
  (with-instance (mn-header-unb)
    (assert-token-str "UNB" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (or (eql :seg-term tkn) (eql :eof tkn))
	  return nil
	  finally do (error "UNBsegment"))))

(defparse |UNHsegment| ()
  (with-instance (mn-header-unh)
    (assert-token-str "UNH" stream)
    (assert-token :de-sep stream)
    (setf msg-ref-num (read-token stream))
    (assert-token :de-sep stream)
    (setf msg-type (kintern (read-token stream)))
    (assert-token :cp-sep stream)
    (let (dir ver)
      (setf dir (read-token stream))
      (assert-token :cp-sep stream)
      (setf ver (read-token stream))
      (setf directory-version (format nil "~A.~A" dir ver)))
    ; skip remaining stuff
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (eql :seg-term tkn)
	  return nil
	  finally do (error "UNHsegment"))))

;;; This removes separators and adds place-holder values where necessary.
(defparse |PayloadSegment| ()
  (with-instance (mn-segment)
    (setf mn-tag (parse |Tag|))
    (setf line-number *line-number*)
    (case (read-token stream)
    ;; You can't tell whether a data value is stand-alone or component
    ;; without looking at the edifact segment position!
      (:de-sep
       (let (result)
	 (loop for i from 1 to 10000
	       for tkn = (read-token stream)
	       with pos-in-seg = 10 
	       with pos-in-celem = 1
	       until (eql :seg-term tkn) do
	       (cond ((eql :de-sep tkn) 
		      (when (or (null result) (typep (car result) 'sa-mn-de))
			(push (make-instance 'sa-mn-de :val :ignore :pos-in-seg pos-in-seg) result))
		      (setf pos-in-celem 1)
		      (incf pos-in-seg 10))
		     ((eql :cp-sep tkn)
		      (push (make-instance 'cp-mn-de :val :ignore :pos-in-celem pos-in-celem 
					   :pos-in-seg pos-in-seg) result)
		      (incf pos-in-celem))
		     (t
		      (if (not (readers:edifact-composite-p mn-tag pos-in-seg))
			  (progn (push (make-instance 'sa-mn-de :val tkn :pos-in-seg pos-in-seg) result)
				 (incf pos-in-seg 10)
				 (when (eql :de-sep (peek-token stream)) (read-token stream)))
			  (progn (push (make-instance 'cp-mn-de :val tkn :pos-in-seg pos-in-seg
						      :pos-in-celem pos-in-celem) result)
				 (incf pos-in-celem)
				 (when (eql :cp-sep (peek-token stream)) (read-token stream))))))
	       finally (when (= i 10000) (error "Payload Segment")))
	 (setf mn-content (nreverse result))))
      (:seg-term nil)
      (t (error "Line ~A: Expected data element separator or segment terminator." line-number)))))

#+nil
(defun tag-p (str)
  (with-trie-db (:edi)
    (trie-query `(readers:edifact-segment ,(rintern str)))))

(defparse |Tag| ()
  (let ((tag (kintern (read-token stream))))
;    (unless (tag-p tag)
;      (warn "Unknown tag at segment ~A: ~A" *line-number* tag))
    tag))

(defparse |TrailerSegments| ()
  (list
   (parse |UNTsegment|)
   (parse |UNZsegment|)))

;;; POD NYI
(defparse |UNTsegment| ()
  (with-instance (mn-trailer-unt)
    (assert-token-str "UNT" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (eql :seg-term tkn) 
	  return nil
	  finally do (error "UNTsegment"))))

;;; POD NYI
(defparse |UNZsegment| ()
  (with-instance (mn-trailer-unz)
    (assert-token-str "UNZ" stream)
    (loop for i from 1 to 10000
          for tkn = (read-token stream)
	  when (eql :seg-term tkn) 
	  return nil
	  finally do (error "UNZsegment"))))






