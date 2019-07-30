
(in-package :views)

;;; POD 2008-01-10 Did "all messages" ever work?
;;; I'm not doing it now, because I don't have time to do it right. 

;;; "/moss/status-codes"
(defun search-dsp ()
  (app-page-wrapper (:view "(Search)" :menu (sidebox-menu '(:root :reference-views :tools :search)))
       (:h1 "Search")
       (:h2 "String Search")
       (:form 
	"Search segment, element, and referenceable code definitions of message type: " (:br)
	(:select :name "message"
		 ;;(:option :value "All Messages") "All Messages"
		 (with-html-output-to-string (s) (declare-ignore s) 
		     (loop for m in (s-messages)
			   do (htm (:option :value (string m))) (str (string m)))))
	 (:p) 
	 "for string:" (:br)
	 (:input :type "text" :name "search-string"))
    (when-bind (message (safe-get-parameter "message"))
      (when-bind (search-string (safe-get-parameter "search-string"))
	(htm (:hr)
	     (:h2 "Search Results")
	     (:strong
	     (str (format nil "Occurrences of '~A' in ~A:" 
			  search-string
			  (if (string= message "All Messages")
			      "all messages"
			      (format nil "message type ~A" message)))))
	     (:p)
	     (str 
	      ;; (if (string= message "All Messages") 
	      ;;    (all-message-string-search search-string)
	        (apply #'concatenate 'string
		       (edifact-string-search :all (rintern message) search-string :html-p t))))))))

(defmemo s-messages ()
  "Return a list of all the messages name symbols (they are interned in the readers package)."
  (with-trie-db (:edifact)
    (sort
     (mapcar #'second (trie-query-all '(edifact-msg ?msg)))
     #'string< :key #'symbol-name)))

(defmemo s-message-segments (message)
  "Return a list of all segments in a message"
  (with-trie-db (:edifact)
    (remove-duplicates
     (mapcar #'fourth (trie-query-all `(edifact-msg-pos.segment ,message ?pos ?segment)))))  )

(defmemo s-segment-elements (segment)
  "Return a list of all elements used in segment SEGMENT (including those used in composites)."
  (with-trie-db (:edifact)
    (sort
     (remove-duplicates
      (append
       (mapcar #'fourth (trie-query-all `(edifact-segment-pos.element ,segment ?pos ?elem)))
       (mapcar #'car
	       (lt-query (?elem)
			 `(and 
	    (edifact-segment-pos.composite ,segment ?pos ?composite)
			   (edifact-segment-composite-i.subelement ,segment ?pos ?i ?elem))))))
     #'<)))

(defun s-segments-using-element (message elem)
  "Return a list of the segments of message MESSAGE using element ELEM."
  (loop for segment in (s-message-segments message) append
	(loop for element in (s-segment-elements segment)
	      when (= elem element) collect segment)))

(defmemo s-element-code-vals (elem)
  "Return a list of all the code (value name) pairs defined by an element."
  (with-trie-db (:edifact)
    (sort 
     (mapcar #'cddr (trie-query-all `(edifact-element.code-value-name ,elem ?code-val ?name)))
     #'(lambda (x y)
	 (cond ((and (numberp x) (numberp y)) (< x y))
	       ((numberp x) t)
	       ((numberp y) nil)
	       (t (string< (string x) (string y)))))
     :key #'car)))

(defmethod edifact-string-search ((search (eql :all)) message search-str &key sensitive-p html-p)
  (mapappend 
    #'(lambda (key)
	(edifact-string-search key message search-str :sensitive-p sensitive-p :html-p html-p))
    '(:segment :element :code)))

(defmethod edifact-string-search ((search (eql :segment)) message search-str &key sensitive-p html-p)
  "Search segment documentation of elements used in MESSAGE for SEARCH-STR."
  (with-trie-db (:edifact)
    (loop for segment in (s-message-segments message)
	  for text = (third (trie-query `(edifact-segment.name ,segment ?text)))
	  when (and (stringp text)
		    (search search-str text :test (if sensitive-p #'string= #'string-equal)))
	  collect 
	  (if html-p 
	      (format nil "Segment <a href=/moss/edi-view/edifact-seg?msg=~A&seg=~A>~A</a>: ~A<br/>" 
		      message segment segment (boldify search-str text))
	      (list segment text)))))

(defmethod edifact-string-search ((search (eql :element)) message search-str &key sensitive-p html-p)
  "Search element documentation of elements used in MESSAGE for SEARCH-STR."
  (with-trie-db (:edifact)
    (loop for segment in (s-message-segments message) with pos = nil append
	  (loop for elem in (s-segment-elements segment) 
		for text = (third (trie-query `(edifact-element.name ,elem ?text)))
		when (and (stringp text)
			  (search search-str text :test (if sensitive-p #'string= #'string-equal)))
		do (setf pos (third (trie-query `(edifact-segment-pos.element ,segment ?pos ,elem))))
		and collect 
		(if html-p 
		    (format nil "Element <a href=/moss/edi-view/edifact-seg?msg=~A&seg=~A&pos=~A#~A>~A</a>: ~A<br/>" 
			    message segment pos pos elem (boldify search-str text))
		    (list elem segment pos text))))))

(defmethod edifact-string-search ((search (eql :code)) message search-str &key sensitive-p html-p)
  "Search codelist documentation of elements used in MESSAGE for SEARCH-STR."
  (let ((usage
	 (remove-duplicates
	  (loop for segment in (s-message-segments message) append
		(loop for elem in (s-segment-elements segment) append
		      (loop for (code-val text) in (s-element-code-vals elem) 
			    when (and (stringp text)
				      (search search-str text :test (if sensitive-p #'string= #'string-equal)))
			    collect (list elem code-val text))))
	  :test #'(lambda (x y) (and (eql (car x) (car y)) (eql (cadr x) (cadr y)))))))
    (if html-p 
	(loop for (elem code-val text) in usage
	      for segs = (s-segments-using-element message elem)
	      collect
	      (format nil "Element ~A (segments ~{~A~^,~}) code value <a href=/moss/edi-view/edifact-code?msg=~A&seg=~A&elem=~A>~A</a>: ~A<br/>" 
				elem segs message (car segs) elem code-val (boldify search-str text)))
      usage)))

(defun boldify (search-string text)
  "Example: For SEARCH-STRING 'contact' and text 'communication contact' return
   'communication <strong>contact</strong>'"
  (when-bind (pos (search search-string text :test #'string-equal))
    (let ((len (length search-string)))
     (format nil "~A<strong>~A</strong>~A"
	     (subseq text 0 pos)
	     (subseq text pos (+ pos len))
	     (subseq text (+ pos len))))))
	  




     
