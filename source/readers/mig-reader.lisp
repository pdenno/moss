
;;; Purpose: Read the MOSS Data Matrix Table (output in OpenOffice CSV) and create 
;;;;         container objects organized by named segment groups.
;;;
;;; Date: 2007-10-20

;;; TO DO
;;;  (4) Header/Trailer Elements
;;;  (5) Cardinality & field length
;;;
;;; Reminder(1): Walking up and down the table to gather *EDI* information
;;;              is a mistake. It is OK to get the "object name" because, by 
;;;              convention, I use that as a heading, and I can enter it anywhere.
;;;
;;; Reminder(2): Data Matrix Column B (now called "MOSS Glossary Term") will serve to
;;;              gather components of a segment together when they might spread out
;;;              over discontiguous rows of the DM. 


(in-package :readers)

(defvar *msg-type* :not-set "Dynamically bound to the message-type e.g. :desadv")
(defparameter *containers* nil "A list of all containers made.")
(defparameter *container-plans* (make-hash-table) 
  "Indexed by message keyword, it contains the msg-ctr produced by reading the data matrix.")
(defvar *uniqified-strings* (make-hash-table :test #'equal) 
  "A count of strings that have been used as names, indexed by the string 'root' (prefix)")



(defparameter *moss-message-types* '(:orders :deljit :desadv :invoic :iftmin :iftmbf :iftmbc :iftmcs 
				     #-moss.exe :309 :iftman :recadv #-moss.exe :315)
  "A list of the messages from the Data Matrix Table that can be processed.")

(defgeneric x12-p (thing))

(defmethod x12-p ((msg-name symbol))
  "Returns T if msg-name names a ANSI X12 message."
  (not (= 6 (length (string msg-name)))))

(defmethod x12-p ((obj t))
  (break "x12-p on ~A" obj))

(declaim (inline msg-type-type))
(defun msg-type-type (thing)
  "Return a constant naming a trie database containing information about THING,
   which can name a message, for be a container."
  (if (x12-p thing) :x12 :edifact))

(defmacro macrowork (&rest vars)
  "Return a conditionally executed trie-add form for each variable in VARS."
  `(progn
    ,@(mapcar #'(lambda (v) 
		  `(when ,v (trie-add (list ',(intern (format nil "MIG-~A" v)) *msg-type* row ,v))))
	      vars)))

(defun query3.3 (pred msg-type row &key edi)
  "Return the third position from the ternary relation PRED where the first
   two args are MSG-TYPE and ROW. If EDI=T, run it against an EDI database."
  (fourth 
   (if edi
       (with-trie-db ((msg-type-type msg-type))
	 (trie-query `(,pred ,msg-type ,row ?val)))
       (trie-query `(,pred ,msg-type ,row ?val)))))

(defun query3.2 (pred val1 val3 &key db)
  "Return the second position from the ternary relation PRED where the first
   args is MSG-TYPE and third is VAL. If EDI=T, run it against an EDI db."
  (third
   (with-trie-db (db)
     (trie-query `(,pred ,val1 ?x ,val3)))))

(declaim (inline just-type))
(defun just-type (type &optional (lis *containers*))
  (remove-if-not #'(lambda (x) (typep x type)) lis))

(defparameter *edipaths-for-validation* (make-array 1800))

#+nil
(defun tryme ()
  (setf tr::*trie-db* (tr::find-db :mig)))

;;;=========================================================
;;; Toplevel
;;;=========================================================
(defun read-dm-msg (msg-type &key (validate-p t) classes-and-examples-p)
  "Toplevel function: Read a spreadsheet representing a MOSS Message type MIG
   and create the container plan describing it."
  (unless msg-type (error "Provide a keyword for msg-type, e.g. :deljit"))
  (setf *msg-type* msg-type) ; pod OK to set it?
  (let ((*msg-type* msg-type)
	(*package* (find-package :readers)))
    (setf *containers* nil)
    (read-mig-table 
     :pathname (if (member :pilot *features*)
		   (if (member :moss.exe *features*)
		       #P"moss:data;datamatrix;pilot;data-matrix.csv"
		       #P"/home/pdenno/moss/svn/trunk/data-matrix/pilot/data-matrix.csv")
		   (if (member :moss.exe *features*)
		       #P"moss:data;datamatrix;data-matrix.csv"
		       #P"/home/pdenno/moss/svn/trunk/data-matrix/data-matrix.csv"))
     :msg-type msg-type :start-column (start-column msg-type))
    (validate-unique-property-names msg-type)
    ;; For debugging...
    (setf tr::*trie-db* (find :mig tr::*the-databases* :key #'tr::name))
    (with-trie-db (:mig)
      (let ((container-plan (build-container-plan msg-type)))
	(setf (gethash msg-type *container-plans*) container-plan)
	(when validate-p (validate))
	(when classes-and-examples-p (make-example-edi container-plan))
	container-plan))))

(defun read-all-data-matrix-messages ()
  "Called from system initialization to populate *container-plans*."
  (loop for msg-type in *moss-message-types* do
	 (format t "~2%;;;======= Reading ~A  =======" msg-type)
	 (read-dm-msg msg-type :validate-p t))
  (with-trie-db (:mig) (clear-tries)))

(defun column2number (col-str)
  "Convert COL-STR, a string of length 1 or 2 designating a column of 
   the data matrix to its column number. (column='A' is column 1...)"
  (flet ((char2num (c) (- (char-code c) 64)))
    (cond ((= 1 (length col-str)) (char2num (aref col-str 0)))
	  ((= 2 (length col-str))
	   (+ (* 26 (char2num (aref col-str 0)))
	      (char2num (aref col-str 1)))))))

#+pilot
(defun start-column (msg-type)
  "Return a start column (number for subseq) for where in the matrix the 
   message-type specific information begins."
  (ecase msg-type
    (:orders (column2number "E"))
    (:delfor (column2number "O"))
    (:deljit (column2number "Y"))
    (:desadv (column2number "AI"))
    (:invoic (column2number "AS"))
    (:catair (column2number "BC"))
    (:204    (column2number "BI"))
    (:iftmin (column2number "BT"))
    (:iftmbf (column2number "CD"))
    (:iftmbc (column2number "CN"))
    (:iftmcs (column2number "CX"))
    (:cuscar (column2number "DH"))
    (:309    (column2number "DR"))
    (:iftman (column2number "EB"))
    (:recadv (column2number "EL"))
    (:315    (column2number "EV"))))


#-pilot		      
(defun start-column (msg-type)
  "Return a start column (number for subseq) for where in the matrix the 
   message-type specific information begins."
  (ecase msg-type
    (:deljit (column2number "E"))
    (:desadv (column2number "O"))
    (:invoic (column2number "Y"))
    (:iftmin (column2number "AQ"))
    (:iftmbf (column2number "BA"))
    (:iftmcs (column2number "BK"))
    (:cuscar (column2number "BU"))
    (:309    (column2number "CE"))
    (:iftman (column2number "CO"))))
  
(defun read-mig-table (&key pathname msg-type start-column)
  "Read Mike's MIG table into tries. The toplevel function is read-dm-msg, not this."
  (with-open-file (csv pathname :direction :input)
    (ensure-trie-db :mig)
    (with-trie-db (:mig)
      (loop for line = (read-line csv nil :eof)
	    for line-data = (split line #\|)
	    for row from 1 with example = nil
	    until (eql line :eof)
	    unless (or (char= (char line 0) #\|) (< row 5)) do
	    (dbind (property-name object-name example-typical field-length   ;; a b c d -- that the constant stuff.
		    msg-pos tag elem-num sg-qualifiers instance-qualifiers   ;; e f g h i 
		    celem-hint comment edipath status example-except &rest ignore)  ;; j k l m n 
		(mapcar #'mig-normalize 
			(append (subseq line-data 0 4)
				(subseq line-data (1- start-column) (+ start-column 10))))
	      (declare (ignore ignore))
;	      (VARS row)
;	      (VARS property-name object-name cardinality field-length      
;		    msg-pos tag elem-num sg-qualifiers instance-qualifiers
;		    celem-hint comment edipath status)
	      (setf (aref *edipaths-for-validation* row) (string-trim '(#\Space) edipath))
	      (trie-add `(mig-pretty-name ,msg-type ,row ,property-name))
	      (setf property-name (text2property-name property-name))
	      (setf example (or example-except example-typical))
	      (when object-name (setf object-name (text2property-name object-name)))
	      (when celem-hint (setf celem-hint (kintern celem-hint)))
	      (when status (setf status (kintern status)))
	      (macrowork property-name object-name example sg-qualifiers   ;; a b d h
			 instance-qualifiers msg-pos tag elem-num  ;; e f g i
                         celem-hint comment status field-length))
	    when (eql :eof (peek-char nil csv nil :eof))
	    do
	    (trie-add `(mig-rows-read ,msg-type ,row))
	    (loop for i from 5 to row 
		  when (trie-query `(mig-elem-num ?msg ,i ?elem))
		  do (mk-property msg-type i))
	    (return-from read-mig-table nil)))))

