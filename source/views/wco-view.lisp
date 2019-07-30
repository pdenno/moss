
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

(defmacro get3 (pred)
  `(third (trie-query (list ',(intern (format nil "WCO-DE.~A" pred)) id '?name))))

(defmacro html-property-table ((&optional col1-title col2-title) name-value-pairs)
  `(with-html-output (*standard-output*)
     (:table :border 0 :cellpadding 2 :cellspacing 0
	   ,@(append
	      (when col1-title
	      `((:tr (:td :align "left" (:strong ,col1-title))
		     (:td :align "left" (:strong ,col2-title)))))
	      (loop for (name value) in name-value-pairs collect
		    `(:tr (:td :valign "top" :nowrap "true" :align "right" (:strong ,name))
			  (:td ,value)))))))

;;;===========================================
;;; prefix "/moss/wco-view/"
;;;===========================================
(defun wco-index ()
  (app-page-wrapper (:view "(WCO View)" :menu (sidebox-menu '(:root :reference-views :wco-view)))
   (:h1 "WCO Data Element Index")
   (with-trie-db (:wco)
     (wco-index-table))))

(defun wco-index-table ()
  (with-trie-db (:wco)
    (with-html-output (*standard-output*)
      (:table :border 0 :cellpadding 2 :cellspacing 0
	      (htm	    
	       (:tr (:td :align "left" (:strong "ID"))
		    (:td :align "left" (:strong "WCO Element Name")))
	       (loop for wco-id from 1 to 300
		     for wco-item = (trie-query `(wco-data-element ,wco-id))
		     when wco-item do
		     (htm
		      (:tr 
		       (:td :align "right" (:a :href (format nil "wco-item?id=~A" wco-id) (str wco-id)))
		       (:td (str (third (trie-query `(wco-de.element-name ,wco-id ?name))))))))))
      (:p)
      (:strong "Note: ") 
      "This index lists all WCO Data Elements. The gaps in ID numbering are intentional.")))

;;;===========================================
;;; prefix "/moss/wco-view/wco-item?id"  
;;;============================================
(defun wco-item ()
  (when-bind (wco-id (safe-get-parameter "id"))
    (with-trie-db (:wco)
      (let* ((id (read-from-string wco-id))
	     (untded-id (third (trie-query `(wco-de.untded-id ,id ?untded-id))))
	     (hrefs (wco-message-xref untded-id)))
	(app-page-wrapper (:view "(WCO View)" 
				  :menu (sidebox-menu '(:root :reference-views :wco-view) 
						      :leaf (safe-leaf (format nil "WCO ID ~A" id))))
	  (:h1 (str (format nil "WCO Data Element \"~A\" <br/>(WCO ID ~A)" (get3 element-name) wco-id)))
	  (wco-item-table id)
	  (:h2 "MOSS Usage Comments")
	  (:strong "Comment: ")
	  (str (third (trie-query `(wco-de.moss-comment ,id ?moss-comment))))
	  (:br) (:strong "Classification: ")
	  (str (third (trie-query `(wco-de.moss-classification ,id ?classification))))
	  (:h2 "EDI Cross-references")
	  (if (string= hrefs "")
	      (htm "<p/><strong>None found</strong>")
	      (progn
		(htm "Note: The references below only indicate a use of UNTDED element "
		     (str untded-id)
		     " to represent this WCO data element. The WCO-intended information may be more specific. Thus some references below may be irrelevant. Study the intended meanings (WCO and UNTDED) to verify actual correspondence.")
		(htm (:p) (str hrefs))))
	  (:h2 "WCO Process details")
	  (wco-process-table id))))))


(defun wco-item-table (id)
  (html-property-table 
   ()
   (("Element Name:" (str (get3 element-name)))
    ("Description:" (str (get3 element-description)))
    ("Data Model Classes:" 
     (str (format nil "~{~A~^, ~}" 
		  (mapcar #'third (trie-query-all `(wco-de.class ,id ?class))))))
    ("UNTDED ID:" (:a :href (format nil "/moss/untded-view/?expand=~A#~A" 
				    (get3 untded-id)
				    (get3 untded-id))
		      (str (get3 untded-id))))
    ("UNTDED Name:" (str (get3 untded-name)))
    ("Format:" (str (get3 format)))
    ("Code-remarks:" (str (or (get3 code-remarks) "")))
    ("Synonyms:" (str (or (get3 synonyms) ""))))))

(defun wco-process-table (id)
  (html-property-table 
   ()
   (("1-Step Import Declaration (IM1):" (str (wco-process-details id "IM1")))
    ("2-Step Import Declaration, step 1 (IM11):" (str (wco-process-details id "IM11")))
    ("2-Step Import Declaration, step 2 (IM12):" (str (wco-process-details id "IM12")))
    ("1-Step Export Declaration (EX1):" (str (wco-process-details id "EX1")))
    ("2-Step Export Declaration, step 1 (EX11):" (str (wco-process-details id "EX11")))
    ("2-Step Export Declaration, step 2 (EX12):" (str (wco-process-details id "EX12")))
    ("Import Cargo Report (CRI):" (str (wco-process-details id "CRI")))
    ("Export Cargo Report (CRE):" (str (wco-process-details id "CRE")))
    ("Conveyance Report (CONV):" (str (wco-process-details id "CONV")))
    ("Transit (TRT):" (str (wco-process-details id "TRT"))))))

(defun wco-process-details (id suffix)
  (let* ((card (third (trie-query `(,(intern (format nil "WCO-DE.~A-CARDINALITY" suffix)) ,id ?card))))
	 (mand (third (trie-query `(,(intern (format nil "WCO-DE.~A-MANDATE" suffix)) ,id ?card))))
	 (str
	  (case mand
	    (:mandatory "Mandatory")
	    (:conditional "Conditional")
	    (:optional "Optional")
	    (t "Not Required"))))
    (when card (setf str (strcat str (format nil ", Max. occurences ~A." card))))
    str))

;;; http://localhost/moss/edi-view/edifact-seg?msg=CUSCAR&seg=BGM
(defun wco-message-xref (untded-id)
  "Return hrefs to message segments using this element."
  (apply #'concatenate 'string
	 (loop for msg in (s-messages) append
	       (loop for segment in (s-message-segments msg) 
		     when (member untded-id (s-segment-elements segment))
		     collect 
		     (format nil "<a href='/moss/edi-view/edifact-seg?msg=~A&seg=~A'>Message ~A, Segment ~A</a><br/>"
			     msg segment msg segment)))))

      

  
	 




	   
	

			
   
  

    
   
   



  




