
;;; Purpose: (1) Display single-message views of the data matrix.
;;;          (2) Display single-property views of the data matrix (with glossary and other information). 

(in-package :views)

;;; URL encoding: the value in SELECT identifies a ctr (by ctr-id) that is the subject of the URL
;;; EXCEPT when that value is negative. When the value is negative, the subject of the URL is the
;;; the collection of segment group instances where the sg-num is (abs value).
;;; The objects displayed are the objects listed in OPEN and their children. If OPEN is nil,
;;; only the root is displayed. If SELECT is in OPEN then it should be closed (removed from open), 
;;; otherwise its children should be display and it added to OPEN. OPEN is sorted in the 
;;; order in which things should be displayed.

;;; Note: comp-ctr ARE NOT shown. When a segm-ctr is opened, its the elements of its comps are shown.
;;; Note: sgrp-ctrs ARE shown, but they are displayed indented from a title for which there is no ctr.

(defparameter *dm-colors*
  '((c-darkest . "#FFA443")
    (c-darker  . "#FFDF41")
    (c-dark    . "#FFF159")
    (c-emp     . "#FDFDA2")
    (c-cell    . "#FDFDD8")))

(defun url-moss-msg (msg-type select open text &key edipath)
  "Return anchored TEXT for a URL to the MOSS message view, where SELECT
   is a ctr-id with nodes OPEN (a list of containers) open."
  (if edipath
      (format nil 
	      "<a href='/moss/moss-views/msg-view?msg=~A&select=~A&open=~A#~A'
                   onmouseover=\"popup('~A')\" 
                   onmouseout=\"kill()\" 
                   title=\"\" 
                   onfocus=\"this.blur()\">~A</a>"
	      msg-type
	      select
	      (format nil "~{~A~^*~}" open)
	      select
	      edipath
	      text)
      (format nil "<a href='/moss/moss-views/msg-view?msg=~A&select=~A&open=~A#~A'>~A</a>"
	      msg-type
	      select
	      (format nil "~{~A~^*~}" open)
	      select
	      text)))

