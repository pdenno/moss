;;; If you're running Macintosh Common Lisp, then we set 
;;;   *default-pathname-defaults* equal to the directory that you
;;;   chose in the "load file" dialog box when you loaded this file.
;;;
;;; If you're running Allegro Common Lisp on a Unix box, then we
;;;   assume you launched Lisp in the current directory, so that
;;;   *default-pathname-defaults* already has the right value.
;;;
;;; If you're running some other Lisp implementation, then you need
;;;   to insert some code here, to set *default-pathname-defaults*
;;;   to the directory "test.lisp" is in, and to load SHOP from
;;;   two directories up.

#+mcl
(progn
  (setq *default-pathname-defaults* (choose-file-default-directory))
  (load ":::shop"))

#+allegro
(load "../../shop")

(setq *gc* nil) 
;;; Tell SHOP not to garbage-collect before each problem.  This speeds
;;; things up tremendously -- SHOP solves the problems in this set so
;;; quickly that garbage-collecting takes much more time than solving
;;; the actual problems.

(load "travel")
(do-problems 'travel)
(do-problems 'travel :which :all)
(do-problems 'travel :which :shallowest)
(do-problems 'travel :which :all-shallowest)
(do-problems 'travel :which :id-first)
(do-problems 'travel :which :id-all)
