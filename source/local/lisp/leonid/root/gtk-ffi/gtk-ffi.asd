
(in-package "CL-USER")
;;;---------------------
;;; Two steps:
;;;---------------------

(defvar *gtk-lib-path* nil)

;;; Step 1 -- If you are not using Linux nor BSD and the GTK libs are not 
;;;           in the places specified below, adjust these.

;;; Specify for Lispworks (definitely), other maybe.
#+macosx(setf *gtk-lib-path* "/sw/lib/")
#+(or win32 mswindows)(setf *gtk-lib-path* "E:/GTK/bin/")
;#-(or macosx win32 mswindows)(setf *gtk-lib-path* "/usr/lib/") 
#-(or macosx win32 mswindows)(setf *gtk-lib-path* "/opt/gnome/lib/")  ; For my SuSE machine

;;; Step 2 -- If you built or downloaded the libcellsgtk library, uncomment the next line.
(pushnew :libcellsgtk *features*)

(asdf:defsystem :gtk-ffi
  :name "gtk-ffi"
  :depends-on (:cells :cffi :cffi-uffi-compat)
  :components
  ((:file "ffx") ; Novikov Leonid's compatibility stuff from hello-c
   (:file "gtk-ffi" :depends-on ("ffx"))
   (:file "gtk-core" :depends-on ("gtk-ffi"))
   (:file "gtk-other" :depends-on ("gtk-ffi"))
   (:file "gtk-button" :depends-on ("gtk-ffi"))
   (:file "gtk-tool" :depends-on ("gtk-ffi"))
   (:file "gtk-menu" :depends-on ("gtk-ffi"))
   (:file "gtk-list-tree" :depends-on ("gtk-ffi"))
   (:file "gtk-utilities" :depends-on ("gtk-core" "gtk-other"))))
