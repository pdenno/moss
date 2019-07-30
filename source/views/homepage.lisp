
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

(in-package :views)

;;; sets *REQUEST* *REPLY* *BODY* *COMMAND* *BACKTRACE* and *ERROR* 

(defun set-tbnl-vars ()
  "Set some hunchentoot variables, depending on production/development use."
  (setf tbnl:*show-lisp-errors-p* (if (member :moss.exe *features*) nil t))
  (setf tbnl:*catch-errors-p* (if (member :moss.exe *features*) t nil))
  (setf tbnl:*show-lisp-backtraces-p* (if (member :moss.exe *features*) nil t))
  (setf tbnl:*show-access-log-messages* nil)
  (setf (tbnl:log-file) #P"/tmp/hunchentoot-moss.log")
  (setf tbnl:*log-lisp-warnings-p* nil))

#+nil
(defun set-tbnl-vars--diag ()
  "Set some hunchentoot variables, depending on production/development use."
  (setf tbnl:*show-lisp-errors-p* t)
  (setf tbnl:*catch-errors-p* nil)
  (setf tbnl:*show-lisp-backtraces-p* t))

(defvar *hunchentoot-server* nil "Bound to the server object, when it it's running.")

(defclass project-session-vo (session-vo)
  ((view-objects :accessor view-objects :initform (make-hash-table :test #'equal))
   ;; a filename for temporary use. Ugh!
   (filename :initform nil)
   ;; Good for debugging, bind to *session* object
   (tbnl-session :reader tbnl-session :initarg :tbnl-session :initform nil)))

(defun jam-moss-cm ()
  "Force the MOSS conceptual model onto the vo models slot."
  (setf *spare-session-vo* (make-instance 'project-session-vo))
  (let ((mofi:*models* mofi:*essential-models*))
    ;; ensure-model will push these onto *models*
    (mofi:ensure-model "SimpleUML" :classes-path #P"moss:qvt;schemas;simpleuml.lisp" :force t)
    (mofi:ensure-model "SimpleRDBMS" :classes-path #P"moss:qvt;schemas;simplerdbms.lisp" :force t)
    (setf (session-models *spare-session-vo*) mofi:*models*)
    #|
    (push 
     (mofi:xmi2model-instance
      :file  #P"moss:data;mmm;mmm-deljit-desadv-invoic.xmi" 
      :force t
      :model-n+1 (mofi:find-model :name :mmm))
     (session-models *spare-session-vo*))
    |#
    (readers:write-example-ISO-9735 :deljit)
    ;; Since I don't know how to get the demo data in otherwise (I *NEED* XMI output!)
    ;; I load everything I need to run the demo, and then the demo data. YUK!
    (load #P"moss:qvt;testdata.lisp")
    ;; This calls ensure-model, thus pushing it onto *models*.
    (funcall (intern "MAKE-DEMO-DATA" :qvt))
    (setf (session-models *spare-session-vo*) mofi:*models*)))

(defun moss-start (&key (reload-p t))
  "Called once, when the .exe starts. This is THE entry point."
  (set-tbnl-vars)
  (set-sidebox-menu)
  (set-tbnl-dispatch-table)
  (system-clear-memoized-fns)
  (setf *application-url-prefix* "/moss")
  (when *hunchentoot-server* (moss-stop))
  (when reload-p
    (let ((*package* (find-package :readers)))
      (format t "~%Load EDIFACT database...")
      (load #P"moss:readers;edifact-db.lisp")
      #-moss.exe(format t "~%Load X12 database...")
      #-moss.exe(load #P"moss:readers;x12-db.lisp")
      (format t "~%Load business process database...")
      (load #P"moss:readers;bp-db.lisp")
      (format t "~%Load transport database...")
      (load #P"moss:readers;transport-db.lisp")
      (format t "~%Load WCO database...")
      (load #P"moss:readers;wco-db.lisp")
      (format t "~%Reading MOSS Data Matrix...")
      (readers:read-all-data-matrix-messages)
      (readers:write-all-example-edi)))
  (unless (member :moss.exe *features*) (jam-moss-cm))
  (setf *hunchentoot-server* (tbnl:start-server :port 3001))
  (format t "~%Done.")
  (values))

(defun moss-stop ()
  (when *hunchentoot-server*
    (tbnl:stop-server *hunchentoot-server*)
    (setf *hunchentoot-server* nil)))

(defun moss-restart ()
  (moss-stop)
  (moss-start))

(defun moss-default-handler ()
  (declare (ignore request))
  "The handler that serves the request if no other handler is called."
  (log-message :info "Default handler called for script ~A" (script-name))
  "<html><head><title>MOSS</title></head><body><h2>MOSS Default Page</h2>
          <p>The resource you sought was not found on this server.</p>
          <hr>
          <address><a href='mailto:syseng@nist.gov'>Webmaster</a></address>
  </body></html>")

(defparameter *uploaded-files-dir* "/local/tmp/moss/upload/")


(defmacro show-it (&body body)
  `(show-html-expansion (*standard-output* nil :indent t)
			,@body))

;;; Lightly modified from tbnl/test.lisp send-file, this handles files?path=
(defun moss-send-file ()
  (let ((path (safe-get-parameter "path")))
    (unless (probe-file path)
      (setf (return-code *reply*)
              +http-not-found+)
      (return-from moss-send-file))
    (handle-static-file path "text/plain")))

;;;http://www.aiag.org/staticcontent/committees/workgroup.cfm?workgroup=MOSS



(defun moss-homepage ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :intro)))
    ;(with-html-output-to-string (*standard-output* nil :prologue t)
       "<h1 id='introduction'>Introduction</h1>
      <strong>The NIST MOSS Project Worksite</strong> is a website developed
      by <a href='http://www.mel.nist.gov/msid/'>NIST</a> in cooperation
      with the " (str (nist-exit-url "http://www.aiag.org/" "Automotive Industry Action Group"))
      " (AIAG) " (str (nist-exit-url "http://www.aiag.org/staticcontent/committees/workgroup.cfm?workgroup=MOSS&section=committees" "Materials Off-Shore Supply Chains")) " (MOSS) project. "
      "The Worksite provides tools to validate conformance to the MOSS recommendation, and to 
      document the relationships among data used to manage ocean freight supply chains.
      The MOSS Recommendation is currently in draft form.
      <p/>
      Parties involved in the management of ocean freight supply chains include customers and their
      suppliers, freight carriers (ocean, rail, and road), freight forwarders and other logistics providers,
      consolidators, customs brokers, customs administrators, and others. The scope of data found
      on the Worksite includes the data of messages among these parties.
      <p/>
      A study motivating the MOSS project ("
      (:a :href "/moss/static/amr-survey.ppt" ".ppt ") 
      (:a :href "/moss/static/amr-survey.odp" ".odp") 
      ") identified an excessive use of paper documents, 
      faxing, re-keying of data, and consequentially, the introduction of errors and a 
      loss of shipment visibility. From a perspective on the information involved, current  practices 
      fail to identify where transformations of information (rather than simple reuse) are necessary. 
      The MOSS Worksite serves to identify the correspondence of information items across the messages
      used in the business process. 
      <p/>
      The sources of data integrated are data in messages relevant to MOSS from "
      (str (nist-exit-url "http://www.unece.org/trade/untdid/welcome.htm" "EDIFACT messages"))
      ", the "
      (str (nist-exit-url
	    "http://www.wcoomd.org/home_wco_topics_pfoverviewboxes_tools_and_instruments_pftoolsdatamodel.htm"
	    "World Customs Organization Data Set"))
      " and "
      (str (nist-exit-url "http://www.unece.org/cefact/standar/docs/tded.htm"
			  "UN Trade Data Element Dictionary"))
      ".  
      <!-- ###### References ###### -->
      <h1 id='references'>References</h1>
    <ul>
     <li>" (str (nist-exit-url "http://www.aiag.org/committees/MOSS.cfm" "AIAG MOSS Project Site")) "</li>
     <li>" (str (nist-exit-url "http://www.wcoomd.org/home_wco_topics_pfoverviewboxes_tools_and_instruments_pftoolsdatamodel.htm"
			       "World Customs Organization Data Set")) 
     " at "
     (str (nist-exit-url "http://www.wcoomd.org/" "The World Customs Organization")) "</li>
    </ul>
   <!-- ###### News ###### -->
    <h1 id='news'>News</h1>
    <ul>
     <li><strong>2008-02-05:</strong> Provided access to an early version of conformance testing
         tools for EDIFACT MOSS MIGs.
     <li><strong>2007-12-11:</strong> Added access to the Proof of Concept Repository
     <li><strong>2007-10-31:</strong> Added cross-references on UNTDED view pages to the 
         EDIFACT segments that use the element.
     <li><strong>2007-02-14:</strong> Added a MOSS current state / future state matrix view.
     <li><strong>2007-02-13:</strong> Where EDIFACT specifies a code list for a UNTDED element, a link to that 
     code list is provided in the UNTDED view.
     <li><strong>2006-05-13:</strong> Development of this site begins. 
     <li><strong>2005-10-27:</strong> AIAG MOSS Project kick-off.
    </ul>"))

(defun moss-software-disclaimer ()
  (app-page-wrapper ()
   (:h1 "Disclaimer")
   "This software was developed at the National Institute of Standards and Technology by 
    employees of the Federal Government in the course of their official duties. Pursuant 
    to title 17 Section 105 of the United States Code this software is not subject to copyright 
    protection and is in the public domain. It is an experimental system. NIST assumes no 
    responsibility whatsoever for its use by other parties, and makes no guarantees, expressed 
    or implied, about its quality, reliability, or any other characteristic. We would appreciate 
    acknowledgement if the software is used. This software can be redistributed and/or modified 
    freely provided that any derivative works bear some notice that they are derived from it, 
    and any modified versions bear some notice that they have been modified."))

(defun moss-changelog ()
  (app-page-wrapper ()
   (:h2 "Changelog")
   "<ul>
      <li><strong>2006-05-13:</strong>Development starts.</li>
    </ul>"))

(defun reference-views-dsp ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :reference-views)))
    (:h2 "Reference views")
    "These pages provide reference to standards used in MOSS. Particularly:"
    (:ul
      (:li (:strong "EDIFACT View") " - presentation of the EDIFACT message structure on which the 
       MOSS MIGs have been defined.")
      (:li (:strong "UN/TDED View") " - presentation of the UN Trade Data Element Dictionary.")
      (:li (:strong "WCO View") " - presentation of a draft of the World Commerce 
       Organization Data Set."))))


;;;======================
;;; NYI
;;;======================
(defun edi-msg-dsp ()
  (app-page-wrapper (:view "(EDI Message Views)" :menu (sidebox-menu '(:root :tools :edi-mapping)))
     (:h2 "MOSS-recommended Mapping to EDI Message Structures")
     "This page will be the entry point to the presentation of the MOSS-recommended 
      mapping of detailed shipping information to EDI message structures. Since
      the MOSS project has not yet defined its recommended 'to be' processes,
      the mapping cannot yet be defined."))

(defun xml-msg-dsp ()
  (app-page-wrapper (:view "(XML Message Views)" :menu (sidebox-menu '(:root :tools :xml-mapping)))
     (:h2 "MOSS-recommended Mapping to XML Message Structures")
     "This page will be the entry point to the presentation of the MOSS-recommended 
      mapping of detailed shipping information to XML message structures. Since
      the MOSS project has not yet defined its recommended 'to be' processes,
      the mapping cannot yet be defined."))


(defun div-top ()
  (with-html-output (*standard-output*)
    (:div :id "top")))

(defun div-header ()
  (with-html-output (*standard-output*)
   (:img :src "/moss/image/moss-heading.gif" :width 903 :height 108 :border 0 :usemap "#index_02_Map")
   (:map :name "index_02_Map"
     (:area :shape "rect" :coords "709,4,862,63" :href "http://www.nist.gov/")
     (:AREA :shape "rect" :coords "21,1,375,26"  :href "http://www.nist.gov/msid"))))


(defun div-side-boxes (&key menu)
  "The MENU argument here is typically produced by a call to sidebox-menu."
  (with-html-output (*standard-output*)
      (:div :class "sideBox LHS"
	    (:div "Contents")
	    (str menu))
      (:div :class "disclaimer LHS" 
	(:a :href "http://www.nist.gov/public_affairs/privacy.htm" "Privacy Notice")(:br)
	(:a :href "http://www.nist.gov/public_affairs/disclaim.htm" "Disclaimer")(:br)
	(:a :href "/moss/software-disclaimer" "Software Disclaimer"))))

(defun changelog-dsp ()
  (app-page-wrapper (:view "(MOSS Tool Change Log)" :menu (sidebox-menu '(:root :conform :changelog)))
  "This page describes changes that affect the behavior of the EDI conformance tools.
   The date shown is the date the change was implemented in the development code, but since you are 
   reading about it here, it is in the version you are using."
  (:h2 "Conformance Tool Changes")
   (:ul
    (:li (:strong "2008-10-29:")
	 (:ul
	  (:li "IFTMBC message support.")))
    (:li (:strong "2008-10-28:")
	 (:ul
	  (:li "Fixed bug in Input Test XML generation.")
	  (:li "Corrected some message implementations.")))
    (:li (:strong "2008-10-22:")
	 (:ul
	  (:li "Re-deployed Input Test capability.")
	  (:li "Better ANSI X12 support.")))
    (:li (:strong "2008-10-09:")
	 (:ul
	  (:li "Improved message definitions.")))
    (:li (:strong "2008-10-06:")
	 (:ul
	  (:li "First release of MOSS Pilot version.")))
    (:li (:strong "2008-07-24:")
	 (:ul
	  (:li "Corrected problems in INVOIC and DESADV found by a participant.")
	  (:li "Switched to loading database populations for EDIFACT rather than parsing.")))
    (:li (:strong "2008-07-23:")
	 (:ul
	  (:li "Corrected a problem processing EDIFACT (ISO 9735) containing UNS control segments.")))
    (:li (:strong "2008-06-11:")
	 (:ul
	  (:li "Added IFTMBF, IFTMCS, CUSCAR and IFTMAN capabilities.")
	  (:li "Corrected problem where choice of EDI Path to a data element that occured
                multiply in the same segment was sometimes incorrect. This error caused
                both some EDI Paths and some example data to be incorrect.")))
    (:li (:strong "2008-05-13:")
	 (:ul
	  (:li "Added IFTMIN capabilities.")
	  (:li "Made the structure checking code a bit more resilient to errors.")))
    (:li (:strong "2008-05-04:")
	 (:ul
	  (:li "Fixed a problem in reading EDIFACT messages where values in composite data elements 
              that were not encoded to the correct position of the segment were nonetheless
              read as though they were, and therefore were incorrectly assigned to a MOSS Property.")
	  (:li "Defined a conformance checking criteria reporting data in EDIFACT messages that
              was not assigned to any MOSS Property.")
	  (:li "Defined a conformance checking criteria reporting EDIFACT data elements that exceed
              the maximum field length.")
	  (:li "Defined a conformance checking criteria reporting EDIFACT data elements that 
              should contain numeric values but don't.")
	  ;;(:li "Wrote a new conformance checking criteria reporting on missing mandatory EDIFACT data elements.")
	  )))))


#|
(defmacro moss-page-wrapper ((&key (menu '(sidebox-menu '(:root)))
				   (view "NIST MOSS Site")
				   js-tree) &body body)
  `(with-html
    (:html
     (:head (:title ,view))
     (:meta :http-equiv "content-type" :content "text/html; charset=iso-8859-1")
     (:link :rel "stylesheet" :type "text/css" :href "/moss/static/style.css" :title "MOSS Stylesheet")
     ,@(when js-tree '((moss-tree-javascript))))
    (:body :bgcolor "#FFFFFF" :leftmargin 0 :topmargin 0 :marginwidth 0 :marginheight 0
     (div-top)
     (div-header)
     (div-side-boxes :menu ,menu)
     (:div :id "bodyText"
      ,@body
      (moss-epilogue)))))

(defun moss-epilogue ()
  (with-html-output (*standard-output*)
   "<br><br><br><hr><p>Send questions or comments to <a href='mailto:peter.denno@nist.gov'>peter.denno@nist.gov</a>.<br/>
    Date Created: May 13, 2006<br/>"
    "Last Modified: " #.(now :form :mdy :pretty-p t)))
|#





  




