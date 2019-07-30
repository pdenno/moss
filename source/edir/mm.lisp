
(in-package :edir)

(defclass msg-neutral-msg ()
  ((header-segments :initform nil)
   (payload-segments :reader payload-segments :initform nil)
   (trailer-segments :initform nil)))

(defmethod msg-type ((msg msg-neutral-msg))
  (with-slots (header-segments payload-segments) msg
    (etypecase (car header-segments)
      (mn-header-una ; EDIFACT
       (when-bind (unh (car (just-type 'mn-header-unh header-segments)))
	 (with-slots (msg-type) unh (kintern msg-type))))
      (mn-header-isa ; X12
       (when-bind (msg-type (loop for s in payload-segments
				  when (eql :st (mn-tag s))
				  return (mn-de-val (car (mn-content s)))))
	 (kintern msg-type))))))

(defmethod print-object ((obj msg-neutral-msg) stream)
  (with-slots (header-segments payload-segments) obj
    (etypecase (car header-segments)
      (mn-header-una ; EDIFACT
       (if-bind (unh (car (just-type 'mn-header-unh header-segments)))
		(with-slots (msg-type) unh
		  (format stream "#<msg-neural-msg (~A segs) ~A>" 
			  (length payload-segments) msg-type))
		(format stream "#<msg-neural-msg no-type!>")))
      (mn-header-isa ; X12
       (if-bind (msg-type (loop for s in payload-segments
				when (eql :st (mn-tag s))
				return (mn-de-val (car (mn-content s)))))
		(format stream "#<msg-neural-msg (~A segs) X12-~A>" 
			(length payload-segments) msg-type)
		(format stream "#<msg-neural-msg no-type!>"))))))

(defclass mn-segment ()
  ((mn-tag :reader mn-tag :initform nil)
   (mn-content :reader mn-content :initform nil)
   (mn-next :reader mn-next :initform nil)
   (mn-prev :reader mn-prev :initform nil)
   (line-number :reader line-number :initform nil)
   (assigned-ctr :accessor assigned-ctr :initform nil)))

(defclass edifact-mn-segment (mn-segment) ())
(defclass x12-mn-segment (mn-segment) ())


;;; These are EDIFACT-specific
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

;;; These are X12-specific (properties NYI)

(defclass mn-header-isa () ())
(defclass mn-header-gs () ())
(defclass mn-trailer-se () ())
(defclass mn-trailer-ge () ())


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
(defmethod mn-segment-string ((mn-segment edifact-mn-segment))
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
			;; for next = (third elems)
			for val = (and elem (mn-de-val elem))
			when elem do
			;; skip over to whatever element we are now on.
			(loop for i from (+ 10 (pos-in-seg prev)) to (pos-in-seg elem) by 10 
			      do (write-char #\+ s))
			(loop for i from (+ 1 (if (typep prev 'sa-mn-de) 1 (pos-in-celem prev)))
			      to (pos-in-celem elem) do (write-char #\: s))
			(unless (eql :ignore val) 
			  (format s "~A" val)))))
	(format nil "~A'" mn-tag))))

(defmethod mn-segment-string ((mn-segment x12-mn-segment))
  "Return a string in X12 form, of mn-segment (an X12 segment)."
  (with-slots (mn-tag mn-content) mn-segment
    (if mn-content
	(format nil "~A~A" 
		mn-tag 
		(with-output-to-string (s)
		  (loop for i from 1 to (pos-in-seg (car mn-content)) do (write-char #\* s))
		  (loop for i from 1 to (1- (pos-in-celem (car mn-content))) do (write-char #\: s))
		  (let ((val (mn-de-val (car mn-content))))
		    (unless (eql val :ignore) (princ val s)))
		  (loop for elems on mn-content 
			for prev = (first elems)
			for elem = (second elems)
			;;for next = (third elems)
			for val = (and elem (mn-de-val elem))
			when elem do
			;; skip over to whatever element we are now on.
			(loop for i from (1+ (pos-in-seg prev)) to (pos-in-seg elem)
			      do (write-char #\* s))
			(loop for i from (+ 1 (if (typep prev 'sa-mn-de) 1 (pos-in-celem prev)))
			      to (pos-in-celem elem) do (write-char #\: s))
			(unless (eql :ignore val) 
			  (format s "~A" val)))))
	  (format nil "~A" mn-tag))))

