
(in-package :views)

;;;===========================================
;;; Index View : Prefix "/moss/untded-views/"
;;;===========================================
(defun untded-index-dsp ()
  (app-page-wrapper (:view "(UNTDED Views)" :menu (sidebox-menu '(:root :reference-views :untded-view)))
   (:h1 "The UN Trade Data Element Dictionary")
   (with-trie-db (:edifact)
     (untded-index-table))))

(defun url-code-list (elem)
  "Return a url for a code list associated with ELEM (a UNTDED number)."
  (format nil "/moss/edi-view/edifact-code?elem=~A" elem))

(defun url-tded-elem (elem)
  "Return a url for the argument TDED element ELEM (an integer)."
  (format nil "<a href='/moss/untded-view?expand=~A#~A'>~A</a>" elem elem elem))

(defmacro lt-bind! ((&key default) bind-forms &body body)
  `(let ,(mapcar #'(lambda (f) (list (car f) `(or (third (trie-query ,@(cdr f))) ,default)))
		 bind-forms)
     ,@body))

(defun untded-index-table ()
  (let ((expand-pos (when-bind (pos (safe-get-parameter "expand")) (read-from-string pos))))
    (with-html-output (*standard-output*)
    (flet ((eline (id relation title)
	     (when-bind (val (third (trie-query `(,relation ,id ?val))))
		 (htm (:tr (:td "") (:td (:strong (str title)) (str val)))))))
      (htm
       (:p)(:strong "The data below corresponds to UNTDED (ISO 7372) 2005 version for public comment.")(:br)
       (:strong "When the element is associated with an EDIFACT (D.05B) code list or segment, links are provided.")(:p)
       (:table :border 0 :cellpadding 2 :cellspacing 0
       (loop for id from 1000 to 10000
	     for name = (third (trie-query `(untded-data-element.name ,id ?name)))
	     when (and name (trie-query `(untded-data-element ,id))) do
	     (htm
	      (:tr 
	       (:td (:a :name (format nil "~A" id) 
			:href (format nil "?expand=~A#~A" id id) (str id)))
	       (:td (str name)))
	      (when (equal id expand-pos)
		(htm 
		 (:tr (:td "") (:td (:hr)))
		 (eline id 'untded-data-element.desc "Description: ")
		 (eline id 'untded-data-element.business-terms "Business Terms: ")
		 (eline id 'untded-data-element.repr "Representation: ")
		 (eline id 'untded-data-element.notes "Notes: ")
		 (eline id 'untded-data-element.old-name "Old Name: ")
		 (eline id 'untded-data-element.bridges "Bridges: ")
		 (eline id 'untded-data-element.change-indicator "Change Indicator: ")
		 (when-bind (usage (edifact-elem-all-usage id))
		   (htm (:tr (:td "") 
			     (:td (str (format nil "<strong>Used in segments: </strong> ~A"
					       (seg-links usage)))))))
		 (when (trie-query `(edifact-element.code-value-name ,id ?code-val ?name))
		   (htm (:tr (:td "") 
			     (:td (:a :href (url-code-list id) "EDIFACT code list")))))
		 (:tr (:td "") 
		      (:td (:a :href (format nil "untded-views#~A" id)
			       (:img :src "/moss/image/remove22.png"))))
		 (:tr (:td "") (:td (:hr)))))))))))))

(defun seg-links (usage)
  "Return html <a> text for links to segments. USAGE is a list of symbols naming segments."
  (with-html-output-to-string (stream)
    (loop for u in usage do
	  (format stream "<a href='/moss/edi-view/edifact-seg?seg=~A'>~A </a>" u u))))





