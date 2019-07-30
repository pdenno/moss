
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

;;; Purpose: Create an in-memory relational model of certain edifact messages
;;;          (those listed in +edifact-messages+) and their segments and elements.
;;;          The READ-EDIFACT-xxx memoized functions take a string 
;;;          ../{trsd,tred,trcd}/somefile.htm as their only argument and store what
;;;          they have read. 

;;; TODO: 
;;;   - 2008-07-12: Fix the composite facts so that they don't have roles for segment.
;;;     (will require re-working things)
;;;   - Rid the code of the big-stack stuff (at least in production code)
;;;   - BUG! Change status can be more than one character (see tred3055). 

#|

Database:

;;; Messages are identified by the symbol (CUSCAR etc.) almost everything you'd want
;;; to say about them pertains to some 'position' in the message.    

   (msg ?msg-name)  
        (MSG CUSCAR)
   (msg.name ?msg-name ?name)  
        (MSG.name CUSCAR "Customs cargo report message") 
   (msg-pos.segment ?msg-name ?pos ?segment-name)  
        (MSG-POS.SEGMENT CUSCAR 290 LOC)
   (msg-pos.description ?msg-name ?pos ?desc) -- preserves spacing
        (MSG-POS.DESCRIPTION CUSCAR 790 "A segment to indicate other government agency...")
   (msg-pos.segment-title ?msg-name ?pos ?segment-name)           
        (MSG-POS.SEGMENT-TITLE DESADV 270 "Transport movement details")
   (msg-pos.depth-string ?msg-name ?pos ?string)           
        (MSG-POS.DEPTH-STRING DESADV 270 "||")


;;; A "segment group" is a sequence of segments that may be repeated and nested inside 
;;; of other segment groups. 

   (segment-group ?msg-name ?group-num)
        (SEGMENT-GROUP DELFOR 22)
   (segment-group.pos ?msg-name ?group-num ?pos))
        (SEGMENT-GROUP.POS DELFOR 22 770)
   (segment-group.description ?msg-name ?group-num ?desc) -- preserve spacing
        (SEGMENT-GROUP.DESCRIPTION DELFOR 22 "  A group of segments identifying...")
   (segment-group.cardinality ?msg-name ?group-num ?card)
        (SEGMENT-GROUP.CARDINALITY DELFOR 22 10)       
   (segment-group.status ?msg-name ?group-num ?c/m)
        (SEGMENT-GROUP.status DELFOR 31 C)

;;; A "segment" is a sequence of elements and composite elements. 
;;; The msg-segment forms concern its embedding in a message.
;;; The segment-pos forms follow the pattern of msg-pos

   (segment.cardinality ?msg-name ?pos ?card)
         (MSG.SEGMENT.CARDINALITY DELFOR 790 10)
   (segment.status ?msg-name ?pos ?c/m)
         (MSG.SEGMENT.status CUSCAR 290 C)

;;; Like messages, most of the stuff you want to say about the segment concerns a position.

   (segment ?seg-name)
      (SEGMENT TDT)
   (segment.name ?seg-name ?name))
      (SEGMENT.NAME CTA "CONTACT INFORMATION")
   (segment-pos.element ?seg-name ?pos ?elem-num)
      (SEGMENT-POS.ELEMENT FII 40 3207)
   (segment-pos.status ?seg-name ?pos ?c/m)
      (SEGMENT-POS.status PCD 20 C)
   (segment-pos.cardinality ?seg-name ?pos ?card)
      (SEGMENT-POS.CARDINALITY CAV 10 1)
   (segment-pos.format ?seg-name ?pos ?form)
      (SEGMENT-POS.FORMAT DLI 20 "an..6")

;;; Composites. This one comes from the trcd file...
   (composite ?comp-name)
      (COMPOSITE C501)
   (composite.description ?comp-name ?desc)
      (COMPOSITE.DESCRIPTION C501 "Percentage relating to a specified basis.")

;;; ...these are from the USE of the composite in a segment
   (segment-pos.composite ?seg-name ?pos ?elem-num)
      (SEGMENT-POS.COMPOSITE CAV 10 C889)
   (segment-composite-i.subelement ?seg-name ?pos ?i ?sub-elem-num)
      (SEGMENT-COMPOSITE-I.SUBELEMENT GDS 10 3 3055)
   (segment-composite-i.status ?seg-name ?pos ?i ?sub-elem-num ?c/m)
      (SEGMENT-COMPOSITE-I.status GDS 10 3 3055 C)
   (segment-composite-i.format ?seg-name ?pos ?i ?sub-elem-num ?form)
      (SEGMENT-COMPOSITE-I.FORMAT CAV 10 5 7110 "an..35")

