
;;; <relation> ::= ['top'] 'relation' <identifier> 
;;;                ['overrides' <identifier>]
;;;                '{' <varDeclaration>* 
;;;                    (<domain> | <primitiveTypeDomain>)+
;;;                    [<when>] 
;;;                    [<where>] '}'
(defparse |relation| (owner)
    (when (eql (peek-token stream) '|top|)
      (read-token stream))
    (assert-token '|relation| stream)
    (setf ++identifier++ (read-token stream))
    (when (eql (peek-token stream) '|overrides|)
      (read-token stream))
    (assert-token #\{ stream)
    (loop until ++test++ append (parse |varDeclaration|))
    (loop for peek = (peek-token stream)
	  until (member peek '(|when| |where| #\}))
	  when (member peek '(|checkonly| |enforce| |domain|)  ; ??? How
		       do (parse |domain|)
		       when (eql peek '|primitive|)
		       do (parse |primitiveTypeDomain|)
    (when (eql '|when|  (peek-token stream)) ++action++)
    (when (eql '|where| (peek-token stream)) ++action++)
    (assert-token #\} stream))))




(defmethod qvt2lisp ((pattern |PropertyTemplateItem|) &key object object-var model-package)
  "Generate a lisp form for an PropertyTemplateItem."
  (let ((val (%value pattern))
	(predicate (intern (format nil "~A.~A" 
				   (property-owner object (%referred-property pattern))
				   (%referred-property pattern))
			   model-package)))
    (format t "~% ~A PropertyTemplateItem, val is ~A" predicate val)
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
       (let (result)
	 (mvb (set-var var rest) (qvt2lisp val :model-package model-package)
	   (VARS set-var object-var predicate)
	   (setf result  `((,predicate ,+cm+ ,object-var ,+cm+ ,var) ,@rest))
	   (when set-var (setf result (cons `(,(intern (format nil "~A.collection" predicate) model-package)
					      ,+cm+ ,object-var ,+cm+ ,set-var)
					    result))))
	 result)))))

(defmethod qvt2lisp ((pattern |ObjectTemplateExp|) &key model-package predicate object-var)
  "Generate a lisp form for an ObjectTemplateExp."
  (with-slots (|referredClass| |bindsTo| |part|) pattern
    (let ((class (intern |referredClass| model-package))
	  (var (varname |bindsTo|)))
      (when (null predicate) (break "predicate?"))
      (pushnew var *vars-in-scope*)
      `((,predicate ,+cm+ ,object-var ,+cm+ ,var)
	(,class ,+cm+ ,var)
	,@(mapappend 
	   #'(lambda (part) ; parts are always properties (but their values can be objects).
	       (qvt2lisp part :object class :object-var var :model-package model-package))
	   |part|)))))

(defmethod qvt2lisp ((pattern |CollectionTemplateExp|) &key model-package)
  "Generate a lisp form for a CollectionTemplateExp."
  (let ((set-variable (when-bind (var (%binds-to pattern)) (varname var))))
    (when set-variable (pushnew set-variable *vars-in-scope*))
    (VARS set-variable)
    (values ; commented out variables / object so I get something included.
     set-variable
     'fake-var
     (mapappend #'(lambda (mem) 
		    (mvb (mem-var class rest) (qvt2lisp mem :model-package model-package)
		      (when mem-var (pushnew mem-var *vars-in-scope*))
		      `(;(,predicate  ,+cm+ ,object-var ,+cm+ ,var)
			(,class ,+cm+ ,mem-var)
			,@rest)))
		(%member pattern)))))


(in-package :qvt)

(defmethod qvt2lisp ((pattern |PropertyTemplateItem|) &key object object-var model-package)
  "Generate a lisp form for an PropertyTemplateItem."
  (let ((val (%value pattern))
	(predicate (intern (format nil "~A.~A" 
				   (property-owner object (%referred-property pattern))
				   (%referred-property pattern))
			   model-package)))
    (format t "~% PropertyTemplateItem, val is ~A" val)
    (typecase val
      (keyword ; an enumeration value
       `((,predicate ,+cm+, object-var ,val))) ; POD symbol implies variable???
      (symbol 
       (when val (pushnew (varname val) *vars-in-scope*))
       `((,predicate ,+cm+, object-var ,+cm+ ,(varname val)))) ; POD symbol implies variable???
      (|ObjectTemplateExp| 
       (mvb (var class rest) (qvt2lisp val :model-package model-package)
	 ;;alreadydone (when var (pushnew var *vars-in-scope*))
	 `((,predicate ,+cm+ ,object-var ,+cm+ ,var)
	   (,class ,+cm+ ,var)
	   ,@rest)))
      (|CollectionTemplateExp|
       (let (result)
	 (mvb (set-var var rest) (qvt2lisp val :model-package model-package)
	   (VARS set-var object-var predicate)
	   (setf result  `((,predicate ,+cm+ ,object-var ,+cm+ ,var) ,@rest))
	   (when set-var (setf result (cons `(,(intern (format nil "~A.collection" predicate) model-package)
					      ,+cm+ ,object-var ,+cm+ ,set-var)
					    result))))
	 result))
      (list  ; An executable form (used on enforce only?).
       `((,predicate ,+cm+ ,object-var ,+cm+ ,(replace-ocl-vars val))))
      ;; I think in this case it is a string or number (no comma needed).
      (t `((,predicate ,+cm+ ,object-var ,val))))))

(defmethod qvt2lisp ((pattern |ObjectTemplateExp|) &key model-package)
  "Generate a lisp form for an ObjectTemplateExp."
  (let ((object   (intern (%referred-class pattern) model-package))
	(variable (when-bind (var (%binds-to pattern)) (varname var))))
    (when variable (pushnew variable *vars-in-scope*))
    (values
     variable
     object
     (mapappend #'(lambda (part) 
		    ;; parts are always properties (but their values can be objects).
		    (qvt2lisp part :object object :object-var variable :model-package model-package))
		(%part pattern)))))

(defmethod qvt2lisp ((pattern |CollectionTemplateExp|) &key model-package)
  "Generate a lisp form for a CollectionTemplateExp."
  (let ((set-variable (when-bind (var (%binds-to pattern)) (varname var))))
    (when set-variable (pushnew set-variable *vars-in-scope*))
    (VARS set-variable)
    (values ; commented out variables / object so I get something included.
     set-variable
     'fake-var
     (mapappend #'(lambda (mem) 
		    (mvb (mem-var class rest) (qvt2lisp mem :model-package model-package)
		      (when mem-var (pushnew mem-var *vars-in-scope*))
		      `(;(,predicate  ,+cm+ ,object-var ,+cm+ ,var)
			(,class ,+cm+ ,mem-var)
			,@rest)))
		(%member pattern)))))


(in-package :qvt)

(defmethod qvt2lisp ((pattern |CollectionTemplateExp|) &key model-package)
  "Generate a lisp form for an ObjectTemplateExp."
  (let (;(object   (intern (%element-type pattern) model-package))
	(variable (when-bind (var (%binds-to pattern)) (varname var))))
    (when variable (pushnew variable *vars-in-scope*))
    ;(VARS object) (break "object?")
    (values ; commented out variables / object so I get something included.
     variable
     :collection ;object
     (mapappend #'(lambda (mem) 
		    (mvb (var class rest) (qvt2lisp mem :model-package model-package)
		      (when var (pushnew var *vars-in-scope*))
		      `(;(,predicate  ,+cm+ ,object-var ,+cm+ ,var)
			(,class ,+cm+ ,var)
			,@rest)))
		(%member pattern)))))


(defparse |template0| ()
  (let* ((lb-pos (or (found-at-pos #'(lambda (x) (eql #\{ x)) stream) 100000))
	 (lp-pos (or (found-at-pos #'(lambda (x) (eql #\( x)) stream :max lb-pos) 100000)))
    (if (< lp-pos lb-pos)
	(parse |collectionTemplate0|)
	(parse |objectTemplate0|))
    (when (eql #\{ (peek-token stream))
      (read-token stream)
      (loop for tkn = (read-token stream) with count = 1
	    when (eql tkn #\}) do (decf count)
	    when (eql tkn #\{) do (incf count)
	    when (zerop count) return nil))))



  (let* ((lb-pos (or (found-at-pos #'(lambda (x) (eql #\{ x)) stream) 100000))
	 (lp-pos (or (found-at-pos #'(lambda (x) (eql #\( x)) stream :max lb-pos) 100000)))
    (let ((def (if (< lp-pos lb-pos)
		   (parse |collectionTemplate| :owner owner)
		   (parse |objectTemplate| :owner owner))))



#|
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
|#



;(defmacro when-relation-call (rel-name args)
;   (with-gensyms (result)
;      `(let ((,result (apply #'relation-executor ',rel-name ,args)))
;	(or ,result (return-from when-where nil)))))

(defun tryme ()
  (oclp:ocl-init)
  (setf *line-number* 1)
  (setf *tags-trace* nil)
  (with-vo (object-vector) (setf (fill-pointer object-vector) 0))
  (setf oclp:*in-scope-models* (list (mofi:find-model :name :ocl)))
  (let ((strm (open  #P"moss:qvt;examples;deljit2cm;deljit2cm.qvt" :direction :input))
	(mofi:*model* (mofi:find-model :name :qvt)))
    (unwind-protect
	 (progn
	   (setf *token-stream* (make-instance 'qvt-stream :stream strm))
	   ;(with-debugging (:parser 5)
	     ;(with-debugging (:lexer 5)
	     (parse-data *token-stream* '|topLevel0|)
	   (format t "~%=-=-=-=-=-=-=-=-=-=-=- Pass 2 .")
	   (close strm)
	   (setf strm (open  #P"moss:qvt;examples;uml2rdbms;example.qvt" :direction :input))
	   (setf *line-number* 1)
	   (with-slots (pod::stream pod::hold-stream) *token-stream*
	     (setf pod::stream strm pod::hold-stream strm))
	   ;(with-debugging (:parser 5)
	     ;(with-debugging (:lexer 5)
	   (qvt::post-process (parse-data *token-stream* '|topLevel|)))
      (close strm))))


(defmacro where-relation-call (rel-name args)
  `(apply #'relation-executor ',rel-name ,args))

;;; POD may not be necessary!
(defun supplied-p-only (&rest defaults-list)
  "DEFAULTS-LIST is a list of lists of the form (<var-keyword-name> value value-supplied-p)
   The function returns a list (:var1 val1 ... :varN valN) suitable for apply."
  (loop for (keyword value supplied-p) in defaults-list
	when supplied-p collect keyword
	when supplied-p collect value))

(defmacro when-where-bindings (vars)
  `(loop for (var val) in (list ,@(mapcar #'(lambda (v) `(list ',v ,v)) vars))
    unless (eql val +qvt-unbound+) collect (cons var val)))


#| Original
(defun lt-query-aux (formulas)
  "FORMULAS is a conjunctive list of formulas."
  (flet ((unify* (&rest args)
	   (let ((result (apply #'unify-equal args)))
	     (if (eql result :fail) (return-from lt-query-aux nil) result))))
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
|#

#|
(defun pp-executor (rel-name enforce-name check-name roots)
  "Pretty print the relation-executor function."
  (declare (ignore where-lisp))
  (let ((root-keyargs (mapappend #'(lambda (v) `(,(kintern v) ,v)) roots)))
    (format *stream* "~%~S"
	    `(defmethod relation-executor 
	      ((rel (eql ',rel-name))
	       &key ,@(mapcar #'(lambda (v) `(,v ',v ,(intern (format nil "~A-P" v)))) roots))
	      "The mapping function of the relation, returns a list of binding sets for the argument variables."
	      (let ((supplied-p (supplied-p-only 
				 ,@(mapcar #'(lambda (v) 
					       `(list ,(kintern v) ,v 
						 ,(intern (format nil "~A-P" v))))
				       roots))))
		(loop for check-set in (relation-check ',rel-name ',check-name ,@root-keyargs)
		      for key-completed = (apply #'key-completer ',rel-name 
						 (append-args (binds2keyargs check-set) supplied-p))
		      for ww-filtered = (apply #'when-where ',rel-name 
					       (append-args
						(binds2keyargs (append-binds key-completed check-set))
						supplied-p))
		      for combined = (append-binds ww-filtered 
						   (append-binds key-completed 
								 (keyargs2binds supplied-p)))
		      do (apply #'relation-enforce ',rel-name ',enforce-name (binds2keyargs combined))
		      collect (binds-keep-only combined ',roots)))))))
|#
    



;;; A skolem-like object. Unfortunately needed because of dotted lists!!!
(defclass obj-proxy ()
  ((class    :initarg class)
   (keyprops :initarg :keyprops)
   (keyvals  :initarg :keyvals)
   (object 


(defmethod print-object ((obj obj-proxy) stream)
  (format stream "#<~A-by~{.~A~} (~{~S~^ ~})>"
	  (obj-proxy--class obj)
	  (obj-proxy--keyprops obj)
	  (obj-proxy--keyvals obj)))



(loop for p in formal-params
		      for a in arg-exps
		      when (symbolp a) collect (list p a))



(defun qvt-query-aux (&rest formulas)
  "FORMULAS is a conjunctive list of formulas. This was built from lt-query-aux, the trie-specific
   thing to unify. The principal difference is that it might call relation-query rather than 
   trie-query-all."
  (VARS formulas)
  (flet ((unify* (&rest args)
	   (let ((result (apply #'tr::unify-equal args)))
	     (if (eql result :fail) (return-from qvt-query-aux nil) result)))
	 (query-fn (formula) 
	   (case (car formula)
	     ((or identity relation-enforce) 
	      (format t "~% calling the ~A" (car formula))
	      (apply (car formula) (cdr formula)))
	     (t (trie-query-all formula)))))
    (let ((binding-sets
	   (loop for s-query in formulas
		 for new-binds = (loop for result in (query-fn s-query) collect (unify* s-query result)) then
		 (loop for bset in new-binds
		       for query = s-query do
		       (loop for b in bset do (setf query (subst (cdr b) (car b) query)))
		       append (loop for new-bset in (loop for result in (query-fn query) 
							  collect (unify* query result))
				    collect (append new-bset bset)))
		 finally (return new-binds))))
      (loop for bset in binding-sets
	    collect (remove-if #'(lambda (e) (eql (car e) (cdr e))) bset))))) ; (T . T)



; enforce domain rdbms s:Schema {name=pn};

;((?PN . "P1") (?P . #<|SimpleUML|:|Package| 221C3EA7>))


#| 
    (((?CN . "C3") 
      (?P . #<|SimpleUML|:|Package| 222A5C83>) 
      (?C . #<|SimpleUML|:|Class| 222A676F>))

    ((?CN . "C2") 
     (?P . #<|SimpleUML|:|Package| 222A5C83>) 
     (?C . #<|SimpleUML|:|Class| 222A66DB>)) 

    ((?CN . "C1") 
     (?P . #<|SimpleUML|:|Package| 222A5C83>) 
     (?C . #<|SimpleUML|:|Class| 222A642F>)))


      (|Table| '((|name| |schema|)))
      (|Key| '((|name| |owner|)))
      (|Column| '((|name| |owner|)))
      (|Schema| '((|name|))))))

PATH                OBJECT/PROPERTY REFERENCED     VALUE
(?T)                 --> Table                     ?T
(?T.schema ?S)       --> Schema                    ?S
(?T.schema.name ?CN) --> Schema.name               ?CN
(?T.column)          --> Schema.column             ?CL
(?T.column.name)     --> Schema.column.name        (ocl-+ ?CN "_tid")
(?T.column.type)     --> Schema.column.type        "NUMBER"
(?T.column.owner     --> Schema.column.type        ?T
(?T.key)             --> Schema.key                ?K
(?T.key.name)        --> Schema.key.name           (ocl-+ ?CN '_pk')
(?T.key.owner)       --> Schema.key.owner          ?CL

|#

(defun key-sym (key-struct)
  (car key-struct))

(defun key-obj (key-struct)
  (car (second key-struct)))

(defun key-props (key-struct)
  (cdr (second key-struct)))

; enforce domain rdbms s:Schema {name=pn};

(defmethod key-completer ((rel (eql '|PackageToSchema|)) bindings)
  (let ((key-assoc '((?S (|Schema|)) (?PN (|Schema| |name|)))))
    (append (match-bindings key-assoc bindings) bindings)))

(defun match-bindings (key-assoc bindings)
  (loop for (var . val) in bindings 
	for new-bind = nil
	when (when-bind (key-info (assoc var key-assoc))
	       (when (member (key-props key-info)
			     (get-key-info (key-obj key-info))
			     :test #'equal)
		 (let ((proxy-obj (ensure-proxy-obj :class (key-obj key-info)
						    :properties (key-props key-info)
						    :values (list val))))
		   (setf new-bind (cons '?S proxy-obj)))))
	collect new-bind))
		 

(DEFUN GET-KEY-INFO (OBJ &KEY OBJECT-SET)
  (IF OBJECT-SET
      '(|Column| |Table| |Key| |Schema|)
    (CASE OBJ
      (|Column| '((|name| |owner|)))
      (|Table| '((|name| |schema|)))
      (|Key| '((|name| |owner|)))
      (|Schema| '((|name|))))))



#|
(defun filter (var-names/supplied-p query-result)
  "Return a list structure (<free-vars> <query-bindings>) that filters out the 
   variables that were bound (and yet made it into lt-query). Filter out the 
   corresponding values from the result too."
  (let ((var-name-lis (mapcar #'car var-names/supplied-p))
	(var-supplied-p-lis (mapcar #'second var-names/supplied-p)))
    (list
     (loop for name in var-name-lis
	   for supplied-p in var-supplied-p-lis
	   unless supplied-p collect name)
     (loop for binding in query-result
	 collect (loop for val in binding
		       for supplied-p in var-supplied-p-lis
		       unless supplied-p collect val)))))
|#


(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|PackageToSchema|))
   (DOM (EQL '|uml|))
   &KEY
   (?PN '?PN ?PN-P)
   (?P '?P ?P-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?PN ?PN-P) (LIST '?P ?P-P))
            (LT-QUERY (?PN ?P)
                      `
                      (AND (|Package| , ?P)
                           (|Package.name| , ?P , ?PN))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|PackageToSchema|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?PN '?PN ?PN-P)
   (?S '?S ?S-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?PN ?PN-P) (LIST '?S ?S-P))
            (LT-QUERY (?PN ?S)
                      `
                      (AND (|Schema| , ?S)
                           (|Schema.name| , ?S , ?PN))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|ClassToTable|))
   (DOM (EQL '|uml|))
   &KEY
   (?CN '?CN ?CN-P)
   (?P '?P ?P-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?CN ?CN-P) (LIST '?P ?P-P) (LIST '?C ?C-P))
            (LT-QUERY (?CN ?P ?C)
                      `
                      (AND (|Class| , ?C)
                           (|Class.namespace| , ?C , ?P)
                           (|Package| , ?P)
                           (|Class.kind| , ?C "Persistent")
                           (|Class.name| , ?C , ?CN))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|ClassToTable|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?K '?K ?K-P)
   (?CL '?CL ?CL-P)
   (?CN '?CN ?CN-P)
   (?S '?S ?S-P)
   (?T '?T ?T-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?K ?K-P)
                  (LIST '?CL ?CL-P)
                  (LIST '?CN ?CN-P)
                  (LIST '?S ?S-P)
                  (LIST '?T ?T-P))
            (LT-QUERY (?K ?CL ?CN ?S ?T)
                      `
                      (AND (|Table| , ?T)
                           (|Table.schema| , ?T , ?S)
                           (|Schema| , ?S)
                           (|Table.name| , ?T , ?CN)
                           (|Table.column| , ?T , ?CL)
                           (|Column| , ?CL)
                           (|Column.name|
                            ,
                            ?CL
                            (OCL-+ OCLU::|?cn| "_tid"))
                           (|Column.type| , ?CL "NUMBER")
                           (|Table.key| , ?T , ?K)
                           (|Key| , ?K)
                           (|Key.name| , ?K (OCL-+ OCLU::|?cn| "_pk"))
                           (|Key.column| , ?K , ?CL))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|AttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?C ?C-P))
            (LT-QUERY (?C) ` (AND (|Class| , ?C))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|AttributeToColumn|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?T '?T ?T-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?T ?T-P))
            (LT-QUERY (?T) ` (AND (|Table| , ?T))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?PN '?PN ?PN-P)
   (?P '?P ?P-P)
   (?AN '?AN ?AN-P)
   (?A '?A ?A-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?PN ?PN-P)
                  (LIST '?P ?P-P)
                  (LIST '?AN ?AN-P)
                  (LIST '?A ?A-P)
                  (LIST '?C ?C-P))
            (LT-QUERY (?PN ?P ?AN ?A ?C)
                      `
                      (AND (|Class| , ?C)
                           (|Class.attribute| , ?C , ?A)
                           (|Attribute| , ?A)
                           (|Attribute.name| , ?A , ?AN)
                           (|Attribute.type| , ?A , ?P)
                           (|PrimitiveDataType| , ?P)
                           (|PrimitiveDataType.name| , ?P , ?PN))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|PrimitiveAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?SQLTYPE '?SQLTYPE ?SQLTYPE-P)
   (?CN '?CN ?CN-P)
   (?CL '?CL ?CL-P)
   (?T '?T ?T-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?SQLTYPE ?SQLTYPE-P)
                  (LIST '?CN ?CN-P)
                  (LIST '?CL ?CL-P)
                  (LIST '?T ?T-P))
            (LT-QUERY (?SQLTYPE ?CN ?CL ?T)
                      `
                      (AND (|Table| , ?T)
                           (|Table.column| , ?T , ?CL)
                           (|Column| , ?CL)
                           (|Column.name| , ?CL , ?CN)
                           (|Column.type| , ?CL , ?SQLTYPE))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|ComplexAttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?TC '?TC ?TC-P)
   (?AN '?AN ?AN-P)
   (?A '?A ?A-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?TC ?TC-P)
                  (LIST '?AN ?AN-P)
                  (LIST '?A ?A-P)
                  (LIST '?C ?C-P))
            (LT-QUERY (?TC ?AN ?A ?C)
                      `
                      (AND (|Class| , ?C)
                           (|Class.attribute| , ?C , ?A)
                           (|Attribute| , ?A)
                           (|Attribute.name| , ?A , ?AN)
                           (|Attribute.type| , ?A , ?TC)
                           (|Class| , ?TC))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|ComplexAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?T '?T ?T-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?T ?T-P))
            (LT-QUERY (?T) ` (AND (|Table| , ?T))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|SuperAttributeToColumn|))
   (DOM (EQL '|uml|))
   &KEY
   (?SC '?SC ?SC-P)
   (?C '?C ?C-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?SC ?SC-P) (LIST '?C ?C-P))
            (LT-QUERY (?SC ?C)
                      `
                      (AND (|Class| , ?C)
                           (|Class.general| , ?C , ?SC)
                           (|Class| , ?SC))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|SuperAttributeToColumn|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?T '?T ?T-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?T ?T-P))
            (LT-QUERY (?T) ` (AND (|Table| , ?T))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|AssocToFKey|))
   (DOM (EQL '|uml|))
   &KEY
   (?DCN '?DCN ?DCN-P)
   (?DC '?DC ?DC-P)
   (?SCN '?SCN ?SCN-P)
   (?SC '?SC ?SC-P)
   (?AN '?AN ?AN-P)
   (?P '?P ?P-P)
   (?A '?A ?A-P))
  (WITH-TRIE-DB ('|uml|)
    (FILTER (LIST (LIST '?DCN ?DCN-P)
                  (LIST '?DC ?DC-P)
                  (LIST '?SCN ?SCN-P)
                  (LIST '?SC ?SC-P)
                  (LIST '?AN ?AN-P)
                  (LIST '?P ?P-P)
                  (LIST '?A ?A-P))
            (LT-QUERY (?DCN ?DC ?SCN ?SC ?AN ?P ?A)
                      `
                      (AND (|Association| , ?A)
                           (|Association.namespace| , ?A , ?P)
                           (|Package| , ?P)
                           (|Association.name| , ?A , ?AN)
                           (|Association.source| , ?A , ?SC)
                           (|Class| , ?SC)
                           (|Class.kind| , ?SC "Persistent")
                           (|Class.name| , ?SC , ?SCN)
                           (|Association.destination| , ?A , ?DC)
                           (|Class| , ?DC)
                           (|Class.kind| , ?DC "Persistent")
                           (|Class.name| , ?DC , ?DCN))))))

(DEFMETHOD RELATION-DOMAIN
  ((REL (EQL '|AssocToFKey|))
   (DOM (EQL '|rdbms|))
   &KEY
   (?PKEY '?PKEY ?PKEY-P)
   (?FCN '?FCN ?FCN-P)
   (?FC '?FC ?FC-P)
   (?SRCTBL '?SRCTBL ?SRCTBL-P)
   (?FKN '?FKN ?FKN-P)
   (?S '?S ?S-P)
   (?FK '?FK ?FK-P))
  (WITH-TRIE-DB ('|rdbms|)
    (FILTER (LIST (LIST '?PKEY ?PKEY-P)
                  (LIST '?FCN ?FCN-P)
                  (LIST '?FC ?FC-P)
                  (LIST '?SRCTBL ?SRCTBL-P)
                  (LIST '?FKN ?FKN-P)
                  (LIST '?S ?S-P)
                  (LIST '?FK ?FK-P))
            (LT-QUERY (?PKEY ?FCN ?FC ?SRCTBL ?FKN ?S ?FK)
                      `
                      (AND (|ForeignKey| , ?FK)
                           (|ForeignKey.schema| , ?FK , ?S)
                           (|Schema| , ?S)
                           (|ForeignKey.name| , ?FK , ?FKN)
                           (|ForeignKey.owner| , ?FK , ?SRCTBL)
                           (|ForeignKey.column| , ?FK , ?FC)
                           (|Column| , ?FC)
                           (|Column.name| , ?FC , ?FCN)
                           (|Column.type| , ?FC "NUMBER")
                           (|Column.owner| , ?FC , ?SRCTBL)
                           (|ForeignKey.refersTo| , ?FK , ?PKEY))))))

