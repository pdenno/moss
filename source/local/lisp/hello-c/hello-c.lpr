;; -*- lisp-version: "6.2 [Windows] (Sep 3, 2004 12:04)"; common-graphics: "1.389.2.105.2.14"; -*-

(in-package :common-graphics-user)

(defpackage :hello-c (:export))

(define-project :name :hello-c
  :application-type (intern "Standard EXE" (find-package :keyword))
  :modules (list (make-instance 'module :name "package.lisp")
                 (make-instance 'module :name "primitives.lisp")
                 (make-instance 'module :name "objects.lisp")
                 (make-instance 'module :name "aggregates.lisp")
                 (make-instance 'module :name "functions.lisp")
                 (make-instance 'module :name "strings.lisp")
                 (make-instance 'module :name "libraries.lisp")
                 (make-instance 'module :name "os.lisp")
                 (make-instance 'module :name "definers.lisp")
                 (make-instance 'module :name "callbacks.lisp")
                 (make-instance 'module :name "arrays.lisp"))
  :projects nil
  :libraries nil
  :distributed-files nil
  :project-package-name :hello-c
  :main-form nil
  :compilation-unit t
  :verbose nil
  :runtime-modules '(:cg :drag-and-drop :lisp-widget
                     :multi-picture-button :common-control
                     :edit-in-place :outline :grid :group-box
                     :header-control :progress-indicator-control
                     :common-status-bar :tab-control :trackbar-control
                     :up-down-control :dde :mci :carets :hotspots
                     :menu-selection :choose-list :directory-list
                     :color-dialog :find-dialog :font-dialog
                     :string-dialog :yes-no-list-dialog
                     :list-view-control :rich-edit :drawable :ole :www
                     :aclwin302)
  :splash-file-module (make-instance 'build-module :name "")
  :icon-file-module (make-instance 'build-module :name "")
  :include-flags '(:compiler :top-level :local-name-info)
  :build-flags '(:allow-debug :purify)
  :autoload-warning t
  :full-recompile-for-runtime-conditionalizations nil
  :default-command-line-arguments "+cx +t \"Initializing\""
  :old-space-size 256000
  :new-space-size 6144
  :runtime-build-option :standard
  :on-initialization 'default-init-function
  :on-restart 'do-default-restart)

;; End of Project Definition
