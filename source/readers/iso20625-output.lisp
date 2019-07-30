
;;; Purpose: Generate ISO 20625 xsd for a message -- this is stuff left over 
;;;          and perhaps now incompatible.

(in-package :readers)

(defparameter *use-edi-names-grp* nil
 "This does NOT govern choice of 'speaking' names, rather it concerns 'speaking with editags'
  (when set to T) versus without that prefix (e.g. _SG7)") 
(defparameter *use-edi-names-seg* t "Like *use-edi-names-grp* but for segments.")
(defparameter *use-edi-names-comp* t "Like *use-edi-names-grp* but for composites.")
(defvar *properties* (make-hash-table :test #'equal)
  "A hash table of data elements (things whose type is defined by their TDED number).
   Entries are indexed by their name attribute (the first column of Mike's tables).")

(defun msg-type2out-file (msg-type)
  (ecase msg-type
    (:desadv #P"moss:data;iso20625-migs;desadv.xsd")
    (:deljit #P"moss:data;iso20625-migs;deljit.xsd")))

;;; This is so that in lw delivery can specify :keep-package-manipulation nil
(eval-when (:compile-toplevel :load-toplevel :execute)
  (flet ((make-package* (p) (unless (find-package p) (make-package p))))
    (make-package* "http://www.w3.org/2001/XMLSchema")
    (loop for pkg in '(:coarri :codeco :cuscar :cusres :delfor :deljit :desadv
		       :ifcsum :iftman :iftmbc :iftmbf :iftmcs :iftmin :iftsta
		       :invoic :orders :recadv)
	  do (make-package* (format nil "http://moss.nist.gov/mig/~A" pkg)))))


(defmemo msg2namespace (msg)
  "Return the namespace (lisp package) corresponding to the message or :xsd"
  (ecase msg
    (xsd (xqdm:find-namespace "http://www.w3.org/2001/XMLSchema"))
    ((:coarri :codeco :cuscar :cusres :delfor :deljit :desadv
	      :ifcsum :iftman :iftmbc :iftmbf :iftmcs :iftmin :iftsta
	      :invoic :orders :recadv)
     (xqdm:find-namespace (format nil "http://moss.nist.gov/mig/~A" msg)))))

#|
 Question: Is it permissible that the .xsd describe multiple tags for the same kind of segment group,
 rather than abstracting out to "base-type" e.g. 2 parties "Buyer" "Seller" rather than 
 SG with NAD with cardinality 2? Answer: YES, see example 6.1.2 and 6.9.2. 
 Note: The answer above holds for *segment groups*. I don't know what might be similar for segments.

 6.1.2:
Variant 1:
<xsd:element ref="din:D_2380_2"/>
<xsd:element ref="din:G_SG2"/>
<xsd:element ref="din:G_SG2_2"/>
<xsd:element ref="din:D_6345" minOccurs="0" maxOccurs="5"/>
<xsd:element ref="din:G_SG25" minOccurs="1" maxOccurs="10"/>

Variant 2:
<xsd:element ref="din:Delivery_date"/>
<xsd:element ref="din:Buyer"/>
<xsd:element ref="din:Seller"/>
<xsd:element ref="din:Currency" minOccurs="0" maxOccurs="5"/>
<xsd:element ref="din:Line_item_details" minOccurs="1" maxOccurs="10"/>


 As the examples show, the .xsd is a xsd:sequence of every *property* that occurs directly
 in current segment group (or toplevel) interspersed with the segments available at that level.
 The segment groups themselves, I believe, can (MUST, to show cardinality?) have tags. 
 The example in 6.3.3 shows a composite element. (The example is in other ways incomprehensible.)

---> I added names to the various segment groups in Mike's file, so that I can have stuff like
---> "Buyer" "Seller" as it shows here.

 So, the sense of the
 thing is that you don't recored EDI structure (you don't describe segment structure) 
 you describe properties and their cardinality, and you stuff most EDI info into the 
 EDIPath attribute. The examples (speakingTags and EDItags) are IDENTICAL except for
 the names of tags. [Note that I mean that the use EDIPaths identically in the two files also.]

 Properties are used directly only when there is a single property in the containing composite, 
 segment, and segments and group. That is, use a container whenever you have more than one thing. 
 Apply this rule recursively, so that you might end up with a message with a data element, 
 a segment group, and an an element. 

 Example:

 <xsd:element name ="S_DTM">
  <xsd:complexType>
  <xsd:sequence>
    <xsd:element ref="din:D_2005"/>
    <xsd:element ref="din:D_2380"/>
  </xsd:sequence>
  <xsd:attribute name="EDIPath" type="xsd:string" fixed="ORDERS.DTM(0030)"/>
     </xsd:complexType>
   </xsd:element>
|#

;;;=============================================================
;;; XSD Generation
;;;=============================================================
#|
<xsd:element name='SomeFancyPropertyName'>
  <xsd:annotation>
    <xsd:documentation>BIC of buyer’s bank</xsd:documentation>
  </xsd:annotation>
  <xsd:complexType>
   <xsd:simpleContent>
    <xsd:extension base ="xsd:decimal">
     <xsd:attribute name="EDIPath" type="xsd:string" use="fixed"
       value="SG2[NAD.3035=BY].FII.C088.3433(0140:030:01)"/>
    </xsd:extension>
  </xsd:simpleContent>
 </xsd:complexType>
</xsd:element>
|#
(defun write-mig-xsd (msg-type container-plan &key (indent-p t) (stream *standard-output*))
  "Write the container plan as XSD. Whether or not it is ISO 20625 conforming depends
   on the processing of containers that occurred prior to this call."
  (write-mig-template msg-type)
  (let* ((doc (xmlp::parse-document #P"moss:data;iso20625-migs;mig-template.xml"))
	 (root (xqdm:root doc))
	 (content (depth-first-search root #'(lambda (x) (xml-typep x "schema")) #'xqdm:children)))
    (setf (xqdm:children content)
	  (append (xqdm:children content)
		  (xsd-objects container-plan doc content)))
    (let ((*print-pretty* indent-p)
	  (xqdm:*default-namespaces* 
	   (append xqdm:*default-namespaces* 
		   `(("xsd" . ,(xqdm:find-namespace "http://www.w3.org/2001/XMLSchema"))))))
      (xml-parser:write-node doc stream))))


(defun xsd-objects (msg-ctr doc parent)
  "Return a list of all of the xsd objects to insert into the schema template."
  (macrolet ((all-of-type (type) `(remove-if-not #'(lambda (x) (typep x ,type)) *containers*)))
    (let ((sgrp-ctrs (sort (all-of-type 'sgrp-ctr) #'string< :key #'name))
	  (segm-ctrs (sort (all-of-type 'segm-ctr) #'string< :key #'name))
	  (comp-ctrs (sort (all-of-type 'comp-ctr) #'string< :key #'name))
	  (de-ctrs   (sort (all-of-type   'de-ctr) #'string< :key #'name)))
      (append 
       (list (container2xsd msg-ctr doc parent))
       (mapcar #'(lambda (x) (container2xsd x doc parent)) sgrp-ctrs)
       (mapcar #'(lambda (x) (container2xsd x doc parent)) segm-ctrs)
       (mapcar #'(lambda (x) (container2xsd x doc parent)) comp-ctrs)
       (mapcar #'(lambda (x) (container2xsd x doc parent))   de-ctrs)))))

(defmethod container2xsd ((property de-ctr) doc parent)
  "Return an xsd:element object for the given ELEM-NUM"
   (macrolet ((mknode (&rest args) `(xml-make-node doc parent ,@args)))
    (with-slots (name row elem-num) property
      (let* ((docum (mknode "xsd:documentation" nil :type 'xqdm:elem-node))
	     (annote (mknode "xsd:annotation" (list docum) :type 'xqdm:elem-node))
	     (attr (mknode "xsd:attribute" nil :type 'xqdm:elem-node))
	     (extent (mknode "xsd:extension" (list attr) :type 'xqdm:elem-node))
	     (simple (mknode "xsd:simpleContent" (list extent) :type 'xqdm:elem-node))
	     (ctype (mknode "xsd:complexType" (list simple) :type 'xqdm:elem-node))
	     (node (mknode "xsd:element" (list annote ctype) :type 'xqdm:elem-node)))
	(setf (xqdm:attributes node) (list (mknode "name" name)))
	(setf (xqdm:attributes attr) 
	      (list (mknode "name" "EDIPath")
l		    (mknode "type" "xsd:string")
		    (mknode "use" "xsd:fixed")
		    (mknode "value" (edipath-string property))))
	(let ((text (or (fourth (trie-query `(mig-elem-desc ,*msg-type* ,row ?elem-desc)))
			(third (edi-trie-query `(edifact-element.description ,elem-num ?desc)))
			"")))
	  (setf (xqdm:children docum) (list text)))
	(setf (xsd property) node)
	node))))

(defmethod container2xsd ((self container) doc parent)
  "Return xsd:element for the argument SELF, a container other than de-ctr."
  (macrolet ((mknode (&rest args) `(xml-make-node doc parent ,@args)))
    (let* ((seq (mknode "xsd:sequence" nil :type 'xqdm:elem-node))
	   (complex (mknode "xsd:complexType" (list seq) :type 'xqdm:elem-node))
	   (node (mknode "xsd:element" (list complex) :type 'xqdm:elem-node)))
      (setf (xqdm:attributes node) (list (mknode "name" (format nil "~A" (name self)))))
      (setf (xqdm:children seq) 
	    (mapcar #'(lambda (c) (container2xsd-ref c doc node)) (content self)))
      (setf (xsd self) node)
      node)))

(defmethod container2xsd-ref ((self container) doc parent)
  "Return an xml:element with ref= (name self) for the argument SELF, a container
   other than a message."
  (macrolet ((mknode (&rest args) `(xml-make-node doc parent ,@args)))
    (let ((ref (mknode "xsd:element" () :type 'xqdm:elem-node)))
      (setf (xqdm:attributes ref) (list (mknode "ref" (name self))))
      ref)))

;;; POD Need to add ALL KINDS OF STUFF to truely make it a MIG...like version of EDIFACT used!
(defun write-mig-template (msg-type)
  "Write a throw-away file containing creation date info for subsequent population."
  (with-open-file  (xsd #P"moss:data;iso20625-migs;mig-template.xml" 
			:direction :output :if-exists :supersede)
    (format xsd
	    "<?xml version='1.0' encoding='UTF-8' ?>~%
<xsd:schema xmlns:xsd='http://www.w3.org/2001/XMLSchema'
            xmlns:moss='http://moss.nist.gov/mig/~A'
            targetNamespace='http://moss.nist.gov/mig/~A'>~%" msg-type msg-type)
    (format xsd "<!-- Generated by NIST MOSS Tools on ~A -->" (now))
    (format xsd "<!-- Generated from spreadsheet file ~A -->~%" (truename (msg-type2in-file msg-type)))
    (format xsd "~%</xsd:schema>")))

(defun elem-xsd-type (elem-num)
  (declare (ignore elem-num))
  "xsd:string")

#|
(defgeneric best-name (type names &key &allow-other-keys))

(defmethod best-name ((type (eql :segment-group)) name-set &key sg-num)
  "Return a name that represents NAME-SET if provided, otherwise return a 
   string of form SG<number>."
  (if name-set
      (if *use-edi-names-grp*
	  (uniqify-string (format nil "~{~A~^.~}_SG~A" name-set sg-num))
	  (uniqify-string (format nil "~{~A~^.~}" name-set)))
      (uniqify-string (format nil "SG~A" sg-num))))

(defmethod best-name ((type (eql :composite)) delems &key)
  "Return a string representing a common root of the strings DELEMSs, or 'C_n' otherwise
   DELEMS is a list of data elements that are part of a common CELEM."
  (let ((root (common-root (mapcar #'name delems))))
    (if (not (string= "" root))
	(if *use-edi-names-comp*
	    (uniqify-string (format nil "~A_~A" root (celem-num (first delems))))
	    (uniqify-string (format nil "~A" root)))
	(uniqify-string "C_"))))

(defmethod best-name ((type (eql :segment)) delems/comps &key)
  "Return a string representing a common root of the strings NAMES, or 'S_<seg-name>_n' otherwise.
   DELEMS/COMPS is a list of data elements and composites that are part of a common segment."
  (let ((root (common-root (mapcar #'name delems/comps))))
    (if (not (string= "" root))
	(if *use-edi-names-seg*
	    (uniqify-string (format nil "~A_~A" root (seg-name (first delems/comps))))
	    (uniqify-string (format nil "~A" root)))
	(uniqify-string (format nil "S_~A" (seg-name (first delems/comps)))))))

|#


;;;===============================================
;;; 'Compacting' functions
;;;===============================================
    #| pod18 this is probably all a bad idea. Is it just for getting the XSL right?
    ;; compaction...
    (when drop-one-child-sgrps (reparent-one-child-segment-groups))
    (loop for i from 1 to 11 do ; pod cheezy
	  (when sgrp-ctr-for-seg-group 
	    (promote-seg-groups-a))
	  (promote-seg-groups-b))
	  (when join-fractured-seg-groups (join-fractured-segment-groups)))
    |#


(defun promote-seg-groups-a ()
  "When a sgrp-container has a single element in its content, 
   and that content is a segm-container for which all the de-elements
   contained belong to the segment-group (segment-group=), then delete
   the segm-ctr, and move the content into the sgrp-ctr."
  (loop for sgrp in (just-type 'sgrp-ctr)
	for content = (content sgrp)
	for child = (car content)
	for de-content = (de-content sgrp)
	when (and (single-p content)
		  (or (typep child 'segm-ctr) (typep child 'sgrp-ctr))
		  (sg-qualifiers (car de-content))
		  (every #'(lambda (x) (segment-group= (car de-content) x))
			   (cdr de-content)))
	do 
	(format t "~% Promoting content of ~A to parent segment-group, ~A." child sgrp)
	(setf *containers* (remove child *containers*))
	(setf (content sgrp) (content child))
	(setf (sg-qualifiers sgrp) (sg-qualifiers (car de-content)))
	(loop for c in (content sgrp) do (setf (parent c) sgrp))))

;;; POD This one may not get used any more.
(defun promote-seg-groups-b ()
  "When a segm-container has content that all have identical
   non-nil segment-group-qualifers, make it a sgrp-ctr."
  (loop for c in (just-type 'segm-ctr)
	for de-content = (de-content c)
	when (and (cdr de-content)
		  (sg-qualifiers (car de-content))
		  (every #'(lambda (x) (segment-group= (car de-content) x))
			 (cdr de-content))
		  (not (= (sg-num c) (sg-num (parent c)))))
	do 
	(change-class c 'sgrp-ctr)))

;;; POD needs to set name.	 
(defmethod update-instance-for-different-class ((old container) (new sgrp-ctr) &key)
  "Set stuff that won't be in the old object."
  (with-slots (pos-in-msg object-name sg-qualifiers sg-num name) new
    (let* ((head (car (de-content old)))
	   (new-name (if-bind (oname (object-name head))
			      (uniqify-string (format nil "~{~A~^.~}_SG" oname))
			      name)))
      (format t " (renaming to ~A)" new-name)
      (setf name new-name)
      (setf pos-in-msg (pos-in-msg head))
      (setf sg-num (sg-num head))
      (setf object-name (object-name old))
      (setf sg-qualifiers (sg-qualifiers head)))))

(defun join-fractured-segment-groups ()
  "If two segment groups in the same container have identical non-nil
   sg-qualifiers, merge them into one."
  (loop with progress = nil do
	(loop for ctr in (append (just-type 'msg-ctr) (just-type 'sgrp-ctr)) do
	      (setf progress nil)
	      (loop for (x y) in (pairs (just-type 'sgrp-ctr (content ctr)))
		    when (and (sg-qualifiers x)
			      (segment-group= x y))
		    do (format t "~% joining ~A and ~A" x y)
		    (let* ((head (car (de-content x)))
			   (new-name (if-bind (oname (object-name head))
					      (uniqify-string (format nil "~{~A~^.~}_SG" oname))
					      (name x)))
			   (new-ctr nil))
		      (format t " (new segment group named ~A)" new-name)
		      (setf new-ctr
			    (make-instance 'sgrp-ctr
					   :name new-name
					   :sg-qualifiers (sg-qualifiers x)
					   :parent (parent x)
					   :pos-in-msg (pos-in-msg x)
					   :sg-num (sg-num x)
					   :content (sort-containers (append (content x) (content y)))))
		      (setf *containers* (remove x (remove y *containers*)))
		      ; You don't have to push onto *containers*, initialize-instance does it.
		      ;(push new-ctr *containers*)
		      (setf (content ctr) (substitute new-ctr x (content ctr)))
		      (setf (content ctr) (remove y (content ctr))))
		    (setf progress t)))
	unless progress return nil))

(defun reparent-one-child-segment-groups ()
  "If sgrp-ctr.content contains just one child, eliminate the sgrp
   (remove it from *containers*) and make it a child of its grandparent."
  (loop for x in *containers* do
	(when (and (typep x 'sgrp-ctr) (single-p (content x)))
	  (setf *containers* (remove x *containers*))
	  (let ((child (car (content x))))
	    ;; The sgrp-ctr name is better, if not a de-ctr.
	    (unless (or (typep child 'de-ctr) *use-edi-names-grp*) 
	      (setf (name child) (name x)))
	    (setf (parent child) (parent x))
	    (setf (content (parent x))
		  (substitute child x (content (parent x))))))))



