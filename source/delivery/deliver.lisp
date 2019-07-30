
(in-package :cl-user)
#-LispWorks(error "This file is only valid in LispWorks")

;;; To install on syseng:
;;;  0. cd ~/projects/moss/source ; rmfasl ; cd /local/lisp/pod-utils ; rmfasl
;;;  1. cp ~/moss/svn/trunk/data-matrix/pilot/data-matrix.csv  ~/projects/moss/source/data/datamatrix/pilot/
;;;  2  cvs commit -m " new stuff, including data matrix" . 
;;;  3  cd /local/lisp/pod-utils; cvs commit -m " new stuff, including EDI models" . 
;;;  4. Create the .exe as below (a,b,c)
;;;  4. scp moss.exe syseng:/home/pdenno/projects/moss/source/
;;;  5. cvs update syseng ~/project/moss/source
;;;  6. cvs update syseng /local/lisp/pod-utils

;;; To use this file:
;;;  a. cd to source directory
;;;  b.  rmfasl ; so compile-time #-:moss.exe forms not in executable
;;;  c. execute: 
;;;               /local/lib/LispWorks/xml-2008-12-16 -init delivery/deliver

;;;
;;;     - 2006-07-03 : created from expresso/source/platform/deliver.lisp

(load-all-patches)

(pushnew :moss.exe *features*) ; but don't rely on it at compile time....
(load "load")	

(defclass bnfp::vdl-prolog () ()) ; should have been defined in cl-xml

(deliver 'views:moss-start "moss.exe" 1 ; 2008-02-05 was 5!!!
       :interface		    nil
       :multiprocessing		    t
       :keep-lisp-reader            t     ;; I get msg about reading some motif thing!
       :keep-pretty-printer         t     ;; POD: not checked whether necessary.
       :keep-eval		    t     ;; bunch of stuff uses it. (not mine)
       :shake-shake-shake           t     ;; 30MB --> 21MB 
       :keep-package-manipulation   t   ;; T adds 6MB!
       :packages-to-keep '("http://schema.omg.org/spec/UML/2.0"
			   "http://schema.omg.org/spec/XMI/2.1"
			   #|"http://www.omg.org/XMI"|#) ;; POD that's not the correct name.
       :shake-externals             t
       :console                     :input
       :compact                     t
       :keep-debug-mode             :all  ;; Despite the name, seem to need this. w/o: 11MB --> 5MB !
;      :keep-clos :meta-object-slots ;; Saves 10MB! Requires fancy :classes-to-keep-effective-slots below.
       :keep-clos :full-dynamic-definition ;; needed now that using programmatic classes. Ugh! 26MB image!
       :keep-clos-object-printing   t
       :generic-function-collapse   nil
       :structure-packages-to-keep '(:tbnl :mofi)
       :classes-to-keep-effective-slots '(tbnl::request)
       :keep-documentation t
       :never-shake-packages '(:tbnl :mofi :tr)  ; pod7 added mofi;
       :keep-conditions       :all) ;; So that conditions:stack-overflow can be caught. 

(quit)
