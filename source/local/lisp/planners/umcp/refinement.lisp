;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- refinement.lisp
;;; Created by Kutluhan Erol 7/6/95
;;; UMCP-DEFAULT-COMMITMENT-STRATEGY modified and the task seleciton functions
;;; are added. RT 11/7/97

;;;; Module refinement
;;;; This module implements the top refinement operations in UMCP.

(in-package "UMCP")

(defun refine (tn)
  "refine the input tn, and return a list of resulting tasknetworks"
					;find out which part to work on
  (let* ((counter 1) 
	 (work-part (decide-work-part tn))
					;Do the appropriate refinement
	 (resultlist 
	  (case work-part
		(1       (critics tn))  
		(2       (simplify-constraint (list tn)))
		(3       (propagate-vb tn))
		(4       (propagate-ord tn))
		(5       (propagate-constraint tn)) 
		(8 (simplify-constraint
			   (enforce-constraint tn 
					      (list (cdr (tnet-formula tn))))))
			       
		(T (when (listp work-part)
		    (case (first work-part)
			  (6  (expand tn (find-node (second work-part) tn)))
			  (7 (simplify-constraint
			   (enforce-constraint tn (rest work-part))))
			  (9  (refine-constraint tn (rest work-part)))
			  (T (error "~A is not a valid refinement"))))))))
    (dolist (newtn resultlist) 
	    (setf (tnet-last-refinement newtn) work-part)
	;    (setf (tnet-parent newtn) tn)
	    (setf (tnet-name newtn) (concatenate 'string (tnet-name tn) "-" (princ-to-string counter)))
	    (setq counter (+ 1 counter)))
    
    resultlist)) 

;---------------------------------------------------------------
(defun decide-work-part (tn)
  "decide which part of the tn to refine"
  (do* ((suggestion (automated-decide-work-part tn))
	(result 0))
      ((not (member result '(a b p g d 0))) result)    
    (when (and *display-win-flag* (not *run-to-finish*))
      (print-tn tn))
    (when *save-win-flag*
      (save-tn tn))
    (setq suggestion (automated-decide-work-part tn))
    (unless *run-to-finish*
 (format t 
"~%--------------------------
where should I work on?
a. suggestion: ~A~% 
b. turn on GUI
c. run to finish~%
1. critics
2. simplify constraint formula
3. propagate variable bindings
4. propagate ordering constraints
5. propagate state constraints
(6 label). expand the task with the label
(7 (clist+)). enforce constraint
8. Enforce and simplify constraint formula
(9(clist+)). refine constraint ~%" suggestion)
)
  (when *gui-on*
      (progn (unless *run-to-finish*
                 (progn (print-main-win)
                        (print-tn-win tn)
                         (print-info-win tn)))
          (print-refinement-win suggestion tn)
          (go-ahead)))
 (setq inp nil)
(when (and (not *htn-win-flag*)
	   (or (not *run-to-finish*) *show-refinement-ops*))
  (format t "d.Suggested Refinement: ~A~%" suggestion))
(if *run-to-finish*
    (setq result suggestion)
#|    
;  (setq result (read)))
;(case result 
;  (a (setq *vdisplay (not *vdisplay)))
;  (d (setq result suggestion))
|#
     (if *gui-on*
	 (loop (if (equal resp 'a)  (return))(sleep 1))
	 (setq resp (read))))
 
 (if *gui-on* (wait))
 (case inp 
 
   (6 (setq suggestion (list inp (get-task-to-expand tn))))
   (7 (setq suggestion (list inp (get-arg "Please enter the constraint:"))))
   (9 (setq suggestion (list inp (get-arg "Please enter the constraint:"))))
   ('NIL nil)
   (T (setq suggestion inp)))
 (unless *run-to-finish* (print suggestion))
 (case resp
   (a (setq result suggestion))
   (p (save-tn tn)
     (format T "Saved file..."))
   (c (setq *run-to-finish* T)
     (format T "Running to completion")
     (setq result suggestion))
   (b (setq *gui-on* (not *gui-on*))))
 (setq resp nil)))

;;;- Commitment strategy  -------------------------------------------

(defun automated-decide-work-part(tn)
  (when *print-process* (print-tn tn))
  (let ((ch (funcall *current-commitment-strategy* tn)))
    (when *print-process* (print ch))
    ch))

(defun umcp-default-commitment-strategy (tn)
  (let (result)
    (cond
      ((eq (tnet-formula tn) 'F)
       2);; simplify the constraint formula and prune this tn
      ((eq (tnet-formula tn) T)	
       (setq result (funcall *task-selection* tn))
       (if result 
	   (list 6 result)
	   (select-aux-constraint tn)))
      ((eq (first (tnet-formula tn)) 'or)
       ;;select an atomic constraint and its negation
       (cons 9    (select-atomic-cons (tnet-formula tn)))
       )
      ((eq (first (tnet-formula tn)) 'and);; pick unit clauses
       (dolist (x (cdr (tnet-formula tn)))
	 (unless (member (first x) '(and or))
	   (push x result)))
       (if result 
	   (list 9  (sort result #'constraint-sort))
	   (cons 9  (select-atomic-cons (tnet-formula tn)))))
	 
      (T ;;atomic constraint formula
       (list 9 (list  (tnet-formula tn)))))))


	   
(defvar *current-commitment-strategy* #'umcp-default-commitment-strategy)

(defun commitment-strategy (&optional func)
  (if func
      (setq *current-commitment-strategy* func)
      (format t "~%Current commitment strategy is ~a~%"
	      *current-commitment-strategy*)))

;;; --- Task seklection functions

(defun select-expansion (tn)
  "returns the node label to expand, nil if tn is primitive"
  (when (primitive-tn? tn)
    (return-from select-expansion nil))
  (tasknode-label
  (maxlist (tnet-tasklist tn) 
	   :val #'(lambda (x)
		    (if (non-primitive-tasknode? x)
			(get-criticality (tasknode-task-symbol x))
		      0)))))

(defun select-expansion-min2ltr(tn)
  "Primary selection: expand a task with the least number of methods
   Secondary selection: Left-to-Right"
  (unless (eq 0 (tnet-NumNonPrimitive tn))
    (let ((min-method 1000)
           mintask
          left-num)
      (dolist (task (tnet-tasklist tn))
        (unless (primitive-task-symbol? (tasknode-task-symbol task))
          (cond
            ((< (number-of-methods (tasknode-task-symbol task)) min-method)
             (setq mintask task)
             (setq left-num (length (tasknode-before task)))
             (setq min-method
                  (number-of-methods (tasknode-task-symbol task))))
            ((= (number-of-methods (tasknode-task-symbol task))  min-method)
             (when (< (length (tasknode-before task)) left-num)
               (setq mintask task)
               (setq left-num (length (tasknode-before task))))))))         
     (tasknode-label mintask))))

(defvar *number-of-methods* nil)

(defun count-number-of-methods ()
  "Count the number of methods for non-primitive tasks in the domain and
store them into *NUMBER-OF-METHODS* "
  (setq *number-of-methods* nil)
  (dolist (comp-task *compound-task-symbol-list*)
    (setf (getf *number-of-methods* comp-task)
          (length (gethash comp-task *method-table*))))
  (dolist (pred-task  *predicate-list*)
    (setf (getf *number-of-methods* pred-task)
          (length (gethash pred-task *method-table*)))
    (setf (getf *number-of-methods* (negation-of pred-task))
          (length (gethash (negation-of pred-task) *method-table*)))))


(defun number-of-methods(tasksym)
  (unless *number-of-methods* (count-number-of-methods))
  (if (predicate? tasksym)
      (1+ (getf *number-of-methods* tasksym))
      (getf *number-of-methods* tasksym)))


(setq *task-selection* #'select-expansion-min2ltr)

(defun task-selection(func)
  (if func
      (setq *task-selection* func)
      (format t "~%The current task selection function is ~a~%"
	      *task-selection*)))

;;; --- Auxiliary constraint selection functions

(defun select-aux-constraint (tn)
  "returns a constraint refinement stategy based on aux. constraints"
 
(cond
 ( (not (empty-disjoint? (tnet-disjoint-list tn)))
   (instantiate-disjointvar tn))
 ( (not (null (tnet-ctbnyr-ord tn)))
   (let*(
	 (c (first (tnet-ctbnyr-ord tn)))
	 n1 n2)
     (when (eq (first c) 'not)
	   (setq c (second c)))
     (setq n1 (second (second c)))
     (setq n2 (second (third c)))
     `(9 ((ord ,n1 ,n2)) ((not (ord ,n1 ,n2)))))
  )
 (T 
  (let ((v (first (variables-in (tnet-promissory tn)))))
    (cond ((not (null v)) (instantiate-var tn v))
	  ((not (eq (tnet-last-refinement tn) 5)) 5)
	  (T  "I have no suggestion"))))))

(defun select-atomic-cons (formula)
  "return a list containing an atomic constraint and its negation"
  (case (first formula)
    ((and or) (select-atomic-cons (second formula)))
    ('not 
     (list 
      (list formula)
      (cdr formula)))
    (T (list 
	(list formula) 
	(list (list 'not formula)))
    ))
  )

(defun constraint-criticality (x)
(when (eq (first x) 'not)
      (setq x (second x)))
  (case (first x)
	(veq 1)
	(initially 2)
	(ord 3)
	(after 4)
	(before 5)
	(between 6)
	(protect 7)
	(not-protect 8)
	(T 9)
	)
)

(defun constraint-sort (x y)
  (< 
   (constraint-criticality x)
   (constraint-criticality y)))

(defun instantiate-disjointvar (tn)
"returns a refinement for instantiating v with all possible values it has"
(let 
    ( (variables (tnet-variables tn) )
      (minsize 100000)
      newsize val-list minlist minvar result)
  ;compute the variable in disjoint list with smallest list of possvalues.
  (dolist (x (mapcar #'first (tnet-disjoint-list tn)))
	(setq val-list (poss-values-for variables x))
	(setq newsize (length val-list))
	(when (< newsize minsize)
	      (setq minsize newsize)
	      (setq minvar x)
	      (setq minlist val-list)))
  (dolist (x minlist (cons 9 result) )
	  (push (list (list 'veq minvar x)) result))
))

(defun instantiate-var (tn v)
(let (result)
  (dolist (x (poss-values-for (tnet-variables tn) v) (cons 9 result))
	  (push (list (list 'veq x v)) result))))

