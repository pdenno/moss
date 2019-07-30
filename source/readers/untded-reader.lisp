
(in-package :readers)

(defun read-untded (&key (pathname #P"moss:data;untded;untded-2005-detable.csv") (show t))
  (labels ((2number (s) (unless (zerop (length s)) (read-from-string (trim s))))
	   (trim (s) (string-trim '(#\Space #\") s))
	   (trie-add-trim (pred id val)
	     (when (and val
			(setf val (if (stringp val) (trim val) val))
			(not (equal "" val))
			(not (equal "." val)))
	       (trie-add (list pred id val)))))
;    (setf (trie:current-trie-db) :untded)
;    (trie:clear-tries) ; POD might need to fix reslist function for multi-DB
    (with-open-file (csv pathname :direction :input)
      (loop for line = (read-line csv nil :eof) with id = nil
	    until (eql line :eof) do
	    (dbind (change-indicator uid new-name desc repr old-name business-terms 
		    notes &optional bridges &rest ignore) (split line #\|) 
		    (declare (ignore ignore))
		    (setf id (2number uid))
		    (trie-add `(untded-data-element ,id))
		    (trie-add-trim 'untded-data-element.name id new-name)
		    (trie-add-trim 'untded-data-element.desc id desc)
		    (trie-add-trim 'untded-data-element.repr id repr)
		    (trie-add-trim 'untded-data-element.old-name id old-name)
		    (trie-add-trim 'untded-data-element.business-terms id business-terms)
		    (trie-add-trim 'untded-data-element.notes id notes)
		    (trie-add-trim 'untded-data-element.bridges id bridges)
		    (trie-add-trim 'untded-data-element.change-indicator id 
				   (kintern (trim change-indicator))))))
  (when show (show-db))))

 