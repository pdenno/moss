
(in-package :views)

(defvar *zippy* nil)

(defmacro html-string (&body body)
  "Use this in functions Wrap a cl-who:str around function calls whose functions use it."
  `(with-output-to-string (s) 
	(with-html-output (s) ,@body)))

(defun all-messages ()
  (mapcar #'second (trie-query-all '(edifact-msg ?msg))))

(defun edifact-msg-select-options ()
  "Return a string of html containing form select options listing all messages."
  (html-string
      (loop for m in (all-messages)
	    do (htm (:option :value (string m))) (str (string m)))))

;;; "/moss/status-codes"
(defun search-dsp ()
  (moss-page-wrapper (:view "(Search)")
       (:h1 "Search")
       (:h2 "String Search")
       (:form 
	"Search segment, element, and referenceable code definitions of message type: " (:br)
	(:select :name "message"
		 (str (edifact-msg-select-options))
		 (:option :value "ALL") "ALL")
	 (:p) 
	 "for string:" (:br)
	 (:input :type "text" :name "search-string"))
    (when-bind (message (get-parameter "message"))
      (when-bind (search-string (get-parameter "search-string"))
	(htm (:hr)
	     (:h2 "Search Results")
	     (:strong
	     (str (format nil "Occurrences of '~A' in ~A:" 
			  search-string
			  (if (equal message "ALL") 
			      "all messages"
			    (format nil "message type ~A" message)))))
	     (:br)
	     (str (apply #'concatenate 'string
			 (edifact-string-search :all (rintern message) search-string :html-p t))))))))

(defmethod edifact-string-search ((search (eql :all)) message search-str &key sensitive-p html-p)
  (mapappend 
    #'(lambda (key)
	(edifact-string-search key message search-str :sensitive-p sensitive-p :html-p html-p))
    '(:segment :element)))

(defmethod edifact-string-search ((search (eql :segment)) message search-str &key sensitive-p html-p)
  (loop for (seg-name text) in
	(remove-duplicates 
	 (lt-query (?seg-name ?text)
		   `(and 
		     (edifact-msg-pos.segment ,message ?pos ?seg-name)
		     (edifact-segment.name ?seg-name ?text)))
	 :key #'car)
	when (search search-str text :test (if sensitive-p #'string= #'string-equal))
	collect 
	(if html-p 
	    (format nil "Segment <a href=/moss/edi-views/edifact-seg?msg=~A&seg=~A>~A</a>: ~A<br/>" 
		    message seg-name seg-name (boldify search-str text))
	    (list seg-name text))))

;;; POD Might want this one to look in description too.
(defmethod edifact-string-search ((search (eql :element)) message search-str &key sensitive-p html-p)
  (loop for (seg-name elem pos text) in
	(remove-duplicates 
	 (lt-query (?seg-name ?elem ?pos-2 ?text)
		   `(and 
		     (edifact-msg-pos.segment ,message ?pos-1 ?seg-name)
		     (edifact-segment-pos.element ?seg-name ?pos-2 ?elem)
		     (edifact-element.name ?elem ?text)))
	 :key #'car)
	when (search search-str text :test (if sensitive-p #'string= #'string-equal))
	collect 
	(if html-p 
	    (format nil "Element <a href=/moss/edi-views/edifact-seg?msg=~A&seg=~A&pos=~A#~A>~A</a>: ~A<br/>" 
		    message seg-name pos pos elem (boldify search-str text))
	    (list seg-name elem pos text))))


(defun boldify (search-string text)
  "For SEARCH-STRING 'contact' and text 'communication contact' return
   'communication <strong>contact</strong>'"
  (when-bind (pos (search search-string text :test #'string-equal))
    (let ((len (length search-string)))
     (format nil "~A<strong>~A</strong>~A"
	     (subseq text 0 pos)
	     (subseq text pos (+ pos len))
	     (subseq text (+ pos len))))))
	  




     
