
(in-package :readers)

(defun read-wco (&key (pathname #P"moss:data;wco-cdm-v2.csv") (show nil))
  (labels ((mandate2key (str)
           (let ((s (string-trim '(#\Space #\") str)))
	     (cond ((zerop (length s)) :not-required)
		   ((or (eql #\M (char s 0)) (eql #\m (char s 0))) :mandatory)
		   ((or (eql #\C (char s 0)) (eql #\c (char s 0))) :conditional)
		   ((or (eql #\O (char s 0)) (eql #\o (char s 0))) :optional))))
	 (trim (s) (string-trim '(#\Space #\") s))
	 (2number (s) (unless (zerop (length s)) (read-from-string (trim s))))
	 (parse-classes (id c)
	    (mapcar #'(lambda (c)
			(unless (zerop (length c))
			  (trie-add `(wco-de.class ,id ,(intern (trim c))))))
		    (split c #\Space)))
	 (put-card (predicate id number?)
	    (when-bind (n (2number number?))
	      (trie-add `(,predicate ,id ,n)))))
;      (setf (trie:current-trie-db) :wco-cdm)
;      (trie:clear-tries) ; POD might need to fix reslist function for multi-DB
      (with-open-file (csv pathname :direction :input)
	 (loop for line = (read-line csv nil :eof) with id = nil
	       until (eql line :eof) do
	       (dbind (wco-id name desc classes untded-uid untded-name im1-mand im1-occ 
                       im12-mand im12-occ im22-mand im22-occ ex1-mand ex1-occ ex12-mand 
                       ex12-occ ex22-mand ex22-occ cri-mand cri-occ cre-mand cre-occ 
		       conv-mand conv-occ  trt-mand trt-occ 
		       &optional format code-remarks synonyms &rest ignore) 
		 (split line #\|) (declare (ignore ignore))
		 (setf id (2number wco-id))
		 (trie-add `(wco-data-element ,id))
		 (trie-add `(wco-de.untded-id ,id ,(2number untded-uid)))
		 (trie-add `(wco-de.untded-name ,id ,(trim untded-name)))
		 (trie-add `(wco-de.element-name ,id ,(trim name)))
		 (trie-add `(wco-de.element-description ,id ,(trim desc)))
		 (trie-add `(wco-de.format ,id ,(trim format)))
		 (parse-classes id classes)
		 (trie-add `(wco-de.im1-mandate ,id ,(mandate2key im1-mand)))
		 (trie-add `(wco-de.im12-mandate ,id ,(mandate2key im12-mand)))
		 (trie-add `(wco-de.im22-mandate ,id ,(mandate2key im22-mand)))
		 (trie-add `(wco-de.ex1-mandate ,id ,(mandate2key ex1-mand)))
		 (trie-add `(wco-de.ex12-mandate ,id ,(mandate2key ex12-mand)))
		 (trie-add `(wco-de.ex22-mandate ,id ,(mandate2key ex22-mand)))
		 (trie-add `(wco-de.cri-mandate ,id ,(mandate2key cri-mand)))
		 (trie-add `(wco-de.cre-mandate ,id ,(mandate2key cre-mand)))
		 (trie-add `(wco-de.conv-mandate ,id ,(mandate2key conv-mand)))
		 (trie-add `(wco-de.trt-mandate ,id ,(mandate2key trt-mand)))
		 (put-card 'wco-de.im1-cardinality id im1-occ)
		 (put-card 'wco-de.im12-cardinality id im12-occ)
		 (put-card 'wco-de.im22-cardinality id im22-occ)
		 (put-card 'wco-de.ex1-cardinality id ex1-occ)
		 (put-card 'wco-de.ex12-cardinality id ex12-occ)
		 (put-card 'wco-de.ex22-cardinality id ex22-occ)
		 (put-card 'wco-de.cri-cardinality id cri-occ)
		 (put-card 'wco-de.cre-cardinality id cre-occ)
		 (put-card 'wco-de.conv-cardinality id conv-occ)
		 (put-card 'wco-de.trt-cardinality id trt-occ)
		 (when code-remarks 
		   (let ((remarks (trim code-remarks)))
		     (unless (zerop (length remarks)))
		     (trie-add `(wco-de.code-remarks ,id ,remarks))))
		 (when synonyms
		   (let ((synonyms (trim synonyms)))
		     (unless (zerop (length synonyms)))
		     (trie-add `(wco-de.synonyms ,id ,synonyms))))))))
  (when show (show-db)))


;<a href='wco-item?id=151'>151</a>

(defun read-wco-moss-comments (&key (pathname #P"moss:data;wco-with-moss-comments.csv"))
  "Reads the moss comments file and asserts tries."
  (with-open-file (csv pathname :direction :input)
     (loop for line = (read-line csv nil :eof) with classification = ""
	   until (eql line :eof) do
	   (dbind (wco-id name name-2 &optional (moss-comment "'No MOSS comment'") &rest ignore) (split line #\|)
	     (when ignore (warn "Non-nil ignore = ~A" ignore))
	     (setf wco-id (read-from-string wco-id))
	     (unless (numberp wco-id) (warn "Non-number wco id:~A" wco-id))
	     (unless (or (minusp wco-id) (string= name name-2))
	       (warn "'Non-duplicates' at ~A" wco-id))
	     (if (minusp wco-id)
		 (setf classification (string-trim '(#\Space #\") name))
	       (progn
		 (trie-add `(wco-de.moss-comment ,wco-id ,(string-trim '(#\Space #\") moss-comment)))
		 (trie-add `(wco-de.moss-classification ,wco-id ,classification))))))))



	  