;;; These two are just as they would be if it wasn't composite (if it were a regular element), 
;;; thus reuse the relation. 
   (segment-pos.status ?seg-name ?pos ?c/m)
      (SEGMENT-POS.status PCD 20 C)
   (segment-pos.cardinality ?seg-name ?pos ?card)
      (SEGMENT-POS.CARDINALITY CAV 10 1)

   (element ?elem-num)
      (ELEMENT 8275)
   (element.name ?elem-num ?code-name)
      (ELEMENT.NAME 8275 "Container or package contents indicator code")
   (element.change-status ?elem-num ?change-status)
      (ELEMENT.CHANGE-STATUS 4078 :AMENDMENT)
   (element.description ?elem-num ?desc)
      (ELEMENT.DESCRIPTION 8275 "Code indicating the contents of container or package.")
   (element.format ?elem-num ?repr)
      (ELEMENT.FORMAT 8275 "an..3 ")
   (element.note ?elem-num ?note)
      (ELEMENT.NOTE 3239 " 1 Use ISO 3166-1 two alpha country code. ")

   (element.code-value-name ?elem-num ?code-val ?name)
      (ELEMENT.CODE-VALUE-NAME 8275 6 "Multi invoiced load")
   (element.code-value-description ?elem-num ?code-val ?desc)
     (ELEMENT.CODE-VALUE-DESCRIPTION 8275 6 "Merchandise within a container/package...")
   (element.code-value.change-status ?elem-num ?code-val ?change-status)
     (ELEMENT.CODE-VALUE.CHANGE-STATUS 3155 AU :ADDITION)

|#

(in-package :readers)

(defparameter +edifact-messages+
  '(#P"moss:data;edifact;cuscar.xml"
    #P"moss:data;edifact;cusdec.xml"
    #P"moss:data;edifact;delfor.xml"
    #P"moss:data;edifact;deljit.xml"  
    #P"moss:data;edifact;desadv.xml"	
    #P"moss:data;edifact;invoic.xml"  
    #P"moss:data;edifact;orders.xml"
    #P"moss:data;edifact;recadv.xml"
;   #P"moss:data;edifact;remadv.xml"
    #P"moss:data;edifact;iftmbf.xml"

    #P"moss:data;edifact;coarri.xml"
    #P"moss:data;edifact;iftsta.xml"
    #P"moss:data;edifact;ifcsum.xml"
    #P"moss:data;edifact;cusres.xml"
    #P"moss:data;edifact;iftmbc.xml"
    #P"moss:data;edifact;iftmin.xml"

    #P"moss:data;edifact;iftmcs.xml"

    #P"moss:data;edifact;codeco.xml"
    #P"moss:data;edifact;iftman.xml"
    #P"moss:data;edifact;iftmbp.xml"
))

(defparameter *position2xml-node* (make-hash-table))

(defun read-edifact (&optional fname)
  "Toplevel routine to read EDIFACT data."
  (edifact2x12) ; Independent. Need to be done somewhere....
  (loop for xml-fname in (if fname (list fname) +edifact-messages+)
	for doc = (setf (current-doc) (xmlp:document-parser xml-fname))
	for htm-fname = (xml-fname2htm-fname xml-fname)
	for maxpos = (set-position2xml-node htm-fname)
	for msg-name = (xml-fname2msg-name xml-fname) do 
	(declare-ignore doc)
	(msg-title msg-name)
	(format t "~% reading msg ~A" msg-name)
	(read-msg-intro xml-fname msg-name)
	(loop for pos from 10 to maxpos by 10 do
	      (case (position-type pos) 
		(:segment (read-message-segment :segment msg-name pos))
		(:segment-group (read-message-segment :segment-group msg-name pos))
		(otherwise (warn "I don't know this segment: ~A ~A" msg-name pos))))
	(compute-segment-nesting msg-name)))

