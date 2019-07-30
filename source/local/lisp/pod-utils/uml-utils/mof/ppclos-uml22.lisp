
;;; Purpose : (pprint-mm :model ...) =  pprint the def-mm-class, def-mm-enum, def-mm-constraint.
;;;           (pprint-mm :ocl2lisp ...) = pprint defmethod ocl-constraint methods.
;;;           Uses trie content created by cmof2mop.lisp, uml2mop.lisp or uml1-to-mop.lisp
;;;           Note that creating OCL requires a loaded model (with its def-mm-constraint objects).
;;;           For now (2007-12-16) this still seems OK.  

(in-package :mofi)

(defgeneric pprint-mm (type &key model-name trie-db input-file output-file stream id &allow-other-keys))

(defun cmof-short-name (long-name)
  "Split the name (suffix) off the qualified LONG-NAME."
  (last1 (split (string long-name) #\-)))

(defun cmof-packages (long-name)
  "Split the packages (#\- delimited prefix from the qualified LONG-NAME."
  (butlast (split (string long-name) #\-)))

(declaim (inline query2.1 query2.2 query3.1 query3.2 query3.3))
(defun query2.1 (pred val2)
  "Return the first position from a query of a binary predicate."
  (second (trie-query `(,pred ?x ,val2))))

(defun query2.2 (pred val1)
  "Return the second position from a query of a binary predicate."
  (third (trie-query `(,pred ,val1 ?x))))

(defun query3.1 (pred val2 val3)
  "Return the first position from a query of a ternary predicate."
  (second (trie-query `(,pred ?x ,val2 ,val3))))

(defun query3.2 (pred val1 val3)
  "Return the second position from a query of a ternary predicate."
  (third (trie-query `(,pred ,val1 ?x ,val3))))

(defun query3.3 (pred val1 val2)
  "Return the third position from a query of a ternary predicate."
  (fourth (trie-query `(,pred ,val1 ,val2 ?x))))

;;; Typical uses is to file #P"lisplib:pod-utils;uml-utils;models;uml-new.lisp"
;;; But also used to source and target schema for QVT.
(defmethod pprint-mm ((type (eql :model)) &key model-name trie-db input-file output-file stream)
  "Toplevel function to print def-mm forms and ocl-constraint defmethods."
  (or output-file stream (error "Specify file or stream"))
  (let ((s (or stream (open output-file :direction :output :if-exists :supersede))))
    (with-trie-db (trie-db) 
      (pprint-mm-prologue s model-name 
			  (if input-file (truename input-file) "[no file specified]"))
      ;;pod7 - :derived-link uses the stuff from the classes-load, and therefor
      ;; probably belongs in the ;;print-mm :ocl2lisp.
      ;;(pprint-mm :derived-link :stream s)
      (pprint-mm :primitives :stream s :model-name model-name)
      (pprint-mm :enums :stream s :model-name model-name)
      (pprint-mm :classes :stream s :model-name model-name)
      (pprint-mm :abstract-p :stream s)
      (pprint-mm-epilogue s))
    (when output-file (close s))))

(defun pprint-mm-prologue (s model-name file)
  "Stuff printed to S (a stream) before the class definitions are printed."
  (format s "~%;;; Automatically generated from ~A by UML Testbed tools on ~A~%" file (now))
  (format s ";;; Load this file with ensure-model and load-model, not load.~%")
  (format s ";;; Before editing, consider whether edits belong in the generator rather than here.~2%")
  (format s "(in-package ~S)~%" model-name)
  )

(defun pprint-mm-epilogue (s)
  "Stuff printed to S (a stream) after the class definitions are printed."
  (format s "~2%;;; End of Output"))

;;; POD This belongs in utils.
(defun format-to-size (str length &optional (prefix " "))
  "Returns the string STR reformated: Remove #\Newlines and place new ones
   so that no lines except last are shorter than LENGTH. If PREFIX is specifed,
   start every line with that string."
  (flet ((pull-out (&optional target str)
	   (if str (cl-ppcre:regex-replace-all str target " ") str)))
    (if str
	(let ((long-str (string-trim '(#\Space) (cl-ppcre:regex-replace-all "[\\r\\n]" str " "))))
	  (setf long-str (reduce #'pull-out (list long-str "<html>" "</html>" "<body>" "</body>" "<head>" "</head>")))
	  (format nil (format nil "~~{~A ~~A~~^~~%~~}" prefix)
		  (mapappend #'(lambda (l) (split l #\Space :min-size length)) 
			     (split long-str #\Newline))))
      "")))

;;; pod7-sbcl --- BTW this memoizing stuff isn't needed, see compiler-macro on scan
(defvar *uml-scanners* (make-hash-table :test 'equal))
(defun uml-scanner (string)
  "Create or return a scanner -- a memoizer, really"
  (or (gethash string *uml-scanners*)
      (setf (gethash string *uml-scanners*)
	    (cl-ppcre:create-scanner string))))

;pod7-sbcl I have no idea what sbcl is complaining about.
(defun uml-scan-to-strings (regexp string)
  (mvb (success regs) (cl-ppcre:scan-to-strings (uml-scanner regexp) string)
       (when success regs)))

(declaim (inline uml-scan))
(defun uml-scan (regexp string)
  (cl-ppcre:scan (uml-scanner regexp) string))

#|
  2008-08-11:
    There is no declaration of :opposite in the metamodel, rather there is 
    a means to identify opposites as the two ends of an association where 

  Derivation of Property.opposite:
[1] If this property is owned by a class associated with a binary association, 
   and the other end of the association is also owned by a class, then opposite gives the other end.
   opposite = if owningAssociation->isEmpty() and association.memberEnd->size() = 2 then
      let otherEnd = (association.memberEnd->exluding(self))->any() in
         if otherEnd.owningAssociation->isEmpty() then otherEnd else Set{} endif
         else Set {}
      endif
|#
(defun uml-opposites (assoc)
  "If ASSOC, a symbol naming a cmof:Association, has two member ends that
   are Element/Attribute pairs (as opposed to one being an association) then 
   *I'm guessing* that the association is navigable in both directions and that 
   the slots are inverses. So this returns the pairs of inverses as 
   ((element  attr) (element  attr)) or nil if no opposite exists (not navigable)."
  (dbind (&optional end1 end2) (trie-query-all `(association.member-end ,assoc ?end))
    (when end2
      (setf end1 (third end1) end2 (third end2))
      ;; pod it would be nice to know what this 'unless' is about!
      ;; It is the case however in uml2.1.1 that they are all A_
      (unless (or (uml-scan "^A_" (string end1))
		  (uml-scan "^A_" (string end2)))
	(let ((one (split (string end1) #\-))
	      (two (split (string end2) #\-)))
	  (list (list (intern (first one)) (intern (second one)))
		(list (intern (first two)) (intern (second two)))))))))

(defun uml-general (assoc)
  "ASSOC names an association that generalizes the association using this function,
   but it isn't clear which of the member ends is being referred to in the generalization.
   *I'm guessing* that I can figure it out by looking at the domains of the two ends. (big IF)
   But I don't have a class precedence list yet, so I'll store the member ends named and
   figure it out in post processing. This function returns the member ends."
  (mapcar #'third (trie-query-all `(association.owned-end ,assoc ?end))))

(defmethod pprint-mm ((type (eql :primitives)) &key stream model-name)
  (let ((sorted (sort (mapcar #'second (trie-query-all '(primitive-type ?id))) #'string< :key #'cmof-short-name)))
    (loop for prim-id in sorted 
	  for general = (mapcar #'third (trie-query-all `(primitive.superclass ,prim-id ?super))) do
	  (let ((comment (third (trie-query `(comment ,prim-id ?comment)))))
	    (format stream "~%(def-mm-primitive ~S (~S ~{|~A|~^ ~})~% ~S ~%   ~S)~%" 
		    (cmof-short-name prim-id)
		    model-name (cmof-packages prim-id)
		    general 
		    (format-to-size comment 70))))))

(defmethod pprint-mm ((type (eql :enums)) &key stream model-name)
  (let ((sorted (sort (mapcar #'second (trie-query-all '(enumeration ?id))) #'string<)))
    (loop for enum-id in sorted do
	  (let ((comment (third (trie-query `(comment ,enum-id ?comment)))))
	    (format stream "~%(def-mm-enum |~A|~% (~S ~{|~A|~^ ~}) () (" 
		    (cmof-short-name enum-id) 
		    model-name (cmof-packages enum-id))
	    (loop for val in 
		  (sort (mapcar #'fourth (trie-query-all `(enumeration.literal ,enum-id ?lit-id ?val)))
			#'string<)
		  for i from 1 
		  when (zerop (mod i 5)) do (format stream "~%   ")
		  do (format stream "~S " val))
	    (format stream ")~%    ~S)~%" 
		    (format-to-size comment 70))))))

(defmethod pprint-mm ((type (eql :classes)) &key stream model-name)
  "Print the def-mm-class s-expressions."
  (loop for thing in '(datatype class) do
	(let* ((equivs (equiv-classes ; collect same class from every package. 
			(trie-query-all `(,thing ?id))
			:key #'(lambda (x) (cmof-short-name (second x)))))
	       (sorted (sort equivs #'string< 
			     :key #'(lambda (x) (cmof-short-name (second (car x)))))))
	  (if-bind (collisions (loop for e in sorted when (> (length e) 1) collect e))
	      (progn (loop for c in collisions do (format t "~2%Multi-Package Definition: ~A~{~%   ~A~}" 
							  (last1 (split (string (cadar c)) #\-))
							  (mapcar #'(lambda (x)
								      (format nil "~{~A~^::~}" 
									      (butlast (split (string x) #\-))))
								  (mapcar #'second c))))
		     (error "Multi-package definition NYI."))
	    (setf sorted (mapcar #'car sorted)))
	  (loop for predicate in sorted
		for class-id = (second predicate) 
		while predicate do
		(format stream "~3%(def-mm-~A |~A| (~S ~{|~A|~^ ~}) ~S" 
			(string-downcase (string thing))
			(cmof-short-name class-id)
			model-name (cmof-packages class-id)
			(mapcar #'third (trie-query-all `(class.superclass ,class-id ?super))))
		(if-bind (comment (third (trie-query `(comment ,class-id ?comment))))
			 (format stream "~%~S" (format-to-size comment 70))
			 (format stream "~%   \"\""))
		(pprint-mm :uml-slot :stream stream :id class-id)
		(format stream ")")
		(pprint-mm :constraint :stream stream :id class-id)
		(pprint-mm :operation :stream stream :id class-id)))))

(defmethod pprint-mm ((type (eql :uml-slot)) &key stream id)
  "Print the slot s-expressions for def-mm-class. id is a class-id"
  (format stream "~%  (~{(~A)~^~%   ~})"
  (loop for slot in ; sort slots alphabetically
	(mapcar #'second (sort (lt-query (?aname ?attr-id) 
					 `(and (class.attribute ,id ?attr-id)
					       (class.attribute.name ,id ?attr-id ?aname)))
				#'string< :key #'car)) with name 
	   collect
	   (strcat
		(format nil "~S" (setf name (fourth (trie-query `(class.attribute.name ,id ,slot ?name))))) ;name
		(format nil " :range ~S" (fourth (trie-query `(class.attribute.type ,id ,slot ?type))))
		(format nil " :multiplicity (~A" (fourth (trie-query `(class.attribute.lower ,id ,slot ?val))))
		(format nil " ~A )" (fourth (trie-query `(class.attribute.upper ,id ,slot ?val))))
		(pp-properties-chunk-1 id slot)
		(if-bind (str (pp-properties-chunk-2 id slot name)) (format nil "~%  ~A" str) "")
		(unless (zerop (length (comment-of slot)))
		  (format nil "~%    :documentation~%   ~S" (format-to-size (comment-of slot) 70)))))))

(defun pp-properties-chunk-1 (id slot)
  "Could be flet chunk of a string for printing."
  (strcat
   (if (trie-query `(class.attribute.is-derived-union ,id ,slot))
       (format nil " :is-derived-union-p t ") "")
   (if (trie-query `(class.attribute.is-readonly ,id ,slot))
       (format nil " :is-readonly-p t ") "")
   (if (trie-query `(class.attribute.is-composite ,id ,slot))
       (format nil " :is-composite-p t ") "")))

(defun pp-properties-chunk-2 (id slot name)
  "Could be flet chunk of a string for printing. Returns nil if null string."
  (declare (ignore name))
  (let ((ordered (trie-query `(class.attribute.is-ordered ,id ,slot)))
	(derived (trie-query `(class.attribute.is-derived ,id ,slot)))
	(pairs (trie-query-all `(class.attribute.subsetted-properties ,id ,slot ?p)))
	(redef (fourth (trie-query `(class.attribute.redefined-property ,id ,slot ?p))))
	(gens (uml-general (fourth (trie-query `(class.attribute.association ,id ,slot ?assoc)))))
	(def (fourth (trie-query `(class.attribute.default ,id ,slot ?d))))
	(q-opps (uml-opposites (fourth (trie-query `(class.attribute.association ,id ,slot ?assoc))))))
    (when (or ordered derived pairs redef gens def q-opps)
      (strcat
       (if ordered (format nil ":is-ordered-p t ") "")
       (if derived (format nil ":is-derived-p t ") "")
       (if pairs (format nil ":subsetted-properties ~S " (mapcar #'fourth pairs)) "")
       (if redef (format nil ":redefined-property ~S " redef) "")
       (if gens  (format nil ":specializes ~S " gens) "")
       (if def   
	   (format nil ":default ~S " 
		   (if (symbolp def) (intern (string-upcase (string def)) :keyword) def))
	   "")
       (if-bind (opps (find-if #'(lambda (x) (not (eql (car x) id))) q-opps))
		(format nil ":opposite ~S " opps)
		"")))))

(defmethod pprint-mm ((type (eql :abstract-p)) &key stream)
  "Print code to set the model's abstract-classes slot, so can be set in model-epilogue."
  (let ((names (mapcar #'second (trie-query-all `(class.is-abstract ?cname)))))
    (when names
      (format stream "~2%(with-slots (mofi::abstract-classes) *model*")
      (format stream "~%    (setf mofi::abstract-classes '~S)) " names))))

(defmethod pprint-mm ((type (eql :constraint)) &key stream id)
  "Print the def-mm-constraint s-expressions. ID is a class name."
  (loop for rule in (mapcar #'cdr (trie-query-all `(class.rule ,id ?rule-name)))
	for comment = (or (third (trie-query `(comment ,(second rule) ?comment))) "")
	for body = (or (third (trie-query `(rule.body ,(second rule) ?body))) "true")
	do
	(format stream "~2%(def-mm-constraint ~S ~S ~%    ~S~%    :operation-body ~S)"
		(second (split (string (second rule)) #\-))
		id
		(format-to-size comment 70)
		body)))

(defmethod pprint-mm ((type (eql :operation)) &key stream id)
  "Print the def-mm-operation s-expressions. ID is a class name."
  ;(setf stream *standard-output*)
  (let* ((rules (lt-query (?rule ?op)
			  `(and (class.operation ,id ?op)
			    (operation.rule ?op ?rule))))
	 (dups (gather-duplicates 
		(mapcar #'(lambda (x) (second (split (string (second x)) #\-))) rules)
		:test #'string=)))
    (when dups
      (mapcar #'(lambda (x) (warn "Multiple operations named ~A.~A (some are pre/post conditions)." id x)) dups))
    (loop for (rule op) in rules
	  for comment = (or (third (trie-query `(comment ,op ?comment))) "")
	  for body = (third (trie-query `(rule.body ,rule ?body))) 
	  for op-name = (second (split (string rule) #\-)) do
	  (when (and dups 
		     (member op-name dups :test #'string=)
		     (when-bind (spec (query3.3 'class.operation.body-condition id op))
		       (string= (string rule) (string spec))))
	    (format stream "~2%(def-mm-operation ~S ~S ~%    ~S~%    :body ~S"
		    op-name id comment body)
	    (when-bind (params (mapcar #'third (trie-query-all `(operation.parameter ,op ?param))))
	      (setf params 
		    (sort params #'< 
			  :key #'(lambda (x) (fourth (trie-query `(operation.parameter.position ,op ,x ?pos))))))
	      (format stream "~%    :parameters (list ~{~A~^~%                      ~})"
		      (loop for p in params 
			    for return-p = (string-equal 
					    "return"
					    (fourth (trie-query `(operation.parameter.direction ,op ,p ?dir))))
			    collect (format nil "(make-instance 'parameter :pname ~A :ptype '~S :return-p ~A)"
					    (if return-p "nil" (format nil "'|~A|" (car (last (split (string p) #\-)))))
					    (fourth (trie-query `(operation.parameter.type ,op ,p ?type)))
					    return-p))))
	    (format stream "~%  )")))))

(defun comment-of (slot-id)
  "Return the comment on class CLASS, slot SLOT. Slot is an attribute, not association."
  (or (third (trie-query `(comment ,slot-id ?comment))) ""))

(defmethod pprint-mm ((type (eql :constraints)) &key 
		      (stream *standard-output*)
		      (model (find-model :name :uml)))
  "This exists just so that I have an easy reference to the entire lisp-based
   constraint translations. Might be useful for debugging, but see also the
   tryme functions in ocl/utils.lisp."
  (loop for class being the hash-value of (types model) do
	(loop for op in (mofi:type-operations class) do
	   (format stream "~2%#|")
	   (format stream ";;; ~A" (operation-name op))
	   (pprint `(defmethod fake-constraint ((self ',(class-name class)))
		     ,(operation-lisp op)))
	   (format stream "~%|#"))))


;;;================================================
;;; Stuff for development and diagnostics
;;;================================================
#+debug
(defun write-model (node)
   (with-open-file (s "/home/pdenno/projects/sysml/source/readers/sysml.xml" 
		      :direction :output :if-exists :supersede)
      (xmlp:write-node node s)))

#+debug
(defun show-constraints (&key (stream *standard-output*))
  (loop for cs being the hash-value of (constraints/operations *model*) do
	(loop for c in cs 
	    when (typep c 'uml-operation) do 
	    (with-slots (cname comment body of-class uml-parameters) c
	      (format stream "~2%-- Operation Description: (class ~A) ~%~A"
		      of-class (format-to-size  comment 65 ";;;"))
	      (format stream "~%~A(~{~A : ~A; ~}) : ~A;" 
		      cname
		      (loop for p in uml-parameters 
			    unless (slot-value p 'parameter-return-p)
			    collect (slot-value p 'pname) 
			    and collect (slot-value p 'parameter-type))
			(when-bind (r (find-if #'paramter-return-p uml-parameters))
				   (paramter-type r)))
		(format stream "~%   ~A" body))
	    when (typep c 'uml-constraint) do
	      (with-slots (cname comment body of-class) c
		 (format stream "~2%-- Constraint Description: (class ~A) ~%~A"
			 of-class (format-to-size comment 65 ";;;"))
		 (format stream "~%~A() : Boolean;" cname)
		 (format stream "~%   ~A" body)))))

#+debug
(defun show-bad-constraints (&key (stream *standard-output*))
  (loop for cs being the hash-value of (constraints/operations *model*) with icount = 0 do
   (loop for c in cs 
	 when (typep c 'uml-operation) do 
	 (catch 'next-error
	   (with-slots (cname comment body of-class uml-parameters) c
	    (let ((cbody (if-bind (vars (remove-if #'parameter-return-p uml-parameters))
			    (strcat (add-def cname vars) (clean-body body))
			    (clean-body body))))
	      (handler-bind ((ocl-error 
			      #'(lambda (c)
				  (format stream "~2%-- Error number ~A" (incf icount))
				  (format stream "~%-- Operation ~A: (class ~A) ~%~A"
					  cname of-class (format-to-size  comment 65 "--"))
				  (format stream "~%   ~A~%" cbody)
				  (funcall (slot-value c 'conditions::reporter-function)
					   c *standard-output*)
				  (throw 'next-error nil))))
			  (oclp:ocl2lisp cbody :class-context of-class)))))
	 when (typep c 'uml-constraint) do
	 (catch 'next-error
	   (with-slots (cname comment body of-class) c
            (let ((cbody (clean-body body)))
	     (handler-bind ((ocl-error 
			     #'(lambda (c)
				 (format stream "~2%-- Error number ~A" (incf icount))
				 (format stream "~%-- Constraint '~A': (class ~A) ~%~A"
					 cname of-class (format-to-size comment 65 "--"))
				 (format stream "~%   ~A~%" cbody)
				 (funcall (slot-value c 'conditions::reporter-function)
					  c *standard-output*)
				 (throw 'next-error nil))))
			   (oclp:ocl2lisp cbody :class-context of-class))))))))








