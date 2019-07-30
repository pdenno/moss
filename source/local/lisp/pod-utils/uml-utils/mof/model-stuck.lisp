
(in-package :mofi)

;;; Why o why???

(defmethod load-model ((m compiled-model) &key inherit-from)
  "Do all the classes related stuff."
  (let ((*package* (lisp-package m)))
    (with-slots (preload-path classes-path) m
      (when preload-path (load preload-path)) ;pod8 moved here from the :around method
      (when classes-path 
	(load classes-path) ; little reason to compile it -- no code.
	;; Do this before class-finalize-slots. Needed to make accessors.
	(set-derived-slot-no-fn m)
	;; Sets Model.types Finalize classes.
	(with-slots (types abstract-classes) m
	  (loop for class across types
		do (class-finalize-slots class))
	  (loop for class across types
		do (compute-derived-union-sources class))
	  ;; pod7 can't this go away? Replace with abstract-p on the class?
	  (loop for cname in abstract-classes
		do (setf (abstract-p (find-class cname)) t)))
    (unless (or (eql m +mof+)                    ;; ocl:compile-constraints not yet defined
		(eql m (find-model :name :ocl))) ;; (and no constraints anyway).
      (let ((oclp:*in-scope-models* (list (find-model :name :ocl) m)))
	(loop for class across (types m) 
	      do (ocl:compile-operations class)
	      do (ocl:compile-constraints class))))
    (when inherit-from
      (loop for im-name in inherit-from
	    for im = (find-model :name im-name) 
	    with ivec = (inherited-types m) 
	    with pkg = (lisp-package m) do
	    (loop for ty across (types im) do
		  (vector-push-extend ty ivec)
		  (loop for slot in (closer-mop:class-direct-slots ty) do
			(import (car (closer-mop::slot-definition-readers slot)) pkg)))))
    m))))

#|
(defmethod load-model ((m compiled-model))
  "Do all the classes related stuff."
  (let ((*package* (lisp-package m)))
    (with-slots (preload-path classes-path) m
      (when preload-path (load preload-path)) ;pod8 moved here from the :around method
      (when classes-path 
	(load classes-path) ; little reason to compile it -- no code.
	;; Do this before class-finalize-slots. Needed to make accessors.
	(set-derived-slot-no-fn m)
	;; Sets Model.types Finalize classes.
	(with-slots (types abstract-classes) m
	  (loop for class across types
		do (class-finalize-slots class))
	  (loop for class across types
		do (compute-derived-union-sources class))
	  ;; pod7 can't this go away? Replace with abstract-p on the class?
	  (loop for cname in abstract-classes
		do (setf (abstract-p (find-class cname)) t)))
    (unless (or (eql m +mof+)                    ;; ocl:compile-constraints not yet defined
		(eql m (find-model :name :ocl))) ;; (and no constraints anyway).
      (let ((oclp:*in-scope-models* (list (find-model :name :ocl) m)))
	(loop for class across (types m) 
	      do (ocl:compile-operations class)
	      do (ocl:compile-constraints class))))
    m))))
|#
