;;; FILE:  shop.lisp
;;; AUTHOR:  Dana S. Nau
;;; LAST MODIFIED:  4 March 1999
;;;
;;; SHOP (Simple Hierarchical Ordered Planner)
;;; Copyright (C) 1999  Dana S. Nau
;;;
;;; This program is free software; you can redistribute it and/or modify
;;; it under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 2 of the License, or
;;; (at your option) any later version.
;;;
;;; This program is distributed in the hope that it will be useful,
;;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with this program; if not, write to the Free Software
;;; Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.

;;; -----------------------------------------------------------------------
;;; Global, dynamically scoped variables.  Most of these could probably have
;;; been passed as parameters instead, but it would have been awkward
;;; -----------------------------------------------------------------------

(defparameter *version* "1.5 (4 March 1999)") ; current version
(defparameter *methods* nil)        ; methods in the current planning domain
(defparameter *operators* nil)      ; operators in the current planning domain
(defparameter *axioms* nil)         ; axioms in the current planning domain
(defparameter *inferences* 0)       ; number of logical inferences so far
(defparameter *expansions* 0)       ; number of task expansions so far
(defparameter *plans-found* nil)    ; list of plans found so far
(defparameter *depth-cutoff* nil)   ; maximum allowable depth for SEEK-PLANS 
(defparameter *verbose* 1)          ; default value for VERBOSE in FIND-PLANS
(defparameter *which* :first)       ; default value for WHICH in FIND-PLANS
(defparameter *gc* t)               ; default value for GC in FIND-PLANS
(defparameter *pp* t)               ; default vaoue for PP in FIND-PLANS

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
        ((consp expr) (union (extract-variables (car expr))
                             (extract-variables (cdr expr))))))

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
    (mapcar (lambda (bindings) (pairlis variables bindings))
            (seek-satisfiers goals state *axioms* variables 0 just-one))))