;;; /moss/moss-views/dm-view
(defun moss-dm-view ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :moss-views :moss-dm))
			   :view "MOSS Message Views")
    (:h1 "MOSS Message Views")
    "The pages at the following links each provide a single-message view of the MOSS Data Matrix.
     The audience of this viewpoint is EDI software developers implementing the MOSS recommendation."
    (:p)
    (:ul 
     (with-html-output-to-string (s)
	 (declare-ignore s)
	 (let ((keys (sort (loop for key being the hash-key of *container-plans* collect key) #'string<)))
	   (loop for msg-type in keys
		 for msg-ctr = (gethash msg-type *container-plans*)
		 for id = (ctr-id msg-ctr) do
		 (htm (:li (str (url-moss-msg msg-type id nil (entry-text msg-type id)))))))))))

(defun moss-msg-view ()
  "Show expandable message parts (segment groups, segments) and example data for the given message."
  (when-bind (msg-type (kintern (safe-get-parameter "msg")))
    (when-bind (open (safe-get-parameter "open"))
      (let ((select (read-from-string (safe-get-parameter "select"))))
	(app-page-wrapper (:view (format nil "MOSS ~A Message" msg-type) 
				 :menu (sidebox-menu '(:root :moss-views :moss-dm)
						     :leaf (safe-leaf msg-type)))
	  (str "<script type='text/javascript' src='/moss/static/browser_detect.js'></script>")
	  (str "<script type='text/javascript' src='/moss/static/popup.js'></script>")
	  (let ((open (mapcar #'(lambda (id) (read-from-string id)) (split open #\*))))
	    (if (member select open)
		(setf open (remove select open :count 1))
		(setf open (sort-ids msg-type (cons select open))))
	    (htm
	     (:h1 (fmt "MOSS ~A Message Structure" msg-type))
	     (:strong "Note: ")
	     "The intent of this viewpoint is to illustrate message structure using example content.
              It provides content for many more segments than would typically be used in practice. Further, some
              shown may be mutually exclusive. It shows only one element of a type, even in situations where it is
              typical to have many (e.g. goods items, packaging). Example data may have (mistakenly) not been 
              provided, in which case just the segment tag is shown."
	     (:p)
	     (:table :border 0 :cellpadding 2 :cellspacing 0
;;;	      (:col ) (:col :width 800)
	      (with-html-output-to-string (s)
		(declare-ignore s)
		(htm (:tr (:td :bgcolor "#09CCFF" :align "center" 
			       (:strong "Message Element"))
			  (:td :bgcolor "#09CCFF" :align "center" 
			       (:strong "Example Content (from MOSS Data Matrix)"))))
		(loop for id in (join-closed-children msg-type open)
		      for ctr =  (id2ctr msg-type id)
		      for indent = (msg-table-indent msg-type id) do
		      (htm (:tr 
			    (:td 
			     :bgcolor (cell-bg-color ctr id)
			     (:a :name id)
			     (str 
			      (format nil "~A~A" 
					  indent 
					  (url-moss-msg 
					   msg-type 
					   id
					   open 
					   (entry-text msg-type id)
					   :edipath (readers:edipath-string ctr)))))
				(:td (str (moss-msg-example-content ctr)))))))))))))))

(defun moss-msg-example-content (ctr)
  (typecase ctr
    ((or segm-ctr de-ctr)
     (edi-example-string ctr))
    (t "")))

(defun cell-bg-color (ctr id)
  "Return a color value for the background of CTR." 
    (flet ((clr (key) (cdr (assoc key *dm-colors*))))
      (if (minusp id)
	  (clr 'c-darker)
	  (typecase ctr
	    (msg-ctr     (clr 'c-darkest))
	    (sgrp-ctr    (clr 'c-dark))
	    (segm-ctr    (clr 'c-emp))
	    (t           (clr 'c-cell))))))

(defun join-closed-children (msg-type open)
  "Return a list of nodes that inserts children between the nodes of OPEN."
  (let ((msg-tree nil))
    (labels ((order-tree-aux (msg-type id open)
	     (unless (member id msg-tree)
	       (push-last id msg-tree)
	       (loop for c in (child-ids msg-type id) do
		     (if (member c open :test #'=)
			 (order-tree-aux msg-type c open)
			 (push-last c msg-tree))))))
      (order-tree-aux msg-type (ctr-id (gethash msg-type *container-plans*)) open))
    msg-tree))

(defun child-ids (msg-type id)
  "Return the list of children of the id ID. When (minusp ID) return the sgrp-ctrs."
  (if (plusp id)
      (remove-duplicates 
       (loop for ctr in (readers::content (id2ctr msg-type id))
	     append (typecase ctr
		      ;pilot(sgrp-ctr (list (- (sg-num ctr))))
		       (comp-ctr (mapcar #'ctr-id (readers::content ctr)))
		       (t (list (ctr-id ctr)))))
       :test #'=)
      (loop for ctr in (sort-containers (just-type 'sgrp-ctr (msg-containers msg-type)))
	    with abs-id = (abs id)
	    when (= (sg-num ctr) abs-id) collect (ctr-id ctr))))
      
(defun msg-containers (msg-type)
  "A GC-wasteful function to provide a sorted list of the ctrs in a message type."
  (let (containers)
    (depth-first-search (gethash msg-type *container-plans*)
			#'fail 
			#'readers::content
			:do #'(lambda (n) (push n containers)))
    containers))

(defun sort-ids (msg-type lis)
  "LIS is a list of ids. Sort them into presentation order."
  (flet ((first-sgrp (-sg-num) ; return first sgrp-ctr with sg-num = (abs -SG-NUM).
	   (let ((sg-num (abs -sg-num)))
	     (depth-first-search
	      (gethash msg-type *container-plans*)
	      #'(lambda (n) (and (typep n 'sgrp-ctr)
				 (= sg-num (sg-num n))))
	      #'readers::content))))
    (sort lis #'(lambda (x y)
		  (cond ((and (plusp x) (plusp y))
			 (container-sort-fn (id2ctr msg-type x) (id2ctr msg-type y)))
			((and (minusp x) (plusp y))
			 (container-sort-fn (first-sgrp x) (id2ctr msg-type y)))
			((and (plusp x) (minusp y))
			 (container-sort-fn (id2ctr msg-type x) (first-sgrp y)))
			((and (minusp x) (minusp y))
			 (container-sort-fn (first-sgrp x) (first-sgrp y))))))))

(defun entry-text (msg-type id)
  "Return text for the ctr at ID (or if (minusp ID) the segment groups at (abs ID)).
   ID never names a comp-ctr, they aren't shown directly in this view."
  (if (minusp id)
      (format nil "~A (SG ~A trigger)" 
	      (tag (car (readers::content (depth-first-search 
					   (gethash msg-type *container-plans*)
					   #'(lambda (n) (and (typep n 'sgrp-ctr)
							      (= (sg-num n) (abs id))))
					   #'readers::content))))
	      (abs id))
      (let ((ctr (id2ctr msg-type id)))
	(typecase ctr
	  (de-ctr (format nil "~A" (pretty-name ctr)))
	  (segm-ctr (format nil "~A: ~A" (tag ctr) (prettier-name (readers::name ctr))))
	  (sgrp-ctr (format nil "SG ~A: ~A" (sg-num ctr) (prettier-name (readers::name ctr))))
	  (msg-ctr (format nil "Message Type: ~A" msg-type))))))

(defun prettier-name (str)
  "Remove _SG, _NAD etc. from string, de-camelcase it."
  (mvb (match regs)
      (cl-ppcre:scan-to-strings "([a-zA-Z]+)(_.*)?" str)
    (declare (ignore match))
    (aref regs 0)))

(defun id2ctr (msg-type id)
  "Return the container with with .ctr-id = ID. If (minusp id), then return
   the first sgrp-ctr for which self.sg-num = (abs id)."
  (depth-first-search 
   (gethash msg-type *container-plans*)
   (if (plusp id) 
       #'(lambda (n) (= (ctr-id n) id))
       #'(lambda (n) (and (typep n 'sgrp-ctr) (= (abs id) (sg-num n)))))
   #'readers::content
   :on-fail nil))

(defun msg-table-indent (msg-type id)
  "Return a string of nbsp to indent to the depth of the ctr."
  (let* ((path (readers::path-to (id2ctr msg-type id)))
	 (depth (+ (length path))))
    (when (just-type 'comp-ctr path) (decf depth))
    (when (minusp id) (decf depth))
    (decf depth)
    (with-output-to-string (s)
      (loop for i from 1 to depth do (format s "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;")))))
		
(defun edi-example-string (ctr)
  "Print the ISO-9735 segment string of the example-data of CTR. 
   Emphasize the data string of the argument <strong>ctr.data-element</strong>."
  (let ((segm-ctr (loop for c = ctr then (readers::parent c) when (typep c 'segm-ctr) return c)))
    (if (x12-p ctr)
	(edi:x12-string (readers::example-obj segm-ctr)
		    :emph-sa (if (eql ctr segm-ctr) 0 (pos-in-seg ctr))
		    :emph-comp (if (typep (readers::parent ctr) 'comp-ctr) (pos-in-celem ctr) -1))
	(edi:iso-9735-string (readers::example-obj segm-ctr)
			 :emph-sa (if (eql ctr segm-ctr) 0 (pos-in-seg ctr))
			 :emph-comp (if (typep (readers::parent ctr) 'comp-ctr) (pos-in-celem ctr) -1)))))

;;;=====================================================
;;; Property View
;;;=====================================================
	
#|
  Would look something like this:

  MOSS Property 'Bill of Lading Number'
===========================================
     Definition MOSS :
     [No other defs if there is a MOSS def]
     Message Mappings : 
             DESADV:  EDIPATH:
                      TDED Element:
                      Field Length:
                      Status:
                      [EDIFACT Code Value]:
             IFTMIN: 

    Conceptual Model Mappings:
                        DESADV:
                       
                        IFTMIN:


|#










