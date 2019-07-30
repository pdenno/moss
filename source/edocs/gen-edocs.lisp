
(in-package :edocs)

;;; Purpose: Code to implement paper documents (particularly an invoice) from 
;;; MOSS EDIFACT data. Demonstrates some ideas from UN eDocs (which is currently
;;; only in rough draft form) but also injects some MOSS thinking. 

(defparameter *debug-invoic-pop*  nil "(readers:toplevel-example-ISO-9735 :invoic)")
(defvar *zippy* nil)

(defun tryme ()
  "Write a file of INVOIC information using the StylusStudio output and 
   the example INVOIC population bound to *debug-invoic-pop*."
  (write-file-ascii
   #P"moss:edocs;stylus-invoice.xsl"
   #P"moss:edocs;stylus-invoice-ascii.xsl")
  (with-open-file (out #P"moss:edocs;moss-invoice.xml" :direction :output :if-exists :supersede)
    (stylus2moss 
     #P"moss:edocs;stylus-invoice-ascii.xsl"
     *debug-invoic-pop*
     :stream out)))

(defun read-moss-invoice-final-xml ()
  "Java-based tools are apparently incapable of tell you the line
   of the XML that you are parsing in which the error occurred!"
  ;(xmlp:document-parser #P"moss:edocs;moss-invoice-final.xml")
  (xmlp:document-parser #P"moss:edocs;piece.xml"))


;;; This is only necessary because SLIME crashes when trying to write these characters!
;;; Among the 'odd things' being output are the bullet characters.
(defun write-file-ascii (in-path out-path)
  "Write a file out-path based on in-path but with characters outside
   of the range [32, 126] replaced with a #\Space."
  (with-open-file (in in-path :direction :input)
    (with-open-file (out out-path :direction :output :if-exists :supersede)
      (loop for line = (read-line in nil :eof)
	    until (eql line :eof) do
	    (setf line (basic-ascii-string line nil :warn nil))
	    (format out "~A~%" line)))))

(defun stylus2moss (stylus-pathname invoic-pop &key (stream *standard-output*))
  "Read a StylusStudio .xsl/fo file and generate .xsl with xpaths
   resolved to MOSS data from INVOIC-POP, and usable with Apache FOP."
  (let* ((doc (xmlp:document-parser stylus-pathname))
	 (root (depth-first-search doc #'(lambda (n) (xml-typep n "root")) #'xqdm:children))
	 (xsl-ns (find '|xmlns|::|xsl| 
		       (xqdm:namespaces (car (xqdm:children doc))) :key #'xqdm:name)))
    (xsl-remove-trash root)
    (xsl-new-attr-values root)
    (xsl-insert-title doc root)
    (xsl-insert-cell-labels doc root)
;    (resolve-xsl-value-of doc root invoic-pop)
    (setf *zippy* doc)
    ;; THIS is probably what the sysml xmi-example needs:
    (push xsl-ns (xqdm:namespaces root))
    (let ((*print-pretty* t))
      (xml-parser:write-node root stream))))

(defun xsl-remove-trash (node)
  "Remove text element (N.B.: ALL text elements, not just whitespace!) and blocks that 
   contain no attributes and only one element, a block."
  (when (xqdm:element-p node)
    ;; remove whitespace
    (setf (xqdm:children node)
	  (remove-if-not #'xqdm:element-p (xqdm:children node)))
    (let ((chilen (xqdm:children node)))
      (when (and (null (xqdm:attributes node))
		 (single-p chilen)
		 (xml-typep (car chilen) "block"))
	(let ((parent (xqdm:parent node)))
	  (setf (xqdm:children parent)
		(substitute (car chilen) node (xqdm:children parent)))))
      (mapc #'xsl-remove-trash chilen))))

(defun xsl-new-attr-values (node)
  "Set various elem-node attribute values."
  (when (xml-typep node "list-block")
    (mvb (ignore attr) (xml-get-attr node "provisional-distance-between-starts")
      (declare (ignore ignore))
      (when attr (setf (xqdm:children attr) (list "10pt")))))
  (mapc #'xsl-new-attr-values (xqdm:children node)))

;;; Of course this only works on the xpath expressions structured as those
;;; provided by xsl:value-of from StylusStudio.
(defun xsl-value-of2pname (xsl-value-of-elem)
  "Return the last component of the select attribute of the xsl:value-of element
   XSL-VALUE-OF-ELEM. This component is the name of a MOSS property."
  (when-bind (xpath (xml-get-attr xsl-value-of-elem "select"))
    (last1 (split (last1 (split xpath #\/)) #\:))))

(defun process-property (doc node property-name)
  "Return the content for PROPERTY-NAME."
  (declare (ignore doc node))
      (list property-name))

;;; POD Of course, this is a very bad design. It is based on stuff that
;;; is likely to change. Note however that this part of the program is
;;; basically a throw-away. Once you have the XSL (sans population resolution)
;;; You can re-use it, and update it by hand. 

;;;   Keyed by a MOSS property name, it provides the text that belongs in
;;;   the table-cell that contains that property as its first element 
;;;   the list."
(defparameter *cell-labels* 
  '(("ShipFromNameText" . "Seller (name, address, tax reference)")
    ("BuyerNameText" . "Buyer (name, address, tax reference)")
    ("ShipToConsigneeNameText" . "Consignee (name, address, tax reference)") ; POD bad name!
    ("MainCarriageModeCode" . "Transport mode and means")
    ("ShipFromAddressCountryCode" . "Country of Origin ISO Code")
    ("MessageNumber" . "Invoice Number")
    ("MessageIssueDtm" . "Invoice date (yyyy-mm-dd)")))


#| <fo:block font-size="8pt" margin-top=".05in"  margin-left=".05in" font-style="italic">
      Seller (name, address, tax reference)
</fo:block> 

   (fo:table-cell (fo:block <HERE> (fo:list-block (fo:list-item (fo:list-item-body (fo:block (xsl:value-of)))))))

|#
;;; This should be "box-labels" and it should be keyed on the 
;;; the xsl:value-of (finding the first one and jumping up to the table-cell).
;;; There is some 'marker' stuff that looks interesting, otherwise see
;;; if FOP will ignore stuff not in its namespaces.
(defun xsl-insert-cell-labels (doc node)
  "Search DOC for xls:value-of matching a property in *property-box-label*
   If that value-of element is the first in a list, then add to the fo:table-cell
   containing that list a 'cell label' italic text."
  (let (pname)
    (when (and (xml-typep node "value-of")
	       (setf pname (cdr (assoc (xsl-value-of2pname node) *cell-labels* :test #'string=))))
      (dbind (&optional ignore1 ignore2 item list-block ignore3 cell)
       (xml-follow-back node
			'("block" "list-item-body" "list-item" "list-block" 
			  "block" "table-cell"))
	(declare (ignore ignore1 ignore2 ignore3))
      (when cell
	(when (eql item (car (xqdm:children list-block)))
	  (VARS pname)
	  (macrolet ((mknode (&rest args) `(xml-make-node doc cell ,@args)))
	    (let ((box-title (xml-make-node doc (car (xqdm:children cell))
					    "fo:block" nil :type 'xqdm:elem-node)))
	      (setf (xqdm:attributes box-title) 
		    (list (mknode "font-size" "8pt")
			  (mknode "font-style" "italic")
			  (mknode "margin-top" ".05in")
			  (mknode "margin-left" ".05in")))
	      (setf (xqdm:children box-title) (list pname))
	      (push box-title (xqdm:children cell))))))))
    (mapc #'(lambda (n) (xsl-insert-cell-labels doc n)) (xqdm:children node))))


#| <fo:block text-align="start" font-size="12pt">AIAG MOSS Proof-of-Concept</fo:block>
   <fo:block text-align="end" font-size="14pt">COMMERCIAL INVOICE</fo:block> |#
(defun xsl-insert-title (doc parent)
  "Insert title elements (as above) into the document, above the first table."
  (macrolet ((mknode (&rest args) `(xml-make-node doc parent ,@args)))
    (let ((table (depth-first-search parent #'(lambda (n) (xml-typep n "table")) #'xqdm:children))
	  (moss-poc   (mknode "fo:block" nil :type 'xqdm:elem-node))
	  (commercial (mknode "fo:block" nil :type 'xqdm:elem-node)))
      (setf (xqdm:attributes moss-poc) 
	    (list (mknode "text-align" "start")
		  (mknode "font-size" "12pt")))
      (setf (xqdm:children moss-poc) (list "AIAG MOSS Proof-of-Concept"))
      (setf (xqdm:attributes commercial) 
	    (list (mknode "text-align" "end")
		  (mknode "font-size" "14pt")))
      (setf (xqdm:children commercial) (list "COMMERCIAL INVOICE"))
      ;; forget the indenting
      (setf (xqdm:children (xqdm:parent table))
	    (list moss-poc commercial table)))))

(defun resolve-xsl-value-of (doc node population)
  "Recursively replace xsl:value-of objects with values from population,
   using the xsl:value-of.select attribute Xpath specification to find the 
   data element in POPULATION."
  (cond ((xml-typep node "value-of") 
	 (if-bind (property-name (xsl-value-of2pname node))
 	   (process-property doc node property-name)
	   (list "no select")))
	((xqdm:element-p node)
	 (progn
	   (setf (xqdm:children node)
		 (mapappend #'(lambda (n) (resolve-xsl-value-of doc n population))
			 (xqdm:children node)))
	   (list node)))
	(t (list node))))







  

