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

(load "translog")
(load "p1")
(load "p2")
(load "p3")
(load "p4")
(load "p5")
(load "p6")
(load "p7")
(load "p8")
(load "p9")
(load "p10")

