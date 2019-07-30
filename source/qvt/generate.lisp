
;;; Purpose: Generate lisp forms for a QVT mapping specification.

(in-package :qvt)

(defparameter *stream* *standard-output*
  "Dynamically bound so that it doesn't need to be passed in to every method.")

;;; These are the methods generated. 
(defgeneric qvt-go (transformation))
(defgeneric relation-check   (relation domain bindings))
(defgeneric relation-enforce (relation domain bindings))
(defgeneric relation-executor (relation bindings))
(defgeneric key-completer (relation bindings))
(defgeneric when-where (relation bindings))

;;; Default method, for when no WHEN, no WHERE. 
(defmethod when-where ((rel T) bindings) bindings)
  
(defgeneric qvt2lisp (obj &key &allow-other-keys))

(defmethod qvt2lisp ((obj |QVTToplevel|) &key (stream *standard-output*))
   (let ((*stream* stream))
    (let ((*package* (find-package :qvt))
	  (*print-level* nil)
	  (*print-length* nil)
	  (*print-miser-width* nil)
	  (*print-lines* nil)
	  (*print-pretty* t))
      (qvt2lisp (%transformation obj)))))

(defmethod qvt2lisp ((obj |RelationalTransformation|) &key)
  (with-slots (|ownedKey| |rule| |function| |name|) obj
    (format *stream* "~%;;; Generated ~A using qvt2lisp. " (now))
    (format *stream* "~2%(in-package ~S)" |name|)
    (pp-go-method obj)
    (pp-key-info |ownedKey|)
    (loop for relation in |rule| do
	  (qvt2lisp relation))
    (pp-functions |function|))
  (format *stream* "~2%;;; End of file.")
  obj)

