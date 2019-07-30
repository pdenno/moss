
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

(defvar *sidebox-menu* nil "mk-mnode structure for LHS menu.")

(defun set-sidebox-menu ()
  "Sets the value of *sidebox-menu* Mindful of value of *feature* :moss.exe."
  (setf *sidebox-menu*
	(mk-mnode
	 :root
	 "<not used>"
	 "<not used>"
	 (mk-mnode 
	  :intro
	  "Introduction"
	  "/moss/index.html")
	 (mk-mnode :moss-views "MOSS Views" "/moss/moss-views"
		   (mk-mnode :moss-dm "MOSS Messages" "/moss/moss-views/dm-view")
		   (mk-mnode :moss-cf "Re-engineering Matrix" "/moss/moss-views/cf-view"))
	 (mk-mnode :reference-views "Reference Views" "/moss/reference-views"
		   (mk-mnode :edi-view "EDIFACT View" "/moss/edi-view")
		   #-moss.exe(mk-mnode :x12-view "X12 View" "/moss/x12-view")
		   (mk-mnode :untded-view "UNTDED View" "/moss/untded-view")
		   (mk-mnode :wco-view "WCO View" "/moss/wco-view")
		   (mk-mnode :tools "Tools" "/moss/tools"
			     (mk-mnode :search "Search" "/moss/tools/search")
			     (mk-mnode :rec24 "Status Codes" "/moss/tools/rec24")
					;(mk-mnode :edi-mapping "EDI Mapping" "/moss/tools/edi-msg-mapping")
					;(mk-mnode :xml-mapping "XML Mapping" "/moss/tools/xml-msg-mapping")
			     ))
	 (mk-mnode :repository "Repository" "/moss/repository")
	 (mk-mnode :conform "Conformance Testing" "/moss/conform-testing"
		   (mk-mnode :structure "MOSS Property Mapping" "/moss/conform-testing/struct")
		   (mk-mnode :input "Input Tests" "/moss/conform-testing/input")
		   ;(mk-mnode :exercises "PoC Exercise Tests" "/moss/conform-testing/exercises")
		   (mk-mnode :changelog "Change Log" "/moss/conform-testing/changelog"))
	 (unless (member :moss.exe *features*)
	   (mk-mnode :developers "NIST Developers" "/moss/developers"
		     (mk-mnode :qvt "QVT Mapping" "/moss/qvt"))))))
  
