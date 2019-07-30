

(defpackage edifactp
  (:nicknames :edif)
  (:use cl closer-mop pod trie readers mofi edifact invoic)
  (:shadowing-import-from :closer-mop #:standard-class #:ensure-generic-function
			  #:defgeneric #:standard-generic-function #:defclass #:defmethod)
  (:shadowing-import-from :readers #:content #:nesting #:parent) 
  (:export #:edifact-process-instance 
	   #:edi-no-match-on-tag
	   #:edi-warning
	   #:payload-segments))

	




