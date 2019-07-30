(in-package :cl-user)

#| Step 1: Get ASDF into the game.

 --->  This file isn't used if you are loading the snapshot tarball. <----

   Obviously not necessary if you always have that
   loaded. Note that you will have to adjust the pathname to point to where you
   have ASDF.lisp.

|#

#-asdf

(eval-when (compile load eval)
  (load (merge-pathnames
         (make-pathname :name "./asdf" :type "lisp")
         *load-pathname*)))

;;;; Step 2: Modify config.lisp, then load: 

(load (merge-pathnames
         (make-pathname :name "./config" :type "lisp")
         *load-pathname*))

;;; Step 3: (completely optional) build libcellsgtk.so (see Makefile) and
;;; place it where the other gtk libraries will be found. 

#+mswindows
(warn "MSWindows users: If you want to use libcellsgtk.so see gtk-ffi/Makefile.")

#-mswindows
(let ((libpath (cond ((directory "/usr/lib/libgtk*") "/usr/lib/")
                     ((directory "/opt/gnome/lib/libgtk*") "/opt/gnome/lib/"))))
  (if libpath
    (if (probe-file (concatenate 'string libpath "libcellsgtk.so"))
      (pushnew :libcellsgtk *features*)
      (warn "libcellsgtk.so not found. Just a few capabilities will be unavailable."))
    (error "Cannot find a path containing libgtk")))

;;;; Step 4: Compile and load via ASDF
; these are handy when one is first working up to getting things to build at all
; but the "test-gtk" ASDF has dependencies which will load everything else, so
; you can just execute that.

;(Asdf:operate 'asdf:load-op :utils-kt :force nil)
;(Asdf:operate 'asdf:load-op :cells :force nil)
;(Asdf:operate 'asdf:load-op :hello-c :force nil)
;(Asdf:operate 'asdf:load-op :gtk-ffi :force t)
;(Asdf:operate 'asdf:load-op :cells-gtk :force nil)

(Asdf:operate 'asdf:load-op :test-gtk :force nil)

#+Step-5
(test-gtk::gtk-demo)

