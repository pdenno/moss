
;;; Purpose: Pages displayed only at NIST, on the local server, for use with the 
;;;          mapping tools and other 'pre-production' stuff.

(in-package :views)

;;; Should be set in load.lisp ?
(setf mofb:*mof-browser-class-view-menu-structure* '(:root :developers))

;;; POD I'm very tired now!!!
(setf mofb:*list-title-fn*
      #'(lambda (lis)
	  (let ((example (car lis)))
	    (typecase example
	      (edi:|ProtoContainer|
		       (let ((parent (mof:%owner example)))
			 (typecase parent
			   (edi:|MessageContainer|
			    (format nil "Content of ~A " (class-name (class-of parent))))
			   (t
			    (format nil "Content of ~A -- ~A"
				    (class-name (class-of parent))
				    (edi:%edi-path parent))))))
	      (t "List")))))

;;; 6AM is not the time to be writing general purpose utilities! (Is this one?)
(defun strcat+ (&rest strings)
  "Function version of macro strcat."
  (let ((result ""))
    (reduce #'(lambda (&optional x y)
		(if (null x) "" (setf result (concatenate 'string x y))))
	    strings :initial-value "")
    result))

(defun devl-restore-defaults-dsp ()
  "Reset the models shown to those you get when you do jam-moss-cm."
    (jam-moss-cm)
    (with-vo (session-models) (setf session-models (session-models *spare-session-vo*)))
    (redirect "/moss/developers"))

;;; http://syseng.nist.gov/moss/developers
(defun developers-dsp ()
  "Toplevel. Displays the 'developer page'."
  (app-page-wrapper (:view "Developers' Pages"
		     :url-prefix "/moss/developers"
		     :menu (sidebox-menu '(:root :developers)))
    (:h1 "NIST Developers' Pages")
    "This page is only available on the local (fibonacci.mel.nist.gov:3001) copy
     of the MOSS Worksite."
    (:h3 "Available models: " 
	 (:a :href "/moss/developers/restore-defaults" "(restore defaults -- takes a minute or so)."))
      (:ul (str 
	    (with-vo (session-models)
	      (apply #'strcat+
		     (mapcar 
		      #'(lambda (m) (format nil "<li>~A</li>" (mofb:url-mof-model m)))
		      session-models)))))
       (:p) "Upload a model (unzipped XMI). N.B. If the model will be used in QVT mapping,
        the name specified by the 'Model Name' field must match one specified in the QVT 'Transformation'
        language element that will be subsequently uploaded."
       (:form :method :post :enctype "multipart/form-data"
	      (:table :border 0 :cellpadding 10 :cellspacing 0
		      :bgcolor "#FDFDD8"
		(:tr (:td "Model Name: ")
		     (:td (:input :type "text" :name "model-name")))
		(:tr (:td "XMI or QVT File: ")
		     (:td (:input :type :file :name "uml-file")))
		(:tr (:td :colspan 2 :align "center" (:input :type :submit :value "Upload Model"))
		     (:td :colspan 2 :align "center"
			  (:input :type :submit :value "Remove Model Named" :name "clear")))))
       (when-bind (model-name (safe-post-parameter "model-name"))
	 (unless (session-value 'session-vo)
	   (start-session)
	   (setf (session-value 'session-vo)
		 (setf *spare-session-vo*
		       (make-instance 
			'project-session-vo
			:models (session-models *spare-session-vo*)
			:tbnl-session tbnl:*session*))))
	 (if (safe-post-parameter "clear")
	   ;; Clear a model
	     (with-vo (session-models) 
	     (when-bind (model (mofi:find-model :name model-name 
						:models session-models 
						:error-p nil))
	       (setf session-models (remove model session-models))
	       (redirect "/moss/developers")))
	   ;; Add a model
	     (when-bind (post-map-data (safe-post-parameter "uml-file"))
	       (dbind (in-path in-file &rest ignore) post-map-data 
		 (declare (ignore ignore))
		 ;; strip directory info sent by Windows browsers
		 (when (search "Windows" (user-agent) :test #'char-equal)
		   (setq in-file (cl-ppcre:regex-replace ".*\\\\" in-file "")))
		 ;; model-arg here is the intended model-name
		 (developer-handle-file model-name in-path in-file)
		 (with-vo (model-under-test)
		   (with-slots (processing-results) model-under-test
		     (if (zerop (fill-pointer (mofi::conditions processing-results)))
			 (redirect "/moss/developers") ; Plugfest sent this elsewhere. Is this OK? 
			 (redirect "/moss/developers/parse-errors"))))))))))

(defvar *uploaded-files-dir* "/local/tmp/mexico/upload/")


(defun developer-handle-file (model-name in-path in-file)
  "Move the file from IN-PATH, (where the server placed it) to a place managed by us.
   Call process-uml wilt the file."
  (log-message :info "developer-handle-file called from IP address ~A" (header-in "remote-ip-addr"))
  (let ((new-path (make-pathname :name (pathname-name in-file) 
				 :type (pathname-type in-file)
				 :defaults *uploaded-files-dir*)))
    (rename-file in-path (ensure-directories-exist new-path))
    (mofi:results-handler-bind (developer-handle-file)
      (case (usr-bin-file new-path)
	(:text 
	 (with-vo (session-models model-under-test)
	   (let ((qvt-model (qvt:qvt-file2model :source-file new-path)))
	     (setf session-models
		   (remove (mofi:model-name qvt-model) session-models 
			   :test #'string= :key #'mofi:model-name))
	     (push qvt-model session-models)
	     (setf model-under-test qvt-model))))
	;; This only makes the classes-path file:
	(:xml (mofi:process-uml model-name new-path
				:classes-path #P"moss:qvt;schemas;anon-uploaded.lisp")
	      (with-vo (session-models)
		(let ((xmi-model 
		       (mofi:ensure-model 
			model-name :force t 
			:model-class 'mofi:compiled-model 
			:classes-path #P"moss:qvt;schemas;anon-uploaded.lisp")))
		  (setf session-models
			(remove (mofi:model-name xmi-model) session-models 
				:test #'string= :key #'mofi:model-name))
		  (push xmi-model session-models))))
	(t (error "The file supplied does not look like XML nor QVT."))))
    (values)))

(defun devl-parse-errors-dsp ()
  "Reports errors from parsing, then allows you to go back to the developers page."
  (app-page-wrapper (:view "Developers' Pages"
		     :url-prefix "/moss/developers"
		     :menu (sidebox-menu '(:root :developers)))
    (:h1 "Exceptional conditions while processing")
    (with-vo (processing-results)
      (htm 
       (:ul
	(loop for c across (mofi::conditions processing-results) do
	      (htm (:li (if (or (typep c 'qvt:qvt-parse-error)
				(typep c 'ocl:ocl-parse-error))
			    (fmt "~A" c)
			    (fmt "~A" (cl-who:escape-string (format nil  "~A" c))))))))))))
      
;;; http://syseng.nist.gov/moss/developers/browse-model?model=MOSScm
(defun mof-browser-dsp ()
  "Toplevel. Displays the list of classes in a model."
  (when-bind (model-arg (safe-get-parameter "model"))
    (when-bind (model (mofb:decode-for-url model-arg))
      (let ((name (string (mofi:model-name model))))
	(app-page-wrapper (:view (format nil "MOSS: Model ~A" name) ; pod nice was fmt
				 :menu (sidebox-menu 
					'(:root :developers)
					:leaf (safe-leaf (elip name))))
	  (if (typep model 'mofi:population)
	      (htm ; object browser
	       (:h1 (fmt "Object Browser - ~A" (mofi:model-name model)))
	       (str (format nil "Suggested starting places on population ~A:<p/>" 
			    (mofi:model-name model)))
	       (str 
		(cond ((member (mofi:model-name (mofi:model-n+1 model))
			       '(:deljit :desadv :invoic :x12-204 :iftmin :iftmcs
				 :x12-309 :iftman :iftsta))
		       (if-bind (msg (loop for obj across (mofi:members model)
					   when (typep obj 'edi:|MessageContainer|)
					   do (return obj)))
				(mofb:url-object-browser msg)
				"No objects found"))
		      ((and (typep model 'mofi:population)
			    (eql (mofi:model-n+1 model) (mofi:find-model :name :mmm)))
		       (loop for show in 
			     (cons
			      (find (find-class 'mmm:|RepositorySet|) (mofi:members model) :key #'class-of)
			      (loop for obj across (mofi:members model)
				    when (typep obj 'mmm:|Configuration|) collect obj))
			     with result = "" do 
			     (strcat* result (mofb:url-object-browser show) "<br/>")
			     finally (return result)))
		      (t
		       (loop for obj across (mofi:members model)
			     with result = "" do
			     (strcat* result (mofb:url-object-browser obj) "<br/>")
			     finally (return result))))))
	      (htm ; class browser
		(:h1 (fmt "Type Browser - ~A" (mofi:model-name model)))
		(str (format nil "Classes, data types, primitives and enumerations of the model ~A:<p/>" 
			     (mofi:model-name model)))
		(htm
		 (push (equiv-classes (mofi:types model) :key #'mofi:model-package) *zippy*)
		 (loop for package in (equiv-classes (mofi:types model) :key #'mofi:model-package) do
		       (htm (:h3 (str (if-bind (name (mofi:model-package (car package)))
					       (format nil "Package ~{~A~^::~}"	(mklist name))
					       (format nil "Model ~A" (mofi:model-name model)))))
			    (str
			     (loop for class in (sort package #'string< :key #'class-name)
				   with result = "" do
				   (strcat* result (mofb:url-class-browser class) "<br/>")
				   finally (return result)))))))))))))

;;;======================================
;;; Running QVT
;;;======================================
(defun qvt-dsp ()
  "Toplevel. Displays the 'developer page'."
  (app-page-wrapper (:view "Developers' Pages"
		     :url-prefix "/moss/developers"
		     :menu (sidebox-menu '(:root :developers :qvt)))
    (:h1 "QVT Mapping")
    "From here you can select source and target models for mapping, and name the output model, 
     and do the mapping -- resulting in another 'available model.'
     <p/>Note that in order to map from a QVT mapping specification file, the models named by it must appear
     in the 'Available models' list. If the pull-down list for 'Source Model' or 'Target Model'
     doesn't list a model you expect it to contain, you probably didn't name a model correctly
     (either in loading it, or in the 'transformation' language element of the QVT 
     mapping specification file)."
    (:h4 "Available models:")
    (with-vo (session-models)
      (let* ((qvt-specs (remove-if-not #'(lambda (m) (typep m 'qvt::qvt-population)) session-models))
	     (qvt-spec-names (mapcar #'(lambda (m) (mofi:model-name m)) qvt-specs))
	     (source-model-names (mapcar #'(lambda (m) (mofi:model-name (qvt::source-model m))) qvt-specs))
	     (target-model-names (mapcar #'(lambda (m) (mofi:model-name (qvt::target-model m))) qvt-specs))
	     (pop-models (remove-if-not #'(lambda (m) (and (typep m 'mofi:population)
							   (not (typep m 'qvt::qvt-population))))
					session-models))
	     (pop-model-names (mapcar #'mofi:model-name pop-models)))
	(htm
	 (:ul (str 
	       (apply #'strcat+ 
		      (mapcar #'(lambda (m) 
				  (format nil "<li>~A</li>" (mofb:url-mof-model m)))
			      session-models))))
	 (:form :method :post :enctype "multipart/form-data"
		(:table :border 0 :cellpadding 10 :cellspacing 0
			:bgcolor "#FDFDD8"
		(:tr (:td :colspan 4  :align "center"
			  "Mapping Specification:" 
			  (str (drop-down-box "mapping-spec" qvt-spec-names))))
		(:tr (:td "Source Model:")
		     (:td (str (drop-down-box "source-model" source-model-names)))
		     (:td "Source Population:")
		     (:td (str (drop-down-box "source-pop" pop-model-names))))
		(:tr (:td "Target Model:")
		     (:td (str (drop-down-box "target-model" target-model-names)))
		     (:td "Target Population Name: ")
		     (:td (:input :type "text" :name "target-pop-name")))
		(:tr (:td :colspan 4 :align "center"
			  (:input :type :submit :value "Execute Mapping Engine")))))
	 (let ((mofi:*models* session-models))
	   (flet ((getm (param-name)
		    (mofi:find-model :name (safe-post-parameter param-name) :error-p nil)))
	     (when-bind (qvt-spec (getm "mapping-spec"))
	       (when-bind (source-model (getm "source-model"))
		 (when-bind (source-pop (getm "source-pop"))
		   (when-bind (target-model (getm "target-model"))
		     (when-bind (target-pop-name (safe-post-parameter "target-pop-name"))
		       (process-users-qvt qvt-spec source-model source-pop target-model target-pop-name)
		       (with-vo (model-under-test)
			 (with-slots (processing-results) model-under-test
			   (if (zerop (fill-pointer (mofi::conditions processing-results)))
			       (redirect "/moss/developers/qvt") 
			       (redirect "/moss/developers/parse-errors"))))))))))))))))
		       
(defun process-users-qvt (qvt-spec source-model source-pop target-model target-pop-name)
  (mofi:results-handler-bind (process-users-qvt)
    (with-vo (session-models)
      (let* ((mofi:*models* session-models)
	     (mofi:*population* (mofi:ensure-model 
				 target-pop-name :force t
				 :model-class 'mofi:population
				 :model-n+1 target-model))
	     (source-db-name (intern (mofi:nickname source-model)
				     (mofi:lisp-package source-model)))
	     (target-db-name (intern (mofi:nickname target-model)
				     (mofi:lisp-package target-model))))
	(setf mofi::*debug-population* mofi:*population*)
	(tr::ensure-trie-db source-db-name)
	(tr::ensure-trie-db target-db-name)
	(with-trie-db (source-db-name)
	  (let ((*package* (mofi:lisp-package source-model)))
	    (loop for inst across (mofi:members source-pop) do 
		  (qvt::instance2tries inst))))
	(clrhash qvt::*proxy-obj-ht*) ; pod7 Make this per-thread!!!
	;; Run the mapping!
	(qvt:qvt-go (intern (mofi:model-name qvt-spec)
			    (mofi:lisp-package qvt-spec)))
	(mofi:pp-propagate-derived-unions)
	(mofi:pp-propagate-opposites)
	(setf session-models
	      (remove target-pop-name session-models
		      :test #'string= :key #'mofi:model-name))
	(push mofi:*population* session-models)
	(setf *zippy* (list source-db-name target-db-name))
	;; Clean up. (POD need to make FOL sentences somewhere here
      ))))

(defun tryme-too ()
  (with-vo (session-models)
    (let* ((mofi:*models* session-models)
	   (source-model (mofi:find-model :name :deljit))
	   (target-model (mofi:find-model :name "MOSScm"))
	   (qvt-spec     (mofi:find-model :name "deljit2cm"))
	   (source-pop   (mofi:find-model :name "MyExampleDELJIT"))
	   (mofi:*population* (mofi:ensure-model 
			       "tryme-too" :force t
			       :model-class 'mofi:population
			       :model-n+1 target-model))
	   (source-db-name (intern (mofi:nickname source-model)
				   (mofi:lisp-package source-model)))
	   (target-db-name (intern (mofi:nickname target-model)
				   (mofi:lisp-package target-model))))
      ;; not thread-safe.
      (tr::ensure-trie-db source-db-name)
      (tr::ensure-trie-db target-db-name)
      (with-trie-db (source-db-name)
	(let ((*package* (mofi:lisp-package source-model)))
	  (loop for inst across (mofi:members source-pop) do 
		(qvt::instance2tries inst))))
      (clrhash qvt::*proxy-obj-ht*) ; pod7 Make this per-thread!!!
      ;; Run the mapping!
      (with-debugging (:qvt 5)
	(qvt:qvt-go (intern (mofi:model-name qvt-spec)
			    (mofi:lisp-package qvt-spec))))
      (mofi:pp-propagate-derived-unions)
      (mofi:pp-propagate-opposites)
      mofi:*population*)))


#+nil
(defun tryme ()
  "Run a QVT mapping."
  (with-vo (session-models)
    (let* ((mofi:*models* session-models)
	   (mofi:*population* (mofi:ensure-model 
			       "tryme" :force t
			       :model-class 'mofi:population
			       :model-n+1 (mofi:find-model :name "MOSScm"))))
      (clrhash qvt::*proxy-obj-ht*) ; POD7 Make this per-thread!!!
      (with-debugging (:qvt 5)
	(qvt:qvt-go '|deljit2cm|::|deljit2cm|))
      mofi:*population*)))
	     
;;;======================================
;;; Utilities
;;;======================================
(defun drop-down-box (name options)
  "Return html for a dropdown box with NAME name an OPTIONS."
  (let ((stream (make-string-output-stream)))
    (with-html-output (stream)
      (:select :name name
	(htm
	 (str (apply #'strcat+
		     (mapcar #'(lambda (txt) 
				 (format nil "<option value='~A'>~A</option>"
					 txt txt))
			     options)))))
      (get-output-stream-string stream))))








