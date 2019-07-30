;;;; http://nostdal.org/cl-cairo/ ;;;;

(in-package :cairo)


(let ((test-file (concatenate 'string (directory-namestring (user-homedir-pathname))
                              "cl-cairo-test.png")))
  (defun test ()
    (let* ((width 500d0) (height 500d0)
	   (surface (image-surface-create :argb32 500 500))
	   (+cr+ (create surface)))
      
      ;; clear image-buffer
      (rectangle 0d0 0d0 width height)
      (set-source-rgb 0.5d0 0.5d0 0.8d0)
      (format t "I will now fill this area, (fill-extents) -> ~A~%" 
	      (multiple-value-list (fill-extents)))
      (fill)
      
      ;; draw something
      (set-source-rgb 1d0 0d0 0d0)
      (arc 250d0 250d0 50d0 (deg-to-rad 45) (deg-to-rad 180))
      (format t "(get-current-point) -> ~A~%" (multiple-value-list (get-current-point)))
      (stroke)
      
      ;; write to file, and close down
      (surface-write-to-png surface test-file)
      (destroy)
      (surface-destroy surface)))
  (export 'test))
