(in-package "USER")


;;; Here is a simpler one that doesn't work.
(defun tryme (index)
  (labels ((vi7 (index)
             (when (< index 3) (vi7 (1+ index))))
           (v1 (index)
             (if (< index 3)
               (vi7 4)
               (return-from tryme nil))))
    (v1 index)))


(defun tryme (index)
  (labels ((vi7 (index)
             (when (< index 3)
               (format t "~% vi7 index = ~A" index)
               (funcall (identity (function vi7)) (1+ index))))
           (v1 (index)
             (if (< index 3)
               (funcall (identity (function vi7)) -3)
               (progn
                 (format t "~% v1 index = ~A" index)
                 (return-from tryme nil)))))
    (v1 index)))


(compile (defun tryme (index)
           (labels ((vi7 (index)
                      (when (< index 3)
                        (format t "~% vi7 index = ~A" index)
                        (funcall (symbol-function 'vi7) (1+ index))))
                    (v1 (index)
                      (if (< index 3)
                        (funcall (symbol-function 'vi7) -3)
                        (progn
                          (format t "~% v1 index = ~A" index)
                          (return-from tryme nil)))))
             (when nil (progn (vi7) (v1)))
             (v1 index))))





;;; This one doesn't work.
(defun tryme (index)
  (labels ((fail ()
             (return-from tryme nil))
           (vi7 (index)
             (when (< index 8) (vi7 (1+ index))))
           (v3 () (fail))
           (v1 (index)
             (if (< index 3)
               (vi7 (1+ index))
               (v3)))
           (v26 (index) 
             (v3)))
    (declare (inline fail v3 v1 v26))
    (v1 index))))


;;; This one does work. 
#|
(defun tryme (index)
  (labels ((fail ()
             (return-from tryme nil))
           (vi7 (index)
             (when (< index 8) (vi7 (1+ index))))
           (v3 () (fail))
           (v1 (index)
             (if (< index 3)
               (vi7 (1+ index))
               (v3))))
    (declare (inline fail v3 v1))
    (v1 index)))
|#



