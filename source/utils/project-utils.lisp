
(in-package :pod-utils)

#+lispworks
(defmacro big-stack ((&key (name (format nil "Big Stack ~A" (string (gensym))))) &body body)
  "Runs the body in a big stack process, waiting for completion."
  (with-gensyms (pname result)
    `(with-stack-size (256000) ; LW default is only 16000!
       (let ((,pname ,name)
             (,result nil))
         (mp:process-run-function 
          ,pname
	  ()
          (let ((sout *standard-output*)
                (eout *error-output*))
            #'(lambda () 
                (let ((*standard-output* sout)
                      (*error-output* eout))
                  (setf ,result (progn ,@body))))))
         (mp:process-wait
          (format nil "Waiting for ~A" ,pname)
          #'(lambda () (not (find ,pname (mp:list-all-processes) :key #'mp:process-name :test #'string=))))
         ,result))))

#+sbcl
(defmacro big-stack ((&key (name (format nil "Big Stack ~A" (string (gensym))))) &body body)
  `(progn ,@body))


(defvar *moss-scanners* (make-hash-table :test 'equal))
(defun moss-scanner (string)
  "Create or return a scanner -- a memoizer, really"
  (or (gethash string *moss-scanners*)
      (setf (gethash string *moss-scanners*)
	    (cl-ppcre:create-scanner string))))

(declaim (inline moss-scan))
(defun moss-scan (regexp string)
  (cl-ppcre:scan (moss-scanner regexp) string))

(declaim (inline moss-scan-to-strings))
(defun moss-scan-to-strings (regexp string)
  (mvb (success regs) (cl-ppcre:scan-to-strings (moss-scanner regexp) string)
       (when success regs)))

(defmacro vbind ((&rest args) execute &body body)
  (with-gensyms (vec)
    `(let ((,vec ,execute))
       (let ,(loop for arg in args 
		   for i from 0
		   collect `(,arg (and ,vec (svref ,vec ,i))))
	 ,@body))))

(defmacro trim (str)
  `(string-trim '(#\Space) ,str))

(defun scan-text-type1 (var start stop eof-warn)
  "Contributes to macro scan-text"
  ;(let ((result (gensym "RESULT")) (found-stop (gensym "FOUND-STOP")))
  `(let ((result "") (found-stop nil) (found-start nil))
     (declare (ignorable found-start))
      (loop until ,(if (stringp stop) 
		       `(or (eql line :eof) 
			    (and found-start (moss-scan ,stop line)))
		     `(eql line :eof))
	    when (moss-scan ,start line) do
	    (setf found-start t)
	    (setf result (trim (svref (moss-scan-to-strings ,(strcat start "(.*)") line) 0)))
	    (loop until (or (eql :eof (setf line (read-line stream nil :eof)))
			    ,(when (stringp stop) ; NB not keeping any text on stop line.
			       `(setf found-stop (moss-scan ,stop line)))) do 
		  (setf result (strcat result " " (trim line))))
	    do (unless found-stop (setf line (read-line stream nil :eof)))
	    when found-stop do (return nil)
	    finally ,(if eof-warn 
			 `(unless found-stop (warn ,(format nil "EOF before pattern ~A" stop)))
		       '(return nil)))
      (setf ,var result)))

(defun scan-text-type2 (vars pattern warn-eof)
  "Contributes to macro scan-text"
  (let ((gvars (mapcar #'(lambda (x) (gensym (string x))) vars)))
  `(loop with result = nil
	 until (or (eql line :eof)
		   (setf result (moss-scan-to-strings ,pattern line)))
	 do (setf line (read-line stream nil :eof))
	 finally
	 (progn
	   ,(when warn-eof
	    `(when (eql line :eof)
	       (warn ,(format nil "EOF before pattern ~A" pattern))))
	   (unless (eql line :eof)
	     (vbind ,gvars result
		    ,@(mapcar #'(lambda (v g) `(setf ,v ,g)) vars gvars)))))))

#| 
  The macro parses multiple lines of text into the patterns. 
  Each pattern corresponds to one or more lines of text. 
   Two forms of use:
    (1)  ((START-PATTERN END-PATTERN) VAR &KEYS)
      This binds everything over multiple lines from START-PATTERN to (but not including) 
      END-PATTERN to VAR. This form of use may read multiple lines. END-PATTERN may be :eof.
    (2)  (PATTERN (VAR1 ... VARn) &KEYS)
      This binds variables VAR1 ... VARn using the 'registers' in PATTERN.
      This form of use only applies to one line, though it might read past many to get there.
  KEYS are
    :eof-warn - If T, warns if nothing matched. 
|#
(defmacro scan-text ((stream &key repeat) patterns &body body)
  ;(with-gensyms (stream vars start stop line)
  `(let (,@(flatten (mapcar #'second patterns)))
     (declare (ignorable ,@(flatten (mapcar #'second patterns)))) ;lispworks bug?
       (let* ((stream ,stream)
	      (line (read-line stream nil :eof)))
	 (loop until (eql line :eof) do
	 ,@(loop for p in patterns 
		 if (stringp (car p)) collect
		 (dbind (pattern vars &key warn-eof) p
			   (scan-text-type2 vars pattern warn-eof))
		  else collect
		  (dbind ((start stop) var &key warn-eof) p
			 (scan-text-type1 var start stop warn-eof)))
	 ,@body
	 ,@(unless repeat `((setf line :eof)))))))

(let (+doc+)
  (defun (setf current-doc) (val) (setf +doc+ val))
  (defun current-doc () +doc+)
)

(defmacro with-document ((doc-form) &body body)
  (with-gensyms (hold)
    `(let (,hold)
       (unwind-protect
	   (progn (setf ,hold (current-doc))
		  (setf (current-doc) ,doc-form)
		  ,@body)
	 (setf (current-doc) ,hold)))))

(defun xml-search-doc (goalp)
  "Depth-first search on (current-doc). Returns nil on :fail."
  (let ((result (depth-first-search (current-doc) goalp #'xqdm:children)))
    (if (eql result :fail) nil result)))

(defconstant +reader-package+ (find-package :readers))

(declaim (inline rintern))
(defun rintern (sym/string)
  "Intern in the reader package"
  (when sym/string
    (if (stringp sym/string)
	(let ((num? (read-from-string sym/string)))
	  (if (numberp num?)
	      num?
	    (intern (string-upcase sym/string) +reader-package+)))
      (intern sym/string +reader-package+))))

(defmacro lt-bind ((&rest vars) query &body body)
  `(dbind ((&optional ,@vars) &rest ignore)
    (or (trie:lt-query ,vars ,query) (list nil))
    (declare (ignore ignore))
    ,@body))

(export '(big-stack moss-scanner moss-scan moss-scan-to-strings vbind scan-text trim
	  current-doc with-document xml-search-doc rintern lt-bind))
