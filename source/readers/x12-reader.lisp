
;;; Copyright (c) 2008, Peter Denno.  All rights reserved.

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

;;; Purpose: Create an in-memory relational model of certain ANSI X12 messages
;;;          (those listed in +x12-messages+) and their segments and elements.
;;;          The READ-X12-xxx memoized functions take a string 
;;;          ../{trsd,tred,trcd}/somefile.htm as their only argument and store what
;;;          they have read. 


(in-package :readers)

(defparameter +x12-messages+
  '(;(:309 #P"moss:data;x12;309.xml" "Customs Manifest")
    ;(:204 #P"moss:data;x12;204.xml" "Motor Carrier Load Tender")
    (:315 #P"moss:data;x12;315.xml" "Status Details")))

(defvar *x12-memo* (make-hash-table :test #'equal)
  "Used to avoid multiple evaluation.")

(defgeneric x12-read-file (type file))
(defgeneric x12-read-intro (type id doc))
(defgeneric x12-read-row (type id row &key &allow-other-keys))
(defgeneric x12-find-table (type doc &key &allow-other-keys))

(defun clean-formatting (doc)
  "Return a document with the <b> and <font> elements eliminated .
  (Children go to their grandparent)."
  (depth-first-search doc 
		      #'fail 
		      #'xqdm:children
		      :do
		      #'(lambda (n)
			  (when (or (xml-typep n "FONT")
				    (xml-typep n "B"))
			    (let* ((chilen (xqdm:children (xqdm:parent n)))
				   (pos (position n chilen)))
			      (setf (xqdm:children (xqdm:parent n))
				    (append
				     (subseq chilen 0 pos)
				     (xqdm:children n)
				     (subseq chilen (1+ pos))))
			      ;; merge strings
			      (setf (xqdm:children (xqdm:parent n))
				    (mklist
				     (reduce #'(lambda (&optional x y)
						 (when x
						   (setf x (mklist x))
						   (cond ((and (stringp (last1 x)) (stringp y))
							  (append (butlast x) (list (strcat (last1 x) y))))
							 (t (append x (list y))))))
						 (xqdm:children (xqdm:parent n)))))))))
  doc)


#+nil
(defun debug-print-xml (doc)
  (let ((*print-pretty* nil))
    (xqdm:write-node doc *standard-output*))
  (values))

(defmacro children-sans-strings (elem)
  "Return the element-p xqdm:children of ELEM."
  `(remove-if (complement #'xqdm:element-p) (xqdm:children ,elem)))


(defun read-x12 ()
  "Toplevel routine to read X12 data."
  (clrhash *x12-memo*)
  (ensure-trie-db :x12) ; This clears it too. 
  (with-trie-db (:x12)
    (loop for message-info in +x12-messages+
	  do (x12-read-file :message message-info))))


(defun tryme (rows)
 (depth-first-search doc #'(lambda (n) 
			     (and (xml-typep n "TH")
				  (when-bind (c (xcar n))
				    (and (stringp c)
					 (cl-ppcre:scan "^Table 2" c)))))
		     #'xqdm:children
		     :on-fail nil))

(defmethod x12-read-file ((type (eql :message)) msg-info)
  "Read a 'transaction set' file."
  (macrolet ((table-search (str)
	       `(depth-first-search doc 
		 #'(lambda (n) 
		     (and (xml-typep n "TH")
			  (when-bind (c (xcar n))
			    (and (stringp c)
				 (cl-ppcre:scan ,str c)))))
		 #'xqdm:children :on-fail nil)))
    (dbind (msg-name xml-fname msg-title) msg-info
      (format t "~%Reading X12 msg ~A (~A)" msg-name msg-title)
      (let ((doc (clean-formatting (xmlp:document-parser xml-fname))))
	(trie-add `(msg ,msg-name))
	(trie-add `(msg.name ,msg-name ,msg-title))
	(x12-read-intro :message msg-name doc)
	;; There can be multiple "tables" in the message. They are all contained
	;; within a single html table element, but separated by header elements "Table 1" etc.
	(loop for i from 1 to 9
	      for table-start = (table-search (format nil "^Table ~A" i))
	      for table-end = (table-search (format nil "^Table ~A" (1+ i))) ;ok if nil
	      while table-start do
	      (setf table-start (xqdm:parent table-start)) ; It is embedded in a TR.
	      (format t "~%Reading Table ~A" i)
	      (loop for row in (remove-if (complement #'(lambda (n) (xml-typep n "TR")))
					  (member table-start (xqdm:children (xqdm:parent table-start))))
		    with pos = (* 100000 i)
		    when (depth-first-search row #'(lambda (n) (eql n table-end))
					     #'xqdm:children :on-fail nil) return nil
		    when (xml-typep (xcar row) "TD") do
		    (case (x12-msg-row-type row)
		      (:segment (setf pos (x12-read-row :message.segment msg-name row :offset (* 100000 i))))
		      (:segment-group (x12-read-row :message.segment-group msg-name row 
						    :previous-pos pos)))))
	(x12-set-sg-numbers msg-name)
	(x12-compute-segment-nesting msg-name)))))

(defmethod x12-read-row ((type (eql :message.segment)) msg-name row &key offset)
  "Read a xhtml TABLE row from a message file containing segment information."
  ;; bound are all TD elements.
  (dbind (ignore seg-pos seg-name seg-desc seg-status seg-card &optional ignore2 seg-depth &rest ignore3)
      (children-sans-strings row)
    (declare (ignore ignore ignore2 ignore3))
    (let ((pos (+ offset (read-from-string (xcar seg-pos)))))
      (trie-add `(msg-pos.segment ,msg-name ,pos ,(kintern (xcar (xcar seg-name)))))
      (trie-add `(msg-pos.description ,msg-name ,pos ,(xcar (xcar seg-desc))))
      (trie-add `(msg-pos.status ,msg-name ,pos ,(kintern (xcar seg-status))))
      (trie-add `(msg-pos.cardinality ,msg-name ,pos ,(read-from-string (xcar seg-card))))
      (if seg-depth
	  (trie-add `(msg-pos.depth ,msg-name ,pos ,(x12-parse-depth seg-depth)))
	  (trie-add `(msg-pos.depth ,msg-name ,pos 0)))
      (when-bind (href (xml-get-attr (xcar seg-name) "HREF"))
	(x12-read-file :segment href))
      pos)))

(defmethod x12-read-row ((type (eql :message.segment-group)) msg-name row &key previous-pos)
  (dbind (ignore loop-id ignore2 cardinality depth-elem &rest ignore3)
      (children-sans-strings row)
    (declare (ignore ignore ignore2 ignore3))
    (mvb (success strs)
	 (cl-ppcre:scan-to-strings "^\\B*LOOP ID - ([A-Z,0-9]+)" (xcar loop-id))
	 (unless success (error "Cannot parse loop-id ~A" (xcar loop-id)))
	 (let ((seg-name (kintern (aref strs 0))))
	   (trie-add `(segment-group ,msg-name ,seg-name))
	   (trie-add `(segment-group.name ,msg-name ,seg-name ,(1+ previous-pos)))
	   (trie-add `(segment-group.cardinality 
		       ,msg-name 
		       ,seg-name
		       ,(read-from-string (xcar cardinality))))
	   (trie-add `(msg-pos.depth 
		       ,msg-name 
		       ,(1+ previous-pos)
		       ,(1+ (x12-parse-depth depth-elem))))))))

(defmethod x12-read-intro ((type (eql :message)) msg-name doc)
  "Read introductory message description"
  (if-bind (bq (depth-first-search doc #'(lambda (n) (xml-typep n "BLOCKQUOTE")) #'xqdm:children))
	   (trie-add `(functional-text ,msg-name ,(string-trim '(#\Space) (car (xqdm:children bq)))))
	   (warn "Cannot find message intro (~A)." msg-name)))

(defun x12-parse-depth (depth-elem)
  "Return an integer indicating the depth (number of vertical bars) 
   of the segment. DEPTH-ELEM is the table data (TD) elment containing
   the graphics. ve.gif is a vertical bar. IMG objects are nested."
  (let ((cnt 0))
    (depth-first-search (xcar depth-elem)
			#'fail 
			#'xqdm:children
			:do #'(lambda (n)
				(when
				    (and (xml-typep n "IMG")
					 (when-bind (src (xml-get-attr n "SRC"))
					   (string= src "ve.gif")))
				  (incf cnt))))
    cnt))


(defun x12-set-sg-numbers (msg)
  "X12 messages don't 'naturally' have sg-nums, they have names.
   This function asserts sg-nums for the segment groups."
  (loop for pos in (x12-message-positions msg :include-groups-p t)
	with sg-num = 0
	when (x12-group-p msg pos)
	do (trie-add  `(segment-group.pos ,msg ,(incf sg-num) ,pos))))


(defun x12-compute-segment-nesting (msg)
  "Assert x12-nested-in facts for each position in the message. 
   Must do x12-set-sg-numbers first!"
  (let ((old-depth 0) 
	(stack nil))
    (loop for pos in (x12-message-positions msg :include-groups-p t)
	  for depth = (fourth (trie-query `(msg-pos.depth ,msg ,pos ?depth))) do
	  (cond ((and (x12-group-p msg pos) (>= old-depth depth))
		 ;; must have closed some in addition to opening this one
		 (dotimes (i (1+ (- old-depth depth))) (pop stack)))
		((and (x12-seg-p msg pos) (> old-depth depth))
		 ;; segment similar but don't change on (= old-depth depth)
		 (dotimes (i (1+ (- old-depth depth))) (pop stack))))
	  (when (x12-group-p msg pos)
	    (push (third (trie-query `(segment-group.pos ,msg ?g-name ,pos))) stack))
	  ;; debugging -- stack changed
	  ;;(when (or (x12-group-p msg pos)
	  ;;          (and (x12-seg-p msg pos)
	  ;;               (> old-depth depth)))
	  ;;   (VARS pos stack depth old-depth))
	  (if (x12-seg-p msg pos) ; segment-group isn't nested in itself
	      (mapcar #'(lambda (g) (trie-add `(nested-in ,msg ,pos ,g))) stack)
	      (mapcar #'(lambda (g) (trie-add `(nested-in ,msg ,pos ,g))) (cdr stack)))
	  (setf old-depth depth))))
  
;;;==========================================================
;;; SEGMENT (se)
;;;==========================================================
(defmethod x12-read-file ((type (eql :segment)) href)
  (unless (gethash href *x12-memo*)
    (setf (gethash href *x12-memo*) t)
    (dbg-message :readers 1 "href = ~A" href)
    (mvb (success strings)
	(cl-ppcre:scan-to-strings "^\\.\\./se/([a-z,A-Z,0-9,\\_]+).htm" href)
      (unless success (error "Cannot parse href: ~A" href))
      (let* ((tag (kintern (subseq (aref strings 0) 3)))
	     (xml-fname (merge-pathnames 
			 (make-pathname :name (aref strings 0) :type "xml")
			 #P"moss:data;x12;se;"))
	     (doc (clean-formatting (xmlp:document-parser xml-fname))))
	(x12-read-intro :segment tag doc)
	(trie-add `(segment ,tag))
	(trie-add `(segment.name
		    ,tag
		    ,(string-trim 
		      '(#\Newline #\Space)
		      (subseq (xnth 1 (xnth 1 (xcar doc))) 4))))
	(let ((table (x12-find-table :segment doc :tag tag)))
	  (loop for row in (children-sans-strings table)
		when (and (xml-typep row "TR")
			  (xml-typep (xcar row) "TD")) 
		do
		(dbind (elem-pos elem-num elem-desc ignore elem-status 
				 &optional field-type field-len &rest ignore2)
		    (children-sans-strings row)
		  (declare (ignore ignore ignore2 elem-desc field-type field-len)) ; pick up on element parse. 
		  (let ((pos (read-from-string (xcar elem-pos)))
			(elem (read-from-string (xcar (xcar elem-num)))))
		    (unless (numberp pos) (error "Segment pos: ~A" tag))
		    (trie-add `(segment-pos.status ,tag ,pos ,(kintern (xcar elem-status))))
		    (cond ((numberp elem)
			   (trie-add `(segment-pos.element ,tag ,pos ,elem))
			   (x12-read-file :element (xml-get-attr (xcar elem-num) "HREF")))
			  (t 
			   (trie-add `(segment-pos.composite ,tag ,pos ,(kintern elem)))
			   (x12-read-file :composite (xml-get-attr (xcar elem-num) "HREF"))))))))
	(when-bind (table (x12-find-table :notes doc))
	  (x12-read-segment-table table tag))))))

(defun x12-read-segment-table (table tag)
  "Create tries for segment table comments and notes."
  (flet ((assert-facts (fact rows)
	   (loop for row in rows 
		 for children = (children-sans-strings row)
		 when (= 2 (length children))
		 do (dbind (pos-node text-node) (children-sans-strings row)
		      (let ((pos (read-from-string (xcar pos-node)))
			    (text (xcar text-node)))
			(if (and (numberp pos) (stringp text))
			    (trie-add `(,fact ,tag ,pos ,text))
			    ;; Data appears to be OK despite these.
			    (warn "Problem parsing ~A ~A" tag fact)))))))
    (when-bind (rows (x12-find-table-entries table "Syntax Notes"))
      (assert-facts 'segment.syntax-note rows))
    (when-bind (rows (x12-find-table-entries table "Semantic Notes"))
      (assert-facts 'segment.semantic-note rows))
    (when-bind (rows (x12-find-table-entries table "Comments"))
      (assert-facts 'segment.comment rows))))

(defmethod x12-read-intro ((type (eql :segment)) tag doc)
  "Read introductory message description"
  (if-bind (bq (depth-first-search doc #'(lambda (n) (xml-typep n "BLOCKQUOTE")) #'xqdm:children))
	   (trie-add `(functional-text ,tag ,(string-trim '(#\Space) (car (xqdm:children bq)))))
	   (warn "Cannot find segment intro (~A)." tag)))

(defmethod x12-find-table ((type (eql :segment)) doc &key tag)
  "Search for the table describing segment structure."
  (or
   (depth-first-search 
    doc 
    #'(lambda (n) 
	(and (xml-typep n "TABLE")
	     (when-bind (row (xcar n))
	       (and (xml-typep row "TR")
		    (xml-typep (xnth 0 row) "TH")
		    (string= (xcar (xnth 0 row)) "REF")
		    (xml-typep (xnth 1 row) "TH")
		    (string= (xcar (xnth 1 row)) "ELE ID")
		    (xml-typep (xnth 2 row) "TH")))))
    #'xqdm:children
    :on-fail nil)
   (error "~A: Cannot find table" tag)))

(defmethod x12-find-table ((type (eql :notes)) doc &key)
  "Search for the elements providing syntax, semantics or comments."
  (depth-first-search 
   doc 
   #'(lambda (n) 
       (and (xml-typep n "TABLE")
	    (when-bind (row (xcar n))
	      (when (and (xml-typep row "TR")
			 (xml-typep (xnth 0 row) "TD")
			 (stringp (xcar (xnth 0 row))))
		(let ((elem (xcar (xnth 0 row))))
		  (or (string= elem "Syntax Notes")
		      (string= elem "Semantic Notes")
		      (string= elem "Comments")))))))
   #'xqdm:children
   :on-fail nil))

(defun x12-find-table-entries (table search-key)
  "This is where things fall apart. These tables are not well-formed. 
   There is a TD that is the heading, and siblings are rows which are 
   content. The problem is that each heading is in a progressively deeper TR.
   This returns siblings of the heading, the rows. Wherever they are."
  (let ((heading
	 (depth-first-search 
	  table 
	  #'(lambda (n) 
	      (and (xqdm:element-p n)
		   (stringp (xcar n))
		   (string= (xcar n) search-key)))
	  #'xqdm:children)))
    (if (eql heading :fail) nil 
	(cdr (children-sans-strings (xqdm:parent heading))))))

;;;==========================================================
;;; Element (de)
;;;==========================================================
;;; - sgml2xml: XML here is terrible! It is balancing <hr> and <br> at the end of the file!
;;; - tidy: a smug piece of shit! 
;;; - html2xhtml : used here, sgml2xml on other directories.
(defmethod x12-read-file ((type (eql :element)) href)
  (unless (gethash href *x12-memo*) 
    (setf (gethash href *x12-memo*) t)
    (dbg-message :readers 1 "href = ~A" href)
    (mvb (success strings)
	(cl-ppcre:scan-to-strings "^\\.\\./de/([a-z,A-Z,0-9,\\_]+).htm" href)
      (unless success (error "Cannot parse href: ~A" href))
      (let* ((xml-fname (merge-pathnames
			 (make-pathname :name (aref strings 0) :type "xml")
			 #P"moss:data;x12;de;"))
	     (doc (clean-formatting (xmlp:document-parser xml-fname)))
	     (title (string-trim '(#\Space #\Newline) (xnth 4 (xnth 3 (xcar doc))))))
	(mvb (success vec)
	    (cl-ppcre:scan-to-strings "^(\\d+)\\W(.+)" title)
	  (unless success (error "Can't parse title ~S" title))
	  (let ((elem-num (read-from-string (aref vec 0))))
	    (trie-add `(element ,elem-num))
	    (trie-add `(element.name ,elem-num ,(aref vec 1)))
	    (x12-read-intro :element elem-num doc)
	    (x12-read-code-table elem-num doc)))))))

(defmethod x12-read-intro ((type (eql :element)) elem-num doc)
  "Read introductory message description"
  (if-bind (bq (depth-first-search doc #'(lambda (n) (xml-typep n "BLOCKQUOTE")) #'xqdm:children))
	   (trie-add `(element.description 
		       ,elem-num 
		       ,(string-trim '(#\Space #\Newline) (car (xqdm:children bq)))))
	   (warn "Cannot find element intro (~A)." elem-num))
  ;; Search for e.g. TYPE=ID MIN=3  MAX=5
  (let (type min-field max-field)
    (depth-first-search 
     doc 
     #'(lambda (n)
	 (when (stringp n)
	   (mvb (success vec)
	       (cl-ppcre:scan-to-strings 
		"TYPE=([A-Z,0-9]{1,2})\\W+MIN=([0-9]+)\\W+MAX=([0-9]+)" n)
	     (when success
	       (setf type (aref vec 0))
	       (setf min-field (read-from-string (aref vec 1)))
	       (setf max-field (read-from-string (aref vec 2)))))))
     #'xqdm:children)
    (cond (type
	   (trie-add `(element.format ,elem-num ,type))
	   (trie-add `(element.min-field ,elem-num ,min-field))
	   (trie-add `(element.max-field ,elem-num ,max-field)))
	  (t (warn "Couldn't find element intro type spec: elem-num = ~A" elem-num)))
    (values)))

(defun x12-read-code-table (elem-num doc)
  "Read the code table from the xml, producing tries for each code value."
  (when-bind (table (x12-find-table :code doc))
    (loop for row in (children-sans-strings table)
	  for tds = (children-sans-strings row)
	  when (xml-typep (car tds) "TD") do
	  (when-bind (v (xcar (car tds)))
	    (when-bind (d (xcar (cadr tds)))
	      (let ((code-val (string-trim '(#\Space #\Newline) v))
		    (val-def  (string-trim '(#\Space #\Newline) d)))
		(trie-add `(element-code-value.desc ,elem-num ,code-val ,val-def))))))))
	  
(defmethod x12-find-table ((type (eql :code)) doc &key)
  "Search for the table describing segment structure."
  (depth-first-search 
   doc 
   #'(lambda (n) 
       (and (xml-typep n "TABLE")
	    (when-bind (row (car (children-sans-strings n)))
	      (and (xml-typep row "TR")
		   (setf row (children-sans-strings row))
		   (xml-typep (car row) "TH")
		   (string= (string-trim '(#\Space #\Newline) (xcar (car row))) "CODE")))))
   #'xqdm:children
   :on-fail nil))

;;;==========================================================
;;; Composite (cm)
;;;==========================================================
(defmethod x12-read-file ((type (eql :composite)) href)
  (unless (gethash href *x12-memo*)
    (setf (gethash href *x12-memo*) t)
    (dbg-message :readers 1 "href = ~A" href)
    (mvb (success strings)
	(cl-ppcre:scan-to-strings "^\\.\\./cm/(C[0-9]+).htm" href)
      (unless success (error "Cannot parse href: ~A" href))
      (let* ((celem (kintern (aref strings 0) 3))
	     (xml-fname (merge-pathnames
			 (make-pathname :name (string-downcase (aref strings 0)) :type "xml")
			 #P"moss:data;x12;cm;"))
	     (doc (clean-formatting (xmlp:document-parser xml-fname))))
	(x12-read-intro :composite celem doc)
	;; Compare with x12-read-file :segment
	(let ((table (x12-find-table :composite doc)))
	  (loop for row in (children-sans-strings table)
		when (and (xml-typep row "TR")
			  (xml-typep (xcar row) "TD")) 
		do
		(dbind (elem-pos elem-num elem-desc elem-status 
				 &optional field-type field-len &rest ignore2)
			  (children-sans-strings row)
			  (declare (ignore ignore ignore2 elem-desc field-type field-len)) ; pick up on element parse. 
			  (let ((pos (read-from-string (xcar elem-pos)))
				(elem (read-from-string (xcar (xcar elem-num)))))
			    (unless (numberp pos) (error "Composite pos: ~A" celem))
			    (trie-add `(composite-pos.element ,celem ,pos ,elem))
			    (trie-add `(composite-pos.status ,celem ,pos ,(kintern (xcar elem-status))))
			    (x12-read-file :element (xml-get-attr (xcar elem-num) "HREF"))))))
	(when-bind (table (x12-find-table :notes doc))
	  (x12-read-segment-table table celem))))))


(defmethod x12-find-table ((type (eql :composite)) doc &key)
  "Search for the table describing segment structure."
  (x12-find-table :segment doc :tag :some-composite))

(defmethod x12-read-intro ((type (eql :composite)) celem doc)
  "Read the 'front matter' of the page, creating tries."
  (let ((bq (depth-first-search doc #'(lambda (n) (xml-typep n "BLOCKQUOTE")) #'xqdm:children)))
    (unless bq (warn "Cannot find element intro (~A)." celem))
    (trie-add `(composite.description 
		       ,celem
		       ,(string-trim '(#\Space #\Newline) (car (xqdm:children bq)))))
    (trie-add `(element.name ,celem ,(subseq (xcar (xqdm:parent bq)) 5))))
  (values))

;;;==========================================================
;;; Utilities
;;;==========================================================
(defun x12-message-positions (msg &key include-groups-p)
  "Return a sorted list of the positions in message MSG."
  (with-trie-db ((msg-type-type msg))
    (sort (append
	   (mapcar #'third 
		   (trie-query-all 
		    `(msg-pos.segment ,msg ?pos ?seg)))
	   (and include-groups-p
		(mapcar #'fourth
			(trie-query-all 
			 `(segment-group.name ,msg ?name ?pos)))))
	  #'<)))

(defmacro x12-trie-query (query)
  "Run a query in the context of the :x12 trie-db."
   `(with-trie-db (:x12) (trie-query ,query)))

(defun x12-seg-p (msg pos)
  "Either x12-seg-p or x12-group-p is true."
  (x12-trie-query `(msg-pos.segment ,msg ,pos ?seg-name)))

(defun x12-group-p (msg pos)
  "Either x12-seg-p or x12-group-p is true."
  (x12-trie-query `(segment-group.name ,msg ?num ,pos)))

(defun x12-elem-p (seg pos)
  "Either x12-elem-p or x12-composite-p is true."
  (x12-trie-query `(segment-pos.element ,seg ,pos ?elem-num)))

(defun x12-composite-p (seg pos)
  "Either x12-elem-p or x12-composite-p is true."
  (x12-trie-query `(segment-pos.composite ,seg ,pos ?elem-num)))

(defun x12-alphanumeric-p (elem-num)
  "Returns true if ELEM-NUM names an alphanumeric TDED element."
  (if-bind (form (third (x12-trie-query `(element.format ,elem-num ?format))))
    (cl-ppcre:scan "^an\\.\\." form)
    (error "Invalid result.")))

(defun x12-numeric-p (elem-num)
  "Returns true if ELEM-NUM names a numeric TDED element."
  (if-bind (form (third (x12-trie-query `(element.format ,elem-num ?format))))
    (cl-ppcre:scan "^n\\.\\." form)
    (error "Invalid result.")))

(defmemo x12-field-length (elem-num)
  "Returns length of field of the TDED element named by ELEM-NUM."
  (when-bind (form (third (x12-trie-query `(element.format ,elem-num ?format))))
    (mvb (success vals)
	(cl-ppcre:scan-to-strings "^a?n\\.\\.(\\d+)" form)
      (when success
	(when-bind (num (aref vals 0))
	  (read-from-string num))))))

(defmemo x12-message-max-depth (msg)
   "Return the maximum nesting (a number) of the message MSG."
   (apply #'max (mapcar #'fourth (trie-query-all `(msg-pos.depth ,msg ?pos ?depth)))))

;;; POD This one is currently a diagnostic, but it would be a nice addition
;;; to the UNTDED view. 
(defun x12-elem-all-usage (elem-num)
  "Return all segments using the argument ELEM-NUM, including segments
   where it is used in a composite used by the segment."
  (remove-duplicates
   (append
    (mapcar #'second (trie-query-all `(segment-pos.element ?seg-name ?pos ,elem-num)))
    (mapcar #'second (trie-query-all `(segment-composite-i.subelement ?seg-name ?pos ?i ,elem-num))))))

(defun x12-msg-row-type (row)
  "Return :segment-group, :segment or nil depending on the type of row."
  (let* ((elem-children (children-sans-strings row))
	 (item (car (xqdm:children (second elem-children)))))
    (when (stringp item)
      (cond ((cl-ppcre:scan "^LOOP ID" item) :segment-group)
	    ((cl-ppcre:scan "^[0-9]{4,4}" item) :segment)
	    (t nil)))))

;;;======================================================================
;;; Renumbering for CBP's 309 MIG. 
;;;======================================================================
(defparameter *cbp-numbering*  
  '((100 . 30) (200 . 40) (400 . 50) (600 . 60) (700 . 70) (800 . 80) (850 . 90) (1000 . 100)
    (1100 . 110) (1200 . 120) (1230 . 130) (1250 . 140) (1260 . 150) (1300 . 160) (1350 . 170)
    (1500 . 180) (1550 . 181) (1570 . 182) (1600 . 190) (1650 . 200) (1660 . 210) (2000 . 220)
    ;; segment groups
    (201 . 41) (401 . 51) (851 . 91) (1261 . 151) (1351 . 171) (1571 . 183) (1600 . 191) (1631 . 192))
  "Relates segment position numbers from X12 Directory with those from CBP MIG.")

(defun 309-renumbering ()
  (with-trie-db (:x12)
    (loop for pred in '(msg-pos.cardinality 
			msg-pos.depth 
			msg-pos.description
			msg-pos.segment
			msg-pos.status
			nested-in) do
	  (loop for (kpos pval) in (mapcar #'cddr (trie-query-all `(,pred :|309| ?kpos ?pval))) 
		for new-pos = (cdr (assoc (mod kpos 100000) *cbp-numbering*)) do
		(VARS kpos pval new-pos)
		(trie-remove `(,pred :|309| ,kpos ,pval))
		(trie-add `(,pred :|309| ,new-pos ,pval))))
    (loop for pred in '(segment-group.name
			segment-group.pos) do
	  (loop for (pval kpos) in (mapcar #'cddr (trie-query-all `(,pred :|309| ?pval ?kpos))) 
		for new-pos = (cdr (assoc (mod kpos 100000) *cbp-numbering*)) do
		(VARS pval kpos new-pos)
		(trie-remove `(,pred :|309| ,pval ,kpos))
		(trie-add `(,pred :|309| ,pval ,new-pos))))))

(defun write-x12-315-adds ()
  "Run just with 315 to pick up new stuff. N.B. x12-db.lisp now contains hand-crafted content."
  (let ((+x12-messages+ '((:315 #P"moss:data;x12;315.xml" "Status Details"))))
    (read-x12)
    (with-open-file (s #P"moss:readers;x12-315-adds.lisp" :direction :output :if-exists :supersede)
      (with-trie-db (:x12) (write-db :stream s)))))

;;; Same implementation probably elsewhere
(defun write-x12-total ()
  "Write the X12 database, after doing add for a new message."
  (with-open-file (s #P"moss:readers;x12-db.lisp" :direction :output :if-exists :supersede)
      (with-trie-db (:x12) (write-db :stream s))))


