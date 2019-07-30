
;;; Purpose: Upload EDIFACT for testing, Homepage of testing. 
;;; Similar file: expresso/iface/http/plugfest/validator.lisp

(in-package :views)

(defun url-explanation (condition-class-name)
  (format nil "/moss/conform-testing/explanation?concept=~A" condition-class-name))

;;; http://syseng.nist.gov/moss/conform-testing/struct
(defun structure-checking-dsp ()
  "Upload EDIFACT and perform structure checking."
  (app-page-wrapper (:view "Structure Checking"
		      :menu (sidebox-menu '(:root :conform :structure)))
    (:h1 "MOSS Message Structure Checking")
    "Upload from here an EDIFACT DELJIT, DESADV or INVOIC message designed to the MOSS recommendation.
    The checking that is performed here is described in the " 
    (:a :href "/moss/conform-testing" "conformance testing overview page") " entry on structure
     checking."
    (:p)
    "If you are curious as to how this tool works, but don't have an EDIFACT message that 
    resembles those of the MOSS recommendation, you can find examples in the "
    (:a :href "/moss/repository" "Proof-of-Concept Repository")  ". (The files named "
    (:tt "bad-deljit,") (:tt "bad-desadv,") " and " (:tt "bad-invoic") 
    " in the " (:tt "example-data") " directory provide the most interesting results.)"

      (:p) "Upload a file here:"
       (:form :method :post :enctype "multipart/form-data"
	      (:table :border 0 :cellpadding 20 :cellspacing 0
		      :bgcolor "#FDFDD8"
		(:tr (:td "MOSS EDIFACT: ")
		     (:td (:input :type :file :name "edifact-file")))
		(:tr (:td :colspan 2 :align "center" (:input :type :submit :value "Upload File")))))
       (:p) "A report describing conformance concern of the file should display 
             within a few seconds of upload."
       (when-bind (post-map-data (safe-post-parameter "edifact-file"))
	 (let ((mofi:*results* (make-instance 'mofi:processing-results)))
	   (unless (session-value 'session-vo) (start-session))
	   (setf (session-value 'session-vo)
		 (setf *spare-session-vo*
		       (make-instance 
			'project-session-vo
			:models (unless :mexico.exe mofi:*models*)
			;; This one now in model (see post-process.lisp)
			;; :processing-results mofi:*results*
			:tbnl-session tbnl:*session*)))
	   (dbind (in-path in-file &rest ignore) post-map-data 
	     (declare (ignore ignore))
	     ;; strip directory info sent by Windows browsers
	     (when (search "Windows" (user-agent) :test #'char-equal)
	       (setq in-file (cl-ppcre:regex-replace ".*\\\\" in-file "")))
	     (structure-check-handle-file in-path in-file))
	   (redirect "/moss/conform-testing/struct/report")))))

;;; This really ought to be a utility.
(defun structure-check-handle-file (in-path in-file)
  (log-message :info "EDIFACT Sturcture checking called from remote IP address ~A" 
	       (header-in "remote-ip-addr"))
  (let ((new-path (make-pathname :name (pathname-name in-file) 
				 :type (pathname-type in-file)
				 :defaults *uploaded-files-dir*)))
    (rename-file in-path (ensure-directories-exist new-path))
    ;; Might also try :external-format '(:utf-8 :eol-style :crlf) http://weitz.de/flexi-streams/#example
    ;; POD this requires (require "twoway-stream") in delivery!
    (mofi:results-handler-bind (structure-check-handle-file) 
;      (case (usr-bin-file new-path)
;	(:text 
	 (with-vo (model-under-test filename)
	   (setf filename new-path)
	   (setf model-under-test
		 (edifactp:edifact-process-instance :source-file new-path))))))
;	(t (error "The file supplied does not appear to be in ISO 9735 form."))))))


;;; http://syseng.nist.gov/moss/conform-testing/struct/report
(defun struct-testing-report-dsp ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :conform :structure)))
    (with-vo (filename model-under-test)
      (if model-under-test
	  (htm 
	   (:h1 (str (format nil "Structure checking results for file ~A.~A" 
			     (pathname-name filename)
			     (pathname-type filename))))
	   (with-slots (mofi:model-n+1 mofi:members mofi::source-file
				       mofi:processing-results) model-under-test
	     (htm
	      (:h2 "Summary of File Content:")
	      (str (format nil "Message Type: ~A<br/>" (mofi:model-name mofi:model-n+1)))
	      (str (format nil "Payload Segments Read: ~A<br/>" (length (edif:payload-segments mofi::source-file))))
	      (str (format nil "Payload Segments Instantiated: ~A<br/>" 
			   (length (remove-if-not #'(lambda (x) (typep x 'edifact:|SegmentContainer|))
						  mofi:members))))
	      (:a :href "/moss/conform-testing/property-map" "Mapping of content to MOSS Properties<br/>")
	      (when (eql :invoic (mofi:model-name mofi:model-n+1))
		(htm (:a :href "/moss/conform-testing/message-pdf" "PDF of this invoice")))
	      (:h2 "Summary of Structural Conformance Issues:")
	      (with-slots (mofi::conditions) mofi:processing-results
		(str (validation-details-report mofi::conditions))
		(unless (zerop (fill-pointer mofi::conditions))
		  (htm (:h2 "Details of these issues:")))
		(str (mofi::validation-details 'edif:edi-warning mofi::conditions))))))
	  (with-vo (processing-results)
	    (when-bind (err (loop for c across (mofi::conditions processing-results)
				  when (typep c 'error) return c))
	       (htm 
		(:strong (str (format nil "Serious error while processing the file:<br/> ~A" err))))))))))
				   
(defun validation-details-report (conditions)
  "Generate a hunk of html for each type of warning.
   CONDITIONS - the conditions vector from the model-under-test of the vo-object.
   Calls mofi:validation-details to do most of the work."
  (with-html-output-to-string (stream)
    (htm 
     (str
      (loop for class in (sort (closer-mop:class-direct-subclasses (find-class 'edif:edi-warning))
			       #'(lambda (x y) 
				   (when-bind (x-num (get :id-num x))
				     (when-bind (y-num (get :id-num y))
				       (< x-num y-num))))
			       :key #'class-name)
	    for class-name = (class-name class)
	    for count = (count-if #'(lambda (c) (typep c class-name)) conditions)
	    for title = (get :title class-name) with result = "<ul>" do
	    (setf title (format nil "<a href='~A'>~A</a>" (url-explanation class-name) title))
	    (setf result (strcat result (format nil "~%<li>~A: ~A</li>" title count)))
	    finally (return (strcat result "</ul>")))))))

;;; /moss/conform-testing/explanation?concept=~A
(defun moss-explain-dsp ()
  (app-page-wrapper (:view "MOSS Concept Discription" 
		     :menu (sidebox-menu '(:root :conform :structure)))
    (if-bind (concept (intern (safe-get-parameter "concept") :edif))
     (if-bind (text (get :explanation concept))
      (htm
       (:h1 (str (format nil "Explanation of error <em>~A</em>" (get :title concept))))
       (str text))
	"")
      "")))

;;; /moss/validator/xmi-example?key=string*HUH&type=EDI-NO-MATCH-ON-TAG
(defun edifact-xmi-example-dsp ()
  "A misnomer of course, but performs same task as xmi example for sysml: 
   show the offending object, in this case, in this application it is 
   and EDI segment."
   (when-bind (type (safe-get-parameter "type"))
    (when-bind (unique-ht (session-value (intern type :edif))) ; pod7 
     (let ((count (if-bind (cnt (safe-get-parameter "count")) (read-from-string cnt) 0)))
       (app-page-wrapper (:view "EDI Validator" 
			  :menu (sidebox-menu '(:root :conform :structure)))
	 (let (real-key)
	   (if-bind (key (safe-get-parameter "key"))
		    (setf real-key (mapcar #'mofi::decode-for-url (split key #\|)))
		    (setf real-key :one-key))
	   ;; pod7 real-key isn't real. The actual key may have classes where the parameter has symbols
	   (when-bind (errs (gethash real-key unique-ht))
	     (when-bind (c (nth count errs))
	       (htm (:h1 (str (format nil "Error <em>~A</em><br/>Instance ~A" 
				      (get :title (type-of c))
				      (1+ count))))
		    (:strong (str (funcall (slot-value c 
						       #+LispWorks 'conditions::reporter-function
						       #+sbcl 'reporter-function ; pod7 guessing
						       ) 
					   c nil)))
		    (:h3 "Reported Segment:")
		    (with-slots (edif::object) c
		      (str (typecase edif::object
			     (edif::mn-segment (edif::mn-segment-string edif::object))
			     (edifact::|SegmentContainer| (edifact:iso-9735-string edif::object)))))
		    (htm 
		     (when (< count (1- (length errs)))
		      (htm
		       (:p)
		       (htm
			(if-bind (key (safe-get-parameter "key"))
			  (htm (:a :href 
				   (format nil "/moss/validator/xmi-example?key=~A&type=~A&count=~A"
					   key type (1+ count))
				   "Next instance"))
			  (htm (:a :href 
				   (format nil "/moss/validator/xmi-example?one-key=true&type=~A&count=~A"
						 type (1+ count))
				   "Next instance"))))))))))))))))

;;; http://syseng.nist.gov/moss/conform-testing/property-map
(defun conform-property-map-dsp ()
  "Display a description of how properties read from the file mapped 
   to MOSS data."
  (app-page-wrapper (:view "EDI Validator" 
			   :menu (sidebox-menu '(:root :conform :structure)))
    (with-vo (model-under-test filename)
      (let ((filename (format nil "~A.~A" (pathname-name filename) (pathname-type filename))))
	(when model-under-test
	  (htm
	   (:h1 (str (format nil "Mapping of File ~A to MOSS Properties" filename)))
	   (:table :border 1 :cellpadding 2 :cellspacing 0
		   (str (pm-matrix-header filename))
		   (str (pm-matrix-content model-under-test)))))))))

(defun pm-matrix-content (model-under-test)
  "Return a string of table rows for the model content."
   (flet ((clr (key) (cdr (assoc key *cf-colors*))))
     (let ((stream (make-string-output-stream)))
       (loop for ctr in (readers::content (gethash (mofi:model-name (mofi:model-n+1 model-under-test))
					  *container-plans*)) do
	 (with-html-output (stream)
	   (htm
	    (:tr 
	     (:td :bgcolor (clr 'c-emp) (:strong (str (object-name ctr))))
	     (:td :bgcolor (clr 'c-emp) "") ; Value Read
	     (:td :bgcolor (clr 'c-emp) "") ; Status
	     (:td :bgcolor (clr 'c-emp) (str (edipath-string ctr :url t))))
	     (pm-matrix-de-content ctr model-under-test stream))))
       (get-output-stream-string stream))))

(defun pm-matrix-de-content (ctr model-under-test stream)
  "Write to STREAM html table rows for each of the de-ctrs in CTR
   (a segm or sgrp ctr)."
  (flet ((clr (key) (cdr (assoc key *cf-colors*))))
    (with-html-output (stream)
      (loop for de-ctr in (readers::de-content ctr) 
	    for val = (pm-value-from-ctr-ref model-under-test de-ctr)
	    for status = (readers::status de-ctr)
	    for color = (if (and (eql status :m) (null val))
			    (clr 'hilite-diff) (clr 'c-cell)) do
	    (htm
	     (:tr 
	      (:td :bgcolor color (str (readers::name de-ctr)))
	      (:td :bgcolor color ; Value Read
		   (str (if val (elip val 25) "** No Value **")))
	      (:td :align "center" :bgcolor color (str status))
	      (:td :bgcolor color (str (edipath-string de-ctr :url t)))))))))

(defun pm-value-from-ctr-ref (model-under-test ctr &key index)
  "Return a value in the MODEL-UNDER-TEST corresponding to CTR INDEX."
  (declare (ignore index))
  (when-bind (Container (find ctr (mofi:members model-under-test) :key #'edifact:%ctr-ref))
    (edifact:%value Container)))
  
(defun pm-matrix-header (filename)
  "Generates header for one Current/Future State Matrix (for ACTOR)."
   (flet ((clr (key) (cdr (assoc key *cf-colors*))))
     (let ((stream (make-string-output-stream)))
       (with-html-output (stream)
	 (htm
	  (:tr 
	   (:td :align "center" :bgcolor (clr 'c-dark) :colspan 4 
		(:strong (str (format nil "Property Mapping of ~A" filename)))))
	  (:tr 
	   (:td :align "center" :bgcolor (clr 'c-emp) (:strong "Property Name"))
	   (:td :align "center" :bgcolor (clr 'c-emp) (:strong "Value Read"))
	   (:td :align "center" :bgcolor (clr 'c-emp) (:strong "Status"))
	   (:td :align "center" :bgcolor (clr 'c-emp) (:strong "EDI Path")))))
       (get-output-stream-string stream))))


;;; http://syseng.nist.gov/moss/conform-testing
(defun conform-testing-homepage ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :conform)))
    (:h1 "MOSS Conformance Testing")
   "<strong>Conformance testing</strong> is testing designed to assess 
    whether a tool's behavior violates normative statements of the specification
    to which it was designed. <strong>Interoperability testing</strong> assesses the 
    ability of tools to share information among each other, and thus the ability of 
    parties possessing differing tools to work jointly toward a goal.
    <p/>
    In the AIAG MOSS project, we are performing conformance testing
    in the Proof-of-Concept (PoC) exercise in advance of performing interoperability testing 
    in the Pilot exercise. Detailed explanation of the planned testing regime, and
    the technology supporting it, is provided in the draft 'Concept of Operations' (conops) 
    document found in the <a href='/moss/repository'>Proof-of-Concept Repository</a>.
   <p/>
   The tools made available from the menu to the left are describe below. In each of these 
   tools, the analysis performed in the context of requirements described by the 
   Message Implementation Guideline (MIG) to which the message instance was designed. 
   The MIGs relevant to the testing are those of the AIAG MOSS project, currently in draft, 
   but available in the form of the MOSS Data Matrix, found in the 
   <a href='/moss/repository'>Proof-of-Concept Repository</a>. 
   Assessment is currently limited to the messages used in the Proof-of-Concept 
   Exercise 1: MOSS specification of the EDIFACT DELJIT, DESADV and INVOIC message types.
   A subsequent release of these tools will include the MOSS MIGs for the IFTMIN, IFTMCS, 
   IFTMAN, CUSCSR, IFTSTA and ANSI X12 204. A related tool will produce an eDoc Invoice."
   (htm
    (:ul
     (:li (:strong "Structure Checking: ") "This tool performs conformance checking with the goal 
       of identifying problems in the composition of a message from its lexical elements. 
       Test criteria include conformance to ISO 9735-1:2002 form,
       presence of mandatory segments, well-formedness of segments in their role of conveying
       MOSS properties (column A of the Data Matrix), field length, and character
       composition of fields (e.g. numeric or alphanumeric as required).")
     (:li (:strong "Input Tests: ") "This tool provides a means 
       for EDI software developers to assess the ability of their software to correctly interpret 
       information from MOSS-conforming messages.")
     (:li (:strong "PoC Exercise Tests: ") (:strong "(Not yet released)") "This tool provides 
       a means for EDI software developers to do semantic analysis of EDI messages in the manner 
       described in the ConOps document).")))))

(defun input-test-dsp ()
  (redirect "http://syseng.nist.gov/b2bTestbed/projects/MOSS-AIMT/"))

(defun poc-exercises-dsp ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :conform :exercises)))
    (:h1 "Proof of Concept Exercises")
    (:strong "This tool is not yet available.") 
    (:p)
    "However, you can find the <em>Exercise 1</em> 
     narrative in the <a href='/moss/repository'>Proof-of-Concept Repository</a>."))

(defvar *zippy* nil)

;;;"/moss/conform-testing/message-pdf"
(defun invoic-pdf ()
  "Create XSL FO for the message under test (an INVOIC) and present it."
  (let* ((xsl (xmlp:document-parser 
	       ;#P"moss:edocs;moss-invoice.xsl"
	        #P"C:/tmp/newInvoice.xsl"
		))
	 (filename (string (gensym "WID")))
	 (in-file (merge-pathnames 
		   (make-pathname :name filename :type "xml")
		   #P"C:/tmp/hunchentoot/"))
	 (out-file (merge-pathnames 
		    (make-pathname :name filename :type "pdf")
		    #P"C:/tmp/hunchentoot/")))
    (with-open-file (stream in-file :direction :output :if-exists :supersede)
	(xml-parser:write-node (edoc-transform xsl) stream))
;    (sys:call-system 
;	   (format nil "C:/local/fop/current/fop ~A -pdf ~A" in-file out-file)
;	   :wait t)  
    (sys:call-system-showing-output 
	   (format nil "C:/local/fop/current/fop ~A -pdf ~A" in-file out-file)
	   :wait t :prefix "***")
    (if (probe-file out-file)
	(handle-static-file out-file "application/pdf")
	(app-page-wrapper (:menu (sidebox-menu '(:root :conform :structure)))
	  (:strong "There was an error producing the invoice pdf file.")))))
	

;;; This might someday call xalan or some such thing, but for now it need only
;;; replace a few xsl:value-of elements that have edipath select attributes with
;;; content and return the root node. 
(defun edoc-transform (doc)
  "Do xslt-like transformations."
  (let ((root (breadth-first-search doc #'(lambda (n) (xml-typep n "root")) #'xqdm:children))
	(fo-ns (find '|xmlns|::|fo| (xqdm:namespaces (car (xqdm:children doc))) :key #'xqdm:name))
	(moss-ns (find '|xmlns|::|moss| (xqdm:namespaces (car (xqdm:children doc))) :key #'xqdm:name)))
    (push fo-ns (xqdm:namespaces root))
    (push moss-ns (xqdm:namespaces root))
    (with-vo (model-under-test)
      (let ((members (mofi:members model-under-test)))
	(replace-xsl-line-items root members)
 	(replace-xsl-value-of root members)))
    root))

;;; POD Belongs in a mof-utils file. 
(defun ancestor-p (ancestor elem)
  "Recursive function returns T if ANCESTOR is in the MOF:owner path of ELEM,
   OR (eql ancestor elem)."
  (cond ((eql elem ancestor) t)
	((null elem) nil)
	(t (ancestor-p ancestor (mof:%owner elem)))))

(defun make-empty-clone (original) ;; - Jonathan Burket
  "Recursive function that goes through a ELEM-NODE and removes any data from strings.  
   Used to make the blank row to make the table fit the page."
  (let ((clone (make-instance 'elem-node)))
    (setf (name clone) (name original))
    (setf (attributes clone) (attributes original))
    (when (children original)
      (setf (children clone) (list (elt (children original) 0)))
      (loop for n from 1 to (- (length (children original)) 1) 
	 do	   
	   (cond ((eql (class-of (elt (children original) n)) (class-of (make-instance 'elem-node)))
		  (when (children (elt (children original) n))
		      (nconc (children clone) (list (make-empty-clone (elt (children original) n))))))
		 ((eql (class-of (elt (children original) n)) (class-of (make-instance 'comment-node)))
		  (nconc (children clone) (list (elt (children original) n))))
		 (t
		  (nconc (children clone) (list " "))))))
    clone))

(defun replace-xsl-line-items (root members)
  "Insert FO XML for each row of line item detail."
  (when-bind (xsl-for-each-elem 
	      (depth-first-search 
	       root 
	       #'(lambda (n) 
		   (and (xqdm:element-p n)
			(xml-typep n "for-each")
			(when-bind (path (xml-get-attr n "select"))
			  (string= path "INVOIC.SG26(1090)"))))
	       #'xqdm:children :on-fail nil))
    (let ((replacements
	   (loop for item across (remove-if-not #'(lambda (sg) (typep sg 'invoic:|ItemDescription_SG26|)) members)
		 for item-members = (remove-if-not #'(lambda (m) (ancestor-p item m)) members)
		 for new-node = (xqdm::my-clone-node (xml-find-child "table-row" xsl-for-each-elem))
		 do (breadth-first-search 
		     new-node 
		     #'fail
		     #'xqdm:children 
		     :do #'(lambda (n)
			     (when (xqdm:element-p n)
			       (mapc #'(lambda (c) 
					 (when (xqdm:element-p c)
					   (setf (xqdm:parent c) n)))
				       (xqdm:children n)))))
		(setf (xqdm:parent new-node) (xqdm:parent xsl-for-each-elem))
		 (replace-xsl-value-of new-node item-members)
		 collect new-node)))

      ;;Generate blank lines to make the table fit the page -- Jonathan Burket 08/21/08
      (setf blank-row (make-empty-clone (elt replacements 0)))
      (macrolet ((adder (num) `	(dotimes (n ,num)
				  (nconc replacements (list blank-row)))))
	(let ((fpage 16) ;16 Rows for First Page 
	      (apage 60)) ;+60 Rows for Additional Pages
	  (cond ((< (length replacements) fpage) 
		 (adder (- fpage (length replacements))))
		(t 
		 (let ((overflow-rows (mod (- (length replacements) fpage) apage)))
		   (adder (- apage overflow-rows)))))))

      (setf (xqdm:children (xqdm:parent xsl-for-each-elem))
	    (flatten (substitute replacements xsl-for-each-elem 
				 (xqdm:children (xqdm:parent xsl-for-each-elem))
				 :count 1))))))
				 
(defun replace-xsl-value-of (node members)
  "Recursive function to replace a xsl:value-of that has select=<an edipath>
   with the content of a corresponding element from MEMBERS. This function
   is used on objects one xsl:value-of element in the tree of the argument NODE."
  (cond ((xml-typep node "value-of")
	 (let ((edipath (xml-get-attr node "select")))
	   (when-bind (mem (find edipath members :test #'string= :key #'edifact:%edi-path))
	     (setf (xqdm:children (xqdm:parent node))
		   (substitute (format nil "~A" (edifact:%value mem))
			       node
			       (xqdm:children (xqdm:parent node)))))))
	(t (mapc #'(lambda (n) (replace-xsl-value-of n members))
		 (xqdm:children node)))))

#+nil
(defun output-edi-bff-format ()
  (with-open-file (s "/home/pdenno/edifact.bff" 
		     :direction :output :if-exists :supersede) 
    (let ((*package* (find-package :readers)))
      (with-trie-db (:edi)
	(show-db :stream s)))))