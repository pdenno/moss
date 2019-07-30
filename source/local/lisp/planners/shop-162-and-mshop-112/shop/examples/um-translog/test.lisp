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

(load "translog")

(load "p1-shop")
(load "p2-shop")
(load "p3-shop")
(load "p4-shop")
(load "p5-shop")
(load "p6-shop")
(load "p7-shop")
(load "p8-shop")
(load "p9-shop")
(load "p10-shop")