(defun read-msg-intro (fname msg-name)
  "Read introductory stuff, completely independent of XML parsing."
  (macrolet ((add (var) `(setf ,var (strcat ,var " " (string-trim '(#\Space) line)))))
    (with-open-file (stream fname :direction :input)
      (let ((functional "") (application "") (principles ""))
	(loop for line = (read-line stream nil :eof) until
	      (or (eql line :eof) (moss-scan "^1.1.\\s+Functional definition" line)))
	(loop for line = (read-line stream nil :eof) until
	     (or (eql line :eof) (moss-scan "^1.2.\\s+Field of application" line))
	     do (add functional))
	(loop for line = (read-line stream nil :eof) until
	      (or (eql line :eof) (moss-scan "^1.3.\\s+Principles" line))
	      do (add application))
	(loop for line = (read-line stream nil :eof) until
	      (or (eql line :eof) (moss-scan "^2.\\s+REFERENCES" line))
	      do (add principles))
	(trie-add `(functional-text ,(kintern msg-name) ,(string-trim '(#\Space) functional)))
	;(trie-add `(application-text ,msg-name ,(string-trim '(#\Space) application)))
	(trie-add `(principles-text ,(kintern msg-name) ,(string-trim '(#\Space) principles)))))))


(defun compute-segment-nesting (msg &aux stack)
  "Assert edifact-nested-in facts for each position in the message. MSG is a keyword."
  (loop for pos from 10 by 10 
	while (or (edifact-seg-p msg pos) (edifact-group-p msg pos)) do
	(mapcar #'(lambda (g) (trie-add `(nested-in ,msg ,pos ,g))) stack)
	when (edifact-group-p msg pos) do
	(push (third (trie-query `(segment-group.pos ,msg ?gnum ,pos))) stack)
	when (edifact-seg-p msg pos) do
	(loop for i from 1 to 
	      (count #\+ (fourth (trie-query `(msg-pos.depth-string ,msg ,pos ?str))))
	      do (pop stack))))

;;;==========================================================
;;; MESSAGE
;;;==========================================================
(defgeneric read-message-segment (type msg-name pos))

(defmethod read-message-segment ((stype (eql :segment)) msg-name pos)
  "MSG-NAME is a keyword."
  (let ((seg (gethash pos *position2xml-node*)))
    (trie-add `(msg ,msg-name))
    (dbind (segment-htm-ref cdata) (subseq (member seg (xml-siblings seg)) 2 4)
      (with-input-from-string (stream cdata)
	(let* ((title (trim (svref (moss-scan-to-strings "^, (.+)" (read-line stream)) 0)))
	       (desc (loop for line = (read-line stream nil :eof)
			   until (eql line :eof) collect line into result
			   finally (return (format nil "~{~A~^~%~}" result)))))
	  ;; The segment description provided here is more specific than than the 
	  ;; stuff found in the trsd files. It concerns particulars of the message.
	  (trie-add `(msg-pos.segment
		      ,msg-name ,pos ,(kintern (string-upcase (car (xqdm:children segment-htm-ref))))))
	  (trie-add `(msg-pos.segment-title ,msg-name ,pos ,title))
	  (trie-add `(msg-pos.description ,msg-name ,pos ,desc))
	  (msg-xref-segment-table :segment (seg2xref-seg seg) msg-name :pos pos)))))
  (values))

(defmethod read-message-segment ((stype (eql :segment-group)) msg-name pos)
  (let* ((seg (gethash pos *position2xml-node*))
	 (cdata (second (member seg (xml-siblings seg)))))
    (with-input-from-string (stream cdata)
      (vbind (group-num seg-list)
         (moss-scan-to-strings "^\\s*Segment group\\s+(\\d{1,3}):\\s+([A-Z,0-9,-]+)" (read-line stream))
	 (declare (ignore seg-list))
	 (setf group-num (read-from-string group-num))
	 (unless (numberp group-num) 
	   (warn "Segment doesn't look like a segment group ~A ~A" msg-name pos))
	 (trie-add `(segment-group ,msg-name ,group-num))
	 (trie-add `(segment-group.pos ,msg-name ,group-num ,pos))
;	 (trie-add `(segment-group.name ,msg-name ,group-num ,seg-list))
	 (let ((desc (loop for line = (read-line stream nil :eof)
			   until (eql line :eof) collect line into result
			   finally (return (format nil "~{~A~^~%~}" result)))))
	   (trie-add `(segment-group.description ,msg-name ,group-num ,desc)))
	 (msg-xref-segment-table :segment-group (seg2xref-seg seg) msg-name :group-num group-num :pos pos))))
  (values))

(defmethod msg-xref-segment-table ((stype (eql :segment-group)) xref-seg msg-name &key group-num pos)
  (let ((line (third (member xref-seg (xml-siblings xref-seg)))))
      (vbind (gnum c/m card depth-str)
       (moss-scan-to-strings 
	"^\\s*-+ Segment group (\\d{1,3})\\s+-+ ([C,M])\\s+(\\d+)-+([+,|]*)" line)
       (unless (and (= (read-from-string gnum) group-num))
	 (error "Couldn't parse reference in seg table."))
       (trie-add `(segment-group.cardinality ,msg-name ,group-num ,(read-from-string card)))
       (trie-add `(segment-group.status ,msg-name ,group-num ,(kintern (read-from-string c/m))))
       (trie-add `(msg-pos.depth-string ,msg-name ,pos ,depth-str))))
  (values))

(defmethod msg-xref-segment-table ((stype (eql :segment)) xref-seg msg-name &key pos)
  (let ((line (fifth (member xref-seg (xml-siblings xref-seg)))))
      (vbind (c/m card depth-str)
       (moss-scan-to-strings 
	"^\\s*.*\\s+([C,M])\\s+(\\d+)[\\s,\\-]+([+,|]*)" line)
       (trie-add `(segment.cardinality ,msg-name ,pos ,(read-from-string card)))
       (trie-add `(segment.status ,msg-name ,pos ,(kintern (read-from-string c/m))))
       (trie-add `(msg-pos.depth-string ,msg-name ,pos ,depth-str))))
  ;; Callout to memoized parse of a segment file. (provides the structural details of the segment).
  (read-edifact-segment (xml-get-attr (fourth (member xref-seg (xml-siblings xref-seg))) "HREF"))
  (values))

(defun msg-title (msg-name)
  (let ((text (car 
	       (xqdm:children
		(car (xqdm:children 
		      (third (xml-siblings (xml-search-doc #'(lambda (n) (xml-typep n "TABLE")))))))))))
    (with-input-from-string (stream text)
      (scan-text (stream)
       ((("^\\s+CONTENTS\\s*" "^0\\.") title))
       (when-debugging (:readers 1) (format t "~%Reading message ~A" (trim title)))
       (trie-add `(msg.name ,msg-name ,(trim title))))))
  (values))

;;;==========================================================
;;; SEGMENT (TRSD)
;;;==========================================================
(defmemo-equal read-edifact-segment (trsd-fname) 
  "TRSD-FNAME is a '.htm filename' that is used to identify the corresponding xml 
   file in data;edifact;trsd;"
  (when-debugging (:readers 1) (VARS trsd-fname))
  (unless ;; These are special. Relations will be added by hand.
      (or (equal trsd-fname "../trsd/trsdunh.htm")
	  (equal trsd-fname "../trsd/trsdunt.htm")
	  (equal trsd-fname "../trsd/trsduns.htm")
	  (equal trsd-fname "../trsd/trsdugt.htm")
    (with-document ((big-stack () (xmlp:document-parser (edifact-fname2xml-fname trsd-fname))))
      (let* ((title-node (xml-search-doc #'(lambda (n) (xml-typep n "H3"))))
	     (seg-name (kintern (svref
				(moss-scan-to-strings
				 "^\\s*([A-Z]{3,3})\\s+"
				 (car (xqdm:children title-node))) 0))))
	(trie-add `(segment ,seg-name))
	;; Sometimes the name provided at the segment (not in msg) is needed.
	(trie-add `(segment.name 
		    ,seg-name 
		    ,(svref (moss-scan-to-strings "^\\s+[A-Z]{3,3}\\s+(.*)\\s*$"
						  (car (xqdm:children title-node))) 0)))
	(with-open-file (stream (merge-pathnames (make-pathname :name (string seg-name) :type "txt")
						 #P"moss:data;edifact;trsd-txt;"))
	  (scan-text (stream)
	   ((("^\\s*Function:"  "^\\s*$") desc))
	    (trie-add `(segment.description ,seg-name ,desc))
	    (loop for line = (read-line stream nil :eof) 
		 until (eql :eof line) do
		 (vbind (pos composite-p elem-num remainder)
		   (moss-scan-to-strings "^([0-9]{3,3})\\s+(C)?([0-9]{3,4})\\s+(.*)$" line)
		   (when elem-num
		     (setf pos (read-from-string pos))
		     (if composite-p
			 (parse-composite seg-name pos elem-num remainder stream)
		       (parse-noncomposite seg-name pos (read-from-string elem-num) remainder stream)))))))))))
  t)

(defun parse-noncomposite (seg-name pos elem-num line stream)
  "SEG-NAME is a keyword."
  (flet ((asserts (c/m card form)
	   (trie-add `(segment-pos.element ,seg-name ,pos ,elem-num))
	   (trie-add `(segment-pos.status ,seg-name ,pos ,(kintern c/m)))
	   (trie-add `(segment-pos.cardinality ,seg-name ,pos ,(read-from-string card)))
	   (trie-add `(segment-pos.format ,seg-name ,pos ,form))))
    (vbind (c/m card form)
      (moss-scan-to-strings "^.+\\s+([C,M])\\s+([0-9]{1,8})\\s*([a,n]{1,2}\\.\\.[0-9]{1,9})\\s*$" line)
      (if form
	  (asserts c/m card form)
	(scan-text (stream) ; else look for it on some next line
	 (("^.+\\s+([C,M])\\s+([0-9]{1,8})\\s+([a,n]{1,2}\\.\\.[0-9]{1,9})\\s*$" (c/m card form)))
	 (asserts c/m card form)))
      (read-edifact-element (format nil "../tred/tred~A.htm" elem-num))
      (values))))

(defun parse-composite (seg-name pos elem-num line stream)
  "SEG-NAME is a keyword."
  (flet ((asserts (i sub-elem-num c/m form)
	  (trie-add `(segment-composite-i.status
		      ,seg-name ,pos ,i ,sub-elem-num ,(kintern (read-from-string c/m))))
	  (trie-add `(segment-composite-i.format
		      ,seg-name ,pos ,i ,sub-elem-num ,form))))
    (setf elem-num (intern (format nil "C~A" elem-num)))
    (trie-add `(segment-pos.composite ,seg-name ,pos ,(kintern elem-num)))
    (vbind (name c/m card)
     ;(moss-scan-to-strings "^.+\\s+([C,M])\\s+([0-9]{1,8})\\s*$" line)
     ;(moss-scan-to-strings "^\\s*\\d+\\s+C\\d{3,3}(.*)\\s+([C,M])\\s+([0-9]{1,8})\\s*$" line)
     (moss-scan-to-strings "^\\s*(.*)\\s+([C,M])\\s+([0-9]{1,8})\\s*$" line)
     (trie-add `(element.name ,(kintern elem-num) ,(trim name)))
     (trie-add `(segment-pos.status ,seg-name ,pos ,(kintern c/m)))
     (trie-add `(segment-pos.cardinality ,seg-name ,pos ,(read-from-string card)))
     (loop for line = (read-line stream nil :eof)
	   for i from 1
	   until (or (eql :eof line) (moss-scan "^\\s*$" line)) do
	   (let ((sub-elem-num (read-from-string (svref (moss-scan-to-strings "^\\s+([0-9]{4,4})\\s+" line) 0))))
	     (read-edifact-element (format nil "../tred/tred~A.htm" sub-elem-num))
	     (trie-add `(segment-composite-i.subelement ,seg-name ,pos ,i ,sub-elem-num))
	     (loop with vec 
		   until (or (equal :eof line)
			     (setf vec (moss-scan-to-strings "^.*\\s+([C,M])\\s+([a,n]{1,2}\\.\\.[0-9]{1,9})" line)))
		   do (setf line (read-line stream nil :eof))
		   finally (vbind (c/m form) vec (asserts i sub-elem-num c/m form)))))))
  ;; POD NYI, not much there except a better description. 
  (read-edifact-composite (format nil "../trcd/trcd~A.htm" (string-downcase (string elem-num))))
  (values))

;;;==========================================================
;;; Composite (TRCD)
;;;==========================================================
(defmemo-equal read-edifact-composite (trcd-fname) 
  (when-debugging (:readers 1) (VARS trcd-fname))
  (setf (current-doc) (big-stack () (xmlp:document-parser (edifact-fname2xml-fname trcd-fname))))
  (if-bind (title-node (xml-search-doc #'(lambda (x) (xml-typep x "H3"))))
     (let ((text (second (member title-node (xml-siblings title-node))))
	   (comp-name (kintern (string-upcase 
			       (svref (moss-scan-to-strings 
				       "^.*trcd(c[0-9]{3,3}).htm$" trcd-fname) 0)))))
       (trie-add `(composite ,comp-name))
       (with-input-from-string (stream text)
	(scan-text (stream)
	 ((("^\\s*Desc:\\s*" "^\\s*$") desc))
	 (trie-add `(composite.description ,comp-name ,(trim desc))))))
     (error "Couldn't read composite ~A" trcd-fname)))

;;;==========================================================
;;; Element (TRED)
;;;==========================================================
(defmemo-equal read-edifact-element (tred-fname) 
  "Parse the title, description and code values (if any)."
  (when-debugging (:readers 1) (VARS tred-fname))
  (setf (current-doc) (big-stack () (xmlp:document-parser (edifact-fname2xml-fname tred-fname))))
  (if-bind (title-node (xml-search-doc #'(lambda (x) (xml-typep x "H3"))))
     (let ((elem-num (tred-parse-title (car (xqdm:children title-node)))))
       (tred-parse-desc elem-num (second (member title-node (xml-siblings title-node))))
       (when-bind (code-heading 
		   (xml-search-doc
		    #'(lambda (n) (and (xml-typep n "B")
				       (moss-scan "^\\s*Code Values:" (car (xqdm:children n)))))))
	  (tred-parse-code elem-num (second (member code-heading (xml-siblings code-heading))))))
     (error "~A doesn't look like a TRED file." tred-fname))
  t)

(defun tred-parse-desc (elem-num str)
  (with-input-from-string (stream str)
    (scan-text (stream)
      ((("^\\s*Desc:" "^\\s*Repr:") desc :warn-eof t)
       (("^\\s*Repr:" "^\\s*Note:") repr :warn-eof nil)
       (("^\\s*Note:" :eof) note))
      (trie-add `(element.description ,elem-num ,(trim desc)))
      (trie-add `(element.format ,elem-num ,repr))
      (when (and note (not (equal note "")))
	(trie-add `(element.note ,elem-num ,note)))))
  (values))

(declaim (inline intern-code-val))
(defun intern-code-val (str)
  (format nil "~A" str))
#+nil
(defun intern-code-val (str)
  (if (every #'digit-char-p str)
      (read-from-string str)
    (intern str)))

(defun tred-parse-code (elem-num str)
  (with-input-from-string (stream str)
    (scan-text (stream :repeat t)
      (("^\\s*([\\+,\\*,\\#,\\|,\\-,\\X])?\\s+(\\d{1,5}|[A-Z]{1,5})\\s+(.+)\\s*$" 
	(cs code-val name))
       (("^\\s*.+\\s*"  "^\\s*$") desc))
      (trie-add `(element.code-value-name ,elem-num ,(intern-code-val code-val) ,name))
      (setf desc (trim desc))
      (unless (equal "" desc) 
	(trie-add `(element.code-value-description ,elem-num ,(intern-code-val code-val) ,desc)))
      (when cs 
	(trie-add `(element.code-value.change-status ,elem-num ,(intern-code-val code-val) 
							     ,(char2change-status cs))))))
  (values))

(defun tred-parse-title (str)
  "Parse the title, return the element number."
  (vbind (cs elem-num code-name)
    (moss-scan-to-strings "^\\s*([\\+,\\*,\\#,\\|,\\-,\\X])?\\s+(\\d+)\\s+([^\\[]+)" str)
    (when elem-num
      (setf elem-num (read-from-string elem-num))
      (trie-add `(element ,elem-num))
      (trie-add `(element.name ,elem-num ,(trim code-name)))
      (when cs
	(trie-add `(element.change-status ,elem-num ,(char2change-status cs)))))
    elem-num))

;;;==========================================================
;;; Utilities
;;;==========================================================
(defmacro edi-trie-query (query)
  "Run a query in the context of the :edi trie-db."
  `(with-trie-db (:edifact) (trie-query ,query)))

(defun edifact-seg-p (msg pos)
  "Either edifact-seg-p or edifact-group-p is true."
  (edi-trie-query `(msg-pos.segment ,msg ,pos ?seg-name)))

(defun edifact-group-p (msg pos)
  "Either edifact-seg-p or edifact-group-p is true."
  (edi-trie-query `(segment-group.pos ,msg ?num ,pos)))

(defun edifact-elem-p (seg pos)
  "Either edifact-elem-p or edifact-composite-p is true."
  (edi-trie-query `(segment-pos.element ,seg ,pos ?elem-num)))

(defun edifact-composite-p (seg pos)
  "Either edifact-elem-p or edifact-composite-p is true."
  (edi-trie-query `(segment-pos.composite ,seg ,pos ?elem-num)))

(defun edifact-alphanumeric-p (elem-num)
  "Returns true if ELEM-NUM names an alphanumeric TDED element."
  (if-bind (form (third (edi-trie-query `(element.format ,elem-num ?format))))
    (cl-ppcre:scan "^an\\.\\." form)
    (error "Invalid result.")))

(defun edifact-numeric-p (elem-num)
  "Returns true if ELEM-NUM names a numeric TDED element."
  (if-bind (form (third (edi-trie-query `(element.format ,elem-num ?format))))
    (cl-ppcre:scan "^n\\.\\." form)
    (error "Invalid result.")))

(defmemo edifact-field-length (elem-num)
  "Returns length of field of the TDED element named by ELEM-NUM."
  (when-bind (form (third (edi-trie-query `(element.format ,elem-num ?format))))
    (mvb (success vals)
	(cl-ppcre:scan-to-strings "^a?n\\.\\.(\\d+)" form)
      (when success
	(when-bind (num (aref vals 0))
	  (read-from-string num))))))

;;; POD This one is currently a diagnostic, but it would be a nice addition
;;; to the UNTDED view. 
(defun edifact-elem-all-usage (elem-num)
  "Return all segments using the argument ELEM-NUM, including segments
   where it is used in a composite used by the segment."
  (remove-duplicates
   (append
    (mapcar #'second (trie-query-all `(segment-pos.element ?seg-name ?pos ,elem-num)))
    (mapcar #'second (trie-query-all `(segment-composite-i.subelement ?seg-name ?pos ?i ,elem-num))))))

(defmemo-equal xml-fname2msg-name (xml-filename)
  (let ((fname.xml (string-downcase (file-namestring xml-filename))))
    (kintern (string-upcase (subseq fname.xml 0 (- (length fname.xml) 4))))))

;;; (set-position2xml-node "cusdec_c.htm")
(defun set-position2xml-node (htm-fname)
  "Find xml elements with href = cuscar_c.htm0020_X etc (indicates position 20).
   Set the hash-table value. Returns the last position found."
  (clrhash *position2xml-node*)
  (loop for i from 10 by 10 
	for href = (format nil "~A#~4,'0D_X" htm-fname i)
	for node = (xml-search-doc
		    #'(lambda (node) 
			(and (xml-typep node "A")
			     (equal href (xml-get-attr node "href")))))
	until (not node) do (setf (gethash i *position2xml-node*) node)
	finally (return (- i 10))))

(defun position-type (pos)
  "Return whether the position denotes a :segment or :segment-group"
  (let* ((seg (gethash pos *position2xml-node*))
	 (next (second (member seg (xml-siblings seg)))))
    (cond ((moss-scan "^\\s+(\\+)?\\s+$" next) :segment) ; only codecco 570 has a '+'
	  ((moss-scan "^\\s*Segment group \\d{1,2}:" next) :segment-group)
	  (t nil))))

(defun seg2xref-seg (seg)
  "SEG is a 'segment' xml element whose href attribute points into 
   the segment cross-reference table (section 4.3.1)."
  (let ((xref-name (second (split (xml-get-attr seg "href") #\#))))
    (or (xml-search-doc
	 #'(lambda (n)
	     (and
	      (xml-typep n "A")
	      (equal xref-name (xml-get-attr n "name")))))
	(error "Couldn't find reference in seg table: ~A" xref-name))))

(defun edifact-fname2xml-fname (fname)
    (let ((xml-fname
	   (cond ((moss-scan "^\\.\\./trsd/trsd([a-z]{3,3}).htm$" fname)
		  (merge-pathnames
		   #P"moss:data;edifact;trsd;" 
		   (make-pathname 
		    :name (svref (moss-scan-to-strings 
				  "^\\.\\./trsd/(trsd[a-z]{3,3}).htm$" fname) 0)
		    :type "xml")))
		 ((moss-scan "^\\.\\./tred/tred([0-9]{4,4}).htm$" fname)
		  (merge-pathnames
		   #P"moss:data;edifact;tred;" 
		   (make-pathname
		    :name (svref (moss-scan-to-strings 
				  "^\\.\\./tred/(tred[0-9]{4,4}).htm$" fname) 0)
		    :type "xml")))
		 ((moss-scan "^\\.\\./trcd/trcdc([0-9]{3,4}).htm$" fname)
		  (merge-pathnames
		   #P"moss:data;edifact;trcd;" 
		   (make-pathname 
		    :name (svref (moss-scan-to-strings 
				  "^\\.\\./trcd/(trcdc[0-9]{3,4}).htm$" fname) 0)
		    :type "xml"))))))
      (unless (probe-file xml-fname) (error "File does not exist: ~A" xml-fname))
      xml-fname))

(defun xml-fname2htm-fname (xml-filename)
  (let ((fname.xml (string-downcase (file-namestring xml-filename))))
    (format nil "~A_c.htm" (subseq fname.xml 0 (- (length fname.xml) 4)))))

(defun char2change-status (c)
  (when c
    (case (char c 0)
      (#\+ :addition)
      (#\* :amendment)
      (#\# :name-change)
      (#\| :description-change)
      (#\- :marked-for-deletion)
      (#\X :marked-for-deletion-everywhere))))

(defun test-edifact-elems ()
  "Process all the element files in a directory."
  (loop for file in (directory #P"moss:data;edifact;tred;")
	when (equal "xml" (pathname-type file)) do
	(read-edifact-element file)))

(defun test-edifact-segments ()
  "Process all the segment files in a directory."
  (loop for file in (directory #P"/home/pdenno/moss/edifact/trsd/")
	when (equal "htm" (pathname-type file)) do
	(vbind (name) 
         (moss-scan-to-strings "^.*(trsd[a-z]{3,3}).htm" (namestring file))
	 (format t "~%../trsd/~A.htm" name)
	 (read-edifact-segment (format nil "../trsd/~A.htm" name)))))

(defun split-05b ()
  "Throw-away utility function to split the text-based trsd file into one file per segment."
  (with-open-file (in-stream #P"moss:data;edifact;edsd.txt")
    (loop for line = (read-line in-stream nil :eof) with name 
	  until (eql line :eof) do
	  (setf line (read-line in-stream nil :eof))
	  (setf name (svref (moss-scan-to-strings "^\\s+([A-Z]{3,3})\\s+" line) 0))
	  (with-open-file 
	   (out-stream (merge-pathnames (make-pathname :name name :type "txt")
					#P"moss:data;edifact;trsd-txt;") 
		       :direction :output :if-exists :supersede)
	   (format out-stream "~A~%" line)
	   (loop for line = (read-line in-stream nil :eof)
		 until (or (eql line :eof) (moss-scan "^----------------" line))
		 do (format out-stream "~A~%" line))))))

;;;================================================
;;; EDIFACT / X12 Message mapping 
;;;================================================
(defun edifact2x12 ()
  "Identifies equivalent X12/EDIFACT messages."
  ;; These from Wikipedia
  (trie-add '(x12-edifact 832 :PRICAT))
  (trie-add '(x12-edifact 841 :PRDSPE))
  (trie-add '(x12-edifact 840 :REQOTE))
  (trie-add '(x12-edifact 843 :QUOTES))
  (trie-add '(x12-edifact 850 :ORDERS))
  (trie-add '(x12-edifact 855 :ORDRSP))
  (trie-add '(x12-edifact 860 :ORDCHG))
  (trie-add '(x12-edifact 865 :ORDRSP))
  (trie-add '(x12-edifact 869 :ORSSTA))
  (trie-add '(x12-edifact 870 :ORDREP))
  (trie-add '(x12-edifact 830 :DELFOR))
  (trie-add '(x12-edifact 862 :DELJIT))
  (trie-add '(x12-edifact 856 :DESADV))
  (trie-add '(x12-edifact 863 :QALITY))
  (trie-add '(x12-edifact 858 :IFTMCS))
  (trie-add '(x12-edifact 861 :RECADV))
  (trie-add '(x12-edifact 842 :NONCON))
  (trie-add '(x12-edifact 846 :INVINQ))
  (trie-add '(x12-edifact 810 :INVOIC))
  (trie-add '(x12-edifact 859 :IFTMCS))
  (trie-add '(x12-edifact 820 :REMADV))
  (trie-add '(x12-edifact 997 :CONTRL))
  (trie-add '(x12-edifact 838 :PARTIN))
  ;; These from Mike's data matrix
  (trie-add '(x12-edifact 866 :DELJIT)) ; 862 also
  (trie-add '(x12-edifact 300 :IFTMBF))
  (trie-add '(x12-edifact 304 :IFTMIN))
  (trie-add '(x12-edifact 315 :IFTSTA))
  (trie-add '(x12-edifact 310 :IFTMCS))
  (trie-add '(x12-edifact 301 :IFTMBC))
  (trie-add '(x12-edifact 322 :COARRI))
  (trie-add '(x12-edifact 311 :CUSCAR))
  (trie-add '(x12-edifact 350 :CUSRES))
  (trie-add '(x12-edifact 312 :IFTMAN)))

(export '(read-edifact))

#| Nothing to do with this project, but the project contains the utilities I need..."
(defun damaged ()
  "Make separate files from damaged inbox, for subsequent import into Kmail, which
   mangled the index of these."
  (flet ((start-message-p (line)
	   (and (not (eql line :eof))
		(moss-scan "^From\\s[\\w,\\.]+@[\\w,\\.]+" line))))
    (with-open-file (in "/home/pdenno/damaged-inbox")
      (let ((line (read-line in nil :eof)))
	(loop for i from 1 for in-file-p = nil
	      until (or (eql line :eof) (> i 1000)) 
	      when (start-message-p line) do
	      (setf in-file-p t)
	      (with-open-file (out (format nil "/home/pdenno/damaged/d~A.msg" i) 
				   :direction :output :if-exists :supersede)
	        (loop until (or (eql line :eof) (not in-file-p)) do
		      (princ line out) (terpri out)
		      (setf line (read-line in nil :eof))
		      (when (start-message-p line) (setf in-file-p nil)))))))))
|#
		  


#|

(scan-text (" 

     1234 MY Element  
       this is a 
         description 

" :repeat t)
   (("^\\s*([\\+,\\*,\\#,\\|,\\-,\\X])?\\s+(\\d{1,5}|[A-Z]{1,5})\\s+(.+)\\s*$" 
     (cs code-val name) :warn-eof t)
    ((".*"  "^\\s*$") desc))
   (VARS cs code-val name desc))

(scan-text 
 ("
   Desc: blah1
    blah2

   Repr: repr-blah
      repr-blah2

   Note: note-blah
      note-blah2")
   ((("^\\s*Desc:" "^\\s*Repr:") desc :eof-warn t)
    (("^\\s*Repr:" "^\\s*Note:") repr :eof-warn t)
    (("^\\s*Note:" :eof) note))
   (VARS desc repr note))\
|#