;;; *dispatch-table* : A list of functions of one argument (request) that look at the uri, 
;;; and if matches, returns a handler, otherwise, next one in table is tried. 
;;; Example: create-static-file-dispatcher create a function that, when (eql (script-name *request*) uri),
;;; returns a function that handles the request. (Otherwise it declines by returning nil). 
(defun set-tbnl-dispatch-table ()
  "Sets the value of tbnl:*dispatch-table*, mindful of value of *feature* :moss.exe."
  (setf *default-handler* 'moss-default-handler)
  (setf *dispatch-table* 
	(flatten
	 (remove-if 
	  #'null ; (unless ...) in the list form.
	  (list
	   (create-folder-dispatcher-and-handler "/moss/static/" (namestring (truename #P"moss:views;static;")))
	   (create-folder-dispatcher-and-handler "/moss/image/" (namestring (truename #P"moss:views;image;")))
	   ;; These two exist because the application-url-prefix is "/moss/developers" and mof-browser
	   ;; needs the style sheet, etc. 
	   (create-folder-dispatcher-and-handler "/moss/developers/static/" 
						 (namestring (truename #P"moss:views;static;")))
	   (create-folder-dispatcher-and-handler "/moss/developers/image/" 
						 (namestring (truename #P"moss:views;image;")))
	   
	   ;; MOSS-views stuff
	   (create-prefix-dispatcher "/moss/moss-views/cf-view" 'moss-cf-view)
	   (create-prefix-dispatcher "/moss/moss-views/dm-view" 'moss-dm-view)
	   (create-prefix-dispatcher "/moss/moss-views/msg-view" 'moss-msg-view)
	   (create-prefix-dispatcher "/moss/moss-views" 'moss-views)
	   
	   ;; WCO stuff
	   (create-prefix-dispatcher "/moss/wco-item" 'wco-item)
	   (create-prefix-dispatcher "/moss/wco-view" 'wco-index)
	   
	   ;; UNTDED stuff
	   (create-prefix-dispatcher "/moss/untded-view" 'untded-index-dsp)
	   
	   ;; EDIFACT stuff
	   (create-prefix-dispatcher "/moss/edi-view/edifact-msg" 'edifact-msg-structure-dsp)
	   (create-prefix-dispatcher "/moss/edi-view/edifact-seg" 'edifact-segment-dsp)
	   (create-prefix-dispatcher "/moss/edi-view/edifact-code" 'edifact-code-dsp)
	   (create-prefix-dispatcher "/moss/edi-view" 'edifact-index-dsp)

	   ;; X12 stuff
	   #-moss.exe(create-prefix-dispatcher "/moss/x12-view/x12-msg" 'x12-msg-structure-dsp)
	   #-moss.exe(create-prefix-dispatcher "/moss/x12-view/x12-seg" 'x12-segment-dsp)
	   #-moss.exe(create-prefix-dispatcher "/moss/x12-view/x12-code" 'x12-code-dsp)
	   #-moss.exe(create-prefix-dispatcher "/moss/x12-view" 'x12-index-dsp)
	   
	   ;; Tools
	   (create-prefix-dispatcher "/moss/tools/search" 'search-dsp)
	   (create-prefix-dispatcher "/moss/tools/rec24/code" 'rec24-code-dsp)
	   (create-prefix-dispatcher "/moss/tools/rec24" 'rec24-dsp)

	   ;; Conformance testing
	   (create-prefix-dispatcher "/moss/validator/xmi-example" 'edifact-xmi-example-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/property-map" 'conform-property-map-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/message-pdf" 'invoic-pdf)
	   (create-prefix-dispatcher "/moss/conform-testing/explanation" 'moss-explain-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/struct/report" 'struct-testing-report-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/struct" 'structure-checking-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/exercises" 'poc-exercises-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/changelog" 'changelog-dsp)

	   ; Jun Ho and Jae Wook's stuff. First one called with, e.g., ?msg=DELJIT 
	   (create-prefix-dispatcher "/moss/conform-testing/input/xml" 'readers:example-xml-dsp)
	   (create-prefix-dispatcher "/moss/conform-testing/input" 'input-test-dsp)

	   (create-prefix-dispatcher "/moss/conform-testing" 'conform-testing-homepage)

	   ;; Developers       
	   (unless (member :moss.exe *features*)
	     (list 
	      (create-static-file-dispatcher-and-handler 
	       "/moss/developers/static/style.css" #P"moss:views;static;style.css")
	      (create-prefix-dispatcher "/moss/qvt"        'qvt-dsp)
	      (create-prefix-dispatcher "/moss/class-view" 'mofb:mof-class-view-dsp)
	      (create-prefix-dispatcher "/moss/object-view" 'mofb:mof-obj-view-dsp)
	      (create-prefix-dispatcher "/moss/browse-model" 'mof-browser-dsp) 
	      (create-prefix-dispatcher "/moss/developers/parse-errors" 'devl-parse-errors-dsp)
	      (create-prefix-dispatcher "/moss/developers/restore-defaults" 'devl-restore-defaults-dsp)
	      (create-prefix-dispatcher "/moss/developers" 'developers-dsp)))
	   
	   ;; EDI OAGI Views (NYI)
;;;       (create-prefix-dispatcher "/moss/tools/xml-msg-mapping" 'xml-msg-dsp)
;;;       (create-prefix-dispatcher "/moss/tools/edi-msg-mapping" 'edi-msg-dsp)
	   (create-prefix-dispatcher "/moss/tools" 'tools-homepage)
	   (create-prefix-dispatcher "/moss/repository/get-version" 'get-rep-file)
	   (create-prefix-dispatcher "/moss/repository/file-history" 'repository-history)
	   (create-prefix-dispatcher "/moss/repository" 'repository-homepage)
	   
	   ;; Homepage stuff
	   (create-prefix-dispatcher "/moss/software-disclaimer" 'moss-software-disclaimer)
	   (create-prefix-dispatcher "/moss/reference-views" 'reference-views-dsp)
	   (create-prefix-dispatcher "/moss/changelog/" 'moss-changelog)
	   (create-prefix-dispatcher "/moss/index.html" 'moss-homepage)
	   (create-prefix-dispatcher "/moss/expresso" 'expresso)
	   (create-regex-dispatcher "/moss$" 'moss-homepage)
	   (create-regex-dispatcher "/moss/$" 'moss-homepage)
	   'default-dispatcher))))) ; tbnl function that returns *default-handler*
  
  




