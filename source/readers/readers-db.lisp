

;;; Purpose: Call top-level read functions and create database files. 
;;;          This need not be loaded in production code. 
;;;
;;; Date: 2008-08-06

(in-package :readers)

(defun read-edifact-database (&key write-p)
  "Read things that populate the :edi trie-db."
  (system-clear-memoized-fns)
  (ensure-trie-db :edifact)
  (with-trie-db (:edifact)
    (let ((*package* (find-package :readers)))
      (format t "~%Reading EDIFACT data...")
      (read-edifact)      
      (format t "~%Reading UNTDED data...")
      (read-untded :show nil))
    (when write-p
      (with-open-file (db #P"moss:readers;edifact-db.lisp" 
			  :direction :output :if-exists :supersede)
	(write-db :stream db)))))

#+nil
(defun read-x12-database (&key write-p)
  "Read things that populate the :x12 trie-db."
  (error "Are you sure you want to do this. X12 data was hand-crafted.")
  (with-trie-db (:x12)
    (let ((*package* (find-package :readers)))
      (read-x12)      
      (when write-p
	(with-open-file (db #P"moss:readers;x12-db.lisp" 
			    :direction :output :if-exists :supersede)
	  (write-db :stream db))))))

(defun read-bp-database (&key write-p)
  "Read business process data from Mike's spreadsheet. Write a DB if write-p = T."
  (system-clear-memoized-fns)
  (ensure-trie-db :bp)
  (with-trie-db (:bp)
    (let ((*package* (find-package :readers)))
      (format t "~%Reading MOSS BP...")
      (read-moss-bp)
      (when write-p
	(with-open-file (db #P"moss:readers;bp-db.lisp" 
			    :direction :output :if-exists :supersede)
	  (write-db :stream db))))))

(defun read-transport-database (&key write-p)
  "Read CEFACT Rec 24 transport status codes. Write a DB if write-p = T."
  (system-clear-memoized-fns)
  (ensure-trie-db :transport)
  (with-trie-db (:transport)
    (let ((*package* (find-package :readers)))
      (format t "~%Reading transport status codes...")
      (read-status-codes))
      (when write-p
	(with-open-file (db #P"moss:readers;transport-db.lisp" 
			    :direction :output :if-exists :supersede)
	  (write-db :stream db)))))

(defun read-wco-database (&key write-p)
  "Read WCO data. Write a DB if write-p = T."
  (system-clear-memoized-fns)
  (ensure-trie-db :wco)
  (with-trie-db (:wco)
    (let ((*package* (find-package :readers)))
      (format t "~%Reading WCO data...")
      (read-wco :show nil)
      (format t "~%Reading WCO MOSS comments...")
      (read-wco-moss-comments)
      (when write-p
	(with-open-file (db #P"moss:readers;wco-db.lisp" 
			    :direction :output :if-exists :supersede)
	  (write-db :stream db))))))