(defmethod pp-go-method ((obj |RelationalTransformation|))
  (with-slots (|rule| |name|) obj
    (let ((tops (loop for r in |rule| when (eql :true (%is-top-level r)) collect r)))
      (format *stream*
	      "~2%~S"
	      `(defmethod qvt-go ((trans (eql ',(intern |name|))))
		"Toplevel method to execute all top relations"
		(let ((mofi:*model* (mofi:find-model :name ,|name|)))
		  ,@(loop for r in tops
			  collect `(relation-executor ',(intern (mof:%name r)) nil))))))))

(defmethod qvt2lisp ((obj (eql nil)) &key)
  "Default for when no data" nil)

(defmethod qvt2lisp ((rel |Relation|) &key)
  (with-slots (|name| |domain| |when| |where|) rel
    (let ((roots (mapcar #'(lambda (d) (varname (rel-variable d))) |domain|))
	  ;; POD This isn't correct! The domain can be declared neither check nor enforce
	  ;; and further, 
	  (check-name (intern (mofi:nickname (%typed-model (find-if #'%is-checkable |domain|)))))
	  (enforce-name (intern (mofi:nickname (%typed-model (find-if #'%is-enforceable |domain|)))))
	  (rel-name (intern |name| :qvt)))
      (format *stream* "~2%;;; ========== Relation ~A  ==========~%" rel-name)
      (pp-executor rel-name enforce-name check-name roots)
      (when (or |when| |where|) (pp-when-where rel))
      ;; Generate check, enforce and key-completer methods.
      (loop for d in |domain| 
	    do (qvt2lisp d :relation-name (intern |name| :qvt))))))

;;;=========================================
;;; Relation-executor
;;;=========================================
(defun pp-executor (rel-name enforce-name check-name roots)
  "Pretty print the relation-executor function."
  (declare (ignore where-lisp))
  (format *stream* "~%~S"
	  `(defmethod relation-executor ((rel (eql ',rel-name)) bindings)
	    "The mapping function of the relation, returns a list of binding sets for the argument variables."
	    (loop for checkset in (catch :no-match (relation-check ',rel-name ',check-name bindings))
	          for whenbinds = (catch :when-failed
				    (when-where ',rel-name (append-binds bindings checkset)))
     	          for key-completed = (when whenbinds
					(key-completer ',rel-name (append-binds bindings checkset whenbinds)))
	          for combined = (when whenbinds
				   (append-binds bindings checkset whenbinds key-completed))
	          when whenbinds do 
	          (relation-enforce ',rel-name ',enforce-name combined)
	          and collect (binds-keep-only combined ',roots)))))

(defvar *vars-in-scope* nil "Dynamically bound to collect variables.")

(defmethod qvt2lisp ((domain |RelationDomain|) &key relation-name)
  "Generate a lisp method for a domain pattern."
  (let ((domain-nick (intern (mofi:nickname (%typed-model domain)))))
    (cond ((%is-enforceable domain)
	   (unless (key-for-domain domain) 
	     ;; POD Ought to check whether there are key components sufficient to enforce
	     ;; the domain on the root object (This just looks for any key). 
	     (error "There is no Key object for the enforceable domain of ~A" relation-name))
	   (pp-relation-enforce domain domain-nick relation-name)
	   (pp-key-completer domain relation-name))
	  (t
	   (pp-relation-check domain domain-nick relation-name)))
    t))

;;;=========================================
;;; When-where
;;;=========================================
(defmethod pp-when-where ((rel |Relation|) &key)
  (with-slots (|name| |domain| |when| |where|) rel
    ;; The set of variables that can be sent are the variables used in the checkonly domains plus
    ;; formal parameters intersected with the variable used in the WHEN and WHERE forms.
    (let* ((transform (owner-of-type rel '|RelationalTransformation|))
	   (formals (formal-parameters transform (intern |name|)))
	   (all-vars 
	    (mapcar #'varname
		    (remove-duplicates 
		     (append 
		      (variables-used |when|) 
		      (variables-used |where|)
		      formals)
		     :test #'string=)))
	   (param-vars (remove-duplicates
			(intersection 
			 all-vars
			 (mapcar #'varname
				 (loop for d in |domain| 
				       unless (eql :true (%is-enforceable d))
				       append (variables-used d))))))
	   (enforce-all (mapcar #'varname
				 (loop for d in |domain| 
				       when (eql :true (%is-enforceable d))
				       append (variables-used d))))
	   (enforce-formal (intersection (mapcar #'varname formals) enforce-all))
	   (let-vars (set-difference all-vars param-vars))
	   (rel-name (intern |name|)))
      (format 
       *stream* "~2%~S"
       `(defmethod when-where ((rel (eql ',rel-name)) bindings)
	 "Filters and add bindings as required by the WHEN and WHERE clauses and key completion"
	 (with-bindings (,param-vars bindings :exception :unbound)
	   (unless (and ,@(mapcar #'(lambda (v) `(qvt-boundp ,v)) param-vars))
	     (vars ,@param-vars)
	     (error ,(format nil "Insufficient specification to when-where ~A" |name|)))
	   (let (,@(append (mapcar #'(lambda (v) `(,v +qvt-unbound+)) let-vars)
			   '((self +qvt-unbound+))))
	     (declare (ignorable self))
	     (with-when (,rel-name) ,@(qvt2lisp |when|))
	     (let ((keys (key-completer ',rel-name 
					(append-binds bindings (bind-vars ,@all-vars)))))
	       (with-where (,rel-name) 
		 (with-bindings (,enforce-formal keys :exception :unbound)
		   (declare (ignorable ,@enforce-formal))
		   ,@(qvt2lisp |where|)))
	       (append-binds keys (bind-vars ,@all-vars))))))))))

(defmacro bind-vars (&rest vars)
  "Create a binding structure for variables named in VARS. The variables must
   be bound (at least to +qvt-unbound+) in the context of this macro."
  `(append ,@(mapcar #'(lambda (v) `(unless (eql ,v +qvt-unbound+) (list (cons ',v ,v)))) vars)))

;;; (bind-vars-to '?x 1 'y 2)
(defmacro bind-vars-to (&rest var-val-pairs)
  "Create a binding structure for variables named in VAR-VAL-PAIRS. 
   of the form var1 val1 ... varN valN. "
  `(append
    ,@(loop while var-val-pairs
	    for var = (pop var-val-pairs)
	    for val = (pop var-val-pairs)
	    collect `(unless (eql ,val +qvt-unbound+) (list (cons ,var ,val))))))


;;;=========================================
;;; Key-completer
;;;=========================================
(defun pp-key-completer (domain relation-name &key)
  "Print the key-completer method for RELATION-NAME."
  (let ((all-vars (mapcar #'varname (variables-used domain))))
    (format *stream* "~2%~S"
    `(defmethod key-completer 
      ((rel (eql ',relation-name)) bindings)
      "Produces additional bindings (and target objects!) as enabled by information about keys."
      (with-bindings (,all-vars bindings :exception :unbound)
	(let ,(mapcar #'(lambda (v) `(,(intern (format nil "~A-P" v)) (qvt-boundp ,v))) all-vars)
	  ;; These are the things doing all the work.
	  ,@(mapappend #'(lambda (templ) 
			   (obj-template-exp2key-making  templ domain))
		       (all-object-templs domain))
	  ;; And this check whether progress was made (and should therefore call itself again).
	  (if (or ,@(mapcar 
		     #'(lambda (v) `(and (qvt-boundp ,v) (not ,(intern (format nil "~A-P" v)))))
		     all-vars))
	      (key-completer ',relation-name (bind-vars ,@all-vars))
	      ;; Otherwise return bindings (not keyword argument pairs).
	      (remove-if #'qvt-unboundp 
			 (list ,@(mapcar #'(lambda (v) `(cons ',v ,v)) all-vars)) :key #'cdr))))))))


;;;	enforce domain rdbms t:Table {schema=s:Schema {}, 
;;;                                   name=cn,
;;;                    	              column=cl:Column {name=cn+'_tid', type='NUMBER' owner=t},
;;; 				      key=k:Key {name=cn+'_pk', owner=cl}}; 
(defmethod obj-template-exp2key-making ((exp |ObjectTemplateExp|) domain &key)
  "Return expressions (one for each Key clause for the argument ObjectTemplateExp.referredClass
   used by the key-completer to create a proxy-obj from the expression EXP."
  (with-slots (|referredClass| |part| |bindsTo|) exp
    (let* ((model-package (lisp-package (%typed-model domain)))
	   (class (intern |referredClass| model-package))
	   (transform (owner-of-type exp '|RelationalTransformation|)))
      (loop for key in (get-key-info-from-transform transform class)
	    ;; Get the properties that have names matching the key components in key component order.
	    ;; If the value is an object template (rather than a primitive or ocl expression, 
	    ;; that template must bind to some variable (Schema{} above binds to s).
	    for properties = (loop for key-comp in key
				   for ptempl = (find key-comp |part| :key #'%referred-property :test #'string=)
				   when (and ptempl (or (not (typep (%value ptempl) '|ObjectTemplateExp|))
							(%binds-to (%value ptempl)))) 
				   collect ptempl)
	    for vars = (mapcar #'varname
			       (remove-duplicates
				(loop for p in properties 
				      for val = (%value p)
				      append (if (typep val '|ObjectTemplateExp|) 
						 (list (%binds-to val))
						 (collect-ocl-vars (%value p))))))
	    for root-var = |bindsTo|
	    when (and root-var
		      (= (length key) (length properties))
		      (not (member root-var vars))) ; ...then we have means to make one.
	    collect 
	    `(when (and (qvt-unboundp ,(varname root-var)) ,@(mapcar #'(lambda (v) `(qvt-boundp ,v)) vars))
	      (setf ,(varname root-var)
	       (ensure-proxy-obj 
		:class ',class 
		:properties ',key
		:values (list ,@(mapcar #'(lambda (p) 
					    (let ((val (%value p)))
					      (if (typep val '|ObjectTemplateExp|)
						  (varname (%binds-to val))
						  (replace-ocl-vars (%value p)))))
					properties)))))))))

(defmethod get-key-info-from-transform ((transform |RelationalTransformation|) class)
  "Return a list of lists of key properties for the argument
   CLASS (a string designator) of RelationalTransformation TRANSFORM."
  (with-slots (|ownedKey|) transform
    (loop for k in |ownedKey| 
	  when (string= (string class) (%identifies k))
	  collect (mapcar #'intern (%part k)))))

(defun key-for-domain (domain)
  "Return the key associated root of this domain. (Currently
   just used to ensure that there is one."
  (declare (ignore domain))
  :nyi)

(defun pp-key-info (keys)
  "Generate a form that will allow looking up key properties given 
   an object name (qvt interned symbol)."
  (let ((temp-ht (make-hash-table)))
    (loop for key in keys do
	  (with-slots (|identifies| |part|) key
	    (pushnew (mapcar #'intern |part|) (gethash (intern |identifies|) temp-ht))))
    (format *stream* "~2%~S"
	    `(defun get-key-info (class &key object-set)
	      "Returns a list of key properties for the argument CLASS."
	      (if object-set
		  '(,@(loop for k being the hash-key of temp-ht collect k))
		  (case class
		    ,@(loop for k being the hash-key of temp-ht using (hash-value val)
			    collect (list k `',val))))))))

;;;=========================================
;;; Relation-check
;;;=========================================
(defun pp-relation-check (domain domain-nick relation-name)
  "Print the complete defmethod relation-check."
  (let ((*vars-in-scope* nil)
	(model-package (mofi:lisp-package (%typed-model domain))))
    (mvb (var class rest) (qvt2lisp (%pattern domain) :model-package model-package)
      (pushnew var *vars-in-scope*)
      (format *stream* "~2%~S"
	      `(defmethod relation-check
		((rel (eql ',relation-name))
		 (dom (eql ',domain-nick)) bindings)
		"Returns binding sets for a checked relation."
		(with-bindings (,*vars-in-scope* bindings :exception :symbol)
		  (with-trie-db (',(intern domain-nick model-package))
		    (let ((result
			   (qvt-query
			    bindings
			    ,+bq+ (,(intern (string class) model-package) ,+cm+,var)
			    ,@(mapappend #'(lambda (r) (list +bq+ r)) rest))))
		      (if (eql result :fail) (throw :no-match nil) result)))))))))

;;;=========================================
;;; Relation-enforce
;;;=========================================
(defun pp-relation-enforce (domain domain-nick relation-name)
  "Print the complete defmethod relation-enforce."
  (let ((*vars-in-scope* nil)
	(model-package (lisp-package (%typed-model domain))))
    (mvb (var class rest) (qvt2lisp (%pattern domain) :model-package model-package)
      (when var (pushnew var *vars-in-scope*))
      (format *stream* "~2%~S"
	      `(defmethod relation-enforce
		((rel (eql ',relation-name))
		 (dom (eql ',domain-nick)) bindings)
		"Updates trie-db as prescribed by the bindings of an enforced domain template"
		(with-bindings (,*vars-in-scope* bindings :exception :error)
		  (with-trie-db (',(intern domain-nick model-package))
		    (trie-add ,+bq+ (,class ,+cm+ ,var))
		    ,@(mapcar #'(lambda (r) `(trie-add ,+bq+ ,r)) rest))))))))

;;;=========================================
;;; Functions
;;;=========================================
(defun pp-functions (funcs)
  (loop for f in funcs do
	(with-slots (|name| |queryExpression| |ownedParameter|) f
	  (format *stream* "~2%~S"
		  `(defun ,(intern (string-upcase (c-name2lisp |name|)))
		    (self ,@(mapcar #'(lambda (p) (intern (string-upcase (string (var-decl--name p)))))
			       |ownedParameter|))
		    (declare (ignore self))
		    ,(replace-ocl-vars |queryExpression|))))))
	
;;;=========================================
;;; Low-level forms
;;;=========================================
(defun property-owner (class-name property-name)
  (or
    (when-bind (class (find-class class-name :errorp nil))
      (when-bind (slot (find property-name (mofi:mapped-slots class) 
			     :key #'closer-mop:slot-definition-name
			     :test #'string=))
	 (class-name (mofi:slot-definition-source slot))))
    (error "Could not find class defininig property ~A" property-name)))


(defmethod qvt2lisp ((pattern |PropertyTemplateItem|) &key object object-var model-package)
  "Generate a lisp form for a PropertyTemplateItem."
  (let ((val (%value pattern))
	(predicate (intern (format nil "~A.~A" 
				   (property-owner object (%referred-property pattern))
				   (%referred-property pattern))
			   model-package)))
    (format t "~% PropertyTemplateItem, val is ~A" predicate val)
    (etypecase val
      (keyword ; an enumeration value
       `((,predicate ,+cm+, object-var ,val))) ; POD symbol implies variable???
      (symbol ; variable
       (when val (pushnew (varname val) *vars-in-scope*))
       `((,predicate ,+cm+, object-var ,+cm+ ,(varname val))))
      (list  ; An executable form (used on enforce only?).
       `((,predicate ,+cm+ ,object-var ,+cm+ ,(replace-ocl-vars val))))
      ((or string number)
       `((,predicate ,+cm+ ,object-var ,val)))
      (|ObjectTemplateExp| ; recursive
       (qvt2lisp val :model-package model-package :predicate predicate :object-var object-var))
      (|CollectionTemplateExp| ; recursive
       (qvt2lisp val :model-package model-package :predicate predicate :object-var object-var)))))

(defmethod qvt2lisp ((pattern |ObjectTemplateExp|) &key model-package predicate object-var)
  "Generate a lisp form for an ObjectTemplateExp."
  (with-slots (|referredClass| |bindsTo| |part|) pattern
    (let ((class (intern |referredClass| model-package))
	  (var (varname |bindsTo|)))
      (pushnew var *vars-in-scope*)
      (if predicate ; called from PropertyTemplateItem
	  `((,predicate ,+cm+ ,object-var ,+cm+ ,var)
	    (,class ,+cm+ ,var)
	    ;; parts are always PropertyTemplateItem. 
	    ;; PTI.value is ( ObjectTemplateExp | CollectionTemplateExp | simple value )
	    ,@(mapappend 
	       #'(lambda (part) 
		   (qvt2lisp part :object class :object-var var :model-package model-package))
	       |part|))
	  (values ; called from toplevel (relation-check / relation-enforce)
	   var
	   class
	   (mapappend #'(lambda (part) 
			  ;; parts are always properties (but their values can be objects).
			  (qvt2lisp part :object class :object-var var :model-package model-package))
		      |part|))))))

(defmethod qvt2lisp ((pattern |CollectionTemplateExp|) &key model-package predicate object-var)
  "Generate a lisp form for a CollectionTemplateExp. Unlike ObjectTemplateExp, 
   can only be called from PropertyTemplateItem."
  (with-slots (|bindsTo| |member|) pattern
    (let ((set-var (when |bindsTo| (varname |bindsTo|))))
      (when set-var (pushnew set-var *vars-in-scope*))
      (let ((result
	     (mapappend
	      #'(lambda (mem) ; members are always ObjectTemplateExp (or CollectionTemplateExpression?)
		  (mvb (mem-var class rest) (qvt2lisp mem :model-package model-package)
		    (when mem-var (pushnew mem-var *vars-in-scope*))
		    ;; Predicate hooks it in to collection through second variable.
		    `((,predicate ,+cm+ ,object-var ,+cm+ ,(varname (%binds-to mem)))
		      (,class ,+cm+ ,mem-var)
		      ,@rest)))
		  |member|)))
	(if set-var ; can optionally bind the collection object to a variable. 
	    (cons `(,(intern (format nil "~A.collection" predicate) model-package) ,+cm+ ,object-var ,+cm+ ,set-var)
		  result)
	    result)))))

;;; Get it? WHEN has 'condition' WHERE has 'action'
(defmethod qvt2lisp ((w |WhenExpression|) &key)
  (loop for w in (%condition w) collect (qvt2lisp w)))

(defmethod qvt2lisp ((w |WhereExpression|) &key)
  (loop for w in (%action w) collect (qvt2lisp w :from-where t)))

(defmethod qvt2lisp ((stmt |RelationDomainAssignment|) &key from-where)
  (with-slots (|variable| |valueExp|) stmt
    (setf |valueExp| (shadow-ocl-accessors stmt)) ; pod therefore should be post-processing!
    (setf *zippy* stmt)
    (let ((body `(setf ,(varname |variable|) ,(replace-ocl-vars |valueExp|))))
      (if from-where
	  `(qvt-setq ((append-binds keys bindings) 
		      ,(mapcar #'varname (variables-used |valueExp|)))
	    ,body)
	  body))))


(defmethod qvt2lisp ((stmt |RelationCallExp|) &key from-where)
  (with-slots (|argument| |referredRelation|) stmt
    (let* ((rel-name (intern |referredRelation| :qvt))
	   (transform (owner-of-type stmt '|RelationalTransformation|))
	   (formal-params (mapcar #'varname (formal-parameters transform rel-name)))
	   ;; Args aren't necessarily variables, they could be expressions.
	   (arg-exps (mapcar #'(lambda (arg) (qvt2lisp arg)) |argument|))
	   (binds-to-form `(bind-vars-to ,@(mapappend #'(lambda (f v) `(',f ,v)) formal-params arg-exps))))
      (unless (= (length arg-exps) (length formal-params))
	(error "Incorrect specification of arguments to a RelationCallExp."))
      `(,(if from-where 'qvt-setq-where 'qvt-setq-when)
	,(loop for arg in arg-exps
	       for param in formal-params
	       when (symbolp arg) collect (list arg param))
	(relation-executor 
	 ',rel-name 
	 ,(if from-where 
	     `(append-binds keys ,binds-to-form)
	     binds-to-form))))))

(defmethod formal-parameters ((transform |RelationalTransformation|) relation-name)
  "Return the formal parameter (strings, no '?') of the relation RELATION-NAME
   of RelationalTranformation TRANSFORM."
  (with-slots (|rule|) transform
    (let ((rel (find relation-name |rule| :test #'string= :key #'%name)))
      (mapcar #'strip? (mapcar #'string (mapcar #'rel-variable (%domain rel)))))))

(declaim (inline ocl-var-p))
(defun ocl-var-p (obj)
  "Returns T if OBJ is an ocl variable. (It is in oclu and starts with '?')."
  (and (symbolp obj)
       ;(eql (symbol-package obj) (find-package :oclu)) ; pod +oclu+ ???
       (char= #\? (char (string obj) 0))))

(declaim (inline ocl-var-p))
(defun ocl-accessor-p (obj)
  "Returns T if OBJ is an ocl variable. (It is in oclu and starts with '?')."
  (and (symbolp obj)
       ;pod7(eql (symbol-package obj) (find-package :oclu)) ; pod +oclu+ ???
       (eql #\% (char (string obj) 0))))

(declaim (inline ocl-sym-p))
(defun ocl-sym-p (obj)
  (and (symbolp obj)
      (eql (symbol-package obj) (find-package :oclu)))) ; pod +oclu+ ???

(defmethod qvt2lisp ((obj symbol) &key)
  (unless (ocl-var-p obj) (error "Not an ocl variable: ~A ???" obj))
  (if (keywordp obj) obj (varname obj)))

(defmethod qvt2lisp ((obj string) &key) obj)
(defmethod qvt2lisp ((obj number) &key) obj)

(defmethod rel-variable ((d |RelationDomain|)) (%root-variable d))
(defmethod rel-variable ((d |PrimitiveTypeDomain|)) 
  (strcat "?" (%variable d))) ; put it on so you can strip it off later ;^)
  
(defmethod qvt2lisp ((stmt |PrimitiveTypeDomain|) &key)
  :primitive-type-domain-nyi)




;;;=========================================
;;; Utilities
;;;=========================================
(defun owner-of-type (node type)
  "Navigate the %owner slot starting at CHILD up to an object of type TYPE."
  (or (owner-of-type-aux node type)
      (error "~A is not owned by a ~A." node type)))

(defun owner-of-type-aux (node type)
  "Exists so error message on primary has meaningful CHILD value."
  (cond ((typep node type) node)
	((typep node '|QVTToplevel|) nil)
	(t 
	 (if-bind (owner (mof:%owner node))
   	   (owner-of-type-aux owner type)
	   (error "The %owner property of ~A is not set!" node)))))

;;; POD Someday someone will use two variables that differ only by case.
;;; But until then, this is more readable!
(defun varname (var)
  "Return a upcased [Is that OK?] interned variable name of VAR a string or symbol."
  (when (keywordp var) (error "what is this keyword doing here?"))
  (let ((str (string var)))
    (intern
     (string-upcase
      (if (eql #\? (char str 0)) str (strcat "?" str))))))

;;; POD Fix this so it does just one thing.
(defun replace-ocl-vars (form)
  "'varname' the ocl variables in FORM....um, and also intern in qvt function names."
  (cond ((null form) nil)
	((atom form) (cond ((ocl-var-p form) (varname form))
			   ;; POD This part belongs elsewhere -- function names
			   ((and (ocl-sym-p form)
				 (not (ocl-accessor-p form)))
			    (intern form :qvt))
			   (t form)))
	(t (cons (replace-ocl-vars (car form))
		 (replace-ocl-vars (cdr form))))))

(defun strip? (var)
  "VAR should be a variable using the OCL convention of starting with '?'.
   strip off the ?."
  (unless (eql #\? (char var 0)) (error "~S doesn't look like a variable." var))
  (subseq var 1))

;;; POD This and replace-ocl-vars really belong in post-processing, not qvt2lisp.
(defmethod shadow-ocl-accessors ((assign |RelationDomainAssignment|))
  "Replace all the accessor symbols with ones in the source/target package.
   The entire form (a RHS) is safely assumed to concern a single model....
   (POD 2008-03-31 had to import accessors from inherited models). 
   But don't do anything if the model is OCL. Return the RHS."
  (with-slots (|valueExp|) assign
    (let ((relation (owner-of-type assign '|Relation|))
	  (ocl (find-model :name :ocl)))
      (if-bind (ocl-vars (collect-ocl-vars |valueExp|))
	       (if-bind (var-model (loop for v in ocl-vars ; find first non-ocl model...
					 for model = (model-of-variable v relation)
					 unless (eql model ocl) return model))
			(shadow-ocl-accessors-aux |valueExp| (lisp-package var-model))
			|valueExp|)
       |valueExp|))))

(defun shadow-ocl-accessors-aux (form package)
  (cond ((null form) nil)
	((atom form) (if (ocl-accessor-p form) 
			 (progn (shadow form package) (find-symbol form package))
			 form))
	(t (cons (shadow-ocl-accessors-aux (car form) package)
		 (shadow-ocl-accessors-aux (cdr form) package)))))

(defmethod model-of-variable ((var-string string) (rel |Relation|))
  "Return the MOF model to which VAR belongs. VAR is a string representing an identifier in REL."
  (or 
   (when-bind (var (find var-string (%variable rel) :key #'var-decl--name :test #'string=))
     (loop for m in (remove-duplicates
		     (append 
		      (mapcar #'%typed-model (enforce-domains-of rel))
		      (mapcar #'%typed-model (checkonly-domains-of rel))
		      (list (find-model :name :ocl))))
	   when (find (var-decl--type var) (mofi:types m) :test #'string= :key #'class-name)
	   return m
	   finally (error "Post-processing relation ~A: Cannot find model defining type of variable ~A" 
			  (mof:%name rel) var-string)))
   (when (find var-string (primitive-domains-of rel) :key #'%variable :test #'string=)
     (find-model :name :ocl))
   ;; Search, all members of this qvt-mm model. 
   (when-bind (ote (loop for m across (mofi:members (mof:%of-model rel))
			 when (and (typep m '|ObjectTemplateExp|)
				   (string= (subseq (string (%binds-to m)) 1) var-string) ; drop #\?
				   (eql rel (owner-of-type m '|Relation|)))
			 return m))
     (mof::of-model (find-class (%referred-class ote))))
   (progn 
     (setf *zippy* rel)
     (error "Variable ~S not found in Relation ~A." var-string (mof:%name rel)))))


(defmethod enforce-domains-of ((rel |Relation|))
  "Return a list of the enforceable domains of Relation REL."
  (loop for d in (%domain rel) when (eql :true (%is-enforceable d)) collect d))

(defmethod checkonly-domains-of ((rel |Relation|))
  "Return a list of the checkable (and not enforceable) domains of Relation REL."
  (loop for d in (%domain rel) when (eql :true (%is-checkable d)) collect d))

(defmethod primitive-domains-of ((rel |Relation|))
  "Return a list of the checkable (and not enforceable) domains of Relation REL."
  (loop for d in (%domain rel) when (typep d '|PrimitiveTypeDomain|) collect d))

(defun collect-ocl-vars (form)
  "Return all the variables (strings, no ?) in the argument FORM."
  (remove-duplicates 
   (loop for atom in (flatten (mklist form)) ; not a particularly efficient impl...
	 when (ocl-var-p atom) collect (strip? (string atom)))
   :test #'string=))

(defun collect-ocl-accessors (form)
  "Return all the variables in the argument FORM."
  (remove-duplicates 
   (loop for atom in (flatten (mklist form)) ; not a particularly efficient impl...
	 when (ocl-accessor-p atom) collect atom)))

;;;-------------
(defmethod variables-used ((obj |RelationDomain|))
  "Return a list of variables (strings, no '?') used in OBJ."
  (variables-used (%pattern obj)))

(defmethod variables-used ((obj |PrimitiveTypeDomain|))
  (list (%variable obj)))

(defmethod variables-used ((obj |ObjectTemplateExp|))
  "Return a list of variables used in OBJ."
  (with-slots (|bindsTo| |part|) obj
    (remove-duplicates
     (append (when |bindsTo| (list (strip? (string |bindsTo|))))
	     (mapappend #'variables-used |part|))
     :test #'string=)))

(defmethod variables-used ((obj |WhenExpression|))
  (remove-duplicates
   (mapappend #'variables-used (%condition obj))
   :test #'string=))

(defmethod variables-used ((obj |WhereExpression|))
  (remove-duplicates
   (mapappend #'variables-used (%action obj))
   :test #'string=))

(defmethod variables-used ((obj |RelationCallExp|))
    (loop for a in (%argument obj)
	append (variables-used a)))

(defmethod variables-used ((obj |RelationDomainAssignment|))
  (with-slots (|valueExp| |variable|) obj
    (let ((lhs |variable|))
      (if (listp |valueExp|)
	  (cons lhs (mapappend #'variables-used |valueExp|))
	  (list lhs)))))

(defmethod variables-used ((obj |PropertyTemplateItem|))	  
  "Return a list of variables used in OBJ."
   (variables-used (%value obj)))

(defmethod variables-used ((obj symbol))
  (when (ocl-var-p obj) (list (strip? (string obj)))))

(defmethod variables-used ((obj string))
  (unless (zerop (length obj))
    (when (eql #\? (char obj 0)) (list (strip? obj)))))

(defmethod variables-used ((obj t))
  "Return a list of variables used in OBJ, its a list or variable symbol."
  (mapcar #'string (collect-ocl-vars obj)))

;;;-------------

(defmethod all-object-templs ((obj |RelationDomain|))
  "Return all ObjectTemplateExps (recursive) of the argument OBJ."
  (all-object-templs (%pattern obj)))

(defmethod all-object-templs ((obj |ObjectTemplateExp|))
  "Return all object templates (recursive) of the argument OBJ."
  (cons obj (mapappend #'all-object-templs (%part obj))))

(defmethod all-object-templs ((obj |PropertyTemplateItem|))
  (all-object-templs (%value obj)))

(defmethod all-object-templs ((obj t)) nil)


;;; enforce(r, <typed_model_k>) = create(r, < typed_model_k >) and delete(r, < typed_model_k >)

;;; <r_variable_set> is the set of variable (bindings) occuring in the relation. 

;;; CREATE(r, < typed_model_k >) =
;;; FORALL |<when_variable_set>|
;;;    (<when_condition>
;;;       IMPLIES
;;;         (FORALL |(<r_variable_set> minus (<when_variable_set> union <exclusive_domain_k_variable_set>)) |
;;;            (((<domain_1_pattern> and <domain_1_condition>)
;;;                 and ....
;;;              (<domain_k-1_pattern> and <domain_k-1_condition>)
;;;                 and ....
;;;              (<domain_k+1_pattern> and <domain_k+1_condition>)
;;;                 and ...
;;;              (<domain_n_pattern> and <domain_n_condition>))
;;;         IMPLIES
;;;           (NOT EXISTS |<exclusive_domain_k_variable_set>|
;;;             ((<domain_k_pattern> and <domain_k_condition>) and <where_condition>)
;;;                IMPLIES
;;;               ( // Assert that there are no remaining free vars other than the object
;;;                 // node vars of the domain pattern. pl see the section 'restrictions on
;;;                 // expressions used in the relational language, for a more detailed discussion.
;;;                ASSERT((<exclusive_domain_k_variable_set> MINUS GETOBJECTVARS(domain_k_pattern)) = NULL))
;;;                  AND
;;;                   FORALL OBJVAR IN (GETOBJECTVARS(domain_k_pattern))
;;;                  (create-or-update(OBJVAR.boundtemplate, objvar,
;;;                              |(<r_variable_set> MINUS <exclusive_domain_k_variable_set>)|))
;;;                   AND <where_condition> // Must hold after updating the target model
;;;              ) // IMPLIES
;;;          ) // IMPLIES
;;;       ) // FORALL
;;;   ) // IMPLIES
;;; ) // FORALL



