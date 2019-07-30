;;; -*- Mode: Lisp; -*-

;;; Purpose: Unification Algorithm, mostly from Peter Norvig's
;;;          "Paradigms of Artificial Intelligence Programming"
;;; 
;;; Unification = a association between variables an expressions where:
;;;        (1) each variable is bound with at most one expression
;;;        (2) no variable bound appears in any bound expression
;;; ... (and the expressions are made to be the same ;^)

(in-package :trie)

;;; Norvig Page 353...
(defparameter *occurs-check* t "Should we do the occurs check?")

(defconstant no-bindings '((t . t))
  "Indicates pat-match success, with no variables.")

(declaim (inline get-binding))
(defun get-binding (var bindings)
  "Find a (variable . value) pair in a binding list."
  (assoc var bindings))

(declaim (inline binding-val))
(defun binding-val (binding)
  "Get the value part of a single binding."
  (cdr binding))

(declaim (inline lookup))
(defun lookup (var bindings)
  "Get the value part (for var) from the binding list."
  ;(format t "~% looking for ~A" var)
  (binding-val (get-binding var bindings)))

(declaim (inline extend-bindings))
(defun extend-bindings (var val bindings)
  "Add a (var . value) pair to a binding list."
  (cons (cons var val)
       ;; Once we add a "real" binding,
       ;; we can get rid of the dummy no-bindings
        (if (cl:and (eq bindings no-bindings))
          nil
          bindings)))

#|
(defun match-variable (var input bindings)
  "Does VAR match input? Uses (or updates) and returns bindings."
  (let ((binding (get-binding var bindings)))
    (cond ((not binding) (extend-bindings var input bindings))
          ((equal input (binding-val binding)) bindings)
          (t :fail))))
|#

(defun unify (x y &optional (bindings no-bindings))
  "See if x and y match with given bindings."
  (cond ((eql bindings :fail) :fail)
        ((eql x y) bindings)
        ((kvar-p x) (unify-variable x y bindings))
        ((kvar-p y) (unify-variable y x bindings))
        ((cl:and (consp x) (consp y))
          (unify (rest x) (rest y)
                 (unify (first x) (first y) bindings)))
        (t :fail)))

(defun unify-variable (var x bindings)
  "Unify var with x, using (and maybe extending) bindings."
  (cond ((get-binding var bindings)
         (unify (lookup var bindings) x bindings))
        ((cl:and (kvar-p x) (get-binding x bindings)) ; new (a) if both bound variables, unify against
         (unify var (lookup x bindings) bindings))     ; bound value (might be same as var).
        ((cl:and *occurs-check* (occurs-check var x bindings))
         :fail)
        (t (extend-bindings var x bindings))))

(defun occurs-check (var x bindings)
  "Does var occur anywhere inside x?"
  (cond ((eq var x) t)
        ((cl:and (kvar-p x) (get-binding x bindings))
         (occurs-check var (lookup x bindings) bindings))
        ((consp x)
         (cl:or (occurs-check var (first x) bindings)
                (occurs-check var (rest x) bindings)))
        (t nil)))

(defun subst-bindings (bindings x)
  "Substitute the value of variables in bindings into x,
   taking recursively bound variables into account."
  (cond ((eq bindings :fail) :fail)
        ((eq bindings no-bindings) x)
        ((and (kvar-p x) (get-binding x bindings))
         (subst-bindings bindings (lookup x bindings)))
        ((atom x) x)
        (t (pod:reuse-cons (subst-bindings bindings (car x))
			   (subst-bindings bindings (cdr x))
			   x))))

