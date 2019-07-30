;; -*- lisp-version: "6.2 [Windows] (May 12, 2004 22:13)"; common-graphics: "1.389.2.105.2.14"; -*-

(in-package :common-graphics-user)

(defpackage :cells (:export))

(define-project :name :cells
  :application-type (intern "Standard EXE" (find-package :keyword))
  :modules (list (make-instance 'module :name "defpackage.lisp")
                 (make-instance 'module :name "cells.lisp")
                 (make-instance 'module :name "cell-types.lisp")
                 (make-instance 'module :name "integrity.lisp")
                 (make-instance 'module :name "constructors.lisp")
                 (make-instance 'module :name "initialize.lisp")
                 (make-instance 'module :name "md-slot-value.lisp")
                 (make-instance 'module :name "slot-utilities.lisp")
                 (make-instance 'module :name "optimization.lisp")
                 (make-instance 'module :name "link.lisp")
                 (make-instance 'module :name "propagate.lisp")
                 (make-instance 'module :name "synapse.lisp")
                 (make-instance 'module :name "synapse-types.lisp")
                 (make-instance 'module :name "model-object.lisp")
                 (make-instance 'module :name "defmodel.lisp")
                 (make-instance 'module :name "md-utilities.lisp")
                 (make-instance 'module :name "family.lisp")
                 (make-instance 'module :name "fm-utilities.lisp")
                 (make-instance 'module :name "family-values.lisp")
                 (make-instance 'module :name "test.lisp"))
  :projects (list (make-instance 'project-module :name
                                 "../utils-kt/utils-kt"))
  :libraries nil
  :distributed-files nil
  :project-package-name :cells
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
  :on-initialization 'cells::cv-test
  :on-restart 'do-default-restart)

;; End of Project Definition
