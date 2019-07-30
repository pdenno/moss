

;;; Purpose: Read the MOSS BP spreadsheet into tries. This data is used to 
;;; populate the current / future state matrix view

(in-package :readers)

(defvar *edifact-msg-backup*
  '(IFTMCS IFCSUM CODECO IFTMAN CUSRES INVOIC IFTMBF DELFOR IFTMBC RECADV IFTMIN 
    DELJIT CUSDEC COARRI IFTSTA DESADV CUSCAR)
  "Used in cases that edi-reader has not been run (in which case can't find these).")

(defun read-moss-bp (&key (pathname #P"moss:data;moss-bp.csv") (show nil))
  "Read the MOSS BP spreadsheet data into tries."
  (when show (clear-tries))
  (let (actor)
    (flet ((bp-assert (action state items row)
	     (loop for item in items do (trie-add (list 'bp-action action actor state item row)))))
      (with-open-file (csv pathname :direction :input)
	(loop for line = (read-line csv nil :eof) for row = 0
	      until (eql line :eof)
	      unless (char= (char line 0) #\|) do 
	      (setf actor (bp-key2actor (intern (car (split line #\|)))))
	      (trie-add `(bp-actor ,actor))
	      (loop for line = (read-line csv nil :eof) with peek-char do
		    (dbind (ignore1 c-receives-edi c-creates-edi c-receives-paper c-creates-paper
				   f-receives-edi f-creates-edi f-receives-paper f-creates-paper 
				   &optional f-creates-track &rest ignore2)
		      (declare (ignore ignore1 ignore2))
		      (mapcar #'bp-normalize (split line #\|))
		      (when (or c-receives-edi c-creates-edi c-receives-paper c-creates-paper
				f-receives-edi f-creates-edi f-receives-paper f-creates-paper 
				f-creates-track) (incf row))
		      (when c-receives-edi   (bp-assert 'bp-receives-edi 'bp-current c-receives-edi row))
		      (when c-creates-edi    (bp-assert 'bp-creates-edi 'bp-current c-creates-edi row))
		      (when c-receives-paper (bp-assert 'bp-receives-paper 'bp-current c-receives-paper row))
		      (when c-creates-paper  (bp-assert 'bp-creates-paper 'bp-current c-creates-paper row))
		      (when c-receives-edi   (bp-assert 'bp-receives-edi 'bp-current c-receives-edi row))
                      (when c-creates-edi    (bp-assert 'bp-creates-edi 'bp-current c-creates-edi row))
		      (when f-receives-edi   (bp-assert 'bp-receives-edi 'bp-future f-receives-edi row))
		      (when f-creates-edi    (bp-assert 'bp-creates-edi 'bp-future f-creates-edi row))
		      (when f-receives-paper (bp-assert 'bp-receives-paper 'bp-future f-receives-paper row))
		      (when f-creates-paper  (bp-assert 'bp-creates-paper 'bp-future f-creates-paper row))
		      (when f-creates-track  (bp-assert 'bp-creates-track 'bp-future f-creates-track row)))
		    (setf peek-char (peek-char nil csv nil :eof))
		    when (eql :eof peek-char) do (return-from read-moss-bp nil)
		    unless (eql #\| peek-char) do (return nil))))))
  (when show (show-db)))

(defvar *bp-actor-data*
  '((su    bp-supplier 1) 
    (3pl   bp-3pl 2) 
    (ifc   bp-inland-foreign-carrier 3) 
    (ff    bp-freight-forwarder 4)
    (cc    bp-consolidation-center 5) 
    (ec    bp-export-customs 6) 
    (pod   bp-port-of-departure 7)
    (ocd   bp-ocean-carrier-departure 8) 
    (oca   bp-ocean-carrier-arrival 9) 
    (imc   bp-import-customs 10)
    (poa   bp-port-of-arrival 11) 
    (tc    bp-transit-carrier 12) 
    (cb/sp bp-customs-broker/service-provider 13)
    (dc    bp-deconsolidation-center 14) 
    (ic    bp-inland-carrier 15) 
    (dc    bp-deconsolidation-center 16))
  "Assoc list (not dotted) recording translation and ordering")

(defun bp-key2actor (key)
  "KEY is one of the abbreviations of actor names in Mike's .xls"
  (second (assoc key *bp-actor-data*)))

(defun bp-actor-order (actor)
  "Return the ordering number for a argument ACTOR (e.g. bp-supplier)."
  (third (find actor *bp-actor-data* :key #'second)))

(defun bp-normalize (str) 
  "Returns a list decompsing STR:  When null string return nil. 
   When / return list of things. When an item read is a number,
   convert it to x12-<number>"
  (let ((str (string-trim '(#\Space) str))
	(edifact-msgs (or (mapcar #'second (trie-query-all `(edifact-msg ?x)))
			  *edifact-msg-backup*)))
    (unless (zerop (length str))
      (let ((items (split str #\/)))
	(loop for item in items 
	      for num? = (read-from-string item) with x12-doc
	      if (numberp num?)
	      collect (setf x12-doc (intern (format nil "X12-~A" num?)))
	      and do (trie-add `(x12-document ,x12-doc))
	      else collect 
	      (or
	       (find item edifact-msgs :key #'string :test #'string-equal)
	       item))))))
			  
	       
