
(in-package :qvt)

;;; Purpose: Parse to scan for and catalog relation and function names.

(defun tryme ()
    (let ((*error-output* *null-stream*)
	  (mofi:*results* (make-instance 'mofi:processing-results)))
      (handler-bind
	  ((error #'(lambda (c)
		      (with-slots (mofi::conditions) mofi:*results*
			(vector-push-extend c mofi::conditions))
		      (return-from tryme mofi:*results*)))
	   (simple-warning #'(lambda (c) 
			       (with-slots (mofi::conditions) mofi:*results*
				 (vector-push-extend c mofi::conditions))
			       (muffle-warning)))
	   #+lispworks
	   (conditions:stack-overflow 
	    #'(lambda (c)
		(with-slots (mofi::conditions) mofi:*results*
		  (vector-push-extend c mofi::conditions))
		(return-from tryme mofi:*results*))))
	;(qvt:qvt-file2model :source-file #P"moss:qvt;examples;deljit2cm;deljit2cm.qvt")
	(qvt:qvt-file2model :source-file #P"moss:qvt;examples;uml2rdbms;example.qvt"))
      mofi:*results*))

;;; <topLevel> ::= ('import' <unit> ';' )* <transformation>*
;;; Returns *scope* object (a qvt-population).
(defparse |topLevel0| ()
    (loop while (eql (peek-token stream) '|import|)
	  do (read-token stream)
	  (parse |unit0|)
	  do (assert-token #\; stream))
    (let ((result (parse |transformation0|))
	  (tkn (read-token stream)))
      (unless (eql :eof tkn)
	(error "Line ~A: Tokens remaining after completion of parse: ~A."
	       *line-number* tkn))
      result))

;;; <unit> ::= <identifier> ('.' <identifier>)*
(defparse |unit0| ()
  (loop until (eql #\; (peek-token stream))
	do (add-type (read-token stream) *scope* :import-unit)
	when (eql #\. (peek-token stream))
	do (read-token stream)))

;;; <transformation> ::= 'transformation' <identifier>
;;;                      '(' <modelDecl> (',' <modelDecl>)* ')'
;;;                       ['extends' <identifier>]
;;;                      '{' <keyDecl>* ( <relation> | <query> )* '}'
(defparse |transformation0| ()
  (assert-token '|transformation| stream)
  (let ((model-name (read-token stream)))
    (setf *scope* (mofi:ensure-model model-name :force t
				:model-class 'qvt-population
				:package-use-list '(:cl :pod :ocl :mofi :tr :qvt)
				:model-n+1 mofi:*model*
				:suppress-load t
				:%%name model-name :%%type :transformation)))
  (assert-token #\( stream)
  (loop until (eql #\) (peek-token stream))
	do (parse |modelDecl0|)
	when (eql #\, (peek-token stream)) do (read-token stream))
  (read-token stream)
  (when (eql '|extends| (peek-token stream))
    (read-token stream)
    (read-token stream))
  (assert-token #\{ stream)
  (loop while (eql '|key| (peek-token stream))
	do (parse |keyDecl0|))
  (loop until (eql #\} (peek-token stream))
	for peek = (peek-token stream) 
	if (or (eql '|top| peek) (eql '|relation| peek)) do (parse |relation0|)
	else if (eql 'qvt::|function| peek) do (parse |functionDecl0|)
	else if (eql '|query| peek) 
	do (error "'query' is in the grammar, but not in the metamodel. (error with QVT spec)")
	else do (error 'qvt-parse-error 
		       :expected "'top' 'relation' 'function' 'query' or '}'"
		       :actual peek))
  (read-token stream)
  *scope*)

;;; Example: transformation umlToRdbms (uml:SimpleUML, rdbms:SimpleRDBMS)
;;; Note that uml and rdbms are identifiers introduce here.
;;; <modelDecl> ::= <modelId> ':' ( <metaModelId> | '{' <metaModelId> (',' <metaModelId>)* '}' )
(defparse |modelDecl0| ()
  (let ((|name| (parse |modelId|)) ; not zero, ok
	|usedPackage|)
    (add-type |name| *scope* :model)
    (assert-token #\: stream)
    (if (eql #\{ (peek-token stream)) ; POD Not sure about this interpretation.
	(progn
	  (error "Line ~A: POD doesn't know how to interpret <modelId> : { ..." *line-number*)
	  (read-token stream)
	  (loop until (eql #\} (peek-token stream))
		do (parse |metaModelId|) ; not zero
		when (eql #\, (peek-token stream)) do (read-token stream))
	  (read-token stream))
	(setf |usedPackage| (parse |metaModelId|)))
    ;; POD addtional metaModelID not implemented (Undocumented in spec?). 
    ;; Probably means packages nested in first metaModelId.
    (if-bind (model (find-model :name |usedPackage| :error-p nil))
	 (progn (setf (mofi:nickname model) |name|) 
		(pushnew model oclp:*in-scope-models*)) ; pod 8 why this?: :key #'mofi:nickname))
	 (error "Line ~A: No model with name ~A, while parsing in modelDecl0." 
		 *line-number* |name|))))

;;; POD Bugs in QVT Grammar: Is it '{' as grammar shows, or '(' like example shows. I like '('.
;;; <keyDecl> ::= 'key' <classId> '{' <propertyId> (, <propertyId>)* '}' ';'
(defparse |keyDecl0| ()
  (assert-token '|key| stream)
  (read-token stream)
  (assert-token #\( stream)
  (loop until (eql #\) (peek-token stream))
		do (parse |propertyId|) ; pod, may wish to ensure this is a model property.
		when (eql #\, (peek-token stream))
		do (read-token stream))
  (read-token stream)
  (assert-token #\; stream))

;;; <relation> ::= ['top'] 'relation' <identifier> 
;;;                ['overrides' <identifier>]
;;;                '{' <varDeclaration>* 
;;;                    (<domain> | <primitiveTypeDomain>)+
;;;                    [<when>] 
;;;                    [<where>] '}'
(defparse |relation0| ()
  (when (eql (peek-token stream) '|top|) (read-token stream))
  (assert-token '|relation| stream)
  (let ((|name| (read-token stream)))
    (add-type |name| *scope* :relation)
    (push (string |name|) (mofi:operator-strings *scope*))
    (let ((*scope* (make-instance '%%scope :%%name |name| :%%parent *scope* :%%type :relation)))
      (when (eql (peek-token stream) '|overrides|)
	(read-token stream)
	(read-token stream))
      (assert-token #\{ stream)
      (loop until (member (peek-token stream) '(|primitive| |checkonly| |enforce| |domain|))
	    do (parse |varDeclaration0|))
      (loop for peek = (peek-token stream)
	    until (member peek '(|when| |where| #\}))
	    when (member peek '(|checkonly| |enforce| |domain|))
	    do (parse |domain0|)
	    when (eql peek '|primitive|)
	    do (parse |primitiveTypeDomain0|))
      (when (eql '|when|  (peek-token stream)) (parse |when0|))
      (when (eql '|where| (peek-token stream)) (parse |where0|))
      (assert-token #\} stream))))

;;; <varDeclaration> ::= <identifier> (, <identifier>)* ':' <TypeCS> ';'
(defparse |varDeclaration0| ()
  (loop until (eql #\: (peek-token stream))
	do (add-type (read-token stream) *scope* :variable)
	when (eql #\, (peek-token stream)) do (read-token stream))
  (read-token stream)
  (with-ocl-reader (parse oclp::|Type|))
  (assert-token #\; stream))

;;; <domain> ::= [<checkEnforceQualifier>] 'domain' <modelId> <template>
;;;              ['implementedby' <OperationCallExpCS>]
;;;              ['default_values' '{' (<assignmentExp>)+ '}'] ';'
(defparse |domain0| ()
  (let* ((check/enforce (parse |checkEnforceQualifier0|))
	 (model-id (progn (assert-token '|domain| stream) (parse |modelId|))))
    (if-bind (model (mofi:find-model :nickname model-id :error-p nil))
       ;; POD I think it is a limitation of my tool that enforce/checkonly is at 
       ;; the granularity of the transformation. 
       (with-slots (source-model target-model) (%%parent *scope*) ; the mofi:model
	 (case check/enforce
	   (:checkonly (cond ((null source-model)
			      (setf source-model model))
			     ((not (eql source-model model))
			      (error "Line ~A: Model not known or not known as checkonly: ~A." 
				     *line-number* model-id))))
	   (:enforce (cond ((null target-model)
			    (setf target-model model))
			   ((not (eql target-model model))
			    (error "Line ~A: Model not known or not known as enforce: ~A." 
				   *line-number* model-id))))))
       (error "Line ~A: Unknown model: ~A" *line-number*  model-id))
    (let ((*scope* (make-instance '%%scope :%%name model-id  :%%parent *scope* :%%type :template)))
      (parse |template0|)
      (when (eql '|implementedby| (peek-token stream))
	(read-token stream)
	(parse |OperationCallExpCS|)) ; POD This isn't defined in my OCL!
      (when (eql '|default_values| (peek-token stream))
	(read-token stream)
	(assert-token #\{ stream)
	(loop until (eql #\} (peek-token stream))
	      do (parse |assignmentExp0|))
	(assert-token #\} stream))
      (assert-token #\; stream))))

;;; <primitiveTypeDomain> ::= 'primitive' 'domain' <identifier> ':' <TypeCS> ';'
(defparse |primitiveTypeDomain0| ()
  (assert-token '|primitive| stream)
  (assert-token '|domain| stream)
  (add-type (read-token stream) *scope* :variable)
  (assert-token #\: stream)
  (with-ocl-reader (parse oclp::|Type|))
  (assert-token #\; stream))

;;; <checkEnforceQualifier> ::= 'checkonly' | 'enforce'
(defparse |checkEnforceQualifier0| ()
  (let ((peek (peek-token stream)))
    (cond ((eql peek '|checkonly|) (read-token stream) :checkonly)
	  ((eql peek '|enforce|)   (read-token stream) :enforce)
	  (t :checkonly))))

#| "Bag" "Collection" "OrderedSet" "Sequence" "Set" )|#
;;; POD I think a better way is to look for Set, Sequence OrderedSet!!!
;;; POD In collection templates '(' occurs before '{' I use that to determine object/collection.
;;;  <template> ::= ( <objectTemplate> | <collectionTemplate> ) ['{' <OclExpressionCS> '}']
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

(defun propagate-to-relation (name scope type)
  "add-type of NAME to SCOPE and every scope upward."
  (with-slots (%%parent %%type) scope
    (when (null %%parent) (error "Line ~A: No relation within scope." *line-number*))
    (when (token-is name type scope) (error "Line ~A: ~A is already defined as ~A within scope." 
					    *line-number* name type))
    (add-type name scope :variable)
    (unless (eql :relation %%type)
      (propagate-to-relation name %%parent type))))

;;;  <objectTemplate>     ::= [ <variable> ] ':' <PathNameCS> '{' [ <propertyTemplateList> ] '}' 
(defparse |objectTemplate0| ()
  (when (eql #\: (peek-token stream 2))
    (propagate-to-relation (read-token stream) *scope* :variable))
  (assert-token #\: stream) ; always have the colon -- to disambiguate from OCL.
  (with-ocl-reader (parse oclp::|PathName|))
  (assert-token #\{ stream)
  (unless (eql #\} (peek-token stream))
     (parse |propertyTemplateList0|))
  (assert-token #\} stream))

;;;  <propertyTemplateList> ::= <propertyTemplate> (',' <propertyTemplate>)* 
(defparse |propertyTemplateList0| ()
  (parse |propertyTemplateItem0|)
  (loop while (eql #\, (peek-token stream))
	do (read-token stream)
	(parse |propertyTemplateItem0|)))

;;; XXX <propertyTemplate> ::= <identifier> '=' <OclExpressionCS>
;;; <propertyTemplateItem> ::= <identifier> '=' ( <template> | <OclExpression> )
(defparse |propertyTemplateItem0| ()
  (add-type (read-token stream) *scope* :attribute) ; POD This should not be necessary!
  (assert-token #\= stream)
  (let ((peek1 (peek-token stream))
	(peek2 (peek-token stream 2)))
    (if (or (eql #\: peek1) (eql #\: peek2))
	(parse |template0|)
	(with-ocl-reader (parse oclp::|OclExpression|)))))

;;; <collectionTemplate> ::= [<identifier>] ':' <CollectionTypeIdentifierCS> 
;;;                         '(' <TypeCS> ')' '{' [<memberSelection>] '}'
(defparse |collectionTemplate0| ()
  (when (eql #\: (peek-token stream 2))
    (propagate-to-relation (read-token stream) *scope* :variable))
  (assert-token #\: stream) ; always have the colon -- to disambiguate from OCL.
  (with-ocl-reader
    (parse oclp::|CollectionTypeIdentifier|))
  (assert-token #\( stream)
  (with-ocl-reader
    (parse oclp::|Type|))
  (assert-token #\) stream)
  (assert-token #\{ stream)
  (unless (eql #\} (peek-token stream))
     (parse |memberSelection0|))
  (assert-token #\} stream))

;;; <memberSelection> ::= (<identifier> | <template> | '_') 
;;;                       (',' (<identifier> | <template> | '_'))* '++' (<identifier> | '_')
(defparse |memberSelection0| ()
  (loop until (eql :plus-plus (peek-token stream)) 
	collect (let ((peek1 (peek-token stream))
		      (peek2 (peek-token stream 2)))
		  (cond ((or (eql peek1 #\:) (eql peek2 #\:)) (parse |template|))
			((eql peek1 #\_) :wildcard)
			(t (read-token stream))))
	unless (or (eql :plus-plus (peek-token stream))
		   (eql #\, (peek-token stream)))
	do (error 'qvt-parse-error 
		  :expected "++ or ," :actual (peek-token stream)))
  (read-token stream) ; ++
  (read-token stream))

#|
    (let ((peek1 (peek-token stream))
	  (peek2 (peek-token stream 2)))
      ;; member
      (cond ((or (eql peek1 #\:) (eql peek2 #\:)) (parse |template0|))
	    ((eql peek1 #\_) :wildcard)
	    (t (read-token stream)))
      ;; rest
      (loop while (eql #\, (peek-token stream))
	    do
	    (cond ((or (eql peek1 #\:) (eql peek2 #\:)) (parse |template0|))
		  ((eql peek1 #\_) :wildcard)
		  (t (read-token stream))))
      (when (eql :plus-plus (peek-token stream))
	(read-token stream)
	(read-token stream))))
|#

;;; <assignmentExp> ::= <identifier> '=' <OclExpressionCS> ';'
(defparse |assignmentExp0| ()
  (read-token stream)
  (assert-token #\= stream)
    (with-ocl-reader
      (parse oclp::|OclExpression|)))

;;; POD They need to get real! This is a either a 'RelationCalll'
;;; or a OCLExpression. These RelationCall things aren't OCL.
;;; <when> ::= 'when' '{' (<OclExpressionCS> ';')* '}'
(defparse |when0| ()
  (assert-token '|when| stream)
  (assert-token #\{ stream)
  (loop for tkn = (read-token stream) with count = 1
	when (eql tkn #\}) do (decf count)
	when (eql tkn #\{) do (incf count)
	when (zerop count) return nil))

;;; <where> ::= 'where' '{' (<OclExpressionCS> ';')* '}'
(defparse |where0| ()
  (assert-token '|where| stream)
  (assert-token #\{ stream)
  (loop for tkn = (read-token stream) with count = 1
	when (eql tkn #\}) do (decf count)
	when (eql tkn #\{) do (incf count)
	when (zerop count) return nil))

;;; Example function PrimitiveTypeToSqlType(primitiveType:String) : String;
;;; POD Request that the following be added to the spec?
;;; <functionDecl>  ::= 'function' <identifier> 
;;;                     '(' [ <identifier> ':' <OCLTypeCS> (',' <identifier> ':' <OCLTypeCS>)* ] ')' 
;;;                     ':' <oclTypeCS> '{'  <OCLExpression> '}'
(defparse |functionDecl0| ()
  (assert-token 'qvt::|function| stream)
  (push (string (read-token stream)) (operator-strings *scope*))
  (assert-token #\( stream)
  (loop for tkn = (read-token stream) with count = 1
	when (eql tkn #\() do (incf count)
	when (eql tkn #\)) do (decf count)
	when (zerop count) return nil)
  (assert-token #\: stream)
  (read-token stream) ; type, might not be sufficient?
  (assert-token #\{ stream)
  (loop for tkn = (read-token stream) with count = 1
	when (eql tkn #\{) do (incf count)
	when (eql tkn #\}) do (decf count)
	when (zerop count) return nil))


;;; POD new for 2008
;;; <OclExpressionCS> ::= <PropertyCallExpCS> | <VariableExpCS> | <LiteralExpCS> | <LetExpCS> |
;;;                       <IfExpCS> | '(' <OclExpressionCS> ')' | <template>