(defun mig-normalize (str) 
  "Interprete raw string."
  (let ((trimmed (string-trim '(#\Space) str)) n)
    (cond ((equal trimmed "") nil)
	  ((numberp (setf n (read-from-string trimmed))) n)
	  (t (string-trim '#(#\Space #\") trimmed)))))

;;;====================================================================
;;; Create an container "build plan"
;;;====================================================================
;;; Classes to define a 'mapping plan' and record information about the row read from table (a property).
;;; Note that everything has a pos-in-seg and pos-in-celem. In the 'upper' containers these are zero.
(defclass container ()
  ((msg-type :reader msg-type)
   (name :accessor name :initarg :name :initform nil) ; The table property-name, it will also be the xsd:name.
   (parent :accessor parent :initarg :parent :initform nil) ; the container containing 
   (pos-in-msg :accessor pos-in-msg :initarg :pos-in-msg :initform 0)
   (pos-in-seg :reader pos-in-seg :initarg :pos-in-seg :initform 0)
   (pos-in-celem :reader pos-in-celem :initarg :pos-in-celem :initform 0)
   ;; A list of lists of the form (seg-group-num tag elem). It may be the case that
   ;; the elem value is not an elem of tag, but rather of another segment in this segment group.
   (sg-qualifiers :accessor sg-qualifiers :initarg :sg-qualifiers :initform nil)
   ;; A list similar to sg-qualifiers, but to identify this segment instance 
   ;; (of many) in the segment group (not an EDIFACT notion). 
   (instance-qualifiers :initarg :instance-qualifiers :reader instance-qualifiers :initform nil)
   (sg-num :reader sg-num :initarg :sg-num :initform 0) ; The segment group number (what appears on EDI View html page).
   (object-name :reader object-name :initarg :object-name :initform nil) ; the names of containing sgrps. 
   (row-with-tag :reader row-with-tag :initarg :row-with-tag :initform nil) ; row in table of containing segment 
   ;; segment group numbers, if nested, most specific is last. 
   (nesting :reader nesting :initarg :nesting :initform nil) 
   ;(status :reader status :initarg :status :initform :m)
   (content :accessor content :initarg :content :initform nil) ; container and edipath objects in presentation order.
   (example-obj :accessor example-obj :initform nil)
   (xsd :accessor xsd :initform nil)
   (restriction :accessor restriction :initform nil)
   (ctr-id :reader ctr-id)))

(defvar *ctr-id* 0 "An unique identifier of a container")

(defmethod initialize-instance :after ((obj container) &key)
  (with-slots (msg-type ctr-id) obj 
    (setf msg-type *msg-type*)
    (setf ctr-id (incf *ctr-id*)))
  (push obj *containers*))

;;; Here to get around compiling problem.
(defmethod x12-p ((ctr container))
  (x12-p (msg-type ctr)))

(defclass msg-ctr  (container) ())
(defclass segm-ctr (container) 
  ((tag :reader tag :initarg :tag))) ; segment of the container, e.g. :NAD
(defclass sgrp-ctr (container) ())

(defclass comp-ctr (container)  
  ((tag :reader tag :initarg :tag) ; segment of the container, e.g. :NAD
   (celem-num :reader celem-num :initarg :celem-num :initform nil))) ; composite elem (no elem-num) )      

;;; A class to track where a property is included in the MIG-defined EDI message.
(defclass de-ctr (container) ; AKA 'DE' and 'data element'
  ((row :reader row :initarg :row) 
   (pretty-name :reader pretty-name :initarg :pretty-name)
   (tag :reader tag :initarg :tag) ; segment of the property, e.g. :NAD
   ;; A list of lists of the form (seg-group-num tag elem). It may be the case that
   ;; the elem value is not an elem of tag, but rather of another segment in this segment group.
   (celem-num :reader celem-num :initarg :celem-num :initform nil) ; composite elem (no elem-num) 
   (elem-num :reader elem-num :initarg :elem-num :initform nil)     ; the element of this property, e.g. 3035
   (comment :initarg :comment :initarg nil)
   (example-data :reader example-data :initarg :example-data :initform "")
   (field-length :reader field-length :initarg :field-length :initarg nil)
   ;; Our notion of status describes the business need, it differs from the notions of status
   ;;  in the schema, which need not (cannot, really) be recorded in containers. 
   (status :reader status :initarg :status)))

(defmethod print-object ((obj container) stream)
  (with-slots (name) obj
    (let ((edi-path (edipath-string obj)))
      (typecase obj
	(msg-ctr  (format stream "#<msg-ctr ~A EDIPath=~A>" name edi-path))
	(segm-ctr (format stream "#<segm-ctr ~A EDIPath=~A>" name edi-path))
	(comp-ctr (format stream "#<comp-ctr ~A EDIPath=~A>" name edi-path))
	(container (format stream "Abstract container!"))))))

(defmethod print-object ((obj sgrp-ctr) stream)
  (with-slots (name sg-num) obj
    (format stream "#<sgrp-ctr (~A) ~A>" sg-num name)))

(defmethod print-object ((obj de-ctr) stream)
  "For diagnostics, of course. This gets the property name and table row onto the object description."
  (with-slots (name row) obj
      (format stream "{DataElement ~A (row ~A) EDIPath=~A}" name row (edipath-string obj))))

(defvar *composite-containers* nil "All composite containers created for the message type.")
(defvar *segment-containers* nil "All the segment containers created for the message type.")
(defun build-container-plan (msg-type)
  "Define a hierarchical structure of containers (msg- sgrp- segm- comp-ctr) and 
   populate them with de-ctrs."
  (clrhash *uniqified-strings*)
  (setf *composite-containers* nil)
  (setf *segment-containers* nil)
  (build-composites)
  (build-segments)
  (build-null-segments)
  (let ((toplevel (make-instance 'msg-ctr :name msg-type)))
    (build-segment-group-plan toplevel)
    ;; This is perhaps the first place it is safe to use
    ;; sort-containers, since, ctr.content is now established.
    (depth-first-search toplevel 
			#'fail
			#'content
			:do #'(lambda (n) (setf (content n) 
						(sort-containers (content n)))))
    toplevel))

(defun build-composites ()
  "Create and populate composities for all of the DE that are in one."
  (setf *composite-containers* nil)
  (loop for de in (just-type 'de-ctr)
	when (celem-num de) do (ensure-composite-for de))
  *composite-containers*)

(defun ensure-composite-for (de-ctr)
  "Find or make a composite-container for the property, place it in it."
  (with-slots (sg-qualifiers instance-qualifiers object-name celem-num 
	       tag pos-in-msg pos-in-seg row-with-tag sg-num nesting)  de-ctr
    (let ((ctr (or 
		(find-if 
		 #'(lambda (ctr)
		     (and (= (pos-in-msg ctr) pos-in-msg) ; 2008-08-26
			  ; 2008-09-12 (string= object-name (object-name ctr))
			  (equal (sg-qualifiers ctr) sg-qualifiers)
			  (equal (instance-qualifiers ctr) instance-qualifiers)
			  (eql (tag ctr) tag)
			  (eql (celem-num ctr) celem-num)))
		 *composite-containers*)
		  (make-instance 'comp-ctr
				 :name (uniqify-string (format nil "~A_~A_~A"
							       object-name tag celem-num))
				 :tag tag
				 :object-name object-name
				 :nesting nesting
				 :sg-num sg-num
				 :celem-num celem-num
				 :instance-qualifiers instance-qualifiers
				 :sg-qualifiers sg-qualifiers
				 :pos-in-msg pos-in-msg
				 :pos-in-seg pos-in-seg
				 :row-with-tag row-with-tag))))
      (pushnew ctr *composite-containers*)
      (setf (parent de-ctr) ctr)
      (push de-ctr (content ctr))
      ctr)))

(defun build-segments ()
  "Create and populate segments for all of the DE that are in one."
  (setf *segment-containers* nil)
  (loop for de in (append (just-type 'de-ctr) (just-type 'comp-ctr))
	unless (and (typep de 'de-ctr) (celem-num de)) ; then it is also in a composite
	do (ensure-segment-for de))
  *segment-containers*)

(defun ensure-segment-for (ctr)
  "Find or make a segm-ctr for the property or comp-ctr, place it in it."
  (with-slots (sg-qualifiers instance-qualifiers object-name 
	       tag pos-in-msg row-with-tag sg-num nesting)  ctr
    (let ((seg (or 
		(find-if 
		 #'(lambda (seg)
		     (and (= (pos-in-msg seg) pos-in-msg) ; 2008-08-26
			  ; 2008-09-12 (string= object-name (object-name seg))
			  (equal (sg-qualifiers seg) sg-qualifiers)
			  (equal (instance-qualifiers seg) instance-qualifiers)
			  (eql (tag seg) tag)))
		 *segment-containers*)
		  (make-instance 'segm-ctr
				 :name (uniqify-string (format nil "~A_~A"
							       object-name tag))
				 :tag tag
				 :object-name object-name
				 :nesting nesting
				 :sg-num sg-num
				 :instance-qualifiers instance-qualifiers
				 :sg-qualifiers sg-qualifiers
				 :pos-in-msg pos-in-msg
				 :row-with-tag row-with-tag))))
      (pushnew seg *segment-containers*)
      (setf (parent ctr) seg)
      (push ctr (content seg))
      seg)))

;;; validate-trigger-element-exists is still required. This one creates
;;; segments needed for 'containerizing.' v-t-e-e only adds triggers to
;;; existing segment groups. 
(defun build-null-segments ()
  "It may be the case that there are no data-elements at a segment group
   needed to because others are nested in it. This creates a null trigger
   in such situations."
  (let* ((de-ctrs (just-type 'de-ctr))
	 (all-used-sgs (sort (remove-duplicates (mapappend #'nesting de-ctrs) :test #'=) #'<)))
    (loop for sg-num in all-used-sgs with obj = nil
	  unless (find sg-num (just-type 'segm-ctr) :key #'sg-num :test #'=) ; updated with each iteration.
	  do (mvb (tag pos) (edi-trigger-segment *msg-type* sg-num)
	       (push 
		(setf obj 
		      (make-instance 'segm-ctr
				     :name (uniqify-string (format nil "null_~A" tag))
				     :tag tag
				     :parent nil ; In build, don't know it yet. 
				     :pos-in-msg pos
				     :sg-qualifiers nil ; POD Is this always true?
				     :instance-qualifiers nil ; ditto?
				     :sg-num sg-num
				     :object-name (format nil "NULL-~A" tag)
				     :nesting (edifact-seq-num-nesting *msg-type* pos)
				     :row-with-tag (decf *null-trigger-rows*)))
		*segment-containers*)
	       (warn 
		(strcat
		 (format nil "Adding a null ~A segment (~A) to create a segment group ~A," tag obj sg-num)
                 (format nil " (position ~A) needed for containerizing." pos)))))))



(defun build-segment-group-plan (ctr)
  "Recursive function over CTR = msg- or sgrp-ctrs to build a container plan.
   SG-NUM is the segment group number under which things are collected,
   SG-QUALS are the sg-qualifiers, if any, that identify the instance of the segment group 
   for which the container (returned value)  is created."
  (let ((children (child-population ctr)))
    (setf (content ctr) children)
    (loop for c in children do (setf (parent c) ctr))
    (loop for c in (just-type 'sgrp-ctr children)
	  do (build-segment-group-plan c))
    ctr))

(defun child-population (ctr)
  "Return a list of containers that are 'visible from'
   (directly contained in) the argument container a (MSG-CTR or SGRP-CTR)."
  (append ;; properties (thus segments) visible at this level... 
   (loop for p in *segment-containers*
	 when (or 
	       (and (typep ctr 'msg-ctr) (null (nesting p)))
	       (and (typep ctr 'sgrp-ctr)
		    (and (nesting p) (= (sg-num ctr) (last1 (nesting p))))
					; POD order must be identical
		    (equal (sg-qualifiers ctr) (sg-qualifiers p))))
	 collect p)
   ;; segment-groups visible at this level. 
   ;; Specifically they are:
   ;; (1) directly nested in CTR (can scan the properties for these)
   ;; (2) One for each sg-qualifiers for that segment (can scan properties for these too). 
   ;; (3) Match the parent's sg-qualifiers or do not have sg-qualifiers??? 2008-05-24
   (loop for seq-num in (append (remove-duplicates 
				 (mig-all-segment-seq-nums *msg-type*)
				 :test #'equal
				 :key #'(lambda (x) (last1 (edifact-seq-num-nesting *msg-type* x))))
				(mapcar #'pos-in-msg (remove-if-not #'minusp (just-type 'segm-ctr) 
								    :key #'row-with-tag)))
	 for nesting = (edifact-seq-num-nesting *msg-type* seq-num) ;; most specific last
	 for contained-sg = (last1 (butlast nesting))
	 for new-sg-num = (last1 nesting)
	 when (or (and (typep ctr 'msg-ctr) (single-p nesting))
		  (and (sg-num ctr) contained-sg (= (sg-num ctr) contained-sg)))
	 append (segment-groups-at new-sg-num (sg-qualifiers ctr)))))

(defun consistent-qualifiers-p (quals1 quals2)
  "Returns T if the qualifiers QUALS1 and QUALS2 match"
  (loop for (sg-num1 tag1 test1) in quals1 do
	(loop for (sg-num2 tag2 test2) in quals2 do
	      (when (and (= sg-num1 sg-num2)
			 (eql tag1 tag2))
		(unless (string= test1 test2)
		  (return-from consistent-qualifiers-p nil)))))
  t)

(defun segment-groups-at (sg-num parent-quals)
  "Return a list of sgrp-ctrs for a given sg-num. To do this, find all the data element
   with that sg-num. Collect the unique sg-qualifiers for SG-NUM and create a container
   for each. Populate the returned sgrp-ctr with the segm-ctrs satisfying the sg-qualifiers."
  (let ((segs (segments-in-segment-group-number sg-num)))
    ;; 2008-05-24 Parent identity matters: only keep content consistent with qualifiers on the parent *instance*. 
    (setf segs (remove-if-not #'(lambda (s) (consistent-qualifiers-p parent-quals (sg-qualifiers s))) segs))
    ;; Only keep segment qualifiers that concern this segment group (2008-05-24 or its parents).
    (loop for quals in (remove-duplicates 
			(mapcar #'(lambda (p) 
				    (remove-if-not #'(lambda (q) (<= (car q) sg-num))
						   (sg-qualifiers p))) segs)
			:test #'equal)
	  for content = 
	  (if quals 
	      ;; There are qualifiers on this segment group, child must have all of them.
	      (remove-if-not #'(lambda (p) (every #'(lambda (q) (member q (sg-qualifiers p) :test #'equal)) quals))
			     segs)
	      (remove-if #'(lambda (p) (member sg-num (sg-qualifiers p) :key #'car :test #'=))
			   segs))
	  for pos-in-msg =  (query3.3 'segment-group.pos *msg-type* sg-num :edi t)
	  with new-container = nil
	  when content collect 
	  (setf new-container
		(make-instance
		 'sgrp-ctr 
		 :name (uniqify-string 
			(format nil "~A_SG~A" (object-name (car (sort content #'< :key #'pos-in-msg))) sg-num))
		 :content content
		 :nesting (edifact-seq-num-nesting *msg-type* pos-in-msg)
		 :sg-qualifiers quals :sg-num sg-num
		 :row-with-tag (row-with-tag (car content))
		 :object-name (object-name (car content))
		 :pos-in-msg pos-in-msg))
	  and do 
	  (loop for c in content do (setf (parent c) new-container)))))
  


(defvar *zippy* nil "diagnostics")

(declaim (inline composite-p))
(defun composite-p (container)
  "Return T if the argument CONTAINER is a data element of a composite."
  (and (typep container 'de-ctr)
       (not (zerop (pos-in-celem container)))))

;;; N.B. Contains-p is used in container-sort, and it uses ctr.content.
;;; ctr.content is not established until after build-container-plan. So 
;;; you cannot use this or sort-containers in build-container-plan.
(defmethod contains-p ((x container) (y container))
  "Returns T if X contains Y."
  (not (eql :fail (depth-first-search x #'(lambda (n) (eql n y)) #'content))))

(defun sort-containers (ctr-list)
  "Place objects in presentation order. 
   CTL-LIST is a list of containers visible at the current container."
  (sort ctr-list #'container-sort-fn)) 

(defparameter *bogo-trace* nil)

(defmacro bogo-trace ((diag-str) &body body)
  "Because lispworks trace doesn't work!!!"
 (declare (ignorable diag-str))
  `(progn ,@body))
;  `(progn 
;    (when *bogo-trace*
;      (format t "~2% ~A: " ,diag-str)
;      (format t "~%   x = ~A" x)
;      (format t "~%   y = ~A" y))
;    (let ((result ,@body))
;      (when *bogo-trace* (VARS result))
;      result)))

(defgeneric container-sort-fn (x y))
(defmethod container-sort-fn ((x msg-ctr) (y t)) t)

;;; Idea of checking nesting first is that if nested, details of pos-in-msg, pos-in-seg 
;;; are irrelevant, need to look at how the segment groups containing are sequenced.
;;; 2008-05-24: ...and that just got harder.

;;; Before 2008-05-24 (sgrp-ctr sgrp-ctr) was:
;;;    (if (= (pos-in-msg x) (pos-in-msg y))
;;;	(string< (name x) (name y))
;;;	(< (pos-in-msg x) (pos-in-msg y)))))
;;; That is if at same position, sort by name otherwise:
;;;  - Before 2008-05-24: pick first by pos-in-msg
;;;  - After 2008-05-24:  -  x contains y --> t
;;;                          y contains x --> nil
;;;                          x                  
(defmethod container-sort-fn ((x sgrp-ctr) (y sgrp-ctr))
  "Return t if container x goes before y in the EDIFACT message presentation order."
  (bogo-trace ("sgrp sgrp")
    (cond ((= (pos-in-msg x) (pos-in-msg y))
	   (string< (name x) (name y)))
	  ((contains-p x y) t)
	  ((contains-p y x) nil)
	  ((member (sg-num y) (nesting x))
	   (container-sort-fn (parent x) y))
	  ((member (sg-num x) (nesting y))
	   (container-sort-fn x (parent y)))
	  (t (< (pos-in-msg x) (pos-in-msg y))))))


(defmethod container-sort-fn ((x sgrp-ctr) (y msg-ctr)) nil)

;;; X is a sgrp-ctr, if Y is contained-in X X, else compare on parent
(defmethod container-sort-fn ((x sgrp-ctr) (y t))
  (bogo-trace ("sgrp t")
    ;; 2008-05-24 Before today this function was just (< (pos-in-msg x) (pos-in-msg y))
    ;; but if y is a segment nested in only some *instance* of the container (e.g.
    ;; IFTMBF SG15 is only in the SG15 where SG10 NAD.3035=FW, then we have to know
    ;; whether this is the sgrp-ctr that contains it. Calling with parent here
    ;; just shifts the work onto the method (sgrp-ctr sgrp-ctr).
    ;; 2008-07-23 - adding test for y being at toplevel.  POD Insufficient?
    (cond ((contains-p x y) t)
	  ((null (nesting y)) 
	   (< (pos-in-msg x) (pos-in-msg y)))
	  (t (container-sort-fn x (parent y))))))

(defun all-sgrp-of (ctr)
  "Return all the segment groups CTR is contained in, most general first."
  ;(remove-if-not #'(lambda (x) (typep x 'sgrp-ctr)) (path-to ctr)))
  (mapcar #'(lambda (sg-num) (sgrp-ctr-of ctr sg-num)) (nesting ctr)))

;;; Should be a util?
(defun first-diff (lis1 lis2 &key (test #'eql))
  "Return list of the first element of lis1 and lis2 that differ. (Same length)"
  (loop for x in lis1
	for y in lis2
	unless (funcall test x y) return (list x y)))

(defmethod container-sort-fn ((x segm-ctr) (y segm-ctr))
  (bogo-trace ("segm segm")
    (let* ((nesting-x (nesting x))
	   (nesting-y (nesting y))
	   (sgrp-x (and nesting-x (all-sgrp-of x)))
	   (sgrp-y (and nesting-y (all-sgrp-of y))))
      (cond ((equal nesting-x nesting-y)
	     (if (or (null nesting-x) (equal sgrp-x sgrp-y))
		 (if (= (pos-in-msg x) (pos-in-msg y))
		     (string< (name x) (name y)) ; arbitrary multiple occurrences (e.g. MEA gross/net weight)
		     (< (pos-in-msg x) (pos-in-msg y)))
		 (apply #'container-sort-fn (first-diff sgrp-x sgrp-y))))
	    (nesting-x (container-sort-fn (sgrp-ctr-of x (last1 nesting-x)) y))
	    (nesting-y (not (container-sort-fn (sgrp-ctr-of y (last1 nesting-y)) x)))))))

(defmethod container-sort-fn ((x segm-ctr) (y msg-ctr)) nil)

(defmethod container-sort-fn ((x segm-ctr) (y t))
  (bogo-trace ("segm t")
    (let* ((nesting-x (nesting x))
	   (nesting-y (nesting y))
	   (sgrp-x (and nesting-x (all-sgrp-of x)))
	   (sgrp-y (and nesting-y (all-sgrp-of y))))
      (cond ((contains-p x y) t)
	    ((contains-p y x) nil)
	    ((equal nesting-x nesting-y) 
	     (if (or (null nesting-x) (equal sgrp-x sgrp-y))
		 (if (= (pos-in-msg x) (pos-in-msg y)) ; x cannot be in same pos as a sgrp-ctr
		     (container-sort-fn x (containing-segm-ctr y))  ; so y is a comp or de
		     (< (pos-in-msg x) (pos-in-msg y)))
		 (apply #'container-sort-fn (first-diff sgrp-x sgrp-y))))
	     (nesting-x (container-sort-fn (sgrp-ctr-of x (last1 nesting-x)) y))
	     (nesting-y (not (container-sort-fn (sgrp-ctr-of y (last1 nesting-y)) x)))))))


(defmethod container-sort-fn ((x comp-ctr) (y msg-ctr)) nil)

(defmethod container-sort-fn ((x comp-ctr) (y sgrp-ctr))
  (if (contains-p y x) nil (container-sort-fn (containing-segm-ctr x) y)))

(defmethod container-sort-fn ((x comp-ctr) (y segm-ctr))
  (if (contains-p y x) nil (container-sort-fn (containing-segm-ctr x) y)))

(defmethod container-sort-fn ((x comp-ctr) (y comp-ctr))
  (bogo-trace ("comp comp")
    (let* ((nesting-x (nesting x))
	   (nesting-y (nesting y))
	   (sgrp-x (and nesting-x (all-sgrp-of x)))
	   (sgrp-y (and nesting-y (all-sgrp-of y))))
      (cond ((equal nesting-x nesting-y)
	     (if (or (null nesting-x) (equal sgrp-x sgrp-y))
		 (if (= (pos-in-msg x) (pos-in-msg y))
		     (if (= (pos-in-seg x) (pos-in-seg y))
			 (container-sort-fn (parent x) (parent y))
			 (< (pos-in-seg x) (pos-in-seg y)))
		     (container-sort-fn (containing-segm-ctr x) (containing-segm-ctr y)))
		 (apply #'container-sort-fn (first-diff sgrp-x sgrp-y))))
	    (nesting-x (container-sort-fn (sgrp-ctr-of x (last1 nesting-x)) y))
	    (nesting-y (not (container-sort-fn (sgrp-ctr-of y (last1 nesting-y)) x)))))))

(defmethod container-sort-fn ((x comp-ctr) (y de-ctr))
  (bogo-trace ("comp de")
    (let* ((nesting-x (nesting x))
	   (nesting-y (nesting y))
	   (sgrp-x (and nesting-x (all-sgrp-of x)))
	   (sgrp-y (and nesting-y (all-sgrp-of y))))
      (cond ((contains-p x y) t)
	    ((equal nesting-x nesting-y)
	     (if (or (null nesting-x) (equal sgrp-x sgrp-y))
		 (if (= (pos-in-msg x) (pos-in-msg y))
		     (if (= (pos-in-seg x) (pos-in-seg y)) ; then in two of multiple segs.
			 (container-sort-fn (containing-segm-ctr x)
					    (containing-segm-ctr y))
			 (< (pos-in-seg x) (pos-in-seg y)))
		     (< (pos-in-msg x) (pos-in-msg y)))
		 (apply #'container-sort-fn (first-diff sgrp-x sgrp-y))))
	    (nesting-x (container-sort-fn (sgrp-ctr-of x (last1 nesting-x)) y))
	    (nesting-y (not (container-sort-fn (sgrp-ctr-of y (last1 nesting-y)) x)))))))

(defmethod container-sort-fn ((x de-ctr) (y de-ctr))
  (bogo-trace ("de de")
    (let* ((nesting-x (nesting x))
	   (nesting-y (nesting y))
	   (sgrp-x (and nesting-x (all-sgrp-of x)))
	   (sgrp-y (and nesting-y (all-sgrp-of y))))
      (cond ((equal nesting-x nesting-y)
	     (if (or (null nesting-x) (equal sgrp-x sgrp-y))
		 (cond ((= (pos-in-msg x) (pos-in-msg y))
			(cond ((= (pos-in-seg x) (pos-in-seg y)) ; mult > 1
			       (if (pos-in-celem x)
				   (if  (= (pos-in-celem x) (pos-in-celem y))
					(container-sort-fn (containing-segm-ctr x) 
							   (containing-segm-ctr y))
					(< (pos-in-celem x) (pos-in-celem y)))
				   (container-sort-fn (containing-segm-ctr x) 
						      (containing-segm-ctr y))))
			      (t (< (pos-in-seg x) (pos-in-seg y)))))
		       (t (< (pos-in-msg x) (pos-in-msg y))))
		 (apply #'container-sort-fn (first-diff sgrp-x sgrp-y))))
	    (nesting-x (container-sort-fn (sgrp-ctr-of x (last1 nesting-x)) y)) 
	    (nesting-y (not (container-sort-fn (sgrp-ctr-of y (last1 nesting-y)) x)))))))

(defmethod container-sort-fn ((x de-ctr) (y msg-ctr))
  (bogo-trace ("de msg")
    nil))

(defmethod container-sort-fn ((x de-ctr) (y sgrp-ctr))
  (bogo-trace ("de sgrp")
    (if (contains-p y x) nil (container-sort-fn (containing-segm-ctr x) y))))

(defmethod container-sort-fn ((x de-ctr) (y segm-ctr))
  (bogo-trace ("de segm")
    (if (contains-p y x) nil (container-sort-fn (containing-segm-ctr x) y))))

(defmethod container-sort-fn ((x de-ctr) (y comp-ctr))
  (bogo-trace ("de t")
    (let* ((nesting-x (nesting x))
	   (nesting-y (nesting y))
	   (sgrp-x (and nesting-x (all-sgrp-of x)))
	   (sgrp-y (and nesting-y (all-sgrp-of y))))
      (cond ((contains-p y x) nil)
	    ((equal nesting-x nesting-y)
	     (if (or (null nesting-x) (equal sgrp-x sgrp-y))
		 (if (= (pos-in-msg x) (pos-in-msg y))
		     (if (= (pos-in-seg x) (pos-in-seg y)) ; then in two of multiple segs.
			 (container-sort-fn (containing-segm-ctr x)
					    (containing-segm-ctr y))
			 (< (pos-in-seg x) (pos-in-seg y)))
		     (< (pos-in-msg x) (pos-in-msg y)))
		 (apply #'container-sort-fn (first-diff sgrp-x sgrp-y))))
	    (nesting-x (container-sort-fn (sgrp-ctr-of x (last1 nesting-x)) y))
	    (nesting-y (not (container-sort-fn (sgrp-ctr-of y (last1 nesting-y)) x)))))))

(defun mk-property (msg-type row)
  "Make a property object containing information from the data matrix."
    (let* ((elem-num (query3.3 'mig-elem-num msg-type row))
	   (pos-in-msg (mig-message-position msg-type row))
           (nesting (edifact-seq-num-nesting msg-type pos-in-msg))
	   (tag (query3.3 'msg-pos.segment msg-type pos-in-msg :edi t))
	   (pos-in-seg (position-in-segment msg-type tag elem-num))
	   (object-name (or (query3.3 'mig-object-name msg-type row) "unnamed"))
	   (name (query3.3 'mig-property-name msg-type row))
	   celem-num pos-in-celem)
      (when (and nesting (not object-name))
	(warn "Row ~A, Msg Pos ~A: This row is in an unnamed segment group." row pos-in-msg))
      (when (not pos-in-seg) ; here if its composite
	(mvs (celem-num pos-in-seg pos-in-celem) 
	    (composite-aux msg-type row tag elem-num)))
      (cond ((and name pos-in-msg pos-in-seg tag elem-num)
	     (mk-property-aux msg-type row tag elem-num pos-in-msg pos-in-seg pos-in-celem celem-num nesting))
	    (t
	     (warn "Could not identify to what in message ~A table row ~A refers." msg-type row)
	     (VARS name pos-in-msg pos-in-seg tag elem-num)
	     (format t "~%")))))

;;; This was just (query3.2 'segment-pos.element tag elem-num :db (msg-type-type msg-type)))
;;; But X12 particularly (but EDIFACT too, see TODO) can have multiple instances
;;; in the same composite. This chooses the first
(defun position-in-segment (msg-type tag elem-num)
  (with-trie-db ((msg-type-type msg-type))
    (let ((choices (mapcar #'third (trie-query-all `(segment-pos.element ,tag ?pos ,elem-num)))))
      (cond ((null choices) nil)
	    ((single-p choices) (car choices))
	    (t (warn "Segment ~A has multiple ~A at top-level." tag elem-num)
	       (apply #'min choices))))))

(defun composite-aux (msg-type row tag elem-num)
  "Return value computing composite-specific information:
   celem-num pos-in-seg pos-in-celem."
  (let ((celem-hint (query3.3 'mig-celem-hint msg-type row)))
    (when-bind (result (composites-containing tag elem-num))
      (when (and (cdr result) (not celem-hint)) 
	;; This isn't really sufficient. See PIA. Multiple of same composite element.
	(warn "Row ~A: Multiple ~A in ~A, no celem-hint." row elem-num tag))
      (when-bind (celem-info (if celem-hint (find celem-hint result :key #'car) (car result)))
	    (dbind (cnum-num pos-in-seg pos-in-celem) celem-info
	      (values cnum-num pos-in-seg pos-in-celem))))))

(defun mk-property-aux (msg-type row tag elem-num pos-in-msg pos-in-seg pos-in-celem celem-num nesting)
  (make-instance 'de-ctr 
		 :name (query3.3 'mig-property-name msg-type row)
		 :row row 
		 :pos-in-msg pos-in-msg 
		 :object-name (query3.3 'mig-object-name msg-type row)
		 :pos-in-seg (or pos-in-seg 0) 
		 :pos-in-celem (or pos-in-celem 0)
		 :nesting nesting 
		 :tag tag 
		 :sg-qualifiers (sort (when nesting (parse-qualifiers msg-type row)) #'< :key #'car)
		 :instance-qualifiers (parse-qualifiers msg-type row :instance t)
		 :sg-num (or (last1 nesting) 0) 
		 :example-data (query3.3 'mig-example msg-type row)
		 :elem-num elem-num 
		 :celem-num celem-num
		 :comment (query3.3 'mig-comment msg-type row)
		 :status (query3.3 'mig-status msg-type row)
		 :field-length (query3.3 'mig-field-length msg-type row)
		 :pretty-name (query3.3 'mig-pretty-name msg-type row)
		 :row-with-tag (or (find-row-with-tag msg-type row)
				  (error "At row ~A cannot find upward segment name." row))))


#|  ------  EDIPath---------------------------

 - The path is indicated in the form of "segmentgroup.segment.compositedataelement.dataelement
    or "segmentgroup.segment.dataelement"

 - The segment group may occur multiple to show the elvesl of the EDIFACT structure.

 - In the case of multiple semantic variants of segment groups, the qualifying segment,
   it qualifier and the respective value of the quanlifier *should* be given in square brackets.
 
 - At the end, the sequence number of the segment as given in the original EDIFACT message type 
   will be added as well as the sequence number of the data element (composite data element or
   simple data element) within the respective segment after a colon, and, if appropriate, also
   the sequence number of the component data element within a composite data element. 
 
   For example, the notation (0120:020:02) shall be read as follows: "Sequence number of the segment
   in the standard" : "sequence number of the composite data element or data element" : "if appropriate
   sequence number of the component data element within the composite data element"
         
 Examples:
     value="SG2[NAD.3035=BY].FII.C088.3433(0140:030:01)" 
     -- 3433 is the first element of the Composite C088. Start at 1, the C088 itself is not counted.

     "ORDERS.BGM.1004(0020:020)"
     "ORDERS.SG2.FII.C088.3433(0140:030:01)" 
|#
;;; Example (edisource desadv 3) is a 3055 in the C082 composite of NAD, its 3rd element.
;;; It is in Segment 2, which is not nested. 
;;;  SG2.NAD.C082.3055(120:20:3)
;;; ORDERS.SG2[NAD.3035=BY].FII.C088.3433(0140:030:01) -- composite FII is 140, C088 is 30 01 is 3433
;;; ORDERS.DTM(0030) -- A segment at the top level
;;; ORDERS.SG2(0110) -- Where the segment group begins
;;; ORDERS.SG2.FII(0140) -- The element at 140, nested in segment 2 an FII
;;; ORDERS.SG2.SG5.COM(0230) -- The element at 230, inside segment 2, inside segment 5

(defgeneric edipath-string (obj &key url))
(defvar *write-as-url* nil "Dynamically bound to compactly communcicate whether 
   the text returned by as-url is to be a url or identity of argument.")

(defgeneric as-url (type msg text x12-p))

(defmethod as-url ((type (eql :msg)) msg text x12-p)
  (if *write-as-url*
      (format nil 
	      (if x12-p
		"<a href='/moss/x12-view/x12-msg?msg=~A'>~A</a>" 
		"<a href='/moss/edi-view/edifact-msg?msg=~A'>~A</a>")
	      msg text)
      text))

(defmethod as-url ((type (eql :sgrp)) msg/sg-num text x12-p)
  (if *write-as-url*
      (dbind (msg sg-num) msg/sg-num
	(let ((pos (query3.3 'segment-group.pos msg sg-num :edi t)))
	  (format nil 
		  (if x12-p
		      "<a href='/moss/x12-view/x12-msg?msg=~A&pos=~A#~A'>~A</a>" 
		      "<a href='/moss/edi-view/edifact-msg?msg=~A&pos=~A#~A'>~A</a>")
		  msg pos pos text)))
      text))

(defmethod as-url ((type (eql :segm)) tag text x12-p)
  (if *write-as-url*
      (format nil 
	      (if x12-p 
		  "<a href='/moss/x12-view/x12-seg?seg=~A'>~A</a>"
		  "<a href='/moss/edi-view/edifact-seg?seg=~A'>~A</a>")
	      tag text)
      (string text)))

(defmethod as-url ((type (eql :elem)) segm/elem text x12-p)
  (if *write-as-url*
      (dbind (segm elem) segm/elem
	(format nil 
		(if x12-p
		    "<a href='/moss/x12-view/x12-seg?seg=~A&elem=~A'>~A</a>" 
		    "<a href='/moss/edi-view/edifact-seg?seg=~A&elem=~A'>~A</a>")
		    segm elem text))
	text))

(declaim (inline edipath-aux-tag.quals))
(defun edipath-aux-tag.quals (obj tag instance-qualifiers)
  "Auxillary function for edipath-string returning tag or tag[qualifiers].
   e.g. NAD or MEA[MEA.6313=SQ]"
  (as-url :segm 
	  tag
	  (if instance-qualifiers
	      (format nil "~A[~{~A~^,~}]" 
		      tag
		      (mapcar #'(lambda (q) (format nil "~A.~A" tag (third q))) 
			      instance-qualifiers))
	      tag)
	  (x12-p obj)))

(defun edipath-aux-sg-name (obj nesting sg-qualifiers)
  "Auxillary function for edipath-string returning 
     e.g.:  EDIFACT : SG1.SG2.SG4
                X12 : LOOP-P4.LOOP-LX"
  (flet ((x12-name-of-loop (n msg-type)
	   "Return the tag name of the trigger segment of segment group N."
	   (tag (car (content (find n (just-type 'sgrp-ctr (containers (gethash msg-type *container-plans*)))
				    :key #'sg-num :test #'=))))))
    (loop for n in nesting with result = "" 
	  do (strcat* result (format nil "SG~A" (if (x12-p obj) (x12-name-of-loop n (msg-type obj)) n)))
	  if (assoc n sg-qualifiers)
	  do (strcat* result (format nil "[~{~A.~A~^,~}]." 
				     (loop for q in sg-qualifiers when (= n (car q)) append (cdr q))))
	  else do (strcat* result ".")
	  finally (return (if (typep obj 'sgrp-ctr) (chop result) result)))))
  
(defmethod edipath-string ((obj de-ctr) &key url)
  "Return a string, the 20625 EDIPath to a property with name obj.name.
   When URL is T, return a anchored text that would print as the same edipath-string
   but links to the various parts of the edifact directory that the components of the path reference."
  (let ((*write-as-url* url))
    (with-slots (nesting tag elem-num pos-in-msg celem-num msg-type
			 pos-in-seg pos-in-celem sg-qualifiers instance-qualifiers) obj
      (let ((nesting-clause (as-url :sgrp 
				    (list msg-type (last1 nesting))
				    (edipath-aux-sg-name obj nesting sg-qualifiers)
				    (x12-p obj)))
	    (msg-type (as-url :msg msg-type msg-type (x12-p obj)))
	    (elem-num (as-url :elem (list tag elem-num) elem-num (x12-p obj)))
	    (celem-num (as-url :elem (list tag celem-num) celem-num (x12-p obj)))
	    (seg-name (edipath-aux-tag.quals obj tag instance-qualifiers)))
	(if (zerop pos-in-celem) ; then non-composite
		(format nil "~A.~A~A.~A(~A~A)" 
			msg-type nesting-clause seg-name elem-num pos-in-msg 
			(if (zerop pos-in-seg) "" (format nil ":~A" pos-in-seg)))
	    (format nil "~A.~A~A.~A.~A(~A:~A:~A)" msg-type nesting-clause seg-name celem-num elem-num
		    pos-in-msg pos-in-seg pos-in-celem))))))
  
(defmethod edipath-string ((obj sgrp-ctr) &key url)
  "Return a string, the 20625 EDIPath to a property with name obj.name."
  (let ((*write-as-url* url))
    (with-slots (nesting sg-num pos-in-msg msg-type sg-qualifiers) obj
      (let ((nesting-clause (as-url 
			     :sgrp (list msg-type sg-num)
			     (edipath-aux-sg-name obj (append nesting (list (sg-num obj))) sg-qualifiers)
			     (x12-p obj)))
	    (msg-type (as-url :msg msg-type msg-type (x12-p obj))))
	(format nil "~A.~A(~A)" msg-type nesting-clause pos-in-msg)))))

(defmethod edipath-string ((obj segm-ctr) &key url)
  "Return a string, the 20625 EDIPath to a property with name obj.name."
  (let ((*write-as-url* url))
    (with-slots (nesting tag pos-in-msg msg-type sg-qualifiers instance-qualifiers) obj
	(let ((nesting-clause (edipath-aux-sg-name obj nesting sg-qualifiers))
	      (msg-type (as-url :msg msg-type msg-type (x12-p obj)))
	      (seg-name (edipath-aux-tag.quals obj tag instance-qualifiers)))
	  (format nil "~A.~A~A(~A)"  msg-type nesting-clause seg-name pos-in-msg )))))

(defmethod edipath-string ((obj comp-ctr) &key url)
  "Return a string, the 20625 EDIPath to a property with name obj.name."
  (let ((*write-as-url* url))
    (with-slots (nesting tag pos-in-msg celem-num msg-type
			 pos-in-seg sg-qualifiers instance-qualifiers) obj
	(let ((nesting-clause (as-url 
			       :sgrp (list msg-type (last1 nesting))
			       (edipath-aux-sg-name obj nesting sg-qualifiers)
			       (x12-p obj)))
	      (celem-num (as-url :elem (list tag celem-num) celem-num (x12-p obj)))
	      (msg-type (as-url :msg msg-type msg-type (x12-p obj)))
	      (seg-name (edipath-aux-tag.quals obj tag instance-qualifiers)))
	  (format nil "~A.~A~A.~A(~A:~A)" msg-type nesting-clause seg-name celem-num
		  pos-in-msg pos-in-seg)))))

(defmethod edipath-string ((obj msg-ctr) &key url)
  (let ((*write-as-url* url))
    (with-slots (msg-type) obj
      (as-url :msg msg-type msg-type (x12-p obj)))))

;;;=========================================================
;;; Utilities
;;;=========================================================
(defgeneric de-content (ctr)
  (:documentation "Return the data-elements (leaves) of CTR.content, or (list self) if CTR is a de-ctr.")
  (:method :around ((ctr container)) (call-next-method))
  (:method ((ctr container)) (mapappend #'de-content (content ctr)))
  (:method ((ctr de-ctr)) (list ctr))
  (:method ((ctr null)) nil))

(defgeneric sgrp-content (ctr)
  (:documentation "Return all segment groups contained in CTR (at any level of indirection). Includes self.")
  (:method ((ctr container)) (mapappend #'sgrp-content (content ctr)))
  (:method ((ctr sgrp-ctr)) (append (list ctr) (mapappend #'sgrp-content (content ctr))))
  (:method ((ctr de-ctr)) nil)
  (:method ((ctr null)) nil))

(defgeneric sgrp-ctr-of (ctr sg-num)
  (:documentation "Return the segment group container of CTR at segment group SG-NUM, 
    or nil if CTR is not in a segment-group SG-NUM container.")
  (:method ((ctr container) sg-num) (if (member sg-num (nesting ctr)) (sgrp-ctr-of (parent ctr) sg-num) nil))
  (:method ((ctr sgrp-ctr) sg-num)  (if (= sg-num (sg-num ctr)) ctr (sgrp-ctr-of (parent ctr) sg-num))))

(defgeneric containing-segm-ctr (ctr)
  (:documentation "Return the segm-ctr containing the argument.")
  (:method ((ctr de-ctr)) (containing-segm-ctr (parent ctr)))
  (:method ((ctr comp-ctr)) (containing-segm-ctr (parent ctr)))
  (:method ((ctr segm-ctr)) ctr))

(defun parse-qualifiers (msg-type row &key instance)
  "Return a list of lists of form (<group-num> <:tag> <qualifier-expression>) for each of the
   segment groups of the property at ROW that is qualified. Each qualifier expression is
   of the form elem-num=value (e.g. '3327=11')"
  (when-bind (qstring (fourth (trie-query 
			       (if instance
			       `(mig-instance-qualifiers ,msg-type ,row ?qstring)
			       `(mig-sg-qualifiers ,msg-type ,row ?qstring)))))
    (loop for clause in (split qstring #\,) append
	  (dbind (&optional qualifier-exp group-num) (split clause #\:)
	    (when group-num
	      (dbind (&optional tag qualifier) (split qualifier-exp #\.)
		(list (list (read-from-string group-num) 
			    (kintern (string-trim '(#\Space) tag))
			    (string-trim '(#\Space) qualifier)))))))))

(defun text2property-name (str)
  "Remove extra spaces, capitalize, etc. to turn 'some Junk DTM' into SomeJunkDTM'
   Assume that string-trim #\Space should have already been performed."
  (with-output-to-string (s)
    (loop for c across str
	  for ptr from -1 
	  unless (member c '(#\Space #\Tab)) do
	  (if (or (minusp ptr) (member (char str ptr) '(#\Space #\Tab)))
	      (write-char (char-upcase c) s)
	      (write-char c s)))))

(defun find-row-with-tag (msg-type row)
  "Return the segment group name (the column I added to Mike's table) for the given ROW."
  (loop for irow from row downto 1
	when (trie-query `(mig-tag ,msg-type ,irow ?whatever))
	return irow
	finally (error "Could not find tag looking upward from ~A" row)))

(defun segments-in-segment-group-number (sg-num)
  "Return the properties (de-ctrs) in the argument segment group.
   If sg-num is NIL returns de-ctrs visible at top level."
  (if (null sg-num)
      (loop for p in *segment-containers*
	    unless (nesting p) collect p)
      (loop for p  in *segment-containers*
	    when (and (nesting p)
		      (= sg-num (last1 (nesting p)))) collect p)))

(defun mig-all-segment-seq-nums (msg-type)
  "Return all segment sequence numbers (sorted) used in the MIG table.
   (Unlike a similar query against the canonical message, this only returns 
   places where MOSS data occurs)."
  (sort
   (remove-duplicates 
    (mapcar #'fourth (trie-query-all `(mig-msg-pos ,msg-type ?row ?seq-num))))
   #'<))

(defun edifact-seq-num-nesting (msg-type seq-num)
  "Return the sorted list of segment groups in which SEQ-NUM is nested."
  (sort 
   (mapcar
    #'fourth 
    (with-trie-db ((msg-type-type msg-type))
      (trie-query-all `(nested-in ,msg-type ,seq-num ?group))))
   #'<))

(defun mig-message-position (msg-type row)
  "Looking up the rows of the table, return the sequence number at ROW."
  (loop for irow from row downto 1 
	for q = (trie-query `(mig-msg-pos ,msg-type ,irow ?seq-of-std))
	when q do (return-from mig-message-position (fourth q)))
  (warn "Message-position not found: ~a  row ~a" msg-type row))


;;; (trie-query-all '(segment-composite-i.subelement NAD ?pos ?i 3055))
;;; ((SEGMENT-COMPOSITE-I.SUBELEMENT NAD 70 3 3055) 
;;;  (SEGMENT-COMPOSITE-I.SUBELEMENT NAD 20 3 3055))
;;;  (trie-query '(segment-pos.composite NAD 70 ?elem-num))
;;; (SEGMENT-POS.COMPOSITE NAD 70 C819)
;;; (composites-containing 'nad 3055)
(defun composites-containing (tag elem-num)
  "Return list of lists ((comp-elem-num pos sub-pos)) composites of TAG that
  contain ELEM-NUM -- or nil if the segment doesn't contain it in a composite."
  (with-trie-db (:edifact)
    (when-bind (result 
		(trie-query-all 
		 `(segment-composite-i.subelement ,tag ?pos ?sub-pos ,elem-num)))
    (let ((triples
	   (mapcar #'(lambda (r) 
		       (list 
			(fourth (trie-query 
				 `(segment-pos.composite ,tag ,(third r) ?c-elem)))
			(third r)
			(fourth r)))
		   result))
	  (one-of-each nil))
      ;; Some segments have multiple of an element in the composite (FTX 4440).
      (setf one-of-each
	    (remove-duplicates triples
			       :test #'(lambda (x y) 
					 (and (eql (car x) (car y)) 
					      (eql (second x) (second y))))))
      (setf triples
	    (loop for one in one-of-each 
		  for one-1 = (first one)
		  for one-2 = (second one)
		  for all = (remove-if-not #'(lambda (x) (and (eql one-1 (first x))
							      (eql one-2 (second x))))
					   triples)
		  collect (car (sort all #'< :key #'third))))
      ;; Sort first by pos-in-segm and then by pos-in-celem
      (sort triples 
	    #'(lambda (x y)
		(let ((seg-x (second x))
		      (seg-y (second y))
		      (cmp-x (third x))
		      (cmp-y (third y)))
		  (cond ((= seg-x seg-y) (< cmp-x cmp-y))
			((< seg-x seg-y) t)
			(t nil)))))))))

(defun common-root (strings)
  "Return the string which is the longest sequence of characters, starting at
   the first where the argument STRINGS match. E.g. ('abcxyz' 'abchello' 'abcworld')
   would return 'abc'"
  (if (every #'stringp strings) 
      (reduce 
       #'(lambda (&optional (s1 "") (s2 ""))
	   (let ((miss (mismatch s1 s2 :test #'char=)))
	     (subseq s1 0 miss))) 
       strings :initial-value (car strings))
      ""))
   
(defun uniqify-string (string)
  "If STRING, a 'root' has already been used, return STRING_n, where
   n is the smallest positive number that has not been used as a
   suffix for STRING."
  (let ((result 
	(let ((hit-num (gethash string *uniqified-strings*)))
	  (cond (hit-num
		 (setf (gethash string *uniqified-strings*) (incf hit-num))
		 (format nil "~A/~A" string hit-num))
		(t
		 (setf (gethash string *uniqified-strings*) 1)
		 string)))))
    result))

(defun write-edipath-csv (&key msg-type (stream *standard-output*))
  "Toplevel function  to write data element row
   edipath to a CSV file that can be directly read into OpenOffice."
  (read-dm-msg msg-type)
  (let ((*msg-type* msg-type)
	(properties 
	 (sort 
	  (just-type 'de-ctr)
	  #'< :key #'row)))
    (format stream "~%--- Start on next line ---")
    (loop for row from 0 to (if (member :pilot *features*) 1500 400)
	  while properties do
	  (if (= row (row (car properties)))
	      (format stream "~A~%" (edipath-string (pop properties)))
	      (format stream "~%")))))

(defun parent-by-search (ctr)
  "Find the parent container by travsering ctr.content."
  (let ((msg-ctr (car (just-type 'msg-ctr))))
    (let ((result (depth-first-search msg-ctr #'(lambda (n) (eql n ctr)) #'content)))
      (if (eql result :fail) nil result))))


;;; POD, except for validate-no-duplicates, these validate-x functions
;;; have not been tested for false negatives.
;;;============================================================
;;; Well-formedness validation
;;;============================================================
(defun validate ()
  "Run all the well-formedness validation functions, in no particular order."
  (validation-notes)
  (validate-nesting)
  (validate-trigger-segment-exists) 
  (validate-no-duplicate-positions)
  (validate-every-property-mapped)
  (validate-path-back)
  (validate-qualifiers)
  (validate-segment-group-qualifiers)
  (validate-no-duplicate-usage)
  (validate-mandatory-elems)
  (validate-mandatory-segment-groups)
  (validate-status-specified)
  (validate-control-segments)
;  (validate-sorting)
  (validate-edipaths)
  (validate-lin/pac-naming)
  (unless (x12-p *msg-type*)
    (validate-dtm)
    (validate-cta))
  (validate-used-in-some-message)) ; NYI

(defun validation-notes ()
  (case *msg-type*
    (:orders (format t "~%**Expect adding UNS"))
    (:desadv (format t "~%**Expect Ill-formed CTA/COM Segment...  ItemDeliveryScheduleNumber_SG18")
	     (format t "~%**Expect schema hack multiple ALI"))
    (:invoic (format t "~%**Expect adding PAC (660).")
	     (format t "~%**Expect adding UNS")
	     (format t "~%**Expect schema hack multiple ALI"))
    (:iftmin (format t "~%**Expect not testing CTA."))
    (:309    (format t "~%**Expect schema hacks multiple N1,N3,M11,M7,P4"))
    (:recadv (format t "~%**Expect schema hack multiple ALI"))))

;;; There are no mandatory segment groups in :deljit, :desadv :invoic, at least.
;;; POD Note that sgrp-ctr.status is not set correctly!!!
(defun validate-mandatory-segment-groups ()
  "8.3 - A mandatory segment group which is not contained within another segment group shall be present.
       - A mandatory child segment group shall be present if its parent segment group is present."
  ;; The second requirement here should say "if all its ancestor segment groups are present"
  )

(defun line-item-segment (msg-type)
  "Returns the segment number where line item info starts."
  (ecase msg-type
    (:orders 28)   ; LIN
    (:deljit 7)    ; LIN (but GIN at 6)
    (:desadv 17)   ; LIN
    (:invoic 26)   ; LIN  
    (:iftmin 18)   ; GID
    (:iftmbf 16)   ; GID
    (:iftmbc  9)   ; GID
    (:iftmcs 18)   ; GID
    (:iftman 18)   ; GID
    (:309    6) ; N10
    (:recadv 25))) ; LIN

(defun handling-unit-segment (msg-type)
  "Returns the segment number where packaging info starts."
  (ecase msg-type
    (:orders 34)   ; PAC
    (:deljit  5)   ; PAC
    (:desadv 10)   ; CPS
    (:invoic 31)   ; PAC - there is one for entire invoice too, but this one is nested in line.
    (:iftmin 18)   ; GID (PCI is 23) - no PAC!
    (:iftmbf 16)   ; GID (PCI is 21) - no PAC
    (:iftmbc  9)   ; GID (PCI is 21) - no PAC
    (:iftmcs 18)   ; GID
    (:iftman 18)   ; GID
    (:309    6)
    (:recadv 16))) ; CPS

(defun package-contains-item-p (msg-type)
  "Returns T if MSG-TYPE is structured such that package information has 
   line item information nested within it."
  (member msg-type '(:desadv :deljit :recadv)))

;;; Note that the 
(defun item-contains-package-p (msg-type)
  "Returns T if MSG-TYPE is structured such that item information has 
   package information nested within it."
  (member msg-type '(:invoic :orders :iftmin :iftmbf :iftmbc :iftmcs :iftman :309)))

(defun item/package-disjoint-p (msg-type)
  "Returns T if MSG-TYPE is structured such that package information and
   line item information are disjoint."
  (member msg-type '())) ; ORDERS, INVOIC have both.

(defun validate-lin/pac-naming ()
  (unless (eql *msg-type* :315)
    (cond ((package-contains-item-p *msg-type*)
	   (validate-lin/pac-naming-aux :package-contains-item))
	  ((item-contains-package-p *msg-type*)
	   (validate-lin/pac-naming-aux :item-contains-package))
	  ((item/package-disjoint-p *msg-type*)
	   (validate-lin/pac-naming-aux :item/package-disjoint))
	  (t (error "Set item/package nesting to run validation.")))))

;;; 'LineItem' refers to a collection of items of exactly one TradeItem.
;;; 'HandlingUnit' refers to a package containing one or more LineItem.

; DESADV
(defmethod validate-lin/pac-naming-aux ((encoding-discipline (eql :package-contains-item)))
  "Check whether that 'Line Item' and 'Handling Unit' is used consistenly with 
   the mapping of the property (into a 'Line Item' or 'Handling Unit' segment group)."
  (let ((lin-seg (line-item-segment *msg-type*))
	(pac-seg (handling-unit-segment *msg-type*)))
    (loop for p in (just-type 'de-ctr)
	  for nesting = (nesting p)
	  for name = (name p)
	  when (and (member lin-seg nesting)
		    (not (cl-ppcre:scan "^LineItem" name)))
	  do (warn "Property ~A (row ~A) should start with 'LineItem'" name (row p))
	  when (and (member pac-seg nesting)
		    (not (member lin-seg nesting)) ; not specifically a line item thing.
		    (not (eql :gin (tag p))) ; DELJIT problem
		    (not (or (cl-ppcre:scan "^HandlingUnit" name)
			     (cl-ppcre:scan "^Packag" name))))
	  do (warn "Property ~A (row ~A) should start with 'HandlingUnit or Packag" name (row p))
	  when (and (or (cl-ppcre:scan "^LineItem" name)
			(cl-ppcre:scan "^HandlingUnit" name)
			(cl-ppcre:scan "^Packag" name))
		    (not (or (member lin-seg nesting)
			     (member pac-seg nesting))))
	  do (warn "Property ~A (row ~A) should NOT start with 'LineItem', 'HandlingUnit' nor 'Packag'" 
		   name (row p)))))

;;; Currently we have no messages organized this way!
(defmethod validate-lin/pac-naming-aux ((encoding-discipline (eql :item/package-disjoint)))
  (let ((lin-seg (line-item-segment *msg-type*))
	(pac-seg (handling-unit-segment *msg-type*)))
    (loop for p in (just-type 'de-ctr)
	  for nesting = (nesting p)
	  for name = (name p)
	  when (and (member lin-seg nesting)
		    (not (cl-ppcre:scan "^LineItem" name)))
	  do (warn "Property ~A (row ~A) should start with 'LineItem'" name (row p))
	  when (and (member pac-seg nesting)
		    (not (or (cl-ppcre:scan "^HandlingUnit" name)
			     (cl-ppcre:scan "^Packag" name))))
	  do (warn "Property ~A (row ~A) should start with 'HandlingUnit or Packag" name (row p))
	  when (and (cl-ppcre:scan "^LineItem" name)
		    (not (member lin-seg nesting)))
	  do (warn "Property ~A (row ~A) should NOT start with 'LineItem'" name (row p))
	  when (and (or (cl-ppcre:scan "^HandlingUnit" (name p))
			(cl-ppcre:scan "^Packag" (name p)))
		    (not (member pac-seg nesting)))
	  do (warn "Property ~A (row ~A) should NOT start with 'HandlingUnit' nor 'Packag'" 
		   (name p) (row p)))))

;;; INVOIC, IFTMIN, IFTMBF, ORDERS
(defmethod validate-lin/pac-naming-aux ((encoding-discipline (eql :item-contains-package)))
  (let ((lin-seg (line-item-segment *msg-type*))
	(pac-seg (handling-unit-segment *msg-type*)))
    (loop for p in (just-type 'de-ctr)
	  for nesting = (nesting p)
	  for name = (name p)
	  when (and (member lin-seg nesting)
		    (not (or (cl-ppcre:scan "^LineItem" name)
			     (cl-ppcre:scan "^HandlingUnit" name)
			     (cl-ppcre:scan "^Packag" name)))) 
	  do (warn "Property ~A (row ~A) should start with 'LineItem' 'HandlingUnit' or 'Package'" name (row p))
	  when (and (member lin-seg nesting)
		    (not (member pac-seg nesting)) ; not specifically a packaging thing.
		    (not (cl-ppcre:scan "^LineItem" name)))
	  do (warn "Property ~A (row ~A) should start with 'LineItem'" name (row p))
	  when (and (or (cl-ppcre:scan "^LineItem" name)
			(cl-ppcre:scan "^HandlingUnit" name)
			(cl-ppcre:scan "^Packag" name))
		    (not (or (member lin-seg nesting)
			     (member pac-seg nesting))))
	  do (warn "Property ~A (row ~A) should NOT start with 'LineItem', 'HandlingUnit' nor 'Package'" 
		   name (row p)))))

#+nil
(defun validate-naming ()
  "Check whether every property starting with 'Line Item' is in fact nested in
   the message's line item segment group, and that no property in the line item 
   segment group starts with 'Line Item'"
  (let ((lin-seg (line-item-segment *msg-type*)))
    (loop for p in (just-type 'de-ctr)
	  when (and (member lin-seg (nesting p))
		    (not (or (cl-ppcre:scan "^LineItem" (name p))
			     (cl-ppcre:scan "^HandlingUnit" (name p))))
		    (not (eql :pac (tag (containing-segm-ctr p))))) ; PAC get a 'by'
	  do (warn "Property ~A (row ~A) should start with 'LineItem' or 'HandlingUnit" (name p) (row p)))
    (loop for p in (just-type 'de-ctr)
	  when (and (or (cl-ppcre:scan "^LineItem" (name p))
			(cl-ppcre:scan "^HandlingUnit" (name p)))
		    (not (member lin-seg (nesting p))))
	  do (warn "Property ~A (row ~A) should NOT start with 'LineItem' nor 'HandlingUnit'" (name p) (row p)))))

(defun validate-dtm (&optional test-in)
  "Check whether every property containing the string 'DTM' in its name is 
   mapped to a DTM segment, and that every property that is a DTM has DTM 
   in its name."
  ; 'DTM' in name of element.
  (loop for p in (if test-in (list test-in) (just-type 'de-ctr))
	when (and (eql :DTM (tag (containing-segm-ctr p)))
		  (not (cl-ppcre:scan ".+DTM.*" (name p))))
	do (warn "Property ~A (row ~A) should have 'DTM' in its name." (name p) (row p)))
  ; DTM has a 2005, 2380, 2379 in that order.
  (loop for segm in (if test-in (list test-in) (just-type 'segm-ctr))
	when (eql :DTM (tag segm))
	do (let* ((c507 (car (content segm)))
		  (elems (and c507 (content c507)))
		  (e2005 (first elems))
		  (e2380 (second elems))
		  (e2379 (third elems)))
	     (unless (and c507 e2005 e2380 e2379
			  (eql :c507 (celem-num c507))
			  (= 3 (length elems))
			  (= 2005 (elem-num e2005))
			  (= 2380 (elem-num e2380))
			  (= 2379 (elem-num e2379)))
	       (warn "Ill-formed DTM (row ~A): ~A" (and e2005 (row e2005)) segm))
	     (when (and e2005 (not (cl-ppcre:scan "^.+DTMPurposeCode$" (name e2005))))
	       (warn "Illegal name 'xyz DTM Purpose Code' (row ~A): ~S" (row e2005) (name e2005)))
	     (when (and e2380 (not (cl-ppcre:scan "^.+DTM$" (name e2380))))
	       (warn "Illegal name 'xyz DTM' (row ~A): ~S" (row e2380) (name e2380)))
	     (when (and e2379 (not (cl-ppcre:scan "^.+DTMFormat$" (name e2379))))
	       (warn "Illegal name 'xyz DTM Format' (row ~A): ~S" (row e2379) (name e2379))))))

(defun validate-cta ()
  "Every CTA segment is either contains 3139 + 3412 with COM 3148 + 3155,
   OR is a solitary 3139 with segment qualifier NT. In the former, the
   property names are 'xyz Purpose Code' 'xyz Contact Text', 'xyz Contact Communication Number'
   'xyz Contact Communication Mode' . In the later, the property name is 'xyz Is Secondary Notification Party."
  (loop for segm in (just-type 'segm-ctr)
	when (typep segm 'msg-ctr) do (break "huh?")
	when (eql :cta (tag segm))
	do (let ((e3139 (car (content segm))))
	     (unless (and (typep e3139 'de-ctr)
			  (= 3139 (elem-num e3139)))
	       (warn "Ill-formed CTA segment (no purpose code): ~A" (name segm)))
	     (cond ((= 1 (length (content segm)))
		    (let ((de (first (content segm))))
		      (unless (and (= 1 (length (content (parent segm))))
				   ;; ((2 :NAD "3035=UD") (5 :CTA "3139=NT"))
				   (typep de 'de-ctr)
				   (eql :CTA (second (second (sg-qualifiers de))))
				   (string= "3139=NT" (third (second (sg-qualifiers de))))
				   (cl-ppcre:scan "^.+IsSecondaryNotificationParty$" (name de)))
		      (warn "Ill-formed CTA segment (Secondary Notification Party): ~A" de))))
		   (t ; It is a 'complete' CTA, and it is a segment group trigger.
		    (let* ((sg (parent segm))
			   (cta (first  (content sg)))
			   (com (second (content sg)))
			   (e3139 (and cta (first (content cta))))
			   (c056 (and cta (second (content cta))))
			   (e3412 (and c056 (first (content c056))))
			   (c076 (and com (first (content com))))
			   (e3148 (and c076 (first (content c076))))
			   (e3155 (and c076 (second (content c076)))))
		      (cond ((typep sg 'sgrp-ctr)
			     (unless (and sg cta com e3139 c056 e3412 c076 e3148 e3155
					  ;; CTA
					  (typep e3139 'de-ctr)
					  (typep e3412 'de-ctr)
					  (typep c056 'comp-ctr)
					  (= 2 (length (content sg)))
					  (= 1 (length (content c056)))
					  (eql :cta (tag cta))
					  (eql :c056 (celem-num c056))
					  (= 3139 (elem-num e3139))
					  (= 3412 (elem-num e3412))
					  ;; COM 
					  (eql :com (tag com))
					  (typep c076 'comp-ctr)
					  (eql :c076 (celem-num c076))
					  (= 2 (length (content c076)))
				     (= 3148 (elem-num e3148))
				     (= 3155 (elem-num e3155)))
			       (warn "Ill-formed CTA/COM Segment (row ~A): ~A" 
				     (row (first (de-content segm)))
				     (parent segm)))
			     (when (and e3139 e3412 e3148 e3155)
			       (unless (and 
					(cl-ppcre:scan "^.+ContactPurposeCode$" (name e3139))
					(cl-ppcre:scan "^.+ContactText$" (name e3412))
					(cl-ppcre:scan "^.+ContactCommunicationNumber$" (name e3148))
					(cl-ppcre:scan "^.+ContactCommunicationMode$" (name e3155)))
				 (warn "Ill-named CTA/COM Segment (row ~A) : ~A" 
				       (row (first (de-content segm)))
				       (parent segm)))))
			    (t (warn "Not testing CTA ~A" segm)))))))))
		    
(defun validate-used-in-some-message ()
  "Warn if a property is not used in any message."
  :NYI)

(defun validate-unique-property-names (msg-type)
  "Warns if there are duplicate property names. Runs before building containers."
    (loop for names on (mapcar #'fourth (trie-query-all `(mig-property-name ,msg-type ?row ?val)))
	  when (member (car names) (cdr names) :test #'string=) do
	  (warn "Identical property names in rows ~{~A~^, ~}"
		(mapcar #'third (trie-query-all `(mig-property-name ,msg-type ?row ,(car names)))))))

(defun validate-every-property-mapped (&optional (place ""))
  "Warn if a data element isn't found somewhere in the hierarchy." 
    (loop for d in (just-type 'de-ctr)
	  unless (parent-by-search d) 
	  do (warn "~A is not mapped. ~A" d place)))

(defun path-to (ctr &optional accum)
  "Return list of containers from msg-ctr to the argument CTR."
  (cond ((null ctr) accum)
	(t (path-to (parent ctr) (cons ctr accum)))))

(defgeneric first-segment (ctr &key segm-ctr))

(defmethod first-segment ((ctr container) &key segm-ctr)
  "Return the message position of the first segment of the container."
  (if-bind (cont (content ctr))
     (first-segment (car cont) :segm-ctr segm-ctr)
     ;; I'm assuming it is a null segm-ctr, added as trigger (POD OK???)
     (if segm-ctr ctr (pos-in-msg ctr))))

(defmethod first-segment ((ctr de-ctr) &key segm-ctr)
  "Return the message position of the first segment of the container, or 
   the segm-ctr containing if segm-ctr=T ."
  (if segm-ctr 
      (let ((p (parent ctr)))
	(if (typep p 'segm-ctr) p (parent p)))
      (pos-in-msg ctr)))

(defvar *null-trigger-rows* 0 
  "Counts down from -1 to place inserted null trigger segments in virtual spreadsheet 'row.")

;;; Currently this only looks at existing sgrp-ctrs... These don't get
;;; created by build-segment-group-plan when necessary, but no content!
;;; Example CUSCAR doesn't have SG7 CNI, needed to contain SG8 RFF, SG14 GID. 
(defun validate-trigger-segment-exists ()
  "Warns when a segment group does not contain the trigger element -- and fix it."
  (setf *null-trigger-rows* 0)
  (loop for sgrp in (just-type 'sgrp-ctr) do
	(mvb (tag pos) (edi-trigger-segment *msg-type* (sg-num sgrp))
	  (unless (= pos (first-segment sgrp))
	    (warn 
	     (strcat
	      (format nil "Segment group ~A does not contain the trigger segment." sgrp)
	      (format nil "~% (missing ~A has ~A)...adding an empty ~A segment."
		      pos (first-segment sgrp) tag)))
	    (setf (content sgrp)
		  (cons
		   (make-instance 'segm-ctr
				  :name (uniqify-string (format nil "null_~A" tag))
				  :tag tag
				  :parent sgrp
				  :pos-in-msg pos
				  :sg-qualifiers (sg-qualifiers sgrp)
				  :instance-qualifiers (instance-qualifiers sgrp)
				  :sg-num (sg-num sgrp)
				  :object-name (object-name sgrp)
				  :nesting (edifact-seq-num-nesting *msg-type* pos)
				  :row-with-tag (decf *null-trigger-rows*))
		   (content sgrp)))))))

(defun edi-trigger-segment (msg-type group-number)
  "Return values (2) the message position of the trigger segment of segment GROUP-NUMBER,
   and (1) the name of that segment."
  (let ((pos (query3.3 'segment-group.pos msg-type group-number :edi t)))
    (case (msg-type-type msg-type)
      (:edifact (values (query3.3 'msg-pos.segment msg-type (+ pos 10) :edi t) (+ pos 10)))
      (:x12 
       (case msg-type
	 (:309 (values (query3.3 'msg-pos.segment msg-type (+ pos 9) :edi t) (+ pos 9)))
	 (:315 (values (query3.3 'msg-pos.segment msg-type (+ pos 99) :edi t) (+ pos 99))))))))


(defun validate-status-specified ()
  "Report where the status attribute is not set to :m, :c or :o."
  (loop for ctr in (just-type 'de-ctr) ; *containers*
	unless (member (status ctr) '(:m :c :o))
	do (format t "~%Status not set in container ~A." ctr)))

;;; POD This ought to be generalized to any top-level mandatory 
(defun validate-control-segments (&optional msg-type)
  "Insert a UNS control segment where it is mandatory."
  (let ((msg (or msg-type *msg-type*)))
    (when (eql :edifact (msg-type-type msg))
      (let ((positions (mapcar #'third 
			       (with-trie-db ((msg-type-type msg))
				 (trie-query-all  `(msg-pos.segment ,msg ?pos :UNS))))))
	(loop for pos in positions
	      with msg-ctr = (car (just-type 'msg-ctr))
	      unless (trie-query (with-trie-db ((msg-type-type msg)) 
				   `(nested-in ,msg ,pos ?g))) 
	      do
	      (warn "Unnested UNS (control segment) at ~A. Adding." pos)
	      (let ((segm (make-instance 'segm-ctr
					 :name (uniqify-string "null_UNS")
					 :tag :UNS
					 :parent msg-ctr
					 :pos-in-msg pos
					 :sg-num 0
					 :object-name (object-name msg-ctr)
					 :row-with-tag (decf *null-trigger-rows*))))
		(setf (content msg-ctr) (sort (cons segm (content msg-ctr))
					      #'< 
					      :key #'pos-in-msg))))))))


#|
(defun validate-control-segments ()
  "Insert a UNS control segment between any segment groups for which 
   a segment tag of the lexically earlier segment is the same as the trigger
   segment of the segment directly after it."
  (validate-control-segments-aux (car (just-type 'msg-ctr))))

(defun validate-control-segments-aux (ctr)
  "Recursive function to find and remedy segment group collision problems.
   We do this on multiple instances of the same segment group, because they
   could differ WRT to elements contained."
  (VARS ctr)
  (loop for sgrp on (just-type 'sgrp-ctr (content ctr))
	for earlier = (first sgrp)
	for later = (second sgrp) do
	(VARS earlier later)
	(when (and later
		   (> (sg-num later) (sg-num earlier))
		   ;; POD 2008-07-23 The following doesn't work! just-type should
		   ;; be called with all (including nested) segment-containers. 
		   (member (string (edi-trigger-segment *msg-type* (sg-num later)))
			   (mapcar #'tag (just-type 'segm-ctr (content earlier)))
			   :key #'string :test #'string=))
	  (warn "Need a UNS control segment between groups ~A and ~A" 
		(sg-num earlier) (sg-num later)))
	(mapcar #'validate-control-segments-aux (just-type 'sgrp-ctr (content earlier)))))
|#

(defun path-to (ctr)
  "Return the path from msg-ctr to CTR."
  (loop for i from 1 to 100
	for next =  ctr then (parent next) with result = nil
	do (push next result)
	when (typep next 'msg-ctr) return result))

(defun validate-path-back ()
  "Warn if there isn't a path back to the msg-ctr from some element."
  (let ((de-ctrs (just-type 'de-ctr)))
    (loop for d in de-ctrs 
	  unless (typep (car (path-to d)) 'msg-ctr)
	  do (warn "~%~A has no path back to the message container." d))))

(defun validate-qualifiers ()
  "Warn if a data element specifies sg or instance qualifiers for a sg 
   in which it is not nested."
  (let ((de-ctrs (just-type 'de-ctr)))
    (loop for de in de-ctrs do
	  (loop for sg in (mapcar #'car (sg-qualifiers de))
		do (setf *zippy* de)
		unless (or (zerop sg) (member sg (nesting de) :test #'=))
		do (warn "~A is not nested in ~A but has an SG qualifier referencing that SG." de sg))
	  (loop for sg in (mapcar #'car (instance-qualifiers de))
		do (setf *zippy* de)
		unless (or (zerop sg) (member sg (nesting de) :test #'=))
		do (warn "~A is not nested in ~A but has an instance qualifier referencing that SG." de sg)))))

      
(defun validate-segment-group-qualifiers ()
  "Warn when the message contains multiple instances of a segment group
   for which one or more instance does not identify its 'qualifiers' --
   the edifact 'function codes' that distinguish it from the other instances
   of this segment group. (Check that the qualifiers exist and are unique).
   Has the side-effect of setting the sg-qualifiers slot of all sgrp-ctrs."
  (loop for eclass in (equiv-classes (just-type 'sgrp-ctr) :key #'sg-num)
	with wrong = nil
	;; Check for missing keys:
	when (and (cdr eclass) (setf wrong (member nil eclass :key #'sg-qualifiers)))
	do (warn "Multiple instances of segment group ~A, not all provide qualifiers: ~A"
		 (sg-num (car wrong)) (car wrong))
	;; Check for duplicate keys:
	do (loop for (x y) in (pairs eclass)
		 for qualifiers-x = (sg-qualifiers x)
		 for qualifiers-y = (sg-qualifiers y)
		 when (= (length qualifiers-x)
			 (length (intersection qualifiers-x qualifiers-y
					       :test #'equal)))
		 do 
		 (warn "~A and ~A have identical sg-qualifiers:~% (~A)." 
		       x y
		       (intersection qualifiers-x qualifiers-y  :test #'equal))))
    (values))
	    
(defmethod segment-group= ((de1 de-ctr) (de2 de-ctr))
  "Returns T if containers DE1 and DE2 have identical sg qualifiers.
   T if both are null."
  (let ((quals1 (sg-qualifiers de1))
	(quals2 (sg-qualifiers de2)))
    (and 
     (equal (nesting de1) (nesting de2))
     (= (length quals1) (length quals2))
     (loop for qual in quals1
	   unless (member qual quals2 :test #'equal) return nil
	   finally (return t)))))

(defmethod segment-group= ((sg1 sgrp-ctr) (sg2 sgrp-ctr))
  (let ((quals1 (sg-qualifiers sg1))
	(quals2 (sg-qualifiers sg2)))
    (and (= (sg-num sg1) (sg-num sg2))
	 (= (length quals1) (length quals2))
	 (loop for qual in quals1
	       unless (member qual quals2 :test #'equal) return nil
	       finally (return t)))))

(defun validate-no-duplicate-positions ()
  "Warn if there are multiple data element containers that have
   identical message position."
  (let ((properties (just-type 'de-ctr))
	(reported nil))
   (loop for de1 in properties
	for pos-in-msg = (pos-in-msg de1)
	for pos-in-seg = (pos-in-seg de1)
	for pos-in-celem = (pos-in-celem de1) 
	for instance-qualifiers = (instance-qualifiers de1) do
	(loop for de2 in properties
	      unless (eql de1 de2)
	      when (and (= pos-in-msg (pos-in-msg de2))
			(= pos-in-seg (pos-in-seg de2))
			(eql pos-in-celem (pos-in-celem de2))
			(segment-group= de1 de2)
			(equal instance-qualifiers (instance-qualifiers de2)))
	      do 
	      (push (list de1 de2) reported)
	      (unless (member (list de2 de1) reported :test #'equal)
		(warn "Duplicate positions:~%   ~A~%   ~A" de1 de2))))))

(defun validate-no-duplicate-usage ()
  "Warn if there a container appears as the child of multiple other containers."
  (loop for container in *containers* do
	(loop for parent? in *containers*
	      when (member container (content parent?))
	      collect parent? into parents
	      finally (when (cdr parents)
			(warn "~A appears as child in ~{~A~^, ~}" container parents)))))


(defun validate-mandatory-elems (&optional test)
  "Warn if a position in a segment is marked mandatory, but not provided."
  (with-trie-db ((msg-type-type *msg-type*))
    (loop for segm-ctr in (if test (list test) (just-type 'segm-ctr)) do 
	  (loop for pos in (mandatory-positions (tag segm-ctr))
		unless (elem-at-position segm-ctr pos)
		do (warn "~A has not specified a value for mandatory data at ~A" segm-ctr pos)))))

(defun elem-at-position (segm-ctr pos)
  "Return the child element of SEGM-CTR that is at the position POS,
   a list (<elem-pos>) or (<celem-pos> <elem-pos>)."
  (let ((scontent (content segm-ctr)))
    (if (single-p pos)
	(find (car pos) scontent :key #'pos-in-seg :test #'=)
	(when-bind (comp-ctr (find (car pos) (just-type 'comp-ctr scontent) :key #'pos-in-seg :test #'=))
	  (find (second pos) (just-type 'de-ctr (content comp-ctr)) :key #'pos-in-celem :test #'=)))))

;;; POD don't defmemo because e.g. :DTM in both X12 and EDIFACT
(defun mandatory-positions (tag)
  "Return a list of message positions (elem-pos) or (celem-pos elem-pos) that are
   mandatory for that TAG."
  (let (result)
    ;; (segment-pos.status PCD 20 :C)
    (loop for (pos status) in (mapcar #'cddr (trie-query-all `(segment-pos.status ,tag ?pos ?stat)))
	  when (eql :m status) do
	  (push (list pos) result)
	  (when (trie-query `(segment-pos.composite ,tag ,pos ?ignore))
	    ;; (segment-composite-i.status GDS 10 3 3055 :C)
	    (loop for (sub-pos sub-status) in 
		  (mapcar #'(lambda (x)  (list (fourth x) (sixth x)))
			  (trie-query-all `(segment-composite-i.status ,tag ,pos ?i ?sub-elem-num ?stat)))
		  when (eql :m sub-status) do (push (list pos sub-pos) result))))
    result))


(defun validate-edipaths ()
  "Warn if the calculated edipath is not string= to the stored one."
  (loop for ctr in (sort (just-type 'de-ctr) #'< :key #'row)
	for calculated = (edipath-string ctr)
	unless (string= (aref *edipaths-for-validation* (row ctr))
			calculated)
	do (warn "~%EDIPath of row ~A: ~% ~A should be ~% ~A " 
		 (row ctr)  
		 (aref *edipaths-for-validation* (row ctr))
		 calculated)))

;;;===================================================
;;; Cross-message consistency validation
;;;===================================================
(defun validate-cross-message ()
  (validate-same-de)
  (validate-every-property-used)
  #+nil(validate-same-de-different-data))

(defun validate-every-property-used ()
  (warn "Implement validate-every-property-used."))



(defun sg-qualifier-exception (de1 de2)
  "Return true for exceptional situations of cross-message sg-qualifier test."
   (let ((pname (name de1))
	 (msg1 (msg-type de1))
	 (msg2 (msg-type de2)))
     ;; Some messages use the Container Location Hack. 
     (or 
      (loop for q1 in (sg-qualifiers de1)
	    for q2 in (sg-qualifiers de2)
	    when (or (string= "3035=CL" (third q1))
		     (string= "3035=CL" (third q2)))
	    return t)
      ;; Some of these RFFs associated with NAD. Others can't be. DELJIT has this problem
      (and 
       (or (eql msg1 :deljit)
	   (eql msg2 :deljit))
       (or (string= pname "BuyerImporterOfRecordNumberPurposeCode")
	   (string= pname "BuyerImporterOfRecordNumber")))
      ;; DESADV uses instance qualifiers on some properties that use SG qualifiers
      ;; because DESADV has both 'packaging' and 'packaging aides' and MEA is not trigger there.
      (and 
       (eql msg1 :desadv)
       (member msg2 '(:iftmin :iftmcs :iftman))
       (string= (third (car (instance-qualifiers de1)))
		(third (car (sg-qualifiers de2))))))))


(defun validate-same-de ()
  "Ensure that every message uses the same data element when
   they are using the same segment."
  (let ((edifact-message-types (remove-if #'x12-p *moss-message-types*)))
    (loop for msg1 in edifact-message-types do
	  (loop for msg2 in (cdr (member msg1 edifact-message-types))
		when msg2 do
		(loop for irow from 1 to 1500 
		      for de1 = (find-container irow :msg-type msg1 :error-p nil)
		      for de2 = (find-container irow :msg-type msg2 :error-p nil)
		      when (and de1 de2 (eql (tag de1) (tag de2))) do
		      (unless (= (elem-num de1) (elem-num de2))
			(warn "Row ~A: ~A/~A same segment, differing data elems."
			      irow msg1 msg2))
		      (unless (eql (celem-num de1) (celem-num de2))
			(warn "Row ~A: ~A/~A same segment, differing composites."
			      irow msg1 msg2))
		      (loop for q1 in (sg-qualifiers de1) 
			    for q2 in (sg-qualifiers de2) 
			    unless (string= (third q1) (third q2))
			    do (unless (sg-qualifier-exception de1 de2)
				 (warn "Row ~A: ~A/~A Differing SG qualifiers"
				       irow msg1 msg2))))))))


(defun validate-same-segment-content ()
  "Ensure that when pairs of messages use the same segment for a property,
   they populate identical child content. (same DE and composites)."
  (clear-memoize 'validate-same-segm-aux)
  (flet ((segment-of (de) (let ((segm? (parent de)))
			    (if (typep segm? 'segm-ctr) segm? (parent segm?)))))
    (let ((hit-ht (make-hash-table :test #'equal)))
      (loop for msg1 in *moss-message-types* do
	    (loop for msg2 in (cdr (member msg1 *moss-message-types*))
		  when msg2 do
		  (loop for irow from 1 to 1500 
			for de1 = (find-container irow :msg-type msg1 :error-p nil)
			for de2 = (find-container irow :msg-type msg2 :error-p nil)
			for lis = (and de1 de2 (list (segment-of de1) (segment-of de2)))
			when (and de1 de2 (eql (tag de1) (tag de2))) do
			(unless (validate-same-segm-aux lis)
			  (unless (gethash lis hit-ht)
			    (setf (gethash lis hit-ht) t)
			    (warn "Row ~A: ~A/~A, ~A with differing composition."
				  irow msg1 msg2 (tag (segment-of de1)))))))))))

(defmemo-equal validate-same-segm-aux (seg1/seg2)
   "Returns true if the two segments (sent as a list of the two) contain
    children with the same element number or composite number. 
    N.B. This is NOT the validate-same-de test, since this require that
    both have the element. validate-same-de does not warn when one not mapped."
   (dbind (s1 s2) seg1/seg2
     (let* ((content1 (content s1))
	    (content2 (content s2))
	    (len1 (length content1))
	    (len2 (length content2)))
       (and (= len1 len2)
	    (loop for i from 0 to (1- len1)
		  for c1 = (nth i content1)
		  for c2 = (nth i content2)
		  when (and (typep c1 'de-ctr) (typep c2 'comp-ctr)) return nil
		  when (and (typep c2 'de-ctr) (typep c1 'comp-ctr)) return nil
		  when (and (typep c1 'de-ctr)
			    (or (not (= (elem-num c1) (elem-num c2)))
				(not (eql (celem-num c1) (celem-num c2))))) return nil
 		 when (and (typep c1 'comp-ctr)
			   (not (eql (celem-num c1) (celem-num c2)))) return nil
			   finally (return t))))))

#+nil
(defun validate-same-de-different-data ()
  "Ensure that every message using the same data element for a property 
   provides the same data for that property."
  (loop for irow from 1 to 1500 do
	(loop for msg1 in *moss-message-types* when (cdr(member msg1 *moss-message-types*)) do
	      (loop for msg2 in (cdr (member msg1 *moss-message-types*))
		    for de1 = (find-container irow :msg-type msg1 :error-p nil)
		    for de2 = (find-container irow :msg-type msg2 :error-p nil)
		    for ex1 = (and de1 (format nil "~A" (example-data de1)))
		    for ex2 = (and de2 (format nil "~A" (example-data de2)))
		    when (and de1 de2 
			      (eql (tag de1) (tag de2))
			      (= (elem-num de1) (elem-num de2))) do
		    (cond ((and de1 (not ex1)) (warn "No data for ~A row ~A" msg1 irow))
			  ((and de2 (not ex2)) (warn "No data for ~A row ~A" msg2 irow))
			  ((not (string= (string-trim '(#\Space) ex1)
					 (string-trim '(#\Space) ex2)))
			   (warn "Differing data ~A/~A row ~A" msg1 msg2 irow)))))))


(defun validate-same-status-and-field-length ()
  "Warn if a data matrix row, across the various messages, differs WRT 
   status or field length. (Difference in status CAN be acceptable)."
  (loop for row from 1 to 300
	for de-ctrs = (loop for msg being the hash-value of *container-plans*
			    for result = (depth-first-search msg 
							     #'(lambda (n) 
								 (and (typep n 'de-ctr)
								      (= (row n) row)))
							     #'content)
			    unless (eql result :fail) collect result)
	unless (or (null de-ctrs)
		   (every #'(lambda (ctr) 
			      (and (numberp (field-length ctr))
				   (numberp (field-length (car de-ctrs)))
				   (= (field-length ctr) 
				      (field-length (car de-ctrs)))))
			  de-ctrs))
	do (warn "~2%Differing field lengths among: ~%~{  ~A~%~}" de-ctrs)))

(defun containers (arg)
  "Return a list of of ARG and its decendent containers."
  (cond ((null arg) nil)
	((typep arg 'de-ctr) (list arg))
	(t (cons arg (mapappend #'containers (content arg))))))

(defun find-container (row &key name msg-type relative (error-p t))
  "Return the container(s) matching the search criteria. NAME can be a perl-style regex, in
   which case this will return one container if the regex also names a container, or a list if
   it doesn't. If MSG-TYPE isn't specified, it uses te current one *containers* is hopefully set..."
  (let* ((containers (if msg-type (containers (gethash msg-type *container-plans*)) *containers*))
	 (result
	  (cond (name
		 (or (find name containers :key #'name :test #'string=)
		     (loop for c in containers
			   when (cl-ppcre:scan name (string (name c))) collect c)))
		 ;; find ROW is actually the 'starting' ctr, and RELATIVE is a qualifier spec, 
		 ;; for example (8 "RFF" "1153=ON").  Find THE container that contains all the qualifiers 
		 ;; of CTR, has the tag as in RELATIVE and element number as in RELATIVE.
		 ;; Move upward through sgrps from container to get here. 
		 ;; Note that the value returned is always a de-ctr (it has an elem-num).
		(relative 
		  (dbind (sg-num tag exp) relative
		    (let ((owning-sgrp (loop for owning = row then (parent owning) ; row is a CTR!
					     while owning 
					     when (and (or (typep owning 'sgrp-ctr) 
							   (typep owning 'msg-ctr))
						       (= sg-num (sg-num owning)))
					     return owning))
			  (elem-num (read-from-string (first (split exp #\=)))))
		      ;; de-content returns EVERY de-ctr...if owning-sgrp is the msg-ctr
		      (or (find-if #'(lambda (x) 
				       (and 
					(= (sg-num x) sg-num)
					(or (member relative (sg-qualifiers x) :test #'equal)
					    (member relative (instance-qualifiers x) :test #'equal))
					(eql tag (tag x))
					(= elem-num (elem-num x))))
				   (de-content owning-sgrp))))))
		 (row  (find row (just-type 'de-ctr containers) :test #'= :key #'row)))))
    (or result (and error-p (error "Failed find-container")))))


(defun duplicates? (&optional (place "somewhere"))
  "Diagnostic for bug where duplicate of a container is on *containers*."
  (unless (= (length *containers*)
	     (length (remove-duplicates *containers*)))
    (format t "~% Duplicates: ~A" 
	    (loop for c in *containers*
		  for without = (remove c *containers* :count 1)
		  when (member c without) collect c))
    (error "Duplicates ~A!" place)))

(defun gone? (row-number &optional (place "somewhere"))
  "Diagnostic to find where an de-ctr was lost."
  (unless (parent-by-search (find-container row-number))
    (error "Lost row ~A at ~A" row-number place)))

(defun validate-nesting (&optional (place "someplace"))
  "A container cannot contain containers of the same segment or ones
   with lower number than self. "
  (loop for sgrp in (just-type 'sgrp-ctr)
	for seg-num = (sg-num sgrp)
	for children = (remove sgrp (sgrp-content sgrp)) do 
	(loop for c in children
	      when (<= (sg-num c) seg-num) do
	      (error "Nesting problem with container ~A at ~A." sgrp place))))

;;; N.B. Spurious reports of errors in sorting may occur when there are
;;;      duplicate de-ctrs at a position (that's due to qualifiers typos usually).
;;;      Fix those problems before looking into problems with sorting.
(defvar *problem-sorts* nil)
(defun validate-sorting ()
  (setf *problem-sorts* nil)
  (loop for (x y) in (pairs *containers*) do
	(setf *zippy* (list x y))
	(when (eql (container-sort-fn x y)
		   (container-sort-fn y x))
	  ;;(warn "~2%Incorrect results on:~%   ~A~%   ~A" x y)
	  (push (list x y) *problem-sorts*)))
  (unless (zerop (length *problem-sorts*))
    (warn "****** Sort function has ~A errors. ******" 
	  (length *problem-sorts*))))

;;;============================================================
;;; MM Creation
;;;============================================================
(defmethod write-edi-models ()
  "Toplevel function to write the def-mm-class objects etc. for all messages.
   Only called from the lisp listener, and when the data matrix has changed in 
   ways that effect the classes."
  (setf *ctr-id* 0)
  (loop for msg-type in *moss-message-types*
	do (format t "~% Writing ~A.lisp. " (if (x12-p msg-type)
						(format nil "x12-~A" msg-type)
						(string-downcase (string msg-type))))
	   (write-edi-message-mm (read-dm-msg msg-type :validate-p nil )))
  (write-edi-de-ctr-mm))
  
;;; THIS ONE FOR DELJIT, 309 etc.
(defmethod write-edi-message-mm ((msg msg-ctr))
  "Write the def-mm-class objects etc. for the message MSG."
  (with-open-file (stream (merge-pathnames (make-pathname :name 
							  (if (x12-p msg)
							      (format nil "x12-~A" (name msg))
							      (string-downcase (string (name msg))))
							  :type "lisp")
					   #P"lisplib:pod-utils;uml-utils;models;")
			  :direction :output :if-exists :supersede)
    (let ((*print-pretty* t))
	  ;(stream *standard-output*)) ; don't uncomment this unless you comment the above!
      (pp-edi-prologue msg stream)
      (pp-edi-msg-object msg stream)
      (pp-edi-sgrp-objects msg stream)
      (pp-edi-segm-objects msg stream)
      (pp-edi-comp-objects msg stream))))

(defmethod pp-edi-prologue ((msg msg-ctr) stream)
  "Write date and in-package to the MM file."
  (format stream ";;; Created by MOSS tools at ~A.~2%" (now))
  (pprint `(in-package ,(name msg)) stream))

(defmethod pp-edi-msg-object ((msg msg-ctr) stream)
  "Write the MessageContainer object. Its the same for every message type,
   except for the class name."
  (format stream "~2%")
  (pprint
   `(def-mm-class ,(intern (format nil "~Acontainer" (name msg))) ,(name msg) 
     (,(intern "MessageContainer" :edi))
     "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
     ())
   stream))

(defmethod pp-edi-sgrp-objects (msg stream)
  "Write SegmentGroupContainers for all of the segment groups in the message."
  (format stream "~%;;;=========================================")
  (format stream "~%;;;    ---- Segment Group Containers ----")
  (format stream "~%;;;=========================================")
  (loop for sgrp in (just-type 'sgrp-ctr) do
	(format stream "~2%")
	(with-slots (sg-num name) sgrp
	  (pprint
	   `(def-mm-class ,(intern (name sgrp)) ,(name msg) (,(intern "SegmentGroupContainer" :edi))
	     ,(strcat (format nil "A SegmentGroupContainer for the segment group ~A content of" sg-num)
		      (format nil " the conceptual object ~A." name )
		      (format nil "<br/> <strong>EDIpath:</strong> ~A" (edipath-string sgrp)))
	     ())
	   stream))))

(defmethod pp-edi-segm-objects (msg stream)
  "Write SegmentContainers for all of the segments in the message."
  (format stream "~%;;;=========================================")
  (format stream "~%;;;    ---- Segment Containers ----")
  (format stream "~%;;;=========================================")
  (loop for segm in (just-type 'segm-ctr) do
	(format stream "~2%")
	(with-slots (#|tag|# name) segm
	  (pprint
	   `(def-mm-class ,(intern (name segm)) ,(name msg) 
	     (,(intern "SegmentContainer" :edi))
	     ,(strcat (format nil "A SegmentContainer for the content of the conceptual object ~A." name)
		      (format nil "<br/> <strong>EDIpath:</strong> ~A" (edipath-string segm)))
	     ())
	     stream)
	  (format stream "~2%")	  
	  #|(pprint
	   `(def-mm-constraint ,(format nil "~A_tag" (name segm))
	     ,(intern (name segm))
	     ,(format nil "The segment tag must be ~A" tag)
	     :operation-body ,(format nil "self.tag = #~A" tag))
	   stream)|#
	  )))

(defmethod pp-edi-comp-objects (msg stream)
  "Write composite containers for all of the composites in the message."
  (format stream "~%;;;=========================================")
  (format stream "~%;;;    ---- Composite Containers ----")
  (format stream "~%;;;=========================================")
  (loop for comp in (just-type 'comp-ctr) do
	(format stream "~2%")
	(with-slots (name) comp
	  (pprint
	   `(def-mm-class ,(intern (name comp)) ,(name msg)
	     (,(intern "CompositeContainer" :edi))
	     ,(strcat 
	       (format nil "A CompositeContainer for the content of the conceptual object ~A." name)
	       (format nil "<br/> <strong>EDIpath:</strong> ~A" (edipath-string comp)))
	     ())
	     stream))))

;;;==================================================================
;;; Message-neutral classes
;;;==================================================================
(defun write-edi-de-ctr-mm ()
  "Toplevel function to write the def-mm-class objects etc. for the message MSG.
   This is a model shared by all the message models."
  (let ((path (merge-pathnames (make-pathname :name "moss-de-ctrs" :type "lisp")
			       #P"lisplib:pod-utils;uml-utils;models;")))
    (format t "~% Writing ~A" (truename path))
    (with-open-file (stream path :direction :output :if-exists :supersede)
      (let ((*print-pretty* t))
	(format stream ";;; Created by MOSS tools at ~A.~2%" (now))
	(pprint `(in-package :|MossDataElements|) stream)
	(format stream "~2%")
	(pp-edi-elem-objects stream)))))

(defun pp-edi-elem-objects (stream)
  (format stream "~%;;;=========================================")
  (format stream "~%;;;    ---- Element Containers ----")
  (format stream "~%;;;=========================================")
  (let (de-ctrs)
    ;; Collect de-ctrs from each message. 
    (loop for msg-ctr being the hash-value of *container-plans*
	  do (depth-first-search 
	      msg-ctr 
	      #'fail 
	      #'content 
	      :do #'(lambda (n) (when (typep n 'de-ctr) 
				  (pushnew n de-ctrs 
					   :test #'(lambda (x y)
						     (string= (name x) (name y))))))))
    (loop for elem in de-ctrs do
	  (format stream "~2%")
	  (with-slots (name) elem
	    (pprint
	     `(def-mm-class ,(intern (name elem)) :|MossDataElements|
	       (,(intern "ElementContainer" :edi))
	       ,(format nil "An ElementContainer for the value ~A." name)
	       ())
	     stream)))))

;;;=============================================================
;;; Generate example data files (ISO 9735 and X12)
;;;=============================================================
(defun write-all-example-edi (&key to-files-p reread-p)
  "Write serialized EDI for all messages. By default, write to *standard-output*."
  (loop for msg-type in *moss-message-types* 
	for stream = (if to-files-p 
			 (open
			  (merge-pathnames 
			   (make-pathname :name (string-downcase (string msg-type)) :type "edi")
			   "/home/pdenno/moss/svn/trunk/example-data/pilot/")
			  :direction :output :if-exists :supersede)
			 *standard-output*)
	do 
	(format t "~2%======= Writing example MOSS message ~A =====" msg-type)
	(if (x12-p msg-type)
	    (write-example-x12 msg-type :stream stream :reread-p reread-p)
	    (write-example-iso-9735 msg-type :stream stream :reread-p reread-p))
 	(when to-files-p (close stream))))

(declaim (inline example-data-p null-segm-p))
(defun example-data-p (ctr)
  "Return true if the container has example data."
  (depth-first-search ctr #'(lambda (n)
			      (and (typep n 'de-ctr)
				   (example-data n)))
		      #'content 
		      :on-fail nil))

(defun null-segm-p (ctr)
  (cl-ppcre:scan "^null_" (name ctr)))


(defun write-example-ISO-9735 (msg-type &key (stream *standard-output*) reread-p)
  "Toplevel function to traverse the container plan and make 
   example instances, populated with ctr.example-data."
  ;; Perhaps re-reading the spreadsheet is temporary...
  ;; ACTUALLY IT IS A *BUG* to read it and not validate (won't add null segs).
  (when reread-p (read-dm-msg msg-type :validate-p t))
  ;; POD mofi:*model* was bound in let, but now I'm setting it because there have 
  ;; been bugs (uninvestigated) in which it shows up as :mof in the scope of 
  ;; execution of this function.
  ;; POD ....This is looking like yet another function that doesn't compile correctly!
  ;; The problem is that mofi:*population* shows up as nil (when binding with let, at least).
  (setf *msg-type* msg-type)
  (setf *containers* (containers (gethash msg-type *container-plans*)))
  (setf mofi:*model* (mofi:find-model :name msg-type))
  (setf mofi:*population* 
	(mofi:ensure-model (format nil "MyExample~A" msg-type) :force t
			   :model-class 'mofi:population
			   :model-n+1 mofi:*model*))
  (let ((seg-count 0))
    (when-bind (msg-ctr (gethash msg-type *container-plans*))
      (make-example-edi msg-ctr)
      (format stream "UNA:+.?*'")
      ;;         10                             20             30          40            50 
      ;; UNOC (ISO 8859-1) : 4 (see title of 9735-1 used) + sender id  + receiver-id + date:time + interchange-ref
      (format stream "~%UNB+UNOC:4+sender-id+receiver-id+~A+interchg-ref'" 
	      (now :form :yyyymmdd-colon-hhmm))
      ;; UNH+X+INVOIC:D:05B:UN:X+X+9:C'  -- Sylvia's message
      ;;     10                        20                     30 40 50     60
      ;; msg-ref-num + msg-type : D (draft) : 05B : UN : : : +  +  +  +AIAG MOSS
      (format stream "~%UNH+msg-refnum-abc+~A:D:05B:UN:::++++AIAG MOSS'" msg-type)
      (depth-first-search
       msg-ctr
       #'fail
       #'content
       :do #'(lambda (n) 
	       (when (and (typep n 'segm-ctr)
			  (or (example-data-p n)
			      (null-segm-p n)))
		 (incf seg-count)
		 (format stream "~%~A" 
			 (edi:iso-9735-string (example-obj n))))))
      (format stream "~%UNT+~A+msg-refnum-abc'" (+ seg-count 5))
      (format stream "~%UNZ+1+interchg-ref'~%"))
    mofi:*population*))

(defun write-example-x12 (msg-type &key (stream *standard-output*) reread-p)
  "Toplevel function to traverse the container plan and make 
   example instances, populated with ctr.example-data."
  ;; Perhaps re-reading the spreadsheet is temporary...
  ;; ACTUALLY IT IS A *BUG* to read it and not validate (won't add null segs).
  (when reread-p (read-dm-msg msg-type :validate-p t))
  ;; POD mofi:*model* was bound in let, but now I'm setting it because there have 
  ;; been bugs (uninvestigated) in which it shows up as :mof in the scope of 
  ;; execution of this function.
  ;; POD ....This is looking like yet another function that doesn't compile correctly!
  ;; The problem is that mofi:*population* shows up as nil (when binding with let, at least).
  (setf *msg-type* msg-type)
  (setf *containers* (containers (gethash msg-type *container-plans*)))
  (setf mofi:*model* (mofi:find-model :name msg-type))
  (setf mofi:*population* 
	(mofi:ensure-model (format nil "MyExample~A" msg-type) :force t
			   :model-class 'mofi:population
			   :model-n+1 mofi:*model*))
  (let ((seg-count 0))
    (when-bind (msg-ctr (gethash msg-type *container-plans*))
      (make-example-edi msg-ctr) ; need this now, to count segments.
      (format stream "~A" (x12-header-isa/gs))
      (depth-first-search
       msg-ctr
       #'fail
       #'content
       :do #'(lambda (n) 
	       (when (and (typep n 'segm-ctr)
			  (or (example-data-p n)
			      (null-segm-p n)))
		 (incf seg-count)
		 (format stream "~%~A" 
			 (edi:x12-string (example-obj n))))))
      (format stream "~%SE*~A*000079" (1+ seg-count))
      (format stream "~%GE*1*00888~%"))
    mofi:*population*))

(defun x12-header-isa/gs ()
  "Return the ISA and GS segment string for MSG a msg-ctr. This one from the CBP sea309.pdf directory 5040++"
  (format nil "~A~%~A" ;    1    2       3      4      5   6   7    8        9  10   12       13
	  (format nil "ISA*00*          *00*          *02*SCAC*ZZ*CUSTOMSTST*~A*~A*^*00504*return me*0*P*:"
		  (now :form :yymmdd) (now :form :hhmm))
          ;                1  2       3      4   5    6      7   8
	  (format nil "GS*SO*SCAC*CUSTOMSTST*~A*~A*000000001*X*005040"
		  (now :form :yyyymmdd) (now :form :hhmm))))

(defgeneric make-example-edi (object))

(defmethod make-example-edi :around ((ctr t))
  "Perform tasks common to all ctr types."
  (let ((mm-obj (call-next-method)))
       (with-slots (|ediPath| |ctrRef|) mm-obj
	 (setf |ctrRef| ctr)
	 (setf |ediPath| (edipath-string ctr)))
    mm-obj))

(defmethod make-example-edi :around ((ctr |Container|))
  "Perform tasks common to all ctr types."
  (let ((mm-obj (call-next-method)))
;       (with-slots (|status|) mm-obj
;	 (setf |status| (status ctr)))
    mm-obj))

(defmethod make-example-edi ((ctr msg-ctr)) 
  "Make an example edi:|MessageContainer| for the argument CTR."
  (with-slots (name msg-type content) ctr
    (let ((mm-obj (make-instance (intern (format nil "~Acontainer" name) msg-type)
				 :name (format nil "MyExample~A" name))))
      (setf (example-obj ctr) mm-obj)
      (setf (%payload-segments mm-obj) (mapcar #'make-example-edi content))
      (mapcar #'(lambda (c) (setf (mof:%owner c) mm-obj)) 
	      (%payload-segments mm-obj))
      mm-obj)))

(defmethod make-example-edi ((ctr sgrp-ctr))
  (with-slots (name msg-type content sg-num) ctr
    (let ((mm-obj (make-instance (intern name msg-type) :segment-group-number sg-num)))
      (setf (example-obj ctr) mm-obj)
      (let ((owned (mapcar #'make-example-edi content)))
	(mapcar #'(lambda (c) (setf (mof:%owner c) mm-obj)) owned))
      mm-obj)))

(defmethod make-example-edi ((ctr segm-ctr))
  (with-slots (name msg-type content tag) ctr
    (let (mm-obj)
      (if-bind (class-name (find-class (intern name msg-type) nil))
	   (setf mm-obj (make-instance class-name :tag (tag ctr)))
	   (progn
	     (unless (null-segm-p ctr) (warn "What is this? (~A): ~A" name ctr))
	     (setf mm-obj (make-instance 'edi:|SegmentContainer| :tag (tag ctr)))))
      (setf (edi::%tag mm-obj) tag)
      (setf (example-obj ctr) mm-obj)
      (let ((owned (mapcar #'make-example-edi content)))
	(mapcar #'(lambda (c) (setf (mof:%owner c) mm-obj)) owned))
      mm-obj)))

(defmethod make-example-edi ((ctr comp-ctr))
  (with-slots (name msg-type content celem-num) ctr
    (let ((mm-obj (make-instance (intern name msg-type) 
				 :composite-name (kintern celem-num))))
      (setf (example-obj ctr) mm-obj)
      (let ((owned (mapcar #'make-example-edi content)))
	(mapcar #'(lambda (c) (setf (mof:%owner c) mm-obj)) owned))
      mm-obj)))

(defmethod make-example-edi ((ctr de-ctr))
  (with-slots (name msg-type example-data elem-num) ctr
    (let ((mm-obj (make-instance (intern name msg-type)
				 :element-name
				 (kintern (format nil "E~A" elem-num)))))
      (setf (example-obj ctr) mm-obj)
      (setf (edi::%value mm-obj) 
	    (if example-data (edifact-encode (format nil "~A" example-data)) ""))
      mm-obj)))

(defun edifact-encode (str)
  "Escape the (default) ISO 9735 service characters."
  (with-output-to-string (s)
    (loop for c across str
	  when (member c '(#\+ #\: #\* #\' #\?) :test #'char=) 
	  do (write-char #\? s)
	  do (write-char c s))))
  
(defun enumerate-used-edi ()
  "PPrint the enumerations included in models/edi.lisp."
  (let (tags elems comps)
    (loop for msg-type in *moss-message-types*
	  do (depth-first-search 
	      (gethash msg-type *container-plans*)
	      #'fail
	      #'content
	      :do #'(lambda (n)
		      (typecase n
			(segm-ctr (pushnew (tag n) tags))
			(comp-ctr (pushnew (celem-num n) comps))
			(de-ctr (pushnew (elem-num n) elems :test #'=))))))
    ;; Use format, not pprint, so that you get more per line. 
    (format t "~2%~S" `(def-mm-enum |MOSSTag| :EDI NIL ,(sort tags #'string<)
		       "Tags used in MOSS messages."))
    (format t "~2%~S" `(def-mm-enum |MOSSCompositeNumber| :EDI NIL ,(sort comps #'string<)
		     "Composite elements used in MOSS messages."))
    (format t "~2%~A" `(def-mm-enum "|MOSSElementNumber|" :EDI NIL 
			,(mapcar #'(lambda (e) (format nil "|E~S|" e)) (sort elems #'<))
		     \"TDED elements used in MOSS messages.\"))))


	      