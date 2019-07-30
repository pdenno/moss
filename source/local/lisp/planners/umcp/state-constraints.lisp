;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- state-constraints.lisp
;;; Created by Kutluhan Erol 7/6/95
;;; bug fixed for after constraints with a list of nodes. 11/22/97 by R.T. 

;;;; Module State Constraints 
;;;; This module implements the evaluations and enforcements of state
;;;; constraints.

(in-package "UMCP")

(defun eval-before (tn constraint &optional (positive-flag T))
"returns whether the before constraint is true at tn"
(let*
    ((literal (second constraint))
     (destination (simplify-position tn (third constraint)))
     n-a p-a n-d p-d)
 
  (unless positive-flag
	  (setq literal (negate-literal literal)))

  (case (check-aux-before tn literal destination)
	 ('F (return-from eval-before 'F))
	 ('T (return-from eval-before 'T))
	 (T NIL))

  (multiple-value-setq (n-a p-a n-d p-d) 
		       (find-effectors tn literal destination )) 

  (when (and (null n-a)(null n-d)) ;initial state is not shadowed
	(case (eval-initially tn `(initially ,literal))
	      ('F (push 'I n-d))
	      ('T (push 'I n-a))
	      (T  (push 'I p-a)
		  (push 'I p-d))))
  (cond 
	( (and (null p-a) (null n-a))    'F)
	( (and (null p-d) (null n-d))    'T)
	(T `(before ,literal ,destination)))))
