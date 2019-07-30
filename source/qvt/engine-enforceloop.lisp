
(in-package :qvt)

;;; Purpose: Component necessary to run translated QVT transformations.

(defvar *zippy* nil "diagnostics")

(defstruct qvt-unbound)
(defconstant +qvt-unbound+ (make-qvt-unbound))

(declaim (inline qvt-boundp qvt-unboundp))
(defun qvt-boundp (val) (not (eql val +qvt-unbound+)))
(defun qvt-unboundp (val) (eql val +qvt-unbound+))

(defun qvt-install-instance (instance)
  "The function called by mm-root-supertype.initialize-instance (Model.install-instance-fn)
   to install instances in (in this case) the vo-object's object-extents hash table vector
   for the class of the instance."
  (with-vo (object-extents) 
    ;; In the MOF implementation, class-name is always a symbol (but does it matter)?
    (let ((class-name (class-name (class-of instance))))
      (unless (gethash class-name object-extents)
	(setf (gethash class-name object-extents)
	      (make-array 100 :adjustable t :fill-pointer 0)))
      (let ((vector (gethash class-name object-extents)))
	(vector-push-extend instance vector)))))

(defun model2tries (model-name)
  "Toplevel function to populate a tries DB with instances found in the 
   session-vo.object-extents for the model identified by MODEL-NAME."
  (with-model (model-name)
    (let ((db-name (intern (mof:nickname *model*) :qvt)))
      (ensure-trie-db db-name) ; This clears it too.
      (with-vo (object-extents)
	(with-trie-db (db-name)
	  (loop for vector being the hash-value of object-extents do
		(loop for inst across vector
		      when (eql *model* (%of-model inst)) do
		      (instance2tries inst))))))))

(defun instance2tries (inst)
  "Map an instance to tries."
  (let* ((class (class-of inst))
	 (class-name (class-name class)))
    (trie-add `(,(intern (string class-name)) ,inst)) ; interned in (lisp-package *model*)
    (loop for slot in (mapped-slots class)
	  for slot-name = (clos:slot-definition-name slot)
	  for val = (slot-value inst slot-name)
	  for predicate = (intern (format nil "~A.~A" class-name slot-name)) do
	  ;; Will need something special for ordered slots....
	  (when val
	    (typecase val
	       (ocl:|Collection|
		    (let ((val (ocl:value val)) )
		      (when (slot-definition-is-ordered-p slot)
			(let ((predicate-ordered (intern (format nil "~A.ordered" predicate) :qvt)))
			  (trie-add `(ordered-collection-p ,predicate))
			  (loop for v in val for i from 1 do
				(trie-add `(,predicate-ordered ,inst ,i ,v)))))
		      (loop for v in val do (trie-add `(,predicate ,inst ,v)))))
	       (t
		(trie-add `(,predicate ,inst ,val))))))))

;;; POD Oh so cheezy!!!
;;; POD It would be nice to do something a little less encompassing!!!
;;; And trie-query-all could be giant.....
(defmethod flush-domain ()
  "Iterate through all the two place predicates setting values."
  (with-model ("SimpleRDBMS")
    (let ((*package* (lisp-package *model*)))
      (with-trie-db ('|rdbms|) 
	(loop for pred being the hash-key of (db-predicates) 
	      for name = (second (split (string pred) #\.))
	      for slot = (when name (intern name *package*))
	      when slot do
	      ;; POD This needs to make collections, and where necessary add to them...
	      (loop for values in (trie-query-all `(,pred ?x ?y))
		    do (setf (slot-value (second values) slot) (third values))))))))
  
(defmethod relation-check :around (rel-name domain binds)
  (dbg-message :qvt 5 "~%   => Checkonly domain ~A.~A called with bindings set: ~%   ~S" rel-name domain binds)
  (let ((result (call-next-method)))
    (dbg-message :qvt 5 "~%   => Checkonly domain ~A.~A returning sets:" rel-name domain)
    (dbg-message :qvt 5 "~%~{     Set: ~S ~%~}" result)
    result))

(defmethod relation-enforce :around (rel-name domain binds)
  "This one does more than diagnosics! It also flushes objects."
  (dbg-message :qvt 5 "~%   => Enforce domain ~A.~A called with bindings ~S" rel-name domain binds)
  (let ((result (call-next-method)))
    (dbg-message :qvt 5 "~%   <= Enforce domain ~A.~A is returning." rel-name domain)
    (flush-domain)
    result))

(defmethod relation-enforce-loop :around (rel-name domain binds)
  (dbg-message :qvt 5 "~%   => Enforce loop domain ~A.~A called with bindings set: ~%   ~S" rel-name domain binds)
  (let ((result (call-next-method)))
    (dbg-message :qvt 5 "~%   => Enforc loop domain ~A.~A returning sets:" rel-name domain)
    (dbg-message :qvt 5 "~%~{     Set: ~S ~%~}" result)
    result))

(defmethod key-completer :around (rel-name binds)
  (dbg-message :qvt 5 "~%   => Key completer of ~A called with bindings:" rel-name)
  (dbg-message :qvt 5 "~%    (~{~S~^~%     ~}) "  binds)
  (let ((result (call-next-method)))
    (dbg-message :qvt 5 "~%   <= Key completer of ~A returning ~S" rel-name result)
    result))

