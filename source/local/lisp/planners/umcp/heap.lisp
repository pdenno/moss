
;;;; File: heap.lisp
;;;;
;;;; Author: Bill Andersen
;;;;
;;;; Created: Saturday February 4,1995 3:02:21 am
;;;;
;;;; Purpose: Heap implementation of priority queues.  This code only
;;;;          works when integer (actually fixnum) sort keys can be
;;;;          computed.
;;;;
;;;; Modification History:
;;;; date      who     modification
;;;; ============================================================
;;;; 02/04/95  Bill    Created

;#+:cltl2
#-:LUCID
(defpackage :heap
  (:use :common-lisp))

;#-:cltl2
;(in-package :heap :use '(:lisp))

(in-package :heap)

(eval-when (:load-toplevel :execute)
  (export '(make-heap heap-insert heap-delete heap-top heap-init heap-map)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;  Heap data structure
;;;

;; parent in pos (floor j 2)
;; children in pos (* j 2) and (1+ (* j 2))

(defstruct (heap (:constructor %mk-heap)
                 (:print-function print-heap))
  array
  (key #'identity)
  (size 0)
  grow-by
  grow-ratio)

(defun print-heap (heap stream depth)
  (declare (ignore depth))
  (format stream "#<heap: ~d items>" (heap-size heap)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;  Interface functions
;;;

(defun make-heap (&key (size 100) (key #'identity) grow-by grow-ratio)
  (%mk-heap
   :size 0
   :array (make-array (1+ size) :adjustable t)
   :key key
   :grow-by (or (and (not grow-ratio) grow-by) size)
   :grow-ratio grow-ratio))

(defun heap-insert (heap v)
  "Inserts value <v> into <heap>."
  (let ((array (heap-array heap)))
    (incf (heap-size heap))
    (when (= (heap-size heap) (length array))
      ;; Time to grow
      (if (heap-grow-ratio heap)
        (adjust-array (heap-array heap) 
                      (ceiling (* (length (heap-array heap))
                                  (heap-grow-ratio heap))))
        (adjust-array (heap-array heap) 
                      (+ (length (heap-array heap))
                         (heap-grow-by heap)))))
    (setf (aref array (heap-size heap)) v)
    (upheap heap)
    v))

(defun heap-delete (heap)
  "Removes (and returns) the topmost value from <heap>."
  (when (plusp (heap-size heap))
    (let* ((array (heap-array heap))
           (elt   (aref array 1)))
      (setf (aref array 1) (aref array (heap-size heap)))
      (decf (heap-size heap))
      (downheap heap)
      elt)))

(defun heap-top (heap)
  "Returns the topmost value from <heap>."
  (when (plusp (heap-size heap))
    (aref (heap-array heap) 1)))

(defun heap-init (heap)
  "Initializes <heap>."
  (dotimes (i (1+ (heap-size heap)))
    (setf (aref (heap-array heap) i) nil))
  (setf (heap-size heap) 0))




(defun heap-map (heap proc)
  "Applies <proc> to each element in <heap>."
  (dotimes (i (heap-size heap))
    (funcall proc (aref (heap-array heap) (1+ i)))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;  Low-level functions
;;;

(defmacro swap (x y)
  (let ((tmp (gensym)))
    `(let ((,tmp ,x))
       (setf ,x ,y)
       (setf ,y ,tmp))))

(defun upheap (heap)
  (declare (optimize (speed 3) (space 0) (safety 0) (debug 0))
           (inline aref funcall))
  (let* ((array   (heap-array heap))
         (key     (heap-key heap))
         (new-pos (heap-size heap))
         (new-elt (aref array new-pos))
         (new-key (funcall key new-elt)))
    (declare (type (array * (*)) array)
             (type (function (t) fixnum) key)
             (fixnum new-pos new-key))
    (loop
      for cmp-pos fixnum = (ash new-pos -1)
      for cmp-key fixnum = (if (zerop cmp-pos) 
                             most-positive-fixnum 
                             (funcall key (aref array cmp-pos)))
      while (<= cmp-key new-key)
      do (progn
           (swap (aref array new-pos) (aref array cmp-pos))
           (setq new-pos cmp-pos)))))

(defun downheap (heap)
  (declare (optimize (speed 3) (space 0) (safety 0) (debug 0))
           (inline aref funcall))
  (let* ((array (heap-array heap))
         (key   (heap-key heap))
         (n     (heap-size heap))
         (n/2   (ash n -1))
         (k     1)
         (v     (aref array 1))
         j)
    (declare (type (array * (*)) array)
             (type (function (t) fixnum) key)
             (fixnum n n/2 j k))
    (loop
      while (<= k n/2)
      do (progn
           (setq j (ash k 1))
           (if (< j n)
             (if (< (funcall key (aref array j))
                    (funcall key (aref array (1+ j))))
               (incf j)))
           (if (>= (funcall key v) (funcall key (aref array j)))
             (return))
           (swap (aref array k) (aref array j))
           (setq k j)))
    (setf (aref array k) v)))


