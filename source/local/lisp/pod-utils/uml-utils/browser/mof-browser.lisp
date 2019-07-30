
;;; Purpose : Common code for browser display of MOF-based information through TBNL. 
;;;           Only load this file when :iface-http is on *features*, it's all about html.

(in-package :mof-browser)

(defun object-key-fn (object)
  "The function used by url-object-browser to track the instance in a URL parameter.
   It creates entries in the view-object hash-table of the session-vo."
  (let ((obj-key (string (gensym "VOBJ"))))
    (with-vo (view-objects)
      (setf (gethash obj-key view-objects) object)
      obj-key)))

;;; NOT defparameter, or value will get reset on recompile.
(defvar *application-url-key-fn* #'object-key-fn
  "A function called to define (and possibly record) the parameter to the URL
   tracking an object")

;;;====================
;;; URLs
;;;====================
;;; pod7 eliminate population (a subtype of abstract-model)
(defun encode-for-url (obj)
  "Write a string that can be sent as a url parameter, and decoded later to the 
   object to which it refers."
  (macrolet ((esc (v) `(tbnl:url-encode (string ,v))))
    (etypecase obj
      (mofi:mm-type-mo (format nil "type*~A*~A" 
			  (esc (model-name (of-model obj)))
			  (esc (encode-angle (string (class-name obj))))))
      (symbol     (format nil "symbol*~A*~A" 
			  (esc (package-name (symbol-package obj)))
			  (esc obj)))
      (string     (format nil "string*~A" (esc obj)))
      (mofi:abstract-model (format nil "model*~A" (esc (model-name obj))))
      (mofi::mm-effective-slot-definition
       (let ((slot-name (closer-mop:slot-definition-name obj))
	     (slot-source (slot-definition-effective-source obj)))
	 (format nil "slot*~A*~A*~A*~A"
		 (esc (package-name (symbol-package slot-name)))
		 (esc slot-name)
		 (esc (package-name (symbol-package (class-name slot-source))))
		 (esc (encode-angle (string (class-name slot-source)))))))
      ;; 2008-03-08: Problem here in that slot-details, when it sees only the 
      ;; slot-definition-source, can't provide the effective slot details, like
      ;; the actual derived union sources. 
      (mofi::mm-direct-slot-definition
       (let ((slot-name (closer-mop:slot-definition-name obj))
	     (slot-source (slot-definition-source obj)))
	 (format nil "slot*~A*~A*~A*~A"
		 (esc (package-name (symbol-package slot-name)))
		 (esc slot-name)
		 (esc (package-name (symbol-package (class-name slot-source))))
		 (esc (encode-angle (string (class-name slot-source)))))))
      (population (format nil "population*~A" (esc (model-name obj))))
      (ocl:|Ocl-type-proxy| (format nil "ocl-type-proxy*~A" (ocl:%proxy-name obj)))
      (ocl-constraint 
       (with-slots (operation-class operation-name) obj
	 (format nil "constraint*~A*~A*~A"
		 (esc (model-name (of-model operation-class)))
		 (esc (encode-angle (string (class-name operation-class))))
		 (esc operation-name)))))))

(defun decode-for-url (str)
  "Decode to the object it denotes, the argument string encoded by encode-for-url."
  (macrolet ((dec (v) `(tbnl:url-decode ,v)))
    (with-vo (session-models)
      (let ((vals (split str #\*))
	    (*models* session-models))
	(ecase (kintern (car vals))
	  (:type (dbind (model-name class-name) (cdr vals)
		   (find-class-in-model (dec (decode-angle class-name))
					(find-model :name (dec model-name) :error-p nil))))
	  (:symbol (dbind (pkg name) (cdr vals)
		     (intern (dec name) (find-package (dec pkg)))))
	  (:string (dec (second vals)))
	  (:model  
	   (find-model :name (dec (second vals))))
	  (:slot   (dbind (slot-pkg slot-name class-pkg class-name) (cdr vals)
		     (let ((slot-name (intern (dec slot-name) (find-package (dec slot-pkg))))
			   (class (find-class-in-model (dec (decode-angle class-name))
						       (find-model :name (dec class-pkg)))))
		       (or 
			(find slot-name (closer-mop:class-direct-slots class)
			      :key #'closer-mop:slot-definition-name)))))
	  (:population (find-model :name (dec (second vals))))
	  (:constraint (dbind (model-name class-name cname) (cdr vals)
			 (when-bind (class (find-class-in-model (dec (decode-angle class-name))
								(find-model :name (dec model-name))))
			   (find cname (type-constraints class) :key #'operation-name :test #'string=))))
	  (:menu (mapcar #'kintern (cdr vals)))
	  (:nil nil))))))

(defun encode-angle (str)
  "Substitute #\( for #\< and #\) for #\> in STR."
  (with-output-to-string (s)
    (loop for c across str
	  do (cond ((eql #\< c) (write-char #\( s))
		   ((eql #\> c) (write-char #\) s))
		   (t (write-char c s))))))

(defun decode-angle (str)
  "Substitute #\< for #\( and #\> for #\) in STR."
  (with-output-to-string (s)
    (loop for c across str
	  do (cond ((eql #\( c) (write-char #\< s))
		   ((eql #\) c) (write-char #\> s))
		   (t (write-char c s))))))

(defgeneric url-class-browser (obj &key))

;;; POD There really could be two methods for this: one for class, one for slot.
(defmethod url-class-browser :around ((obj t) &key)
  (call-next-method))

;;; This one sets the menu parameter, all others just pick it off the current request.
(defmethod url-class-browser ((class mofi:mm-type-mo) &key force-text menu)
  "Provide href anchored text for CLASS reference." 
  (format nil "<a href='~A/class-view?class=~A~A'>~A</a>"
	  *application-url-prefix*
	  (encode-for-url class)
	  (if menu (format nil "&menu=menu*~{~A~^*~}" menu) (menu-from-request))
	  (cl-who:escape-string (or force-text (string (class-name class))))))

(defun menu-from-request ()
  "Return the menu parameter string, or a null string if none."
  (if (boundp '*request*)
      (if-bind (menu (safe-get-parameter "menu"))
	       (format nil "&menu=~A" menu)
	       "")
      ""))

;;; POD, this one doesn't handle menu yet. It might be worthwhile to replace the ""
;;; in menu-from-request with a value formd from *mof-browser-class-view-menu-structure* 
(defmethod url-class-browser ((slot mofi::mm-direct-slot-definition) &key force-text)
  "Provide href anchored text for class referenced through SLOT (the only open slot), 
   but this method is only called on mof/conditions.lisp."
  (let ((class (slot-definition-source slot)))
    (format nil "<a href='~A/class-view?class=~A&open-slots=~A~A#~A'>~A</a>"
	    *application-url-prefix* 
	    (encode-for-url class) 
	    (encode-for-url slot)
	    (menu-from-request)
	    (closer-mop:slot-definition-name slot)
	    (cl-who:escape-string (or force-text
				      (format nil "~A.~A"
					      (class-name class)
					      (closer-mop:slot-definition-name slot)))))))

;;; POD, this one doesn't handle menu yet.
(defmethod url-class-browser ((slot mofi::mm-effective-slot-definition) &key force-text)
  "Provide href anchored text for class referenced through SLOT (the only open slot), 
   but this method is only called on mof/conditions.lisp."
  (let ((class (slot-definition-effective-source slot)))
    (format nil "<a href='~A/class-view?class=~A&open-slots=~A~A#~A'>~A</a>"
	    *application-url-prefix* 
	    (encode-for-url class) 
	    (encode-for-url slot)
	    (menu-from-request)
	    (closer-mop:slot-definition-name slot)
	    (cl-who:escape-string (or force-text 
				      (format nil "~A.~A" 
					      (class-name class)
					      (closer-mop:slot-definition-name slot)))))))


(defmethod url-class-browser ((obj ocl:|Ocl-type-proxy|) &key force-text)
  "Ocl-type-proxy is used for things with no browsable internal structure,
   thus return a string."
  (declare (ignore force-text))
  (string (ocl:%proxy-name obj)))
#|  (format nil "<a href='~A/class-view?class=~A~A'>~A</a>" 
	  *application-url-prefix* 
	  (or force-text
	      (encode-for-url obj))
	  (menu-from-request)
	  (ocl:%proxy-name obj)))|#

(defmethod url-class-browser ((obj ocl:ocl-metaclass) &key force-text)
  "Ocl-metaclass is used for things with no browsable internal structure,
   thus return a string."
  (declare (ignore force-text))
  (string (class-name obj)))

(defmethod url-class-browser ((obj t) &key (force-text "broken link"))
  (format nil "<a href='~A/class-view'>~A</a>" 
	  *application-url-prefix* force-text))

(defun url-object-browser (object &key force-text)
  "Register the OBJECT with the session-vo, and return a URL (string) to the object viewer."
  (format nil "<a href='~A/object-view?obj-key=~A'>~A</a>"
	  *application-url-prefix* 
	  (funcall *application-url-key-fn* object)
	  (cl-who:escape-string (or force-text (format nil "~A" object)))))

;;; POD It was a mistake to send open-slots everywhere. You can always get it from the request.
(defun url-property-button (class slot &key open-slots image object)
  "Provide an anchored image to open/close the property details.
    CLASS-NAME - a string or symbol naming the class.
    SLOT-NAME - a string or symbol naming the slot
    OPEN-SLOTS - a list of strings of other open slots
    IMAGE - either :open or :close
    OBJECT - a 'VOBJ' object key.
    -- Note that image html doesn't look like xml. (Works on firefox, but not IE)."
  (let ((img (case image 
	       (:open  (format nil "<img src='~A/image/down-arrow.png'>" *application-url-prefix*))
	       (:close (format nil "<img src='~A/image/right-arrow.png'>" *application-url-prefix*))))
	(slot-name (closer-mop:slot-definition-name slot))
	(n-examples 2))
    (when-bind (num (safe-get-parameter "examples")) 
      (setf n-examples (read-from-string num)))
    (if object 
	(format nil "<a href='~A/object-view?obj-key=~A&open-slots=~{~A~^|~}&examples=~A~A#~A' name='~A'>~A</a>" 
		*application-url-prefix* 
		object 
		(mapcar #'encode-for-url (mapcar #'slot-direct-slot open-slots))
		n-examples
		(menu-from-request)
		slot-name slot-name img)
	(format nil "<a href='~A/class-view?class=~A&open-slots=~{~A~^|~}&examples=~A~A#~A' name='~A'>~A</a>" 
		*application-url-prefix* 
		(encode-for-url class)
		(mapcar #'encode-for-url (mapcar #'slot-direct-slot open-slots))
		n-examples
		(menu-from-request)
		slot-name slot-name img))))


;;; pod7 needs work.... should have encode/decode methods for constraints.
(defun url-ocl-operator (operation)
  "Return anchored text for a CLASS.OPERATOR() reference."
  (let ((op-name (operation-name operation)))
    (format nil "<a href='~A/class-view?class=~A&operator=~A#~A'>~A.~A()</a>" 
	    *application-url-prefix* 
	    (encode-for-url (operation-class operation))
	    op-name 
	    op-name 
	    (class-name (operation-class operation))
	    op-name)))

(defun url-relevant-xmi (next-text-length)
  (let* ((url (request-uri))
	 (url-minus-len (subseq url 0 
				(search "&text-length=" url))))
    (format nil "<a href='~A&text-length=~A'>&nbsp;&nbsp;...more</a>" 
	    url-minus-len next-text-length)))

(defun url-mof-model (m &key (describe t))
  "Return a URL to bring us in to model browsing. MODEL-NAME is a string designator."
  (declare (ignore developer))
  (format nil "<a href='~A/browse-model?model=~A'>~A</a>~A" 
	  *application-url-prefix*
	  (encode-for-url m)
	  (model-name m)
	  (if describe
	      (format nil " - a ~A."
		      (typecase m
			(lexical-model-mixin "lexical compiled model")
			(population 
			 (format nil "population of ~A" (mofi:model-name (mofi:model-n+1 m))))
			(t "compiled model")))
	      "")))

;;;==================================================
;;; XMI output
;;;==================================================
(defgeneric relevant-xmi (condition))

(defmethod relevant-xmi ((c t))
  "Return the chunk of html describing the xmi implicated in condition C.
   The condition must specify a value for either elem or obj."
  (with-slots ((elem mofi::elem) (obj mofi::object)) c
     (let ((xqdm:*default-namespaces* 
	    (append xqdm:*default-namespaces*
		    `(("uml" . ,(xqdm:find-namespace "http://schema.omg.org/spec/UML/2.1.1"))
		      ("xmi" . ,(xqdm:find-namespace "http://schema.omg.org/spec/XMI/2.1")))))
	   (textlen (if-bind (len (safe-get-parameter "text-length"))
			     (read-from-string len) 
			     512)))
       (if-bind (elem (or elem (mof:%source-elem obj)))
	 (let ((my-out (make-string-output-stream))
	       (*print-pretty* t))
	   (xmlp:write-node elem my-out)
	   (let* ((str (get-output-stream-string my-out))
		  (len (length str)))
	     (pretty-xmi
	      (if (> len textlen) 
		  (strcat (escape-for-html (subseq str 0 textlen))
			  (url-relevant-xmi (* textlen 4)))
		  (escape-for-html str)))))
	 ""))))

;;;============================================================
;;; Class View /se-interop/class-view
;;;============================================================
(defun mof-class-view-dsp ()
  "Return html for the browser class or enumeration view page."
  (let ((class (decode-for-url (safe-get-parameter "class"))) ; pod 2008-03-08 was not SAFE-get-parameter.
	(operator (safe-get-parameter "operator"))
	(menu (decode-for-url (safe-get-parameter "menu")))
	(open-slots  (mapcar #'slot-direct-slot
			     (mapcar #'decode-for-url 
				     (split 
				      (safe-get-parameter "open-slots") 
				      #\|)))))
    ;; pod7 specialization at the mm level sure would be nice...
    (when class
      (if (mofi:enum-p class)
	  (mof-class-view--enum class :menu menu)
	  (mof-class-view--class class operator open-slots :menu menu)))))

(defmethod wrap-class-direct-superclasses ((class t)) (closer-mop:class-direct-superclasses class))
(defmethod wrap-class-direct-superclasses ((class ocl::|Ocl-type-proxy|)) nil)
(defmethod wrap-class-direct-subclasses ((class t)) (closer-mop:class-direct-subclasses class))
(defmethod wrap-class-direct-subclasses ((class ocl::|Ocl-type-proxy|)) nil)
(defmethod wrap-class-precedence-list ((class t)) (closer-mop:class-precedence-list class))
(defmethod wrap-class-precedence-list ((class ocl::|Ocl-type-proxy|)) (list class))

(defvar *mof-browser-class-view-menu-structure* 
  '(:root :plugfest :tools :sysml :mof-browser)
  "A list of the side-box menu item node names for when the browser page is displayed.")

(defun mof-class-view--class (class operator open-slots &key menu)
  "Return html for the browser class view page, class name CLASS-NAME 
   optional detail for slot OPEN-SLOTS or OPERATOR (but not both)."
  (let ((class-name (class-name class))
	(class-slots (closer-mop:class-slots class))
	(model-name (string (mofi:model-name (mofi:of-model class))))
	(n-examples 2))
    ;; The slots-specified by open-slots are described-by effective-source.
    ;; We need to replace these with the corresponding slot from CLASS. 
    (setf open-slots
	  (loop for s in open-slots
		for new-slot = (find (closer-mop:slot-definition-name s) class-slots
				     :key #'closer-mop:slot-definition-name)
		when new-slot collect new-slot))
    (app-page-wrapper (:view (format nil "~A ~A" 
				     (if (mofi:stereotype-p class) "Stereotype" "Class")
				     (cl-who:escape-string (string class-name)))
			     :menu (sidebox-menu 
				    (or menu
					*mof-browser-class-view-menu-structure* )
				    :leaf (list (request-uri)
						(elip (format nil "~A::~A"
							      model-name class-name)))))
      (htm
       (:h1 (str (pprint-type-name class)))
       (htm (:h3 "Description: "))
       (str (or (documentation class 'type) "")))
      (htm (:p) (:strong "Direct Superclasses: "))
      (str 
       (format nil "~{~A~^, ~}"
	       (mapcar #'url-class-browser 
		       (remove (find-class 'mofi:mm-root-supertype)
			       (wrap-class-direct-superclasses class)))))
      (when (mofi:stereotype-p class)
	(htm (:p) (:strong "Extended Metaclasses: ")
	     (str 
	      (format nil "~{~A~^, ~}"
		      (mapcar #'url-class-browser (mofi:extended-metaclasses class))))))
      (htm (:p) (:strong "Direct Subclasses: ")
	   (str 
	    (format nil "~{~A~^, ~}"
		    (mapcar #'url-class-browser 
			    (wrap-class-direct-subclasses class)))))
      (unless (stereotype-p class)
	(htm (:p) (:strong "Class Precedence List: "))
	(let ((cpl (wrap-class-precedence-list class)))
	  (str 
	   (format nil "~{~A~^, ~}"
		   (mapcar #'url-class-browser 
			   (subseq cpl 0 (position (find-class 'mofi:mm-root-supertype) cpl)))))))
      (with-vo (model-under-test) 
	(when model-under-test
	  (htm (:h3 "Example objects:"))
	  (when-bind (num (safe-get-parameter "examples"))
	    (setf n-examples (read-from-string num)))
	       (let ((examples (loop for m across (mofi:members model-under-test) with count = 0
				     while (< count n-examples)
				     when (typep m class) collect m and do (incf count))))
		 (if examples
		     (htm (str (format nil "~{~A~^<br/> ~}"
				       (mapcar #'url-object-browser examples)))
			  (str (url-more-examples)))
		     (str " None in the uploaded file.")))))
      (str (pr-attributes class open-slots))
      (str (pr-constraints class operator))
      (str (pr-operations class operator)))))

(defun url-more-examples ()
  "Returns a url with examples= (* 2 what it was)."
  (let ((href 
	 (if (safe-get-parameter "examples") ; prior to 2008-07-15 was get-parameter
	     (mvb (success parts) (cl-ppcre:scan-to-strings "(.+)&examples=(\\d+)(.*)" (request-uri))
	       (if success
		   (format nil "~A&examples=~A~A" 
			   (aref parts 0) 
			   (* 2 (read-from-string (aref parts 1)))
			   (aref parts 2))
		   (request-uri)))
	     (format nil "~A&examples=4" (request-uri)))))
    (format nil "<a href='~A'>...more</a>" href)))

(defun mof-class-view--enum (enum &key menu)
  "Return html for the browser enumeration view page."
  (let ((enum-name (class-name enum)))
    (app-page-wrapper (:view (format nil "Class ~A" enum-name) 
			     :menu (sidebox-menu (or menu *mof-browser-class-view-menu-structure*)))
      (:h1 (str (format nil "Enumeration ~A" enum-name)))
      (:h3 "Description: ")
      (str (or (documentation enum 'type) ""))
      (:p)
      (:br) (:strong "Values:") (:br)
      (str (loop for v in (mofi:enum-values enum) with result = ""
		 do (setf result (strcat result (format nil "<br/>~A" v)))
		 finally (return result))))))

(defmethod pr-constraints ((class ocl::|Ocl-type-proxy|) operator)
  (declare (ignore operator)) "")

(defmethod pr-constraints ((class mofi:mm-type-mo) operator &aux found-p)
  "Chunk of code used in sysml-show-class"
  (with-html-output-to-string (stream)
    (:h3 "Constraints:")
    (when-bind (cs (mofi:type-constraints class))
      (loop for c in cs do
	    (setf found-p t)
	    (with-slots ((name mofi:operation-name) (comment mofi:operation-comment) 
			 (body mofi:operation-body) (original mofi:original-body)
			 (edit mofi:editor-note)) c
	      (when (string-equal name operator) (format stream "<a name=~A></a>" operator))
	      (format stream "<p/><strong>Signature:</strong> ~A() : Boolean;<br/>" name)
	      (format stream "<strong>Description:</strong> ~A<br/>" comment)
	      (when original (format stream "<strong>The OCL used here is not normative.</strong><br/>"))
	      (when edit (format stream "<strong>Editor's notes:</strong> ~A<br/>" edit))
	      (format stream "<strong>Expression:</strong><tt> ~A</tt>" body)
	      (when original (format stream "<br/><strong>Original:</strong><tt> ~A</tt>" original)))))
    (unless found-p (str "No additional constraints."))))

(defmethod pr-operations ((class ocl::|Ocl-type-proxy|) operator)
  (declare (ignore operator)) "")

(defmethod pr-operations ((class mofi:mm-type-mo) operator &aux found-p)
  "Chunk of code used in sysml-show-class"
  (with-html-output-to-string (stream)
    (:h3 "Operations:")
    (when-bind (cs (mofi:type-operations class))
      (loop for c in cs do
	    (setf found-p t)
	    (with-slots ((name mofi:operation-name) (comment mofi:operation-comment) 
			 (body mofi:operation-body) (params mofi:operation-parameters)
			 (original mofi:original-body) (edit mofi:editor-note)) c
	      (when (string-equal name operator) (format stream "<a name=~A></a>" operator))
	      (format stream "<p/><strong>Signature:</strong> ~A(~{~A : ~A; ~}) : ~A;<br/>" 
		      name
		      (loop for p in params
			    unless (slot-value p 'mofi:parameter-return-p)
			    collect (slot-value p 'mofi:parameter-name) 
			    and collect (slot-value p 'mofi:parameter-type))
		      (when-bind (r (find-if #'mofi:parameter-return-p params))
			(mofi:parameter-type r)))
	      (format stream "<strong>Description:</strong> ~A<br/>" comment)
	      (when original (format stream "<strong>The OCL used here is not normative.</strong><br/>"))
	      (when edit (format stream "<strong>Editor's notes:</strong> ~A<br/>" edit))
	      (format stream "<strong>Expression:</strong><tt> ~A</tt>" body)
	      (when original (format stream "<br/><strong>Original:</strong><tt> ~A</tt>" original)))))
    (unless found-p (str "No additional operations."))))

(defgeneric sysml-show-slot (view slot class open-slots &key object &allow-other-keys))

(defmethod pr-attributes ((class ocl::|Ocl-type-proxy|) open-slots)
  (declare (ignore open-slots))
  "")

(defmethod pr-attributes ((class mofi:mm-type-mo) open-slots)
  "Chunk of code used in sysml-show-class. Loops through slots in class precedence, 
   and then alphabetical, order"
  (with-html-output-to-string (stream)
    (htm
     (:h3 "Properties:")
     (loop for slot in (mofi:mapped-slots class) 
	   do (format stream "~A" (sysml-show-slot :class-browser slot class open-slots))))))

(defmethod sysml-show-slot ((view (eql :class-browser)) slot class open-slots &key)
  "Produce html for slot, its multiplicity, source etc."
  (let* ((open-p (member slot open-slots))
	 (source-class (mofi:slot-definition-source slot))
	 (range-class  (mofi:slot-definition-range slot)))
    (with-html-output-to-string (stream) stream
      (htm
       (str (url-property-button class slot
				 :image (if open-p :close :open)
				 :open-slots (if open-p 
						 (remove slot open-slots)
						 (cons slot open-slots))))
       " " (str (closer-mop:slot-definition-name slot)) " : "
       (str (if range-class (url-class-browser range-class) "")) " "
       (str (substitute '* -1 (mofi:slot-definition-multiplicity slot)))
       "; -- source " (str (if source-class (url-class-browser source-class) ""))
       (str (if open-p (mof-slot-details slot) ""))
       (:br)))))

(defmethod sysml-show-slot ((view (eql :object-browser)) slot class open-slots &key object vobj)
  "Produce html for slot, its multiplicity, source etc."
  (let* ((open-p (member slot open-slots))
	 (range-class  (mofi:slot-definition-range slot)))
    (with-html-output-to-string (stream) stream
      (htm
       (str (url-property-button class slot
				 :image (if open-p :close :open)
				 :open-slots (if open-p 
						 (remove slot open-slots)
						 (cons slot open-slots))
				 :object vobj))
       " " (str (closer-mop:slot-definition-name slot)) " : "
       (str (if range-class (url-class-browser range-class) "")) 
       " "
       (str (substitute '* -1 (mofi:slot-definition-multiplicity slot))) 
       " =  "
       (str (mof-pprint (funcall (mofi:mm-accessor-fn-name slot) object)))
       ;; 2008-03-08 -- Don't use the (direct) slot that is only known through its source.
       ;; Rather, use the effective slot on the class of OBJECT.
       (setf slot (find (closer-mop:slot-definition-name slot)
			(closer-mop:class-slots (class-of object))
			:key #'closer-mop:slot-definition-name :test #'equal))
       (str (if open-p (mof-slot-details slot) ""))
       (:br)))))

(defun mof-slot-details (slot)
  "Print detailed information about the property, for class and object browsers."
  (flet ((pr-dotted (ls) (format nil "~A.~A" (car ls) (cadr ls))))
    (with-html-output-to-string (stream) stream
     (htm
      (:p)
      (str (or (documentation slot 'slot) ""))
      (when-bind (props 
		  (append
		   (when (mofi:slot-definition-is-composite-p slot) (list "<strong>composite</strong>"))
		   (when (mofi:slot-definition-is-readonly-p slot) (list "<strong>readonly</strong>"))
		   (when (mofi:slot-definition-is-ordered-p slot) (list "<strong>ordered</strong>"))
		   (when (mofi:slot-definition-is-derived-p slot) 
		     (unless (mofi:slot-definition-is-derived-union-p slot)
		       (list "<strong>derived</strong>")))))
	(str (format nil "<br/>{~{~A~^, ~}}" props)))
      (when (mofi:slot-definition-is-derived-union-p slot)
	(str (format nil "<br/><strong>Derived union with sources:</strong> (~{~A~^, ~})"
		     (mofi::slot-definition-derived-union-sources slot))))
      (when-bind (subs (mofi:slot-definition-subsetted-properties slot))
	(str (format nil "<br/><strong>Subsets:</strong> ~{~A~^, ~}" (mapcar #'pr-dotted subs))))
      (when-bind (redef (mofi:slot-definition-redefined-property slot))
	(str (format nil "<br/><strong>Redefines:</strong> ~A" (pr-dotted redef))))
      (when-bind (spec (mofi:slot-definition-specializes slot))
	(str (format nil "<br/><strong>Specializes:</strong> ~A" (mapcar #'pr-dotted spec))))
      (when-bind (opp (mofi:slot-definition-opposite slot))
	(str (format nil "<br/><strong>Opposite:</strong> ~A" (pr-dotted opp))))
      (when-bind (default-val (mofi:slot-definition-default slot))
	(str (format nil "<br/><strong>Default value:</strong> ~S" default-val)))
      (when (member (slot-direct-slot slot)
		    (mofi:derived-slots-no-fn (mofi:of-model (mofi:slot-definition-source slot))))
	(str "<br/><strong>The spec does not provide a function to compute this derived property!</strong>"))
      (:br)))))

;;;======================================================================
;;; Object Browser /se-interop/object-view?obj-key=VOBJ123
;;;======================================================================
(defun mof-obj-view-dsp ()
  (when-bind (obj-key (safe-get-parameter "obj-key"))
    (with-vo (view-objects)
      (when-bind (obj (gethash obj-key view-objects))
	(let ((open-slots (mapcar #'slot-direct-slot 
				  (mapcar #'decode-for-url 
					  (split 
					   (safe-get-parameter "open-slots") 
					   #\|)))))
	  (app-page-wrapper (:view (format nil "Object Browser ~A" obj)
				   :menu (sidebox-menu 
					  *mof-browser-class-view-menu-structure*
					  :leaf (list (request-uri)
						      (cond ((listp obj) "a Collection")
							    ((typep obj 'ocl:|Collection|)
							     (format nil "a ~A of ~A" 
								     (class-name (class-of obj))
								     (ocl:base-type (ocl:typ-d obj))))
							    (t (elip (format nil "~A::~A"
									     (let ((m (mof:%of-model obj)))
									       (if (typep m 'mofi:population)
										   (model-name (mofi:model-n+1 m))
										   (model-name m)))
									     (class-name (class-of obj)))))))))
	    (str (mof-object-browser obj open-slots obj-key))))))))

(defgeneric mof-object-browser (obj &optional open-slots obj-key))

(defmethod mof-object-browser ((obj mofi:mm-root-supertype) &optional open-slots obj-key)
  "Produce html for an |Element|, H1 header and everything."
  (let ((class (class-of obj)))
    (with-html-output-to-string (stream) stream
      (htm 
       (:h1 (str (strcat (cl-who:escape-string (format nil "Object ~A" obj))
			 "<br/>"
			 (url-class-browser class))))
       (:h3 "Properties:")
       (loop for slot in (mapcar #'slot-direct-slot (mofi:mapped-slots class)) do
	     (format stream "~A" (sysml-show-slot :object-browser slot class open-slots 
						  :object obj :vobj obj-key)))))))

(defmethod mof-object-browser ((obj ocl:|Collection|) &optional open-slots obj-key)
  "Produce html for a |Collection|, H1 header and everything."
    (with-html-output-to-string (stream) stream
      (htm 
       (:h1 (str (cl-who:escape-string  (format nil "Collection ~A " obj))))
       (:h3 "Elements:")
       (str
	(loop for val in (ocl::value obj) with result = "[<br/>"
	      do (setf result (strcat result (mof-pprint val) "<br/>"))
	      finally (return (strcat result "]")))))))

(defmethod mof-object-browser ((obj ocl:|Ocl-type-proxy|) &optional open-slots obj-key)
  "Produce html for a |Collection|, H1 header and everything."
    (with-html-output-to-string (stream) stream
      (htm 
       (:h1 (str (cl-who:escape-string  (format nil "Primitive Type OCL::~A"  (ocl:%proxy-name obj))))))))


(defvar *list-title-fn* #'(lambda (l) (declare (ignore l)) "List")
  "A function of one argument (the list) 
   that the user may specify to describe better the content of the list.")

;;; Useful for models like QVT, where (at least now) I don't do replace
;;; lisp lists with ocl:|Collections
(defmethod mof-object-browser ((obj list) &optional open-slots obj-key)
  "Produce html for a list, H1 header and everything."
    (with-html-output-to-string (stream) stream
      (htm 
       (:h1 (str (cl-who:escape-string  (funcall *list-title-fn* obj))))
       (:h3 "Elements:")
       (str
	(loop for val in obj with result = "[<br/>"
	      do (setf result (strcat result (mof-pprint val) "<br/>"))
	      finally (return (strcat result "]")))))))

;;;=============================
;;; Utilities
;;;=============================
(defgeneric pretty-html (obj)
  (:documentation "Return the object in htm printable form.")
  (:method ((obj string)) obj)
  (:method ((obj symbol)) (string obj))
  (:method ((obj mofi:mm-root-supertype)) 
	   (format nil "'...an instance of ~A'" 
		   (url-class-browser (class-of obj))))
  (:method ((obj t)) obj))

(defun mof-pprint (obj)
  "Print OBJ as html"
  (if (or (get-debugging :data) (not (boundp '*session*)))
      (format nil "~A" obj)
      (typecase obj
	(string (cl-who:escape-string (format nil "'~A'" obj)))
	(list (let ((len (length obj)))
		(if (zerop len) 
		    "null"
		    (url-object-browser 
		     obj :force-text
		     (format nil "<list of ~A elements>" len)))))
	(number (format nil "~A" obj))
	(null "null")
	(keyword (format nil "#~A" obj))
	(symbol (format nil "~S" obj))
	(ocl:|Collection| 
	     (if (zerop (length (ocl::value obj))) 
		 "null" 
		 (url-object-browser obj)))
	(mofi:mm-type-mo ; it is a MM object, test data is probably a Profile.
	 (url-class-browser obj :force-text (format nil "~A" obj)))
	(t (url-object-browser obj)))))

(defun pprint-type-name (type)
  "Prints the title of a page describing a type."
    (format nil "~A ~A ~A ~A"
	    (if (mofi:abstract-p type) "Abstract" "")
	    (cond ((mofi:enum-p type)     "Enumeration")
		  ((mofi:datatype-p type) "Data Type")
		  ((mofi:primitive-type-p type) "Primitive Type")
		  ((mofi:stereotype-p type) "Stereotype")
		  (t "Class"))
	    (cl-who:escape-string (string (class-name type)))
	    (format nil "<br/>(of ~A ~A)" 
		    (if (typep (mofi:of-model type) 'mofi::profile) "Profile" "Model")
		    (package-name (symbol-package (class-name type))))))

;;; pod7 this stuff not needed. cl-ppcre has compiler macros to do it.
(defvar *xmi-scanners* (make-hash-table :test 'equal))
(defun xmi-scanner (string)
  "Create or return a scanner -- a memoizer, really"
  (or (gethash string *xmi-scanners*)
      (setf (gethash string *xmi-scanners*)
	    (cl-ppcre:create-scanner string))))

(defun xmi-scan (regexp string)
  (cl-ppcre:scan (xmi-scanner regexp) string))

(defun pretty-xmi  (str)
  "Remove blank lines and insert &nbsp; etc to make xmi print nicer."
  (flet ((first-char (s) 
	   (mvb (i1 i2 sv i3) (xmi-scan "\\s*(\\S)" s)
	     (declare (ignore i1 i2 i3)) (svref sv 0))))
    (let ((in (make-string-input-stream str))
	  (out (make-string-output-stream)))
      (loop for line = (read-line in nil :eof) until (eql :eof line)
	    unless (xmi-scan "^\\s*$" (string-trim '(#\Space #+lispworks #\No-Break-Space) line))
	    do (let ((start-text (first-char line)))
		 (write-string 
		  (strcat (cl-ppcre:regex-replace-all (xmi-scanner "\\s") line "&nbsp;&nbsp;" :end start-text)
			  (subseq line start-text)) out)
		 (write-string "<br/>" out))
	    finally (return (get-output-stream-string out))))))
