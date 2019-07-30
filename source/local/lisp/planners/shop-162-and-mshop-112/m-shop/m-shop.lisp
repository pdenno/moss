(defparameter *version* "M-SHOP 1.1.2 (May 9, 2002)
Copyright (C) 2002  University of Maryland.
This software is distributed on an \"AS IS\" basis, WITHOUT WARRANTY OF ANY
KIND, either express or implied.  This software is distributed under an
MPL/GPL/LGPL triple license.  For details, see the software source file.")

;;; Version: MPL 1.1/GPL 2.0/LGPL 2.1
;;; 
;;; The contents of this file are subject to the Mozilla Public License
;;; Version 1.1 (the "License"); you may not use this file except in
;;; compliance with the License. You may obtain a copy of the License at
;;; http://www.mozilla.org/MPL/
;;; 
;;; Software distributed under the License is distributed on an "AS IS"
;;; basis, WITHOUT WARRANTY OF ANY KIND, either express or implied. See the
;;; License for the specific language governing rights and limitations under
;;; the License.
;;; 
;;; The Original Code is M-SHOP.
;;; 
;;; The Initial Developer of the Original Code is the University of
;;; Maryland. Portions created by the Initial Developer are Copyright (C)
;;; 2002 the Initial Developer. All Rights Reserved.
;;; 
;;; Contributor(s): Dana S. Nau, Yue Cao, Amnon Lotem, Hector Munoz-Avila
;;; 
;;; Alternatively, the contents of this file may be used under the terms of
;;; either of the GNU General Public License Version 2 or later (the "GPL"),
;;; or the GNU Lesser General Public License Version 2.1 or later (the
;;; "LGPL"), in which case the provisions of the GPL or the LGPL are
;;; applicable instead of those above. If you wish to allow use of your
;;; version of this file only under the terms of either the GPL or the LGPL,
;;; and not to allow others to use your version of this file under the terms
;;; of the MPL, indicate your decision by deleting the provisions above and
;;; replace them with the notice and other provisions required by the GPL or
;;; the LGPL. If you do not delete the provisions above, a recipient may use
;;; your version of this file under the terms of any one of the MPL, the GPL
;;; or the LGPL.


;;; -----------------------------------------------------------------------
;;; Global, dynamically scoped variables.  Most of these could probably have
;;; been passed as parameters instead, but it would have been awkward
;;; -----------------------------------------------------------------------

(defparameter *methods* nil)        ; methods in the current planning domain
(defparameter *operators* nil)      ; operators in the current planning domain
(defparameter *axioms* nil)         ; axioms in the current planning domain
(defparameter *inferences* 0)       ; number of logical inferences so far
(defparameter *expansions* 0)       ; number of task expansions so far
(defparameter *plans-found* nil)    ; list of plans found so far
(defparameter *depth-cutoff* nil)   ; maximum allowable depth for SEEK-PLANS 
(defparameter *verbose* 1)          ; default value for VERBOSE in FIND-PLANS
(defparameter *which* :first)       ; default value for WHICH in FIND-PLANS
(defparameter *gc* t)               ; whether to call GC before each call to SEEK-PLANS
(defparameter *pp* t)               ; what value to use for *PRINT-PRETTY*
(defparameter *tasklist* nil)       ; initial task list set to nil
(defparameter *protections* nil)    ; initial protection list to nil
(defparameter *debug* 0)            ; default value for *debug*

;;; ------------------------------------------------------------------------
;;; Identification of symbols
;;; ------------------------------------------------------------------------

;;; VARIABLEP returns T if X is a symbol whose name begins with "?"
(defun variablep (x)
  (and (symbolp x) (equal (elt (symbol-name x) 0) #\?)))

;;; PRIMITIVEP returns T if X is a symbol whose name begins with "!"
(defun primitivep (x)
  (and (symbolp x) (equal (elt (symbol-name x) 0) #\!)))

;;; EXTRACT-VARIABLES returns a list of all of the variables in EXPR
(defun extract-variables (expr)
  (cond ((variablep expr) (list expr))
        ((consp expr) (my-union (extract-variables (car expr))
                             (extract-variables (cdr expr))))))

;;; ------------------------------------------------------------------------
;;; Basic set operations
;;; ------------------------------------------------------------------------

;;; Lisp has a built-in UNION function, but we need something that returns
;;; the same results regardless of what platform SHOP is running on
(defun my-union (set1 set2 &key (test #'eql))
  (dolist (x set1)
    (pushnew x set2 :test test))
  set2)

;;; -----------------------------------------------------------------------
;;; Substitutions and unification
;;; -----------------------------------------------------------------------

;;; APPLY-SUBSTITUTION searches through TARGET, replacing each variable
;;; symbol with the corresponding value (if any) in A-LIST
(defun apply-substitution (target a-list)
  (cond ((variablep target)
         (let ((result (assoc target a-list)))
           (if result (cdr result) target)))
        ((atom target) target)
        (t (cons (apply-substitution (car target) a-list)
                 (apply-substitution (cdr target) a-list)))))

;;; COMPOSE-SUBSTITUTIONS applies SUB2 to the right-hand-side of each item
;;; in SUB1, and appends all items in SUB2 whose left-hand-sides aren't in SUB1.
;;; *** Warning:  COMPOSE-SUBSTITUTIONS destroys the old value of SUB1 ***
;;; I normally would avoid destructive operations, but here it speeds up the
;;; planner by about 5%, and none of the calling functions need SUB1 afterwards
(defun compose-substitutions (sub1 sub2)
  (dolist (pair sub1)
    (setf (cdr pair) (apply-substitution (cdr pair) sub2)))
  (dolist (pair sub2 sub1)
    (pushnew pair sub1 :test #'(lambda (x y) (equal (car x) (car y))))))

;;; UNIFY is based on the procedure in Nilsson's 1980 book, but modified
;;; to produce an mgu that simultaneously unifies and standardizes the two
;;; expressions.  This improves efficiency by avoiding repeated calls to
;;; STANDARDIZER in FIND-SATISFIERS and APPLY-METHOD.
(defun unify (e1 e2)
  (cond ((atom e1) (unify1 e1 e2))
        ((atom e2) (unify1 e2 e1))
        (t (let ((hsub (unify (car e1) (car e2))))
             (if (equal hsub 'fail)
               'fail
               (let* ((tail1 (apply-substitution (cdr e1) hsub))
                      (tail2 (apply-substitution (cdr e2) hsub))
                      (tsub (unify tail1 tail2)))
                 (if (equal tsub 'fail)
                   'fail
                   (compose-substitutions hsub tsub))))))))

;;; UNIFY1 is the "base case", called when e1 is an atom.
(defun unify1 (e1 e2)
  (cond ((equal e1 e2) (standardizer e1))
        ((variablep e1)
         (if (occurs e1 e2)
           'fail
           (compose-substitutions (list (cons e1 e2)) (standardizer e2))))
        ((variablep e2)
         (compose-substitutions (list (cons e2 e1)) (standardizer e1)))
        (t 'fail)))

;;; OCCURS is the infamous "occurs check" - it returns T if
;;; the variable symbol V occurs anywhere in the expression EXPR
(defun occurs (v expr)
  (if (atom expr)
    (eq v expr)
    (or (occurs v (car expr)) (occurs v (cdr expr)))))

;;; STANDARDIZER returns a substitution that replaces every varible symbol
;;; in EXPRESSION with a new variable symbol not used elsewhere
(defun standardizer (expression)
  (mapcar #'(lambda (x) (cons x (gensym "?"))) (extract-variables expression)))

;;; STANDARDIZE returns the result of applying STANDARDIZER to EXPR
(defun standardize (expr)
  (apply-substitution expr (standardizer expr)))

;;; -----------------------------------------------------------------------
;;; The theorem prover
;;; -----------------------------------------------------------------------

;;; FIND-SATISFIERS returns a list of all satisfiers of GOALS in AXIOMS  
(defun find-satisfiers (goals state)
  (let (just-one variables)
    (if (eq (car goals) :first)
      (setq goals (cdr goals)
            just-one t)
      (setq just-one nil))
    (setq variables (extract-variables goals))
    (mapcar #'(lambda (bindings) (pairlis variables bindings))
            (seek-satisfiers goals state *axioms* variables variables 0 just-one))))

;;; SEEK-SATISFIERS is the workhorse for FIND-SATISFIERS.  For each
;;; proof of GOALS from AXIOMS, it returns the values of GOAL's variables
;;; that make the proof true.  Here are the other parameters:
;;;  - BINDINGS is the partial answer at the current node of the proof tree
;;;  - LEVEL is the current search depth, for use in debugging printout
;;;  - JUST1 is a flag saying whether to return after finding the 1st satisfier
(defun seek-satisfiers (goals state axioms variables bindings level just1)
  (setq *inferences* (1+ *inferences*))  
  (cond
   ((null goals)                        ; if no goals, then return BINDINGS
    (if (>= *verbose* 6)
      (format t "~%  level ~s satisfier ~s" level
              (pairlis variables bindings)))
    (list bindings))
   (t                                   ; otherwise try to prove the goals
    (let ((goal1 (car goals)) (remaining (cdr goals)) (newlevel (1+ level))
          mgu1 answers new-answers found-match new-just1)
      (if (>= *verbose* 7)
        (format t "~%  level ~s goal ~S" level goal1))
      (case (car goal1)
        ((not)
         ;; we just want to see if (CDR GOAL1) is satisfiable, so last arg is T
         (unless (seek-satisfiers (cdr goal1) state axioms nil nil newlevel t)
           (seek-satisfiers remaining state axioms variables bindings newlevel just1)))
        ((eval)
         (if (eval (cadr goal1))
           (seek-satisfiers remaining state axioms variables bindings newlevel just1)))
        (t
         ;; First, look for ways to satisfy GOAL1 from the atoms in STATE
         (dolist (r state)
           (unless (equal (setq mgu1 (unify goal1 r)) 'fail)
             (setq found-match t)       ; for debugging printout
             (if (>= *verbose* 8)
               (format t "~%  level ~s state-atom ~S" level r))
             (setq new-answers (seek-satisfiers
                                (apply-substitution remaining mgu1)
                                state axioms variables
                                (apply-substitution bindings mgu1)
                                newlevel just1))
             (setq answers (my-union new-answers answers :test #'equal))
             (and new-answers just1 (return-from seek-satisfiers answers))))
         ;; Next, look for ways to prove GOAL1 from the axioms
         (dolist (r (gethash (car goal1) axioms))
           (unless (equal (setq mgu1 (unify goal1 (second r))) 'fail)
             (setq found-match t)       ; for debugging printout
             (if (>= *verbose* 9)
               (format t "~%  level ~s axiom ~S" level r))
             (dolist (tail (cddr r))
               (if (eq (car tail) :first)
                 (setq new-just1 t
                       tail (cdr tail))
                 (setq new-just1 just1))
               (setq new-answers
                     (seek-satisfiers
                      (apply-substitution (append tail remaining) mgu1)
                      state axioms variables
                      (apply-substitution bindings mgu1)
                      newlevel new-just1))
               (setq answers (my-union new-answers answers :test #'equal))
               (if new-answers (if new-just1
                                 (return-from seek-satisfiers answers)
                                 (return nil))))))
         (if (and (>= *verbose* 6) (not found-match))
           (format t "~%  level ~s cutoff -- couldn't match goal ~s" level goal1))
         answers))))))

;;; ------------------------------------------------------------------------
;;; Method and operator application
;;; ------------------------------------------------------------------------

;;; If OPERATOR is applicable to TASK in STATE, then APPLY-OPERATOR returns
;;; the resulting state.  Otherwise it returns FAIL.
(defun apply-operator (state task operator protections)
  (if (> *debug* 3)
      (format t "****apply-operator, protections, task, operator ~%~A~%~A~%~A~%" protections task operator))
  (let* ((head (second operator))
         (deletions (third operator))
         (additions (fourth operator))
         (u (unify head task))
	 state1 protections1)
    (cond ((equal u 'fail) (values 'fail protections))
          (t 
           (if (>= *verbose* 4)
             (format t "~%  unifier for op ~s" u))
	     (setq state1 state)
	     (setq protections1 protections)
	     (dolist (d (apply-substitution deletions u))
	       (if (equal (car d) :protection)
		   (setq protections1 (delete-protection protections (car (cdr d))))
		   (setq state1 (remove d state1 :test #'equal))))
	     (if (protection-ok state1 protections1) 
		 (progn 
		   (setq state state1) 
		   (setq protections protections1))
	         (return-from apply-operator (values 'fail protections)))
             (dolist (a (apply-substitution additions u))
	       (if (equal (car a) :protection)
		   (setq protections (add-protection protections (car (cdr a))))
		   (pushnew a state :test #'equal)))
             (values state protections)))))

;;; if state have everything that protections list has, then 
;;; return true, else return nil
(defun protection-ok (state protections)
  (let (p)
       (dolist (p protections)
		(if (member (car p) state :test #'equal)
		    ()
		    (progn 
		      (if (> *debug* 3)
			  (progn
			    (format t "********protection list is violated *****~%")
			    (format t "protections, state,  ~%~A~%~A~%" protections state)))
		      (return-from protection-ok nil))))
       t))

;;; increase the count for protection "protect" in the 
;;; protection list
(defun add-protection (protections protect)
   (let (p)
     (dolist (d protections)
	      (if (equal protect (car d))
		  (return (setq p d))))
     (if (null p)
	 (setq protections (cons (list protect 1) protections))
         (progn 
	   (setq protections (remove p protections))
	   (setq p (cons (car p) (list (+ 1 (car (cdr p))))))
	   (setq protections (cons p protections)))))) 

;;; decrease the count for protection "protect" in the 
;;; protection list
(defun delete-protection (protections protect)
   (let (p)
     (dolist (d protections)
	      (if (equal protect (car d))
		  (return (setq p d))))
     (if (null p)
	 ;;(if (> *debug* 0)
	 (format t "protection ~%~A doesn't exist in the protection list~%"
		     protect)
         (progn 
	   (setq protections (remove p protections))
	   (if (equal 1 (car (cdr p)))
	       protections
	       (progn 
		 (setq p (cons (car p) (list (- (car (cdr p)) 1))))
		 (setq protections (cons p protections))))))))

(defmacro operator-cost (operator)
  `(or (fifth ,operator) 1))

;;; If METHOD is applicable to TASK in STATE, then APPLY-METHOD returns the
;;; resulting list of reductions.  Otherwise it returns NIL.
(defun apply-method (state task method protections)
  (if (> *debug* 4) 
      (format t "****apply-method protections, task, method ~%~A~%~A~%~A~%" protections task method))
  (let (task-unifier state-unifiers answers pre tail 
		     currentanswer restanswer firsttask firsttask1
		     firsttaskmethod firstexpand answers1 m m1 operator-applied operatorcost
		     (protections1 protections) (state1 state))

    ;; see if the method's head unifies with TASK
    (setq task-unifier (unify (second method) task))
    (if (> *debug* 5)
	(format t "***result of unify in apply-method is:~A~%" task-unifier))
    (if (not (equal task-unifier 'fail))
      ;; METHOD's CDDR is a list (P_1 D_1 P_2 D_2 ...) which acts like an
      ;; if-then-else: we look for the first true P_i, and then evaluate D_i

      (do* ((body (cddr method) (cddr body)))
           ((null body) answers)

        ;; apply v to PRE and TAIL
        (setq pre (apply-substitution (first body) task-unifier))
        (setq tail (apply-substitution (second body) task-unifier))

        ;; find all matches to the current state
        (setq state-unifiers (find-satisfiers pre state))
            
        ;; for each match, compute the corresponding reduction
        (dolist (x state-unifiers) 
          (push (eval (apply-substitution tail x)) answers))

        (if answers 
	    (progn
	      (dolist (currentanswer answers)
		      ;;;(format t "~%**** currentanswer, all answers~A~%~A~%" currentanswer answers)
		      (setq firsttask (car currentanswer))
		      (setq restanswer (remove currentanswer answers))
		      (if (equal (car firsttask) :immediate)
			  (setq firsttask1 (cdr firsttask))
			  (setq firsttask1 firsttask))
		      (if (primitivep (car firsttask1))
			  (progn 
			    (if (> *debug* 4)
				(format t "~%*** this is a primitive task *** ~%~A~%" 
					(cons currentanswer restanswer)))
                            (if (>= *verbose* 5)
                              (format t "~%  satisfiers for method ~s" state-unifiers))
				(return-from apply-method (cons currentanswer restanswer)))
			  (progn
			    (dolist (m (gethash (car firsttask1) *methods*))
				    (setq firstexpand (apply-method state firsttask1 m protections))
				    (if (> *debug* 4)
					(format t "~%*** firstexpand ***~%~A~%" firstexpand))
				    (if firstexpand
					(progn
					  (dolist (m1 firstexpand)
						  (setq answers1 (append answers1 (list 
							(append m1 (cdr currentanswer)))))))))
                            (if (>= *verbose* 5)
                              (format t "~%  satisfiers for method ~s" state-unifiers))
			    (return-from apply-method 
					(append answers1 restanswer)))))))))))

;;; ------------------------------------------------------------------------
;;; Functions for creating and manipulating planning domains and problems
;;; ------------------------------------------------------------------------

;;; MAKE-DOMAIN gives the name NAME to the planning domain whose axioms,
;;; operators, and methods are those in in ITEMS.  More specifically, it
;;; puts the axioms, operators, and methods onto NAME's property list under
;;; the indicators :AXIOMS, :OPERATORS, and :METHODS, respectively
(defun make-domain (name items)
  (format t "~%Defining domain ~s ..." name)
  (let ((axioms (make-hash-table))
        (operators (make-hash-table))
        (methods (make-hash-table)))
    ;; We want the elements of AXIOMS, OPERATORS, and METHODS to occur in
    ;; the same order that they occurred in ITEMS.  The easiest way to
    ;; accomplish this is to start out by reversing ITEMS
    (dolist (x (reverse items))
      ;; ECASE is the easiest way to warn the user of spurious items
      (ecase (car x)
        ((:method) (push x (gethash (caadr x) methods)))
        ((:operator)
         (if (member (caadr x) (gethash (caadr x) operators))
           (error "There is more than one operator named ~s" (caadr x))
           (push x (gethash (caadr x) operators))))
        ((:-) (push x (gethash (caadr x) axioms)))))
    (setf (get name :axioms) axioms)
    (setf (get name :operators) operators)
    (setf (get name :methods) methods)))

;;; MAKE-PROBLEM gives the name PROBLEM-NAME to the planning problem
;;; (STATE,TASKS,D), where D is the planning domain named DOMAIN-NAME.  More
;;; specifically, it puts STATE, TASK, and DOMAIN-NAME onto PROBLEM-NAME's
;;; property list under the indicators :STATE, :TASKS, and :DOMAIN.
(defun make-problem (problem-name domain-name state tasks)
  (format t "~%Defining problem ~s ..." problem-name)
  (setf (get problem-name :state) state)
  (setf (get problem-name :tasks) tasks)
  (setf (get problem-name :domain) domain-name))

;;; MAKE-PROBLEM-SET gives the name SET-NAME to the problems in PROBLEM-SET.
;;; More specifically, it puts PROBLEM-SET onto PROBLEM-NAME's
;;; property list under the indicators :STATE, :TASKS, and :DOMAIN
(defun make-problem-set (list-name problem-list)
  (format t "~%Defining problem set ~s ..." list-name)
  (setf (get list-name :problems) problem-list))

;;; Get the domain name for the problem named NAME
(defun get-domain (name)
  (let ((answer (get name :domain 'fail)))
    (if (eq answer 'fail) (error "No planning domain for the name ~s" name))
    answer))

;;; Get the initial state for the problem named NAME
(defun get-state (name)
  (let ((answer (get name :state 'fail)))
    (if (eq answer 'fail) (error "No initial state for the name ~s" name))
    answer))

;;; Get the task list for the problem named NAME
(defun get-tasks (name)
  (let ((answer (get name :tasks 'fail)))
    (if (eq answer 'fail) (error "No task list for the name ~s" name))
    answer))

;;; Get the items of type TYPE for the problem or domain named NAME
(defun get-domain-items (type name)
  (let (domain (items (get name type 'fail)))
    (when (eq items 'fail)
      (setq domain (get name :domain 'fail))
      (if (eq domain 'fail)
        (error "~s is neither a planning problem nor a domain" name))
      (setq items (get domain type 'fail))
      (if (eq items 'fail)
        (error "~s's domain ~s has no ~a" name domain type)))
    items))

;;; Get the axioms for the problem or domain named NAME
(defun get-axioms (name &key print)
  (let ((axioms (get-domain-items :axioms name)))
    (if print (maphash #'(lambda (x y) (format t "~2%~s~%~s" x y)) axioms))
    axioms))

;;; Get the operators for the problem or domain named NAME
(defun get-operators (name &key print)
  (let ((operators (get-domain-items :operators name)))
    (if print (maphash #'(lambda (x y) (format t "~2%~s~%~s" x y)) operators))
    operators))

;;; Get the methods for the problem or domain named NAME
(defun get-methods (name &key print)
  (let ((methods (get-domain-items :methods name)))
    (if print (maphash #'(lambda (x y) (format t "~2%~s~%~s" x y)) methods))
    methods))

;;; Get the list of problems for the problem set named NAME
(defun get-problems (name &key print)
  (let ((answer (get name :problems 'fail)))
    (cond ((eq answer 'fail) (error "No problem list for the name ~s" name))
          (print (format t "~%~s" answer)))
    answer))

;;; DO-PROBLEMS runs FIND-PLANS on each problem in PROBLEMS, which may be
;;; either a problem-set name or a list of problems
(defun do-problems (problems &rest keywords)
  (if (not (listp problems)) ; treat NIL as an empty list, not a problem name
    (setq problems (get-problems problems)))
  (dolist (problem problems)
    (apply #'find-plans (cons problem keywords))))


;;; seek-plans1 converts tasks into the task network, then use 
;;; seek-plan to find the plan
(defun seek-plans1 (state tasks partial-plan depth which-plans) 
  (progn 
         ;;;(setq *tasklist* (mapcar #'(lambda (x) (list x))
	 ;;;		  tasks))
	 ;;;(if (equal *debug* -1) 
	 ;;;    (format t "~%--------------~%tasklist is:~%~S~%~%" *tasklist*))
	 (seek-plans tasks state partial-plan depth which-plans *protections*)))

;;; get-immediate-list returns the first member in tasklist tl that has the
;;; first task with the keyword :immediate
(defun get-immediate-list (tl)
  (let (obj taskname)
    (dolist (obj tl)
	(setq taskname (caar obj))
	(if (equal taskname :immediate)
	    (return-from get-immediate-list obj)))
    (return-from get-immediate-list nil)))


;;; ------------------------------------------------------------------------
;;; SEEK-PLANS is the basic planning engine.  Here are its arguments:
;;;  - STATE is the current state;
;;;  - TASKS is the list of remaining tasks to accomplish;
;;;  - PARTIAL-PLAN is the partial plan accumulated so far, with the
;;;    steps listed in reverse order;
;;;  - DEPTH is the current level of recursive calls to SEEK-PLANS;
;;;  - WHICH-PLANS has the same meaning as the WHICH argument to FIND-PLANS
;;; Rather than returning the plans, SEEK-PLANS puts them into the dynamically
;;; scoped variable *PLANS-FOUND*.  Ordinarily I'd consider this to be poor
;;; coding style, but in this case it makes the coding significantly cleaner.
;;; ------------------------------------------------------------------------
   
(defun seek-plans (currenttasklist state partial-plan depth which-plans protections)
  (setq *expansions* (1+ *expansions*))
  (if (> *debug* 0)
      (progn 
	(format t "~%**currenttasklist**~%~s~%" currenttasklist)
	(format t "~%**partial plan**~%~s~%" (shorterplan partial-plan))
	(if (> *debug* 1)
	    (format t "~%**current state**~%~S~%" state))
	(format t "~%**current protections**~%~A~%=====================~%" protections)))
  (cond
   ;; if no tasks to accomplish, then we have an answer
   ((or (null currenttasklist) (equal currenttasklist '(NIL)))
    ;;;(format t "~%current state is ~%~s~%" state)
    (ecase which-plans
      (:shallowest (setq *depth-cutoff* (1- depth)
                         *plans-found* (list (reverse partial-plan))))
      (:all-shallowest (when (not (equal *depth-cutoff* depth))
                         (setq *plans-found* nil)
                         (setq *depth-cutoff* depth))
                       (push (reverse partial-plan) *plans-found*))
      ((:all :first) (push (reverse partial-plan) *plans-found*)))
    (if (>= *verbose* 2)
      (format t "~%depth ~s found plan ~s~%  ~s"
              depth (length *plans-found*) (car *plans-found*)))
    (list nil))
   
   ;; else if we've hit the depth bound, then fail
   ((and *depth-cutoff* (>= depth *depth-cutoff*))
    (if (>= *verbose* 2)
      (format t "~%depth ~s cutoff -- reached depth bound" depth)))
   
   ;; else look for plans recursively
   (t (let ((task1)
	    (tasklist1)
            (remaining)
            (newdepth (1+ depth))
            (taskname)
            result1 found-match m currenttasklist1 
	    state1 operator-applied protections1 operatorcost)
        (setq tasklist1 (get-immediate-list currenttasklist))
	(if (not (null tasklist1))
	  (progn 
	    ;;(format t "seek-plan immediate ~A~%" currenttasklist)
	     (setq task1 (car tasklist1))
	     (setq taskname (car (cdr task1)))
	     (setq remaining (remove tasklist1 currenttasklist))
             (if (>= *verbose* 3)
               (format t "~%depth ~s task ~s" depth task1))
	     (if (primitivep taskname)
		 (dolist (m (gethash taskname *operators*))
			 (multiple-value-setq (result1 protections) (apply-operator state (cdr task1) m protections))
			 (if (> *debug* 3)
			     (format t "result of apply-operator is ~%~A~%~A~%" result1 protections))
			 (if (equal result1 'fail) 
			     (return-from seek-plans 'fail)
			     (progn
                               (when (>= *verbose* 4)
                                 (format t "~%depth ~s operator ~s" depth m)
                                 (format t "~%depth ~s state is ~s" depth result1))
				 (if (null (cdr tasklist1)) 
				     (setq currenttasklist remaining)
				     (setq currenttasklist (append remaining (list (cdr tasklist1)))))
				 (seek-plans currenttasklist result1
					     (cons (operator-cost m) (cons (cdr task1) partial-plan))
					     newdepth which-plans protections)
				 (return-from seek-plans nil))))
	     (progn 
               (dolist (m (gethash taskname *methods*))
		       (if (> *debug* 5)
			   (format t "all methods for ~A is~%~A~%" taskname 
				   (gethash taskname *methods*)))
		       (setq result1 (apply-method state (cdr task1) m protections))
		       (if (> *debug* 4)
			   (format t "result of apply-method is decomposition: ~A~%" result1))
		       (when result1
			     (setq found-match t)
                             (if (>= *verbose* 5)
                               (format t "~%depth ~s method ~s" depth m))
			     (dolist (r result1)
                               (if (>= *verbose* 5)
                                 (format t "~%depth ~s reduction ~s" depth r))
				     (setq currenttasklist1 
					   (cons (append r (cdr tasklist1)) remaining))
				     (seek-plans currenttasklist1 state partial-plan
						 newdepth which-plans protections)
				     (and *plans-found* (eq which-plans :first)
					  (return-from seek-plans nil))))))))
	  ;;; if no task with immediate keyword in it     
	  (progn
	    ;;(format t "seek-plan method ~A~%" currenttasklist)
	    (dolist (tasklist1 currenttasklist)
	       ;;(format t "***********~%~A~%~A~%***********" tasklist1 currenttasklist)
		    (setq task1 (car tasklist1))
		    (setq taskname (car task1))
		    (setq remaining (remove tasklist1 currenttasklist))
                    (if (>= *verbose* 3)
                      (format t "~%depth ~s task ~s" depth task1))
		    (if (primitivep taskname)
			(dolist (m (gethash taskname *operators*))
				(multiple-value-setq (result1 protections) (apply-operator state task1 m protections))
				(if (> *debug* 3)
				    (format t "result of apply-operator is ~%~A~%~A~%" result1 protections))
				(if (equal result1 'fail) 
				    (return-from seek-plans 'fail)
				  (progn
                                    (when (>= *verbose* 4)
                                      (format t "~%depth ~s operator ~s" depth m)
                                      (format t "~%depth ~s state is ~s" depth result1))
				    (if (null (cdr tasklist1)) 
					(setq currenttasklist remaining)
				      (setq currenttasklist (append remaining (list (cdr tasklist1)))))
				    (seek-plans currenttasklist result1
						(cons (operator-cost m) (cons task1 partial-plan))
					     newdepth which-plans protections)
				    (return-from seek-plans nil))))
		      (dolist (m (gethash taskname *methods*))
			      (setq result1 (apply-method state task1 m protections))
			      (if (> *debug* 4)
				  (format t "result of apply-method is decomposition: ~A~%" result1))
			      (when result1
				    (setq found-match t)
                                    (if (>= *verbose* 5)
                                      (format t "~%depth ~s method ~s" depth m))
				    (dolist (r result1)
                                      (if (>= *verbose* 5)
                                        (format t "~%depth ~s reduction ~s" depth r))
					    (setq currenttasklist1 
						  (cons (append r (cdr tasklist1)) 
							remaining))
					    (seek-plans currenttasklist1 state partial-plan
							newdepth which-plans protections)
					    (and *plans-found* (eq which-plans :first)
						 (return-from seek-plans nil)))))))))
        (when (not found-match)
          (if (>= *verbose* 2)
            (format t "~%depth ~s cutoff -- couldn't solve task ~s"
                    depth task1)))))))

;;; ------------------------------------------------------------------------
;;; Functions to create some of the output 
;;; ------------------------------------------------------------------------

(defun print-stats-header (label)
  (format t "~%~7@a Plans Mincost Maxcost Expansions Inferences  CPU time  Real time"
          label))

(defun print-stats (depth plans tasks inferences runtime realtime)
  (format t  "~%~6@a~6@a~8@a~8@a~11@s~11@s~10,3f~11,3f"
          depth (length plans)
          (if plans (apply #'min (mapcar #'plan-cost plans)) "-")
          (if plans (apply #'max (mapcar #'plan-cost plans)) "-")
          tasks inferences
          (/ runtime internal-time-units-per-second)
          (/ realtime internal-time-units-per-second)))

(defun plan-cost (plan)
  (if (null plan)
    0
    (+ (cadr plan) (plan-cost (cddr plan)))))

(defun shorterplan (plan)
   (cond ((null plan) nil)
	 ((not (equal 0 (car plan))) (cons (car (cdr plan)) (shorterplan (cddr plan))))
	 (t (shorterplan (cddr plan)))))

(defun shorterplan1 (plan)
   (cond ((null plan) nil)
	 ((not (equal 0 (car (cdr plan)))) (cons (car plan) (shorterplan1 (cddr plan))))
	 (t (shorterplan1 (cddr plan)))))

;;; ------------------------------------------------------------------------
;;; Top-level calls to the planner
;;; ------------------------------------------------------------------------

;;; List of possible values for VERBOSE in FIND-PLANS below
(defconstant *verbose-keys*
  '(((:stats) . 0)
    ((:abbreviated :short) . 0.5)
    ((:plans) . 1)
    ((:cutoffs :leaves) . 2)
    ((:tasks :nodes) . 3)
    ((:operators) . 4)
    ((:states) . 4.5)
    ((:methods :reductions) . 5)
    ((:states2 :methods2) . 5.5)
    ((:cutoffs2 :leaves2) . 6)
    ((:goals :nodes2) . 7)
    ((:atoms :state-atoms) . 8)
    ((:axioms :all) . 9)))

;;; FIND-PLANS looks for solutions to the planning problem named PROBLEM.
;;; The keyword arguments are as follows:
;;; - WHICH tells what kind of search to do.  Its values are as follows:
;;;   :FIRST          - depth-first search, returning the first plan found.
;;;   :ALL            - depth-first search for *all* plans.
;;;   :SHALLOWEST     - depth-first search for the shallowest plan in the
;;;                     search space (this usually is also the shortest plan).
;;;                     If there's more than one such plan, return the first.
;;;   :ALL-SHALLOWEST - depth-first search for all shallowest plans.
;;;   :ID-FIRST       - iterative deepening search, returning the first plan.
;;;   :ID-ALL         - iterative deepening search for all shallowest plans.
;;; - VERBOSE says how much debugging information to print.  Its values can be
;;;   either 0 through 9 or the values in *VERBOSE-KEYS*.
(defun find-plans (problem
                   &key (which *which*) (verbose *verbose*)
		   (debug *debug*))
  (let ((*print-pretty* *pp*)
        (*expansions* 0) (*inferences* 0)
        (total-expansions 0) (total-inferences 0)
        (old-expansions 0) (old-inferences 0)
        (*depth-cutoff* nil)
        (*plans-found* nil)
        (*verbose*)
	(*debug* debug)
        (state (get-state problem))
        (tasks (get-tasks problem))
        (*methods* (get-methods problem))
        (*operators* (get-operators problem))
        (*axioms* (get-axioms problem))
        (total-run-time 0) (total-real-time 0)
        new-run-time new-real-time)

    (or (and (numberp verbose)
             (setq *verbose* verbose))
        (and (keywordp verbose)
             (setq *verbose* (cdr (assoc verbose *verbose-keys* :test #'member))))
        (error "~s is not a permissible value for VERBOSE" verbose))
    
    (format t "~%---------------------------------------------------------------------------")
    (if (setq verbose (car (rassoc *verbose* *verbose-keys*)))
      (format t "~%Problem ~s, WHICH = ~s, VERBOSE = ~s ~s"
              problem which *verbose* verbose)
      (format t "~%Problem ~s, WHICH = ~s, VERBOSE = ~s"
              problem which verbose))
     
    (ecase which
      ((:id-first :id-all)
       (print-stats-header "Depth")
       (do ((*depth-cutoff* 0 (1+ *depth-cutoff*)))
           (*plans-found* nil)
         (if *gc* (gc))
         (setq new-run-time (get-internal-run-time)
               new-real-time (get-internal-real-time))
         (seek-plans1 state tasks nil 0 (if (eq which :id-first) :first :all))
         (setq new-run-time (- (get-internal-run-time) new-run-time)
               new-real-time (- (get-internal-real-time) new-real-time)
               total-run-time (+ total-run-time new-run-time)
               total-real-time (+ total-real-time new-real-time)
               total-expansions (+ total-expansions *expansions*)
               total-inferences (+ total-inferences *inferences*))               
         (print-stats *depth-cutoff* *plans-found* *expansions*
                      *inferences* new-run-time new-real-time)
         (and (equal *expansions* old-expansions)
              (equal *inferences* old-inferences)
              (return nil))  ; abort if nothing new happened on this iteration
         (setq old-expansions *expansions*
               old-inferences *inferences*)
         (setq *expansions* 0
               *inferences* 0)))
      
      ((:first :all :shallowest :all-shallowest)
       (if *gc* (gc))       
       (setq total-run-time (get-internal-run-time)
             total-real-time (get-internal-real-time))
       (seek-plans1 state tasks nil 0 which)
       (setq total-run-time (- (get-internal-run-time) total-run-time)
             total-real-time (- (get-internal-real-time) total-real-time))
      (setq total-expansions *expansions*
            total-inferences *inferences*)))
    
    (print-stats-header "Totals:")
    (print-stats "" *plans-found* total-expansions total-inferences
                 total-run-time total-real-time)
    (cond ((= *verbose* 0.5)
           (format t "~%Abbreviated plans:")
           (mapcar #'(lambda (plan) (format t "~%~s" (shorterplan1 plan)))
                   *plans-found*))
          ((>= *verbose* 1)
           (format t "~%Plans:")
           (mapcar #'(lambda (plan) (format t "~%~s" plan))
                   *plans-found*))
          (t *plans-found*))))

(format t "~2%~a~%" *version*)
