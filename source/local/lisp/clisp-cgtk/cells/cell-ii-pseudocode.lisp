(defun (setf md-slot-value) (new-value self slot-name)
  C = cell mediating this slot, if any
  (if (there is no Cell)
      (error "setting const cell"))

  (when *propagating*
    (defer setf)
    return)
      
  (if (new-value is same as old value)
      (return))

  (setq *time* (get-internal-real-time))

  (c-store-and-propagate c new-value)))))

(defun store-and-propagate (c value)
  (set slot value)

  (
    
  