(defmethod relation-executor :around (rel-name binds)
  (dbg-message :qvt 5 "~%=> Relation ~A called with bindings ~S" rel-name binds)
  (let ((result (call-next-method)))
    (dbg-message :qvt 5 "~%<= Relation ~A returning sets:" rel-name)
    (dbg-message :qvt 5 "~%~{     Set: ~S ~%~}" result)
    result))

(defmethod when-where :around (rel-name  binds)
  (dbg-message :qvt 5 "~%   => When-where ~A called with binding set:~%     Set: ~S" rel-name binds)
  (let ((result (call-next-method)))
    (dbg-message :qvt 5 "~%   <= When-where ~A returning ~S" rel-name result)
    result))


;;; POD may not be necessary!
(defun supplied-p-only (&rest defaults-list)
  "DEFAULTS-LIST is a list of lists of the form (<var-keyword-name> value value-supplied-p)
   The function returns a list (:var1 val1 ... :varN valN) suitable for apply."
  (loop for (keyword value supplied-p) in defaults-list
	when supplied-p collect keyword
	when supplied-p collect value))

(defun binds2keyargs (binding-set)
  "Return a list of (:var1 val1 ...:varN valN) suitable for apply. 
   Argument BINDING-SET is a of the form ((<varname1> . val1) ...(<varrnameN> . valN))
   such as returned from qvt-query-aux."
  (loop for (var . val) in binding-set
	collect (kintern var)
	collect val))

(defun bound-args (&rest args)
  "ARGS are of the form :key1 val1..keyN valN. Return
   a similarly structured list, eliminating those whose
   values are +qvt-unbound+"
  (loop while args
	for key = (pop args)
	for val = (pop args)
	unless (eql +qvt-unbound+ val)
	append (list key val)))

(defun keyargs2binds (key-args)
  "Given a set of arguments (:var1 val1 ...:varN valN),
   return the set ((?var1 . val1) ...(?varN . valN))."
  (loop while key-args collect (cons (varname (pop key-args)) (pop key-args))))

;;; POD the testing here may be for something that cannot occur. Needs thought.
(defun append-args (args1 args2)
  "ARG1 and ARG2 are lists of form (:key1 val1 ...:keyn valn). Append them
   but make sure that the same key isn't specified twice."
  (setf args1 (loop while args1 for key = (pop args1) for val = (pop args1)
		    unless (eql val +qvt-unbound+) collect key and collect val))
  (setf args2 (loop while args2 for key = (pop args2) for val = (pop args2)
		    unless (eql val +qvt-unbound+) collect key and collect val))
  (let ((key1 (loop for val in args1 for i from 0 when (evenp i) collect val))
	(key2 (loop for val in args2 for i from 0 when (evenp i) collect val)))
    (when-bind (multi-defs (intersection key1 key2))
      (loop for m in multi-defs
	    unless (equal (second (member m args1))
			  (second (member m args2)))
	    do (error "Variables specified multiply with differing values: ~S" m)))
    (append args1 args2)))