(defun eval-after (tn constraint &optional (positive-flag T))
  (let* ((literal (second constraint))
         (dnode nil) result
         (destination (simplify-position tn (third constraint))))
    (unless positive-flag
      (setq literal (negate-literal literal)))
    (case (check-aux-after tn literal destination)
         ('F (return-from eval-after 'F))
         ('T (return-from eval-after 'T))
         (T NIL))
    (dolist (node (rest destination))
      (setq dnode (find-node  node tn))
    (when (non-primitive-tasknode? dnode) ; non-primitive: delay evaluation
        (return-from eval-after (list 'after literal destination)))
    (when (and result (listp result)) (return-from eval-after result))
  ; otherwise regress
     (case (influence-of tn dnode literal)
           (nec-asserts (when (null result) (setq result 'T))
                        (unless (equal result 'T)
                           (setq result (list 'before literal destination))))
           (nec-denies (when (null result) (setq result 'F))
                       (unless (equal result 'F)
                         (setq result (list 'before literal destination))))
           (no-influence (when (null result) (setq result 'No))
                         (unless (equal result 'no)
                           (setq result (list 'before literal destination)))))
     (when (listp result) (return-from eval-after result)))
    (if (equal result 'no)
        (eval-before tn (list 'before literal destination))
        result)))



(defun eval-between (tn constraint &optional (positive-flag T))
(let
    ((literal (second constraint))
     (p1 (simplify-position  tn(third constraint)))
     (p2 (simplify-position  tn(fourth constraint))) )
  (eval-formula tn
   (if positive-flag
       `(or (not (ord ,p1 ,p2))
	    (and 
		 (after ,literal ,p1)
		 (protect ,literal ,p1 ,p2)))
     `(and (ord ,p1 ,p2)
	   (or (not (after ,literal ,p1))
	       (not (protect ,literal ,p1 ,p2))))))))
	       
  
(defun eval-protect (tn constraint &optional (positive-flag T))
(let*
    ((literal (second constraint))
     (p1 (simplify-position  tn(third constraint)))
     (p2 (simplify-position  tn(fourth constraint)))
     (n-d nil)(p-d nil))

  (case (check-aux-protect tn literal p1 p2)
	 ('F (return-from eval-protect (if positive-flag 'F 'T)))
	 ('T (return-from eval-protect (if positive-flag 'T 'F)))
	 (T NIL))

  (multiple-value-setq (n-d p-d)
		    (find-effectors-between tn literal p1 p2))
  (cond 
   ((not (null n-d)) ; necessary clobberer
    (if positive-flag 'F 'T))
   ((null p-d)      ; no possible clobberer  between p1 p2
    (if positive-flag 'T 'F))
   (positive-flag
    `(protect ,literal ,p1 ,p2))
   (T `(not (protect ,literal ,p1 ,p2))))))


   

;-----------------------------------------------------------------------
      

   

(defun update-before (tn constraint &optional (positive-flag T))
(let*
    ((literal (second constraint))
     (destination (simplify-position  tn(third constraint)))
     result tnlist)
  (unless positive-flag    (setq literal (negate-literal literal)))


  (multiple-value-setq (result tnlist) 
		       (do-aux-before tn literal destination))
 
  (case result
	 ('F  NIL)
	 ('T (list tn))
	 (T (mapcanlist #'establish-before tnlist literal (simplify-position  tn destination))))))

(defun establish-before (tn literal destination)
  (let (n-a p-a n-d p-d resultlist initial-value )
    (multiple-value-setq (n-a p-a n-d p-d) 
			 (find-effectors tn literal destination))
    
    (when (and (null n-a)(null n-d))
	  (setq initial-value (eval-initially tn `(initially ,literal))))

    (if (and (null n-d)(null p-d)
	     (or (not (null n-a)) (eq initial-value T))); already true
	(return-from establish-before (list tn)))
    (if (and (null n-a)(null p-a)	; impossible to make true
	     (or (not (null n-d)) (eq initial-value 'F)))
	(return-from establish-before NIL))
					;if p-a contains compound tasks, record as auxiliary constraint
    (when (some #'(lambda (x) (eq (car x) 'compound)) p-a)
	  (return-from establish-before
		       (insert-CTB-state 
			tn
			(list 'before literal destination))))
					;o.w. establish the condition
    (dolist (establisher n-a)
	    (setq resultlist (nconc
			      (establish-nec tn literal destination
					     establisher 
				 	     (remove establisher n-a)
					      p-a n-d p-d
					 (list 'before literal destination))
				    resultlist)))
    (dolist (establisher p-a)
	    (setq resultlist (nconc (establish-pos tn  literal destination 
						   establisher
						   n-a 
						   (remove establisher p-a) 
						   n-d p-d)
				    resultlist)))
    ;establish by using the initial state
    (when (and (null n-a)(null n-d)(not (eq initial-value 'F)))
	  (setq resultlist 
		(nconc 
		 (mapcanlist #'establish-nec
			     (update-initially tn `(initially ,literal))
			      literal destination
			      `(primitive ,literal (last I));establisher
			      n-a p-a n-d p-d
			      (list 'before literal destination))
		resultlist)))
			     
    resultlist))

;(defun post-constraint (tn state-constraint)
;  (if (tnet-ctbnyr-ord tn)
;    (insert-CTB-state tn state-constraint)
;    (list tn)))

;------------------------------------------------------

(defun update-after (tn constraint &optional(positive-flag T))

(let*
    ((literal (second constraint)  )
     (dnode nil) result tnlist
     (destination (simplify-position  tn(third constraint))))

  (unless positive-flag  (setq literal (negate-literal literal)))

 (multiple-value-setq (result tnlist) 
		       (do-aux-after tn literal destination))
 
; add a check to see if we have a similar aux constraint !!
  (case result
	 ('F  NIL)
	 ('T (list tn) )
	 (T (mapcanlist #'establish-after tnlist literal (simplify-position tn  destination))))))

(defun establish-after (tn literal destination)
  "Establish after constraint"
  (let (dnode)
    ;;destination is a list of node labels,
    (unless (null (cddr destination))
      (if (every #'(lambda (n) (primitive-label? n tn))
                 (rest destination))
          (case (eval-after tn `(after ,literal ,destination))
            ('F (return-from establish-after nil))
            ('T (return-from establish-after (list tn)))
            (T (return-from establish-after
                 (insert-CTB-state tn (list 'after literal destination)))))
          (return-from establish-after
            (insert-CTB-state tn (list 'after literal destination)))))
    (setq dnode (find-node  (second destination) tn))
    (when (non-primitive-tasknode? dnode) ;non-primitive delay evaluation
        (return-from establish-after
          (insert-CTB-state tn (list 'after literal destination))))
  ; otherwise primitive: regress
     (case (influence-of tn dnode literal)
           (nec-asserts (list tn) )
           (nec-denies   NIL)
           (no-influence (update-before tn (list 'before 
                                            literal 
                                            destination)))
           ;we might consider further refinement for the next step
           ;at least eliminate possible negative effects via vb. constraints.
           (pos-denies (remove-pos-threats tn dnode literal));added 11/12/96
           (T  (insert-CTB-state 
                        tn
                        (list 'after literal destination))))))

(defun remove-pos-threats (tn destnode literal)
  (let (nveq)
    (dolist (effect (second (get-op (tasknode-task-symbol destnode)
				  (tasknode-args destnode))))
    (when (eq (first effect) (negation-of (first literal)))
      (let ((bindings (eval-literal tn literal effect)))
	(when bindings (push (list 'not bindings) nveq)))))
  (if nveq
      (enforce-constraint tn (list nveq))
      (error "bug in remove-pos-threat!!"))))

(defun update-between (tn constraint &optional (positive-flag T))
(let
    ((literal (second constraint))
     (p1 (simplify-position  tn(third constraint)))
     (p2 (simplify-position  tn(fourth constraint))) 
     (templist nil))
  
   (cond
    (positive-flag
     (nconc (update-ord tn `(ord ,p1 ,p2) nil)
	     (mapcanlist #'update-protect
			 (mapcanlist #'update-after
				     (update-ord tn `(ord ,p1 ,p2))
				     `(after ,literal ,p1))
			 `(protect ,literal ,p1 ,p2))))
    (T ;not positive-flag   
     (setq templist (update-ord tn `(ord ,p1 ,p2)))
     (nconc 
      (mapcanlist #'update-after templist `(after ,literal ,p1) nil)
      (mapcanlist #'update-protect 
		  (mapcanlist #'update-after templist `(after ,literal ,p1))
		  `(protect ,literal ,p1 ,p2) nil))))))
	 
	       
(defun update-protect (tn constraint &optional(positive-flag T))
(unless positive-flag ;this is a rare case
	(let ((evaluation (eval-protect tn constraint nil)))
	      (return-from update-protect
		(case evaluation
			('F nil)
			('T (list tn))
			(T  (insert-ctb-state tn evaluation))))))

(let*
    ((literal (second constraint))
     (p1 (simplify-position  tn(third constraint)))
     (p2 (simplify-position tn (fourth constraint)))
     n-d p-d tnlist result)
 
  (multiple-value-bind (result tnlist) 
		      (do-aux-protect tn literal p1 p2)
		      (case result
			    ('F  NIL)
			    ('T (list tn) )
			    (T  (mapcanlist #'establish-protect 
					    tnlist 
					    literal 
					    (simplify-position  tn p1)
					    (simplify-position  tn p2) ))))))

(defun establish-protect (tn literal p1 p2)
(multiple-value-bind (n-d p-d)
		      (find-effectors-between tn literal p1 p2)
  (cond 
   ((not (null n-d)) NIL )
   ((null p-d)       (list tn) )
   (T (remove-poss-neg-threats tn literal p-d p1 p2
			       (list 'protect literal p1 p2))))))


  
   
   

;-----------------------------------------------------------------------

(defun old-propagate-state(tn)
"returns the list of task networks as a result of propagating
 state constraints in CTB-state"
(values (list tn) 'F)

)










(defun propagate-state (tn &optional (first-cycle T))
 (let*
    ((prom (tnet-promissory tn))
     (newprom (copy-tree prom))
     (tn-cp (copy-tnet tn :promissory newprom)) 
     (tnlist (list tn-cp))
     )
   (dolist (clist prom)
           (dolist (c (cdr clist)); for each constraint in promissory
             (let ((old-CTBNYR-ord (copy-list (tnet-CTBNYR-ord tn-cp))))
                   (setf (tnet-promissory tn-cp)
                         (remove-alist (car clist) c (tnet-promissory tn-cp)))
                   
                   (setq tnlist (update-constraint tn-cp c)) ;update c
                   (setq tn-cp (first tnlist))
                   (unless ;same
                      (some #'(lambda (rtn)
                                  (and (equal c (second (assoc (car clist)
                                                          (tnet-promissory rtn)
)))
                                       (or (and (double-entry old-CTBNYR-ord
                                                         (tnet-CTBNYR-ord rtn))
                                                (setq tn-cp rtn))
                                           (null (cdr tnlist)))))
                              tnlist)
                     (return-from propagate-state (values tnlist T))))))
   (values tnlist nil)))

(defun double-entry (list1 list2)
  (and (< (length list1) (length list2))
       (member (first list2) (cdr list2) :test #'equal)))

