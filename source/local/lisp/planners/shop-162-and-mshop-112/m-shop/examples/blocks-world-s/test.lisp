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
;;;   to the directory "test.lisp" is in, and to load M-SHOP from
;;;   two directories up.

#+mcl
(progn
  (setq *default-pathname-defaults* (choose-file-default-directory))
  (load ":::m-shop"))

#+allegro
(load "../../m-shop")

(load "block")               ;; load the domain representation
(load "bb-problems")
(load "bw_ran_problems.5.lisp")
(load "bw_ran_problems.10.lisp")
(load "bw_ran_problems.15.lisp")
(load "bw_ran_problems.20.lisp")
(load "bw_ran_problems.25.lisp")
(load "bw_ran_problems.30.lisp")
(load "bw_ran_problems.35.lisp")
(load "bw_ran_problems.40.lisp")
(load "bw_ran_problems.45.lisp")
(load "bw_ran_problems.50.lisp")
(load "bw_ran_problems.55.lisp")
(load "bw_ran_problems.60.lisp")
(load "bw_ran_problems.65.lisp")
(load "bw_ran_problems.70.lisp")
(load "bw_ran_problems.75.lisp")
(load "bw_ran_problems.80.lisp")
(load "bw_ran_problems.85.lisp")
(load "bw_ran_problems.90.lisp")
(load "bw_ran_problems.95.lisp")
(load "bw_ran_problems.100.lisp")
(exit)