(defun append-binds-aux (bind-set1 &optional bind-set2 &key keep-set)
  "Merge two bindings sets, checking for consistent bindings (if duplicate keys). 
   If KEEP-SET is specified, only those bindings are returned."
  (setf bind-set1 (remove-if #'qvt-unboundp bind-set1 :key #'cdr))
  (setf bind-set2 (remove-if #'qvt-unboundp bind-set2 :key #'cdr))
  (if (null bind-set2)
      bind-set1
      (progn
	(loop for b1 in bind-set1
	      for b2 = (find (car b1) bind-set2 :key #'car)
	      when (and b2 
			(eql (car b2) (car b1))
			(not (equal (cdr b2) (cdr b1))))
	      do (error "Two values for binding: ~A ~A." b1 b2))
	(let ((result (remove-duplicates (append bind-set1 bind-set2) :key #'car)))
	  (if keep-set
	      (remove-if-not #'(lambda (x) (member x keep-set)) result :key #'car)
	      result)))))

(defun append-binds (&rest bind-sets)
  "Merge the argument bindings sets, checking for consistent bindings (if duplicate keys).
   You can call it with just one binding set, in which case it will clear out +qvt-unbound+"
  (setf (car bind-sets) (remove-if #'qvt-unboundp (car bind-sets) :key #'cdr))
  (reduce #'append-binds-aux bind-sets))

(defun binds-keep-only (binding-set keep-vars)
  "Return a binding with all bindings except those of variables
   in KEEP-VARS (a list of variable symbols) removed."
  (remove-if-not #'(lambda (b) (member (car b) keep-vars)) binding-set))

;;; This will have to go onto the session cookie!
(defparameter *proxy-obj-ht* (make-hash-table :test #'equal))

(defun ensure-proxy-obj (&key class properties values)
  "Create and return or just return a proxy-object for the CLASS 
   key PROPERTIES and key VALUES."
  (unless (= (length properties) (length values))
    (error "Malformed args to ensure-proxy-obj"))
  (let ((key (cons class (append properties values))))
    (if-bind (result (gethash key *proxy-obj-ht*))
	     (progn 
	       (dbg-message :qvt 5 "~2%  *****Retrieving target object ~S" result)
	       result)
	     (let ((result
		    (setf (gethash key *proxy-obj-ht*)
			  (apply #'make-instance class
				 (mapappend #'(lambda (k v) (list (kintern k) v))
					    properties values)))))
	       (dbg-message :qvt 5 "~2%  *****Creating target object ~S with keys ~A ~A"
			    result properties values)
	       result))))

(defun find-proxy-obj (&key class properties values (error-p t))
  "Like ensure-proxy-object but gets an error if ERROR-P T and does 
   not already exist."
  (or (gethash (cons class (append properties values)) *proxy-obj-ht*)
      (and error-p (error "No such proxy-obj: Class ~S, Properties ~S, Values ~S."
			  class properties values))))

(defun unify* (&rest args)
  (let ((result (apply #'tr::unify-equal args)))
    (if (eql result :fail) (error "fail") result)))

(defun qvt-query (bindings &rest formulas)
  "qvt-query-aux returns nil on failure of one formula and :fail on failure
   resulting from unify. It returns something with (T . T) in it when 'unifying'
   ground facts. It needs to return :fail on failure, (nil) on ground facts
   (means 'yes, but no bindings') and bindings otherwise."
  (let ((result (apply #'qvt-query-aux formulas)))
    (cond ((null result) nil)
	  ((eql result :fail) nil)
	  (t 
	   (loop for bset in result
		 collect 
		 (append-binds
		  bindings
		  (remove-if #'(lambda (e) (eql (car e) (cdr e))) bset)))))))
    
(defun qvt-query-aux (&rest formulas)
  "FORMULAS is a conjunctive list of formulas. This was built from lt-query-aux, it remains
   trie-specific, still used to to unify, just doesn't need the variable binding syntax and AND,
   and it removes (T . T) bindings -- which signify match object-to-object."
   (flet ((unify* (&rest args)
	   (let ((result (apply #'tr::unify-equal args)))
	     (if (eql result :fail) (return-from qvt-query-aux :fail) result))))
     (loop for s-query in formulas
	   for new-binds = (loop for result in (trie-query-all s-query) 
				 collect (unify* s-query result)) then
				 (loop for bset in new-binds
				       for query = s-query do
				       (loop for b in bset do (setf query (subst (cdr b) (car b) query)))
				       append (loop for new-bset in (loop for result in (trie-query-all query) 
									  collect (unify* query result))
						    collect (append new-bset bset)))
				 finally (return new-binds))))


(defmacro with-bindings (((&rest vars) execute-form &key exception) &body body)
  "Wrap BODY in a let where VARS are bound bindings from EXECUTE-FORM, but
   if no binding exists, do the EXCEPTION (:error :symbol :unbound)."
  (with-gensyms (result)
    `(let* ((,result ,execute-form)
	    ,@(mapcar #'(lambda (v) `(,v (find-binding ',v ,result :action ,exception))) vars))
      ,@body)))

(defun find-binding (var bindings &key (action :error))
  (let ((val (cdr (assoc var bindings))))
    (or 
     val
     (case action
       (:symbol var)
       (:unbound +qvt-unbound+)
       (:error (error "Binding not found for ~S." var))))))

(defun bind-or-unbound (var bindings)
  (or (cdr (assoc var bindings))
      +qvt-unbound+))


(defmacro qvt-setq ((&rest vars) form-returning-dotted)
  "Macro to setf binding of variables VARS lexically bound outside of BODY."
  (with-gensyms (result new-value)
    `(let ((,result ,form-returning-dotted))
      (when (cdr ,result) (error "QVT-SET multiple binding sets."))
      ,@(mapcar #'(lambda (v) 
		    `(let ((,new-value (find-binding ',(second v) (car ,result) :action :unbound)))
		      (unless (eql ,new-value +qvt-unbound+)
			(setf ,(first v)  ,new-value))))
		    vars))))


(defmacro with-when  ((rel-name) &body body)  
  "Does nothing but provide visual structuring and hide debugging."
  `(progn 
    (dbg-message :qvt 5 ,(format nil "~~% ---- Entering WHEN of ~A  ----" rel-name))
    ,@body
    (dbg-message :qvt 5 ,(format nil "~~% ---- Exiting WHEN of ~A  ----" rel-name))))

(defmacro with-where ((rel-name) &body body) 
  "Does nothing but provide visual structuring and hide debugging."
  `(progn 
    (dbg-message :qvt 5 ,(format nil "~~% ---- Entering WHERE of ~A  ----" rel-name))
    ,@body
    (dbg-message :qvt 5 ,(format nil "~~% ---- Exiting WHERE of ~A  ----" rel-name))))

		    
(defmacro when-where-bindings (vars)
  `(loop for (var val) in (list ,@(mapcar #'(lambda (v) `(list ',v ,v)) vars))
    unless (eql val +qvt-unbound+) collect (cons var val)))
	  
  
  
      