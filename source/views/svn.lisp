
;;; Purpose: Generate HTML for the MOSS Subversion repository.
;;; Date : 2007-11-17

(in-package :views)

(defparameter *svn-repo-http-url* "http://syseng.nist.gov/poc/repo")
(defparameter *svn-repo-file-url* "file:///srv/moss/poc/repo") ; POD notice the NICE convergence of names ;^)
(defparameter *svn-info-command* "svn info -R --xml -rHEAD")
(defparameter *svn-log-command* "svn log --xml")
(defparameter *svn-get-file-command* "svn export -r")
(defparameter *temp-file-dir* #+windows "C:/tmp/hunchentoot/" #+linux "/tmp/hunchentoot/")

(defgeneric parse-svn-info (elem-type dself &key ignore &allow-other-keys))
(defgeneric parse-svn-log  (elem-type dself &key ignore &allow-other-keys))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defmacro def-parse-svn-info (&rest args)
    `(def-parse parse-svn-info ignore ,@args))
  (defmacro def-parse-svn-log (&rest args)
    `(def-parse parse-svn-log ignore ,@args)))

(declaim (inline set-home-env))
(defun set-home-env ()
  #+Lispworks(setf (lw:environment-variable "HOME") "/home/pdenno")
  #+sbcl(sb-posix:putenv "HOME=/home/pdenno"))

; POD for diagnostics, can use defmemo.
(defun svn-info-xml ()
  "Return the xqdm structure for a recursive svn info call on the repository root."
  (set-home-env)
  (let* ((cmd (format nil "~A ~A" *svn-info-command*
		      (if (member :moss.exe *features*) *svn-repo-file-url* *svn-repo-http-url*)))
	 (status nil)
	 (result 
	  (with-output-to-string (*standard-output*) 
	    (setf status
		  (sys:call-system-showing-output cmd :wait t :show-cmd nil :prefix "")))))
    (cond ((zerop status) (xmlp:document-parser result))
	  (t (warn "svn reports: ~A" result)
	     (tbnl:log-message :info result) 
	     nil))))

; POD for diagnostics, to speed thing up, you can use defmemo-equal for this.
(defun svn-log-xml (filename)
  "Return the xqdm structure for a log entry on the HEAD of FILENAME a string."
  (set-home-env)
  (let* ((cmd (format nil "~A ~A/~A" 
		      *svn-log-command* 
		      (if (member :moss.exe *features*)
			  *svn-repo-file-url*
			  *svn-repo-http-url*)
		      (substitute #\/ #\\ filename)))
	 (status nil)
	 (result
	  (with-output-to-string (*standard-output*) 
	    (setf status
		  (sys:call-system-showing-output cmd :wait t :show-cmd nil :prefix "")))))
    (cond ((zerop status) (xmlp:document-parser result))
	  (t (warn "svn reports: ~A" result)
	     (tbnl:log-message :info result)
	     nil))))

(defun populate-db-from-svn-info ()
  "Clear the tries, do an svn info, and parse the result."
  (ensure-trie-db :svn) ; this does clear-tries too. 
  (with-trie-db (:svn)
    (when-bind (xml (svn-info-xml))
      (parse-svn-info :info (car (xqdm:children xml))))))
  
(def-parse-svn-info (:info)
   ("entry" :entry-key (gensym)))

;;; There is a revision on the entry. It appears to be equal to the highest revision
;;; on any file. (i.e. it is incremented with each commit.) Not useful here.
(def-parse-svn-info (:entry "kind" "path" &key entry-key)
    (:self 
     (trie-add `(entry.kind ,entry-key ,kind))
     (trie-add `(entry.path ,entry-key ,path))
     (unless (string= (string path) "repo")
       (case kind
	 (|dir| (trie-add `(entry.directories ,entry-key ,(split (substitute #\/ #\\ (string path)) #\/))))
	 (|file| 
	  (let ((parts (split (substitute #\/ #\\ (string path)) #\/)))
	    (trie-add `(entry.directories ,entry-key ,(butlast parts)))
	    (trie-add `(entry.file ,entry-key ,(last1 parts))))))))
  ("commit" :entry-key entry-key :path path))

(def-parse-svn-info (:commit "revision" &key entry-key path)
    ;; Revision here is of the commited file or if directory, last
    ;; time one of its files was touched. 
    (:self 
     (unless (string= (string path) "repo")
       (when-bind (xml (svn-log-xml (string path)))
	 (trie-add `(entry.revision ,entry-key ,revision))
	   (parse-svn-log :log (car (xqdm:children xml))
			  :entry-key entry-key))))
  ("author" :entry-key entry-key)
  ("date" :entry-key entry-key))

(def-parse-svn-info (:author &key entry-key)
    (:self 
     (trie-add `(entry.author ,entry-key ,(car (xqdm:children dself))))))

(def-parse-svn-info (:date &key entry-key)
    (:self 
     (trie-add `(entry.date ,entry-key ,
		 (car (split (car (xqdm:children dself)) #\.))))))

;;;------------- Log 

(def-parse-svn-log (:log &key entry-key)
    ("logentry" :entry-key entry-key))

(def-parse-svn-log (:logentry "revision" &key entry-key)
    ("msg" :entry-key entry-key :revision revision))

(def-parse-svn-log (:msg &key entry-key revision)
    (:self 
     (trie-add `(entry.msg ,entry-key ,revision ,(car (xqdm:children dself))))))


;;;===================================================
;;; x2html -- generate html from the tries. 
;;;===================================================
(defvar *svn-irow* 0 "Row number, used for shading...")

(defun repository-history ()
  "Display a table with the previous versions of a file"
  (app-page-wrapper (:menu (sidebox-menu '(:root :repository)))
      (format t "<h1>History of File: ~A</h1>" (safe-get-parameter "id"))   
      (setf *svn-irow* 0)
      (:table :border 0 :cellpadding 2 :cellspacing 0
	      (str (svn-column-headings-single))
	      (let ((xml (car (xqdm:children (read-file-log (safe-get-parameter "id")))))
		    (stream (make-string-output-stream)))			
		(loop for n in (xqdm:children xml) do	      
		     (when (string= (xqdm:local-part n) "logentry")
		       (format stream "<tr>")
		       (svn-de stream "<center>&nbsp;<a href='get-version/~A?file=~A&rev=~A'>~A&nbsp;</a></center>" (car (last (split (get-parameter "id") #\/))) (get-parameter "id") (elt (xqdm:children (elt (xqdm:attributes n) 0)) 0) (elt (xqdm:children (elt (xqdm:attributes n) 0)) 0))
		       (svn-de stream "&nbsp;'~A'&nbsp;" (elt (xqdm:children (elt (xqdm:children n) 5)) 0))
		       (svn-de stream "&nbsp;~A&nbsp;" (elt (xqdm:children (elt (xqdm:children n) 1)) 0))
		       (svn-de stream "&nbsp;~A&nbsp;" (substitute #\Space #\T (car (split (elt (xqdm:children (elt (xqdm:children n) 3)) 0) #\.))))
		       (format stream "</tr>")
		       (incf *svn-irow*)))	    
		(str (get-output-stream-string stream))))))

(defun read-file-log (filename)
  "Return the xqdm structure for the log of a file"
  (set-home-env)
  (let* ((cmd (format nil "~A ~A/~A" *svn-log-command*
		      (if (member :moss.exe *features*) *svn-repo-file-url* *svn-repo-http-url*)
		      (substitute #\/ #\\ filename)))
	 (status nil)
	 (result 
	  (with-output-to-string (*standard-output*) 
	    (setf status
		  (sys:call-system-showing-output cmd :wait t :show-cmd nil :prefix "")))))    
    (cond ((zerop status) (xmlp:document-parser result))
	  (t (warn "svn reports: ~A" result)
	     (tbnl:log-message :info result) 
	     nil))))

(defun get-rep-file ()
  "Create and return the requested revision of a file (creates it in *temp-file-dir*)"
  (let* ((file-front (string (gensym)))
	 (original-file  (car (last (split (get-parameter "file") #\/))))
	 (extension (car (last (split original-file #\.))))
	 (file-name (format nil "~A~A.~A" *temp-file-dir*
		      file-front
		      extension))
	 (cmd (format nil "~A ~A ~A/~A ~A" *svn-get-file-command*
		      (get-parameter "rev")
		      (if (member :moss.exe *features*) *svn-repo-file-url* *svn-repo-http-url*)
		      (get-parameter "file")
		      file-name))
	 (path-name (merge-pathnames 
		     (make-pathname :name file-front :type extension)
		     *temp-file-dir*)))
    (with-output-to-string (*standard-output*)     
      (sys:call-system-showing-output cmd :wait t :show-cmd nil :prefix ""))
    (handle-static-file path-name (concatenate 'string "application/" extension))))

(defun repository-homepage ()
  "Report on what is in the repository."
  (let ((*package* (find-package :views)))
    (populate-db-from-svn-info)
    (tbnl:log-message :info "Output from trie-db svn:~%~A"
		      (with-output-to-string (s) (with-trie-db (:svn) (show-db :stream s))))
    (app-page-wrapper (:menu (sidebox-menu '(:root :repository)))
      (:h1 "NIST MOSS File Repository") 
      "This repository contains the current version of documents developed as part of the
     MOSS Proof-of-Concept exercise, including (now) the MOSS Data Matrix, (and soon)
     the ISO 20625-based message implementation guides and sample messages.
     <p/>The files in this repository are draft documents. They should not be cited as publications."
      (:h2 "Content")
      (setf *svn-irow* 0)
      (:table :border 0 :cellpadding 2 :cellspacing 0
	      (str (svn-column-headings))
	      (str (svn-file-listing-rows))))))

(defun svn-column-headings ()
  "Generate the directory listing column table column headings."
  (let ((stream (make-string-output-stream)))
    (with-html-output (stream)
      (:tr
       (:td (:strong "Path"))
       (:td (:strong "Description of Modification"))
       (:td (:strong "Author"))
       (:td (:strong "Time of Commit (GMT)"))))
    (get-output-stream-string stream)))

(defun svn-column-headings-single ()
  "Generate the file history table column headings."
  (let ((stream (make-string-output-stream)))
    (with-html-output (stream)
      (:tr
       (:td (:strong "Revision&nbsp;"))
       (:td (:strong "Description of Modification"))
       (:td (:strong "Author"))
       (:td (:strong "Time of Commit (GMT)"))))
    (get-output-stream-string stream)))

(defun svn-file-listing-rows ()
  "Generates header  for one Current/Future State Matrix (for ACTOR)."
  (with-trie-db (:svn)
    (let ((top-dirs 
	   (sort 
	    (remove-duplicates 
	     (remove-if 
	      #'(lambda (x) (or (cdr x) (null x) (equal x '("poc"))))
	      (mapcar #'third (trie-query-all '(entry.directories ?ignore ?dirs))))
	     :test #'equal)
	    #'string< :key #'car))
	  (stream (make-string-output-stream)))
      (mapcar #'(lambda (d) (svn-dir2html d stream)) top-dirs)
      (get-output-stream-string stream))))

(defun svn-dir2html (dir stream)
  "Call to print the directory and call itself on subdirectories."
  ;; Note, remove this if you ever use "branches" or "tags".
  (unless (member dir '(("branches") ("tags") ("trunk")) :test #'equal)
    (svn-dir-content2html dir stream))
  (mapcar #'(lambda (d) (svn-dir2html d stream))
	  (svn-subdirs dir)))

;;; POD Investigate why (trie-query-all '(entry.directories ?ignore ("trunk" ?x))) doesn't work.
(defun svn-subdirs (dir)
  "Return the subdirectories of DIR, a list of directory components (strings)."
  (let ((len (1+ (length dir))))
    (sort 
     (remove-duplicates 
      (remove-if-not #'(lambda (d) (and (= (length d) len) (equal (butlast d) dir)))
		     (mapcar #'third (trie-query-all '(entry.directories ?ignore ?dir-list))))
      :test #'equal)
     #'string< 
     :key #'last1)))

(defun svn-dir-content2html (dir stream)
  "Write report lines for a directory DIR at depth DEPTH."
  (let ((depth (1- (length dir)))
	(spaces ""))
    (dotimes (n depth spaces) (strcat* spaces "&nbsp;&nbsp;&nbsp;"))
    (format stream "<tr>")
    (svn-de stream "~A~A/" spaces (last1 dir))
    (svn-de stream "&nbsp;") (svn-de stream "&nbsp;") (svn-de stream "&nbsp;") (svn-de stream "&nbsp;")
    (format stream "</tr>")
    (incf *svn-irow*)
    (when-bind (files (lt-query (?file ?entry)
				`(and 
				  (entry.directories ?entry ,dir)
				  (entry.file ?entry ?file))))
      (flet ((f-less (file1 file2) (string< (car file1) (car file2))))
	(sort files #'f-less))
      (loop for (file entry) in files do 
	   (format stream "<tr>")
	   (svn-de stream "~A~A~A" spaces spaces (svn-file-url dir file)) ; file-name
	   (svn-de stream "&nbsp;'~A'&nbsp;" 
		    (caar (lt-query (?msg) `(and (entry.revision ,entry ?rev)
						 (entry.msg ,entry ?rev ?msg)))))
	   (svn-de stream "&nbsp;~A&nbsp;"      
		    (third (trie-query `(entry.author ,entry ?auth)))) ; author
	   (svn-de stream "&nbsp;~A" 
		    (substitute #\Space #\T
				(third (trie-query `(entry.date ,entry ?date)))))
	   (svn-de stream "<a href='/moss/repository/file-history?id=~{~A/~}~A'>H</a>&nbsp;" dir file)
	   (format stream "</tr>")
	   (incf *svn-irow*)))))

;;; POD Note that in the past I've had difficulty getting the bgcolor on the row as a whole.
(defun svn-de (stream format-string &rest args)
  "Print a TD with or without background depending on even/odd row."
  (let ((str (apply #'format nil format-string args)))
    (if (evenp *svn-irow*)
	(format stream "<td>~A</td>" str)
	(format stream "<td bgcolor='#FDFDD8'>~A</td>" str))))

;;; This one should always use *svn-repo-http-url*, never *svn-repo-file-url*.
(defun svn-file-url (dirs file)
  "Return anchored text to the file provide in the repository."
  (format nil "<a href='~A/~{~A/~}~A'>~A</a>" *svn-repo-http-url* dirs file file))

;;;===================================================
;;; x2text, just for screwing around. 
;;;===================================================
#+nil
(defun tryme ()
  (ensure-trie-db :svn) ; this does clear-tries too. 
  (with-trie-db (:svn)
    (parse-svn-info :info (car (xqdm:children (svn-info-xml))))
    (db2text)))

#+nil
(defun db2text (&optional (s *standard-output*))
  "Write a report of repository content to stream S."
  (let ((dirs 
	 (remove-duplicates
	  (mapcar #'third (trie-query-all '(entry.directories ?ignore ?dirs)))
	  :test #'equal)))
    (loop for depth from 1 to 20
	  for dirs-at-depth = (sort (remove-if-not #'(lambda (d) (= depth (length d))) dirs)
				    #'string< :key #'car)
          do (loop for dir in dirs-at-depth do (dir2text dir depth s)))))

#+nil
(defun dir2text (dir depth stream &aux (spaces ""))
  "Write report lines for a director DIR at depth DEPTH."
  (dotimes (n depth spaces) (strcat* spaces "  "))
  (format stream "~%~A~A/" spaces (last1 dir))
  (when-bind (files (lt-query (?file ?entry)
			      `(and 
				(entry.directories ?entry ,dir)
				(entry.file ?entry ?file))))
    (loop for (file entry) in files do 
	  (format stream "~%~A~A~A" spaces spaces file)
	  (entry2text entry stream))))

#+nil
(defun entry2text (entry stream)
  "Write a report line (content only) for the ENTRY."
  (let ((msg (caar (lt-query (?msg)
			     `(and (entry.revision ,entry ?rev)
			       (entry.msg ,entry ?rev ?msg))))))
			      
    (format stream " -- '~A'   author: ~A   date: ~A" 
	    msg 
	    (third (trie-query `(entry.author ,entry ?auth)))
	    (third (trie-query `(entry.date ,entry ?date))))))
      

#|
============> svn log --xml -rHEAD file:///local/moss-repo/trunk/migs/mig.txt
<?xml version="1.0" encoding="utf-8"?>
<log>
<logentry
   revision="4">
<author>pdenno</author>
<date>2007-11-17T12:27:44.491168Z</date>
<msg>Tweaked mig.txt</msg>
</logentry>
</log>


=============> svn info -R --xml -rHEAD
<?xml version="1.0" encoding="utf-8"?>
<info>
<entry
   kind="dir"
   path="poc"
   revision="1">
<url>http://syseng.nist.gov/repo/poc</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="dir"
   path="trunk"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/trunk</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="dir"
   path="trunk/migs"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/trunk/migs</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="dir"
   path="trunk/docs"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/trunk/docs</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="dir"
   path="trunk/data-matrix"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/trunk/data-matrix</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="file"
   path="trunk/data-matrix/data-matrix.xls"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/trunk/data-matrix/data-matrix.xls</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="dir"
   path="branches"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/branches</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
<entry
   kind="dir"
   path="tags"
   revision="1">
<url>http://syseng.nist.gov/repo/poc/tags</url>
<repository>
<root>http://syseng.nist.gov/repo/poc</root>
<uuid>b19672f7-f740-0410-a43d-e671a1da8c8a</uuid>
</repository>
<commit
   revision="1">
<author>pdenno</author>
<date>2007-12-11T00:41:43.208975Z</date>
</commit>
</entry>
</info>

|#