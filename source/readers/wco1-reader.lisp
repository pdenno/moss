
(in-package :cl-user)

(defpackage :readers
  (:use :cl :pod-utils :trie))

(in-package :readers)

(defun tryme ()
  (flet ((mandate2key (str)
           (let ((s (string-trim '(#\Space #\") str)))
	     (cond ((zerop (length s)) :not-required)
		   ((or (eql #\C (char s 0)) (eql #\c (char s 0))) :core)
		   ((or (eql #\O (char s 0)) (eql #\o (char s 0))) :optional))))
	 (trim (s) (string-trim '(#\Space #\") s)))
    (flet ((2number (s) (unless (zerop (length s)) (read-from-string (trim s))))
	   (2category (s) 
	     (case (kintern (string-upcase (trim s)))
	       (:a :commodity/shipment-identifiers)
	       (:b :duty/tax-calculation)
	       (:c :general)
	       (:d :country/place/origin)
	       (:e :persons/parties)
	       (:f :transportation)
	       (:g :value/commercial-transaction))))
      (setf (trie:current-trie-db) :wco-cdm)
      (trie:clear-tries) ; POD might need to fix reslist function for multi-DB
      (with-open-file (csv #P"moss:data;wco-2.csv" :direction :input)
	 (loop for line = (read-line csv nil :eof) for id from 1 
	       until (eql line :eof) do
	       (dbind (section utded name desc im1 im12 im22 ex1 ex12 ex22 cri cre &optional code remarks &rest ignore) 
		 (split line #\|) (declare (ignore ignore))
		 (trie-add `(wco-cdm1-data-element ,id))
		 (trie-add `(wco-cdm1-de.domain-category ,id ,(2category section)))
		 (trie-add `(wco-cdm1-de.utded-code ,id ,(2number utded)))
		 (trie-add `(wco-cdm1-de.element-name ,id ,(trim name)))
		 (trie-add `(wco-cdm1-de.element-description ,id ,(trim desc)))
		 (trie-add `(wco-cdm1-de.im1-mandate ,id ,(mandate2key im1)))
		 (trie-add `(wco-cdm1-de.im12-mandate ,id ,(mandate2key im12)))
		 (trie-add `(wco-cdm1-de.im22-mandate ,id ,(mandate2key im22)))
		 (trie-add `(wco-cdm1-de.ex1-mandate ,id ,(mandate2key ex1)))
		 (trie-add `(wco-cdm1-de.ex12-mandate ,id ,(mandate2key ex12)))
		 (trie-add `(wco-cdm1-de.ex22-mandate ,id ,(mandate2key ex22)))
		 (trie-add `(wco-cdm1-de.cri-mandate ,id ,(mandate2key cri)))
		 (trie-add `(wco-cdm1-de.cre-mandate ,id ,(mandate2key cre)))
		 (when code (trie-add `(wco-cdm1-de.code-standard ,id ,(trim code))))
		 (when remarks 
		   (let ((remarks (trim remarks)))
		     (unless (zerop (length remarks)))
		     (trie-add `(wco-cdm1-de.remarks ,id ,(trim remarks))))))))))
  (show-db))
	  