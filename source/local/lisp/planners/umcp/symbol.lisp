(in-package "UMCP")

(export '(constants operator variables predicates primitive-tasks))
	  
;  SYMBOL module contains the functions for inputting the
;  operators, methods, and the initial state.

;------------------------------------------------------------------
; Macro definitions for symbol types

(defvar *CONSTANT-LIST* NIL)
(defvar *VARIABLE-LIST* NIL)
(defvar *PREDICATE-LIST* NIL)
(defvar *PRIMITIVE-TASK-SYMBOL-LIST* NIL)
(defvar *COMPOUND-TASK-SYMBOL-LIST* NIL)
(defvar *OPERATOR-TABLE* NIL)



(defun negation-of (predicate-symbol) 
" returns the negation of predicate-symbol: p -> ~p,  ~p -> p"
  (let ( (n (symbol-name predicate-symbol)))
       (if (char= #\~ (char n 0)) ; if negated
           (intern (subseq n 1)                  ); remove negation
           (intern (concatenate 'string "~" n))))); add negation

(defun negated? (predicate-symbol) 
  "returns whether the predicate symbol has a negation (~)in front"
  (char= #\~ 
	 (char (symbol-name predicate-symbol) 0)))

(defun negate-constraint (constraint)
  "return the negation of the constraint"
  (cond
   ((eq constraint 'T) 'F)
   ((eq constraint 'F) 'T)
   ((eq (first constraint) 'not) (second constraint))
   (T (list 'not constraint))))

  
(defun compute-constraint (constraint flag)
(if flag constraint (negate-constraint constraint)))

(defun absolute-pred (predicate-symbol)
"removes the negation from the predicate symbol"
(if (negated? predicate-symbol)
    (negation-of predicate-symbol)
  predicate-symbol))

(defun negate-literal (literal)
"Returns the negation of the literal"
(cons 
 (negation-of (first literal)) (rest literal)))

(defun negative-literal? (literal)
"returns whether literal is without negation"
(negated? (first literal)))



(defun var?           (V)    (get V 'var))
(defun make-var        (V)   
     (unless (var? V)
      (setf (get V 'var) T)
      (push V *VARIABLE-LIST*))
      V)

(defun constant?      (V)    (get V 'constant))
(defun make-constant  (V)    
  (unless (constant? V)
	  (setf (get V 'constant) T)
	  (push V *CONSTANT-LIST*))
  V)

(defun predicate?     (V)    (get V 'predicate))
(defun make-predicate (V)    
(let ((c 1))
  (when (listp V)
	(setq c (second V))
	(setq V (first V)))
	     
  (unless (predicate? V)
	  (setf (get V 'predicate) T)
	  (setf (get (negation-of V) 'predicate) T)
	  (set-criticality V c)
	  (set-criticality (negation-of V) c)
	  (push V  *PREDICATE-LIST*))))

(defun positive-ground-atom? (a)
  (and (predicate? (first a))
       (not (negated? (first a)))
       (every #'constant? (cdr a))))

(defun primitive-task-symbol? (V)    (get V 'primitive-task))
(defun make-primitive-task-symbol (V)
   (unless (primitive-task-symbol? V)
	  (setf (get V 'primitive-task) T)
	  (push V *PRIMITIVE-TASK-SYMBOL-LIST*))
  V)

(defun compound-task-symbol? (V)    (get V 'compound-task))
(defun make-compound-task-symbol (V)
(let ((c 1))
  (when (listp V)
	(setq c (second V))
	(setq V (first V)))
   (unless (compound-task-symbol? V)
	  (setf (get V 'compound-task) T)
	  (set-criticality v c)
	  (push V *COMPOUND-TASK-SYMBOL-LIST*))
  V))

(defun set-criticality (symbol val )
  (setf (get symbol :criticality) val))

(defun get-criticality (symbol)
  (or (get symbol :criticality) 1))
;------------------------------------------------------------------

(defmacro constants (&rest L)
"declare the constant symbols"
  `(dolist (x ',L) (make-constant x)))

;------------------------------------------------------------------

(defmacro variables (&rest L)
"declare the variable symbols"
 `(dolist (x ',L) (make-var x)))

;------------------------------------------------------------------

 (defmacro predicates (&rest L)
"declare the predicate symbols"
 `(dolist (x ',L) (make-predicate x)))

;------------------------------------------------------------------

(defmacro primitive-tasks (&rest L)
"declare the primitive-task symbols"
 `(dolist (x ',L) (make-primitive-task-symbol x)))

;------------------------------------------------------------------

(defmacro compound-tasks (&rest L)
"declare the compound-task symbols"
 `(dolist (x ',L) (make-compound-task-symbol x)))

;------------------------------------------------------------------

(setq *OPERATOR-TABLE* (make-hash-table :size 30 :rehash-threshold 0.5))

(defmacro operator (prim-task-symbol ARGS &key PRE POST)
"Input an operator definition"
    `(setf (gethash ',prim-task-symbol *OPERATOR-TABLE*)
           '(,ARGS ,PRE ,POST)))



;Initialize *OPERATOR-TABLE*
(defun clear-op-table()
(setq *OPERATOR-TABLE* (make-hash-table :size 30 :rehash-threshold 0.5))
(operator do-nothing nil :pre nil :post nil))

;------------------------------------------------------------------



;------------------------------------------------------------------

;
(defun get-op (prim-task-symbol ARGS)
"return the operator associated with task T"
   (let*
         ( (op (gethash prim-task-symbol *OPERATOR-TABLE*))
           (oldargs (first op))
           (pre (second op))
           (post (third op))
           (theta (mapcar #'cons  oldargs ARGS )))
         (list (sublis theta pre)
               (sublis theta post))))


(defun get-effect-preds(prim)
  "returns a list of predicates prim affects"
  (mapcar #'first 
	  (third (gethash prim *OPERATOR-TABLE*))))
;-------------------------------------------------------------------



(defun variables-in (expr)  
"returns a list of variables in expr with no duplicates"
  (unique-find #'var? expr))

(defun unique-find (predicate tree &optional found-so-far)
"returns a list of leaves satisfying the predicate with no duplicates"
(cond
    ((null tree) found-so-far)
    ((atom tree)
          (if (funcall predicate tree)
              (adjoin tree found-so-far)
              found-so-far))
    (T    (unique-find  predicate 
                       (first tree)
                       (unique-find predicate (rest tree) found-so-far)))))
(defun clear-symbols ()
  (dolist (s *CONSTANT-LIST*)
	  (setf (get s 'constant) NIL))
  (setf  *CONSTANT-LIST*  NIL)

  (dolist (s *VARIABLE-LIST*)
	  (setf (get s 'var) NIL))
  (setf  *VARIABLE-LIST* NIL)

  (dolist (s *PREDICATE-LIST*)
	  (setf (get s 'predicate) NIL))
  (setf *PREDICATE-LIST*  NIL)

  (dolist (s *PRIMITIVE-TASK-SYMBOL-LIST* )
	  (setf (get s 'primitive-task) NIL))
  (setf  *PRIMITIVE-TASK-SYMBOL-LIST* NIL)
  (primitive-tasks do-nothing)
  (dolist (s *COMPOUND-TASK-SYMBOL-LIST* )
	  (setf (get s 'compound-task) NIL))
  (setf  *COMPOUND-TASK-SYMBOL-LIST* NIL))

 (primitive-tasks do-nothing)


;;; Gloval Variables
(defvar *run-to-finish* T)
(defvar *show-refinement-ops* nil)      ;show refinement suggestion for
					;non-GUI uers when *run-to-finish* is T
(defvar *print-process* nil) ; 

;; variables used for GUI
(defvar *refinement-win-flag* nil)
(defvar *main-win-flag* nil)
(defvar *search-tree-win-flag* nil)
(defvar *info-win-flag* nil)
(defvar *print-pretty* nil)
(defvar *htn-win-flag* nil)
(defvar *display-win-flag* T)
(defvar *save-win-flag* nil)
(defvar resp nil) ; response

