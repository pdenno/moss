;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- search.lisp 
;;; Created by Kutluhan Erol 7/6/95
;;; (highest-task-label-num) added by RT 12/21/96
;;; (search-for-plan) modified by SYW 12/31/96

;;;; Module Search
;;;; This module implements the search on the space of incomplete
;;;; plans. It is written so that different search strategies (BFS,DFS,etc.)
;;;; can be easily incorporated.

; export: search-for-plan(input-tn) clear-domain()
;---------------------------------------------------------------
; import: 
; HEAP:
;   make-heap, heap-insert, heap-delete 
; TASK-NETWORK
;   solution?  
; REFINEMENT
;   refine(tn)

(in-package "UMCP")

(unless (find-package 'opal)(make-package 'opal)) ; Garnet package
(unless (find-package 'gg)(make-package 'gg)); Garnet package

(export '(clear-domain))

;---------------------------------------------------------------

;Operations on OPEN-LIST
; init-open(tn)  pick-open() insert-open(children)

(defvar *number-of-tn-created* 0)
(defvar *open-list* nil)

;---------------------------------------------------------------
;DFS functions

(defun init-open-dfs (tn) 
"initialize open list as a list containing tn only"
    (setf *OPEN-LIST* (list tn)))

(defun pick-open-dfs()
"remove and return an element of the open list"
        (pop *OPEN-LIST*))

(defun insert-open-dfs (CHILDREN)
"Inserts the children into open-list (DFS)"
      (incf *number-of-tn-created* (length CHILDREN))
      (setf *OPEN-LIST* (nconc CHILDREN *OPEN-LIST*)))

;---------------------------------------------------------------

;BFS functions

(defun init-open-bfs (tn) 
"initialize open list as a list containing tn only"
    (setf *OPEN-LIST* (list tn ))
    (setf *END-OF-OPEN-LIST* *OPEN-LIST*))

(defun pick-open-bfs ()
"remove and return an element of the open list"
 (pop *OPEN-LIST*))

(defun insert-open-bfs (children)
"Inserts the children into open-list"
 (incf *number-of-tn-created* (length CHILDREN))
(cond
 ((null *OPEN-LIST*)
  (setf *OPEN-LIST* children)
  (setf *END-OF-OPEN-LIST* (last children)))
 (T
  (rplacd *END-OF-OPEN-LIST* children))))


;---------------------------------------------------------------

; Best-First Search Functions

(use-package :heap)
; A heap is used to implement the open list. 
; Prior to insertion, each task network is evaluated by a user-specified
; heuristic function. The resulting value is stored together with the
; task network. Note that the value is negated prior to insertion, which
; is due to the fact that heap-delete removes the item with maximum value,
; where as we would like to pick the tn with minimun heuristic cost.


;; Slight modification for the computation of the S value. 2/19/98
(defun eval-tn-S-OC (tn)
  "An evaluation function for the best-first search based on [Gerevini and Schubert 1996]."
  (+ (tnet-NumNonPrimitive tn)
     ;; S is the number of steps in the partial plan
     (let ((s 0))
       (dolist (task (tnet-tasklist tn))
         (unless (equal (tasknode-task-symbol task) 'do-nothing)
           (incf s)))
       s)
     ;; OC is the number of open conditions in the partial-plan. 
     (length (tnet-CTBNYR-ord tn))
     (let ((sum 0))
       (dolist (var (tnet-disjoint-list tn))
	 (setq sum (+ (1- (length  var)) sum)))
       sum)))

(defvar *eval-tn-func* #'eval-tn-S-OC)

(defun init-open-bestfs (tn)
  (setf *OPEN-LIST* (make-heap :size 300 :key #'(lambda (x) (car x)  )))
  (heap-insert *OPEN-LIST* (cons (-(funcall *eval-tn-func* tn)) tn)))

(defun pick-open-bestfs ()
  (cdr (heap-delete *OPEN-LIST*)))

(defun insert-open-bestfs (children)
  (incf *number-of-tn-created* (length CHILDREN))
  (dolist (tn children)
    (heap-insert *OPEN-LIST* (cons (- (funcall *eval-tn-func* tn)) tn))))

;---------------------------------------------------------------

(defun search-strategy (ss)
"sets the search strategy to be used by planner"
(case ss
  (:dfs 
   (setf (symbol-function 'init-open)   #'init-open-dfs)
   (setf (symbol-function 'pick-open)   #'pick-open-dfs)
   (setf (symbol-function 'insert-open) #'insert-open-dfs)
   T)
  (:bfs 
   (setf (symbol-function 'init-open)   #'init-open-bfs)
   (setf (symbol-function 'pick-open)   #'pick-open-bfs)
   (setf (symbol-function 'insert-open) #'insert-open-bfs)
   T)
  (:bestfs 
   (setf (symbol-function 'init-open)   #'init-open-bestfs)
   (setf (symbol-function 'pick-open)   #'pick-open-bestfs)
   (setf (symbol-function 'insert-open) #'insert-open-bestfs)
   T)
(T (error  "~A is not an available search strategy" ss))))

;---------------------------------------------------------------

(defvar *solutions* nil)
(defvar *print-solution* t)
(defvar *closed-list* nil)
(defvar *find-multiple-solutions* nil)
(defvar *tn-limit* nil) ; when nonnil 

(defun search-for-plan (&optional tn &key (strategy :dfs)(cont NIL))
"Search for a plan for the input task-network tn.
The domain description (i.e. operators, methods, initial-state)
must be already loaded"
;skip initialization if continuing from a break...
  (unless cont    (search-strategy strategy)	 ; set the search strategy.
    (init-open tn)               
    (setq *SOLUTIONS* NIL)
    (setq *CLOSED-LIST* NIL)
    (setq *task-label-number* (highest-task-label-num tn))
    (setq *number-of-tn-created* 0))
  
  (do ((tn (pick-open)(pick-open)))
      (nil "infinite loop")
    (cond
         ((null tn)
	  (print "tn is nil")
	  (progn
	    (when *gui-on* (destory-all-windows))
	    (unless *print-solution* (print "No solution"))
	    (return "No solution exists"))) 
	 ((solution? tn)
	   (push tn *SOLUTIONS*)
	   (cond
	     (*print-solution*
	      (print "Here is one solution")
	      (if *gui-on*
		  (progn (print-main-win)
			 (print-tn-win tn)
			 (print-info-win tn))
		  (print-tn tn))
	      (if *refinement-win-flag* (opal::destroy refinement-win)))
	     (t (print "A solution found")))
	   (cond (*find-multiple-solutions*
		  (print "Search for more (y/n)?")
	          (setq *refinement-win-flag* nil)
		  (let ((choice (gg::display-query-and-wait search-again))) 
                      (if (string-equal choice "No")
		           (progn (opal::destroy main-win)
				  (setq *main-win-flag* nil)
                                  (setq *info-win-flag* nil)
                                  (if *search-tree-win-flag*
				      (opal::destroy search-tree-win))
				  (setq *search-tree-win-flag* nil)
				  (return "Done")))))
		 (t (return "Done"))))
	 (T   (push tn *CLOSED-LIST*)
	      (if (and (numberp *tn-limit*)
		       (> *number-of-tn-created* *tn-limit*))
		  (return "Limit exceeded")
		  (insert-open (refine tn)))))))

;---------------------------------------------------------------
(defun highest-task-label-num(tn)
  (let ((num 0) label-symbol newnum)
    (dolist (task (tnet-tasklist tn))
      (setq label-symbol (symbol-name (tasknode-label task)))
      (when (and (char= #\: (char label-symbol 0))
	       (char= #\N (char label-symbol 1)))
	(setq newnum 0)
	(dotimes (i (- (length label-symbol) 2))
	    (if (digit-char-p (char label-symbol (+ i 2)))
		(setq newnum (+ (* 10 newnum)
				(digit-char-p (char label-symbol (+ i 2)))))
		(setq newnum 0)))
	(when (> newnum num)
	      (setq num newnum))))
    num))


(defun clear-domain ()
"resets the domain specification. It must be called prior to loading
a new planning domain."
  (clear-initial-state)
  (clear-method-table)
  (clear-op-table)
  (clear-symbols)
  (clear-misc-vars))


(defun cont ()
  (push (pop *closed-list*) *open-list*)
  (search-for-plan T :cont t))

(defun clear-misc-vars()
  (setq *number-of-methods* nil) ; For minimum methods task selection
  )