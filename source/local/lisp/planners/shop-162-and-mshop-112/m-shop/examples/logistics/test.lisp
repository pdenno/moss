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

(load "logistic-new")
(load "log-problems")
(load "Log_ran_problems.lisp.10")
(load "Log_ran_problems.lisp.15")
(load "Log_ran_problems.lisp.20")
(load "Log_ran_problems.lisp.25")
(load "Log_ran_problems.lisp.30")
(load "Log_ran_problems.lisp.35")
(load "Log_ran_problems.lisp.40")
(load "Log_ran_problems.lisp.45")
(load "Log_ran_problems.lisp.50")
(load "Log_ran_problems.lisp.55")
(load "Log_ran_problems.lisp.60")