;;; SEEK-SATISFIERS is the workhorse for FIND-SATISFIERS.  For each
;;; proof of GOALS from AXIOMS, it returns the values of GOAL's variables
;;; that make the proof true.  Here are the other parameters:
;;;  - BINDINGS is the partial answer at the current node of the proof tree
;;;  - LEVEL is the current search depth, for use in debugging printout
;;;  - JUST1 is a flag saying whether to return after finding the 1st satisfier
(defun seek-satisfiers (goals state axioms bindings level just1)
  (setq *inferences* (1+ *inferences*))  
  (cond
   ((null goals)                        ; if no goals, then return BINDINGS
    (if (>= *verbose* 6)
      (indented-format level "+ satisfier at level ~s" level))
    (list bindings))
   (t                                   ; otherwise try to prove the goals
    (let ((goal1 (car goals)) (remaining (cdr goals)) (newlevel (1+ level))
          mgu1 answers new-answers found-match new-just1)
      (if (>= *verbose* 7) (indented-format level "+ goal ~S" goal1))
      (case (car goal1)
        ((not)
         ;; we just want to see if (CDR GOAL1) is satisfiable, so last arg is T
         (unless (seek-satisfiers (cdr goal1) state axioms nil newlevel t)
           (seek-satisfiers remaining state axioms bindings newlevel just1)))
        ((eval)
         (if (eval (cadr goal1))
           (seek-satisfiers remaining state axioms bindings newlevel just1)))
        (t
         ;; First, look for ways to satisfy GOAL1 from the atoms in STATE
         (dolist (r state)
           (unless (equal (setq mgu1 (unify goal1 r)) 'fail)
             (setq found-match t)       ; for debugging printout
             (if (>= *verbose* 8) (indented-format level "++ state-atom ~S" r))
             (setq new-answers (seek-satisfiers
                                (apply-substitution remaining mgu1)
                                state axioms
                                (apply-substitution bindings mgu1)
                                newlevel just1))
             (setq answers (union new-answers answers :test #'equal))
             (and new-answers just1 (return-from seek-satisfiers answers))))
         ;; Next, look for ways to prove GOAL1 from the axioms
         (dolist (r (gethash (car goal1) axioms))
           (unless (equal (setq mgu1 (unify goal1 (second r))) 'fail)
             (setq found-match t)       ; for debugging printout
             (if (>= *verbose* 8) (indented-format level "++ axiom ~S" r))
             (dolist (tail (cddr r))
               (if (eq (car tail) :first)
                 (setq new-just1 t
                       tail (cdr tail))
                 (setq new-just1 just1))
               (setq new-answers
                     (seek-satisfiers
                      (apply-substitution (append tail remaining) mgu1)
                      state axioms
                      (apply-substitution bindings mgu1)
                      newlevel new-just1))
               (setq answers (union new-answers answers :test #'equal))
               (if new-answers (if new-just1
                                 (return-from seek-satisfiers answers)
                                 (return nil))))))
         (if (and (>= *verbose* 6) (not found-match))
           (indented-format level "+ couldn't match goal ~s" goal1))
         answers))))))

;;; ------------------------------------------------------------------------
;;; Method and operator application
;;; ------------------------------------------------------------------------

;;; If OPERATOR is applicable to TASK in STATE, then APPLY-OPERATOR returns
;;; the resulting state.  Otherwise it returns FAIL.
(defun apply-operator (state task operator)
  (let* ((head (second operator))
         (deletions (third operator))
         (additions (fourth operator))
         (u (unify head task)))
    (cond ((equal u 'fail) 'fail)
          (t (dolist (d (apply-substitution deletions u))
               (setq state (remove d state :test #'equal)))
             (dolist (a (apply-substitution additions u))
               (pushnew a state :test #'equal))
             state))))

(defmacro operator-cost (operator)
  `(or (fifth ,operator) 1))

;;; If METHOD is applicable to TASK in STATE, then APPLY-METHOD returns the
;;; resulting list of reductions.  Otherwise it returns NIL.
(defun apply-method (state task method)
  (let (task-unifier state-unifiers answers pre tail)

    ;; see if the method's head unifies with TASK
    (setq task-unifier (unify (second method) task))
    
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

        (if answers (return answers))))))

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
        ((:operator) (push x (gethash (caadr x) operators)))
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

(defun seek-plans (state tasks partial-plan depth which-plans)
  (setq *expansions* (1+ *expansions*))
  (cond
   ;; if no tasks to accomplish, then we have an answer
   ((null tasks)
    (ecase which-plans
      (:shallowest (setq *depth-cutoff* (1- depth)
                         *plans-found* (list (reverse partial-plan))))
      (:all-shallowest (when (not (equal *depth-cutoff* depth))
                         (setq *plans-found* nil)
                         (setq *depth-cutoff* depth))
                       (push (reverse partial-plan) *plans-found*))
      ((:all :first) (push (reverse partial-plan) *plans-found*)))
    (if (>= *verbose* 2)
      (format t "~%** found plan ~s at depth ~s" (length *plans-found*) depth))
    (list nil))
   
   ;; else if we've hit the depth bound, then fail
   ((and *depth-cutoff* (>= depth *depth-cutoff*))
    (if (>= *verbose* 3) (format t "~%cutoff at depth ~s" depth)))
   
   ;; else look for plans recursively
   (t (let ((task1 (car tasks))
            (remaining (cdr tasks))
            (newdepth (1+ depth))
            (taskname (caar tasks))
            result1 found-match)
        (if (>= *verbose* 4) (indented-format depth "* task ~S" task1))
        (if (primitivep taskname)
          (dolist (m (gethash taskname *operators*))
            (setq result1 (apply-operator state task1 m))
            (unless (eq result1 'fail)
              (if (>= *verbose* 5)
                (indented-format depth "** operator ~s" m))
              (seek-plans result1 remaining
                          (cons (operator-cost m) (cons task1 partial-plan))
                          newdepth which-plans)
              (return-from seek-plans nil)))
          (dolist (m (gethash taskname *methods*))
            (when (setq result1 (apply-method state task1 m))
              (setq found-match t)
              (if (>= *verbose* 5)
                (indented-format depth "** method ~s" m))
              (dolist (r result1)    
                (seek-plans state (append r remaining) partial-plan
                            newdepth which-plans)
                (and *plans-found* (eq which-plans :first)
                     (return-from seek-plans nil))))))
        (when (not found-match)
          (if (> *verbose* 2)
            (format t "~%** couldn't match task ~s~%in state ~s"
                    task1 state)))))))

;;; ------------------------------------------------------------------------
;;; Functions to create some of the output 
;;; ------------------------------------------------------------------------

;;; debugging output, indented by INDENTATION number of spaces 
(defun indented-format (indentation &rest body)
  (format t "~%~A" (make-string indentation :initial-element #\space))
  (apply #'format (cons t body)))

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

;;; ------------------------------------------------------------------------
;;; Top-level calls to the planner
;;; ------------------------------------------------------------------------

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
;;; - VERBOSE says what information to print.  Its values are as follows:
;;;   0 = print some basic statistics about the search
;;;   1 = print the above, plus each plan found
;;;   2 = the above, plus success/failure messages at leaves of the search tree
;;;   3 = the above, plus a message each time the planner prunes a node
;;;   4 = the above, plus the task at each node of the planning tree
;;;   5 = the above, plus each method or operator that matches the task
;;;   6 = the above, plus success/failure messages at leaves of proof trees 
;;;   7 = the above, plus the goal at each node of each proof tree
;;;   8 = the above, plus each axiom or state-assertion that matches the goal
;;; - GC says whether to do a garbage collection before calling SEEK-PLANS
(defun find-plans (problem
                   &key (which *which*) (verbose *verbose*) (gc *gc*) (pp *pp*))
  (let ((*print-pretty* pp)
        (*expansions* 0) (*inferences* 0)
        (total-expansions 0) (total-inferences 0)
        (old-expansions 0) (old-inferences 0)
        (*depth-cutoff* nil)
        (*plans-found* nil)
        (*verbose* verbose)
        (state (get-state problem))
        (tasks (get-tasks problem))
        (*methods* (get-methods problem))
        (*operators* (get-operators problem))
        (*axioms* (get-axioms problem))
        (total-run-time 0) (total-real-time 0)
        new-run-time new-real-time)
    
    (format t "~%---------------------------------------------------------------------------")
    (format t "~%Problem ~s, searching for ~s"problem which)
    
    (ecase which
      ((:id-first :id-all)
       (print-stats-header "Depth")
       (do ((*depth-cutoff* 0 (1+ *depth-cutoff*)))
           (*plans-found* nil)
         (if gc (gc))
         (setq new-run-time (get-internal-run-time)
               new-real-time (get-internal-real-time))
         (seek-plans state tasks nil 0 (if (eq which :id-first) :first :all))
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
       (if gc (gc))       
       (setq total-run-time (get-internal-run-time)
             total-real-time (get-internal-real-time))
       (seek-plans state tasks nil 0 which)
       (setq total-run-time (- (get-internal-run-time) total-run-time)
             total-real-time (- (get-internal-real-time) total-real-time))
      (setq total-expansions *expansions*
            total-inferences *inferences*)))
    
    (print-stats-header "Totals:")
    (print-stats "" *plans-found* total-expansions total-inferences
                 total-run-time total-real-time)
    (if (>= *verbose* 1)
      (format t "~%Plans:~%~s" *plans-found*)
      *plans-found*)))

(format t "~2%SHOP version ~a, Copyright (C) 1998  Dana S. Nau.
SHOP is distributed under the terms of the GNU General Public License, and
comes with ABSOLUTELY NO WARRANTY.  For details, see the GNU General Public
License, a copy of which is in the file \"general-public-license.txt\"."
        *version*)
