;;; -*- Mode: Lisp; Syntax: ANSI-Common-Lisp; -*-

;;; Copyright (c) 2004 Peter Denno
;;;
;;; Permission is hereby granted, free of charge, to any person
;;; obtaining a copy of this software and associated documentation
;;; files (the "Software"), to deal in the Software without restriction,
;;; including without limitation the rights to use, copy, modify,
;;; merge, publish, distribute, sublicense, and/or sell copies of the
;;; Software, and to permit persons to whom the Software is furnished
;;; to do so, subject to the following conditions:
;;;
;;; The above copyright notice and this permission notice shall be
;;; included in all copies or substantial portions of the Software.
;;;
;;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
;;; EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
;;; MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
;;; IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR
;;; ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF
;;; CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
;;; WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
;;;-----------------------------------------------------------------------

;;;
;;; Peter Denno
;;;  Date: 12/2/95 - on going.
;;;
;;; Generally applicable utilities. Some from Norvig's "Paradigms of
;;; Artificial Programming," Some from Kiczales et. al. "The Art of the
;;; Metaobject Protocol," some from Graham's "On Lisp"
;;;
(in-package :cl-user)

;;;=============================================
;;; From Paul Grahams's "On Lisp."
;;;=============================================
(declaim (inline single-p last1 mklist))

(defun single-p (lst)
  "List contains just one thing."
  (and (consp lst) (not (cdr lst))))

(defun last1 (lst)
  (car (last lst)))

(defun mklist (obj)
  "Make the argument a list if it isn't already."
  (if (listp obj) obj (list obj)))

(defun longer (x y)
  "Return true if x longer than y -- only for lists."
  (labels ((compare (x y)
             (and (consp x)
                  (or (null y)
                      (compare (cdr x) (cdr y))))))
    (if (and (listp x) (listp y))
        (compare x y)
      (> (length x) (length y)))))

;; This function definition is deprecated.
(defun bag-difference (a b &key (test #'eql) (key #'identity))
  "Like set-difference but removes from from A as many Xi member of B
   as are in B or all of them if that is more than A has."
  (let ((a-copy (copy-seq a)))
    (loop for elem in b
	  do (setq a-copy
		   (delete elem a-copy :test test :key key :count 1)))
    a-copy))

;;; Purpose: Return the combinations possible when selecting one item
;;;          from each of the argument sets.
;;;         Example: (combinations '(a) '(b c) '(d e))
;;;                   => ((A B D) (A B E) (A C D) (A C E))
;;; Arg: sets - lists
;;; Value: a list of lists. If the argument is nil, it returns nil.
(defun combinations (&rest sets)
  (cond ((null sets) nil)
	(t 
	 (flet ((combinations-aux (aset bset)
		  (cond ((not aset) bset)
			((not bset) aset)
			(t (loop for a in aset
				 append (loop for b in bset
					      collect (list a b)))))))
	   (loop for set in (reduce #'combinations-aux sets)
		 collect (flatten set))))))

(defun flatten (input &optional accumulator)
  "Return a flat list of the atoms in the input.
   Ex: (flatten '((a (b (c) d))) => (a b c d))"
  (cond ((null input) accumulator)
	((atom input) (cons input accumulator))
	(t (flatten (first input)
		    (flatten (rest input) accumulator)))))

(declaim (inline kintern))
(defun kintern (string &rest args)
  "Apply FORMAT to STRING and ARGS, upcase the resulting string and
 intern it into the KEYWORD package."
  (intern (string-upcase (apply #'format nil (string string) args))
	  (find-package "KEYWORD")))

(declaim (inline sintern))
(defun sintern (string &rest args)
  "Apply FORMAT to STRING and ARGS, upcase the resulting string and
 intern it into the current (*PACKAGE*) package."
  (intern (string-upcase (apply #'format nil (string string) args))))

(defun mapappend (fun &rest args)
  (loop until (some #'null args)
	append (apply fun (loop for largs on args
				collect (pop (first largs))))))

(defun mapnconc (fun &rest args)
  (loop until (some #'null args)
	nconc (apply fun (loop for largs on args
				collect (pop (first largs))))))

;;; Purpose: Return a list of pairs of elements from the argument list:
;;; Ex: (pairs '(a b c d)) => ((a b) (a c) (a d) (b c) (b d) (c d))
;;;
;;; Args: inlist - a list
(defun pairs (inlist)
  (loop for sublist on inlist
	while (cdr sublist)
	append
	(loop for elem in (cdr sublist)
	      collect `(,(first sublist) ,elem))))

;;; Purpose: Called by memoize, below. This returns
;;;          the memoized function. Norvig, Page 270.
;;; When you want to use this on &rest args use :test #'equal :key #'identity
;;; Args: fn - the function object.
;;;       name - the function symbol.
;;;       key - On what argument the result is indexed.
;;;       test - Either eql or equal, the :test of the hash table.
(defun memo (fn name key test)
  "Return a memo-function of fn."
  (let ((table (make-hash-table :test test)))
    (setf (get name 'memo) table)
    #'(lambda (&rest args)
	(let ((k (funcall key args)))
	  (multiple-value-bind (val found-p)
	      (gethash k table)
	    (if found-p
		val
	      (setf (gethash k table) (apply fn args))))))))
(defun debug-memo (fn name key test)
  "Like memo but prints *hit* on every hit."
  (let ((table (make-hash-table :test test)))
    (setf (get name 'memo) table)
    #'(lambda (&rest args)
	(let ((k (funcall key args)))
	  (multiple-value-bind (val found-p)
	      (gethash k table)
	    (if found-p
		(progn (princ " *HIT*") val)
	      (progn
		(princ " *miss*")
		(setf (gethash k table) (apply fn args)))))))))


;;; Purpose: memoize the argument function.
;;; Arguments as those in memo.
(defun memoize (fn-name &key (key #'first) (test #'eql) (debug nil))
  "Replace fn-name's global definition with a memoized version."
	  #-Allegro-V4.3 (format t "~%;;; Memoizing (~a) ~a ****" test fn-name)
	  #+Allegro-V4.3 (format t "~%;;; Memoizing ~a ****" fn-name)
  (if debug
      (setf (symbol-function fn-name)
	    (debug-memo (symbol-function fn-name) fn-name key test))
    (setf (symbol-function fn-name)
	  (memo (symbol-function fn-name) fn-name key test))))


;;; Clear the hash table from the function.
(defun clear-memoize (fn-name)
  "Clear the hash table from a memo function."
  (let ((table (get fn-name 'memo)))
    (when table (clrhash table))))

;;; Purpose: define a function and memoize it.
;;; Limitations: only useful for default arguments, i.e.,
;;;              key on first and test eql. In all other
;;;              cases call (memoize <fn> :key <key> :test <test>).
;;; POD Gets stuck when have a comment after args????
(defmacro defun-memoize (fn args &body body)
  `(memoize (defun ,fn ,args ,body)))

;;; defmemo Purpose: define a function and memoize it.
;;; Limitations: only useful for default arguments, i.e.,
;;;              key on first and test eql. In all other
;;;              cases call (memoize <fn> :key <key> :test <test>).
(let ((+memoized-fns+ nil))
  (defun system-clear-memoized-fns ()
    (mapcar #'(lambda (x) 
                (warn "Clearing memoized ~A" x) 
                (clear-memoize x))
            +memoized-fns+))
  (defun system-add-memoized-fn (fname)
    (pushnew fname +memoized-fns+))
  (defun system-list-memoized-fns ()
    +memoized-fns+)
  (defun system-forget-memoized-fns ()
    (setf +memoized-fns+ nil))
)

(defmacro defmemo (fname &body body)
  `(progn (defun ,fname ,@body)
     (eval-when (:load-toplevel)
       (memoize ',fname)
       (system-add-memoized-fn ',fname))))

;;; Purpose: Diagnostic (From Howard Stearns) that does
;;; (vars a b c) => (FORMAT *TRACE-OUTPUT* "~&a = ~S b = ~S c = ~S ~%" A B C)
(defmacro VARS (&rest variables)
  `(format *trace-output*
           ,(loop with result = "~&"
                  for var in variables
                  do
                  (setf result
                        (if (and (consp var)
                                 (eq (first var) 'quote))
                            (concatenate 'string result " ~S ")
                          (concatenate 'string result (string-downcase var) " = ~S ")))
                  finally (return (concatenate 'string result "~%")))
           ,@variables))

(defmacro mac (macro)
  `(pprint (macroexpand-1 ',macro)))

;;; Dirk H.P. Gerrits' "Lisp Code Walker" slides, ALU Meeting, Amsterdam, 2003. 
;;; With additional corrections (beyond that in his notes). 
(defvar *mea-hooks* (make-hash-table :test #'eq))
(defun macroexpand-all (form &optional env)
  "Macroexpand FORM recursively until none of its subforms can be further expanded."
  (multiple-value-bind (expansion macrop)
      (macroexpand-1 form env)
    (declare (ignore macrop))
    (let* ((key (and (consp form) (car form)))
           (hook (gethash key *mea-hooks*)))
      (cond (hook (funcall hook form env))
            ((and (consp form) (symbolp (car form)) (macro-function (car form)))
             (macroexpand-all expansion env))
            ((consp form) (cons (car form)
                                (mapcar #'(lambda (arg)
                                            (macroexpand-all arg env))
                                        (cdr form))))
            (t expansion)))))

(proclaim '(inline ht2list))
(defun ht2list (ht)
  "Return a list of the values in a hashtable."
  (loop for val being the hash-value of ht collect val))

(defun load-ht (ht key-value-pairs)
  "Load the argument hash table with the argument values
   provided in a flat list of <key> <value>. "
  (loop while key-value-pairs
	do
	(setf (gethash (pop key-value-pairs) ht)
	      (pop key-value-pairs)))
  ht)
  
(defmacro when-bind ((var expr) &body body)
  "Paul Graham ON LISP pg 145. when+let"
  `(let ((,var ,expr))
     (when ,var
       ,@body)))

(defmacro if-bind ((var expr) then else)
  `(let ((,var ,expr))
     (if ,var
         ,then 
       ,else)))

(defmacro when-bind* (binds &body body)
  "Paul Graham ON LISP pg 145. when+let*"
  (if (null binds)
      `(progn @body)
    `(let (,(car binds))
       (if ,(caar binds)
	   (when-bind* ,(car binds) ,@body)))))

(defmacro with-gensyms (syms &body body)
  "Paul Graham ON LISP pg 145. Used in macros to avoid variable capture."
  `(let ,(mapcar #'(lambda (s) 
		     `(,s (gensym)))
	  syms)
     ,@body))

(declaim (inline substring))
(defun substring (str1 str2)
  "Returns the place in str1 where str2 begins or nil if str2 is not in str1"
  (search str2 str1 :test #'string=))

(defun remove-extra-spaces (string)
  "Leave only one space between non-space characters of argument string."
  (let* ((len (length string))
         (new-string (make-array len :element-type 'character :fill-pointer 0)))
    (vector-push (char string 0) new-string)
    (loop for i from 1 to (1- len)
          unless (and (char= #\Space (char string i))
                      (char= #\Space (char string (1- i))))
          do (vector-push (char string i) new-string))
    new-string))

(defun break-line-at (string break-bag position)
  "Return the argument STRING with linefeeds inserted at some position past POSITION
   where a character in the break-bag is encountered."
  (let* ((len (length string))
         (new-string (make-array (* 2 len) :element-type 'character :fill-pointer 0)))
    (loop for ix from 0 to (1- (length string))
          with count = 0
          do (vector-push (char string ix) new-string)
          (incf count)
          when (and (> count position)
                    (find (char string ix) break-bag))
          do (vector-push #\Linefeed new-string)
          (setf count 0)
          finally (return new-string))))

(defmacro swap (x y)
  (with-gensyms (hold)
     `(let ((,hold ,x))
        (setf ,x ,y ,y ,hold))))

(defun read-string-to-list (string)
  (loop with val = nil and start = 0
	do (multiple-value-setq (val start)
	     (read-from-string string nil :eof :start start))
	until (eql val :eof)
	collect val))

(defun split (string c)
  "Like the perl split, split the string using the character. Return
   a list of substrings."
  (let ((result
         (loop for i from 0 to (1- (length string))
               with start = 0
               when (char= c (char string i))
               collect (subseq string start i) into result
               and do (setf start (1+ i))
               finally (return (append result (list (subseq string start)))))))
    (if (zerop (length (last1 result)))
        (butlast result)
      result)))

(defun name2initials (string)
  "For 'abc' return 'a'. For 'product_definition_formation' return 'pdf', etc."
  (let ((result (make-array 31 :element-type 'character :fill-pointer 0))
        (len (length string)))
    (vector-push (char string 0) result)
    (loop for i from 1 to (1- len)
          when (and (char= (char string i) #\_) (< i (1- len))) do
          (vector-push (char string (+ i 1)) result)
          (incf i))
    result))

(defun c-name2lisp (c-string)
  "aNameLikeThis --> a-name-like-this"
  (let* ((len (length c-string))
         (result (make-array (* 2 len) :element-type 'character :fill-pointer 0)))
    (loop for i from 0 to (1- len)
          for char = (char c-string i) do		  
          (when (upper-case-p char) (vector-push #\- result))
          (vector-push char result))
    (string-downcase result)))

(defun lisp-name2c (in-string &aux (lisp-string (string-downcase in-string)))
  "a-name-like-this --> aNameLikeThis"
  (let* ((len (length lisp-string))
	 (result (make-array len :element-type 'character :fill-pointer 0)))
    (loop for i from 0 to (1- len)
	  for char = (char lisp-string i)
          with upper-next = nil do		  
	  (cond ((char= char #\-) 
                 (setf upper-next t))
                (t (vector-push (if upper-next (char-upcase char) char) result)
                   (setf upper-next nil))))
    result))

;;;=============================================
;;; A bunch more from Paul Grahams's "On Lisp."
;;;=============================================
(defun filter (fn lst)
  "Like remove-if-not, but the function can transform things. For example:
   > (filter #'(lambda (x) (if (numberp x) (1+ x))) '(a 1 2 b 3 c d 4)) ==> (2 3 4 5) "
  (let ((acc nil))
    (dolist (x lst)
      (let ((val (funcall fn x)))
        (if val (push val acc))))
    (nreverse acc)))

(defun group (source n)
  (if (zerop n) (error "zero length"))
  (labels ((rec (source acc)
             (let ((rest (nthcdr n source)))
               (if (consp rest)
                   (rec rest (cons (subseq source 0 n) acc))
                 (nreverse (cons source acc))))))
    (if source (rec source nil) nil)))

(defun prune (test tree)
  " (prune #'oddp '(1 2 (3 4) (5 6 (7 8 (9 10 (11)) 12) 13))) ==> (2 (4) (6 (8 (10 NIL) 12)))"
  (labels ((rec (tree acc)
             (cond ((null tree) (nreverse acc))
                   ((consp (car tree))
                    (rec (cdr tree)
                         (cons (rec (car tree) nil) acc)))
                   (t (rec (cdr tree)
                           (if (funcall test (car tree))
                               acc 
                             (cons (car tree) acc)))))))
    (rec tree nil)))

(defun find2 (fn lst)
  "Like find but returns value from function too."
  (if (null lst)
      nil
    (let ((val (funcall fn (car lst))))
      (if val 
          (values (car lst) val)
        (find2 fn (cdr lst))))))

(defun before (x y lst &key (test #'eql))
  "Returns like member when x before y."
  (and lst
       (let ((first (car lst)))
         (cond ((funcall test y first) nil)
               ((funcall test x first) lst)
               (t (before x y (cdr lst) :test test))))))

(defun after (x y lst &key (test #'eql))
  "Returns like member when x after y. x must be in y."
  (let ((rest (before y x lst :test test)))
    (and rest (member x rest :test test))))

(defun duplicate (obj lst &key (test #'eql))
  "Returns like member when a second copy of obj is in lst.
   > (duplicate 'a '(a b c a d) ==> (A D)"
  (member obj (cdr (member obj lst :test test)) :test test))

(defun split-if (fn lst)
  "Splits a list into two where fn returns true.
   (split-if #'(lambda (x) (> x 4)) '(1 2 3 4 5 6 7) ==> (1 2 3 4) (5 6 7)"
  (let ((acc nil))
    (do ((src lst (cdr src)))
        ((or (null src) (funcall fn (car src)))
         (values (nreverse acc) src))
      (push (car src) acc))))

(defmacro mvb (vars form &body body)
  `(multiple-value-bind ,vars ,form ,@body))

(defmacro mvs (vars form &body body)
  `(multiple-value-setq ,vars ,form ,@body))

(defmacro dbind (vars form &body body)
  `(destructuring-bind ,vars ,form ,@body))

;;; Returns multiple values.
;;; seconds minutes hours days
(defun decode-time-interval (time)
  (multiple-value-bind (days tm1) (floor time 86400) ; (* 60 60 24)
    (multiple-value-bind (hrs tm2) (floor tm1 3600) ; (* 60 60)
      (multiple-value-bind (min sec) (floor tm2 60)
	(values sec min hrs days)))))

(defmacro strcat (&rest strings)
  `(concatenate 'string ,@strings))

(defun now ()
  (multiple-value-bind (s m h d month y) (decode-universal-time (get-universal-time))
    (format nil "~D.~2,'0D.~2,'0D  ~2,'0D:~2,'0D:~2,'0D" y month d h m s)))

;;; Norvig's search routines
(defun tree-search (states goal-p successors combiner)
  "Find a state that satisfies goal-p. Start withStates, 
   and search according to successors and combiners."
;  (when-bind (result (remove-if #'ma::xsd-attr-i (funcall successors (first states))))
;    (format t "~2%;; ~A has children ~a" (first states) result))
  (cond ((null states) :fail)
        ((funcall goal-p (first states)) (first states))
        (t (tree-search
            (funcall combiner
                     (funcall successors (first states))
                     (rest states))
            goal-p successors combiner))))

(defun depth-first-search (start goal-p successors)
  "Search new states first until goal is reached."
  (tree-search (list start) goal-p successors #'append))

(defun prepend (x y) "Prepend y to start of x" (append y x))

(defun breadth-first-search (start goal-p successors)
  "Search old states first until goal is reached."
  (tree-search (list start) goal-p successors #'prepend))

(defmacro update (place object &key (key '#'identity) (test '#'eql))
  "Argument object may have same key as another in the list. If so, replace it with the argument.
   If not, push it. Only replaces first found. (Keys are assumed to be unique)."
  (with-gensyms (obj pos)
    `(let ((,obj ,object))
       (if-bind (,pos (position (funcall ,key ,obj) ,place :key ,key :test ,test))
                (setf ,place (substitute ,obj (nth ,pos ,place) ,place))
                (push ,obj ,place)))))

(defmacro with-stack-size ((size) &body body)
  `(let (#+Lispworks(sys:*sg-default-size* ,size) 
         #-Lispworks())
     ,@body))

;;;   "If in the body you really want double quotes, use escape (e.g. "\"abc\"")
(defmacro pprint-without-strings (&body body)
  `(unwind-protect 
       (progn 
         (set-pprint-dispatch 'string #'(lambda (s x) (let ((*print-pretty* nil)) (format s "~a" x))))
         ,@body)
    (set-pprint-dispatch 'string nil)))

(defmacro pprint-symbols (&body body)
  `(unwind-protect 
       (progn 
         (set-pprint-dispatch 'symbol #'(lambda (s x) (let ((*print-pretty* nil)) (format s "~a" (symbol-name x)))))
         ,@body)
    (set-pprint-dispatch 'symbol nil)))

(defun chop (str)
  "Like perl."
  (if (zerop (length str))
      ""
    (subseq str 0 (1- (length str)))))

(defmacro setx (var val)
  "For use at toplevel to avoid annoying stuff from sbcl and cmucl."
  `(defparameter ,var ,val "A variable set at the top level."))

;;; Sam Steingold
(defmacro ensure-gethash (key ht default)
  "Just like GETHASH with the default arugment,
but DEFAULT is only evaluated when KEY is not found and
in that case the value of DEFAULT is placed into (GETHASH key ht)."
  (with-gensyms (obj tab)
    `(let ((,obj ,key)
           (,tab ,ht))
       (or (gethash ,obj ,tab)
           (setf (gethash ,obj ,tab) ,default)))))

;;; Peter Norvig
(declaim (inline reuse-cons))

(defun reuse-cons (x y x-y)
  "Return (cons x y), or just x-y if it is equal to (cons x y)."
  (if (and (eql x (car x-y)) (eql y (cdr x-y)))
      x-y
    (cons x y)))

;;; Sam Steingold
(defmacro map-in (fn seq &rest seqs)
  "`map-into' the first sequence, evaluating it once.
  (map-in F S) == (map-into S F S)"
  (with-gensyms (mi)
    `(let ((,mi ,seq)) (map-into ,mi ,fn ,mi ,@seqs))))

;;; Resource lists -- An array that is fast in SBCL (:fill-pointer nil :adjustable nil)
;;; that can be stocked with some element and automatically restocked when that element
;;; is depleted. It is also an 'adjustable' array of sorts. 

(defstruct reslist vector
  (fillptr 0 :type integer)
  (resize 2.0 :type (or single-float integer))
  (stock-fn nil :type (or null function))
  (arr nil :type simple-vector))

(defun new-reslist (size &key (element-type t) (resize 2.0) stock-fn)
  (declare (values reslist))
  (let ((reslist (make-reslist
                 :arr (make-array size :element-type element-type)
                 :resize resize :stock-fn stock-fn))) ; pod compile it???
    (when stock-fn
      (let ((arr (reslist-arr reslist)))
        (declare (type simple-vector arr))
        (loop for i from 0 to (1- size) do (setf (aref arr i) (funcall stock-fn))))
      (setf (reslist-fillptr reslist) size))
    reslist))

(declaim (inline reslist-push))
(defun reslist-push (val reslist)
  (declare (type reslist reslist))
  (declare (values integer))
  (let* ((arr (reslist-arr reslist))
         (size (array-total-size arr))
         (ptr (reslist-fillptr reslist)))
    (declare (type integer ptr size) (type simple-vector arr))
    (when (= ptr size)
      (let ((resize (reslist-resize reslist)))
        (declare (type (or single-float integer) resize))
        (setf (reslist-arr reslist)
                (setf arr 
                        (adjust-array arr
                           (if (floatp resize) 
                             (floor (* size resize))
                             (+ size resize)))))))
    (setf (aref arr ptr) val)
    (incf (reslist-fillptr reslist))))

(declaim (inline reslist-pop))
(defun reslist-pop (reslist)
  (declare (type reslist reslist))
  (let ((arr (reslist-arr reslist)))
    (declare (type simple-vector arr))
    (when (zerop (reslist-fillptr reslist)) 
      (if-bind (fn (reslist-stock-fn reslist))
       (let ((size (array-total-size arr)))
         (declare (type integer size))
         (loop for i from 0 to (1- size) do
               (setf (aref arr i) (funcall fn)))
         (setf (reslist-fillptr reslist) size))
       (error "Reslist: Nothing left to pop.")))
    (let ((ptr (decf (reslist-fillptr reslist))))
      (declare (type integer ptr))
      (prog1 
        (aref arr ptr)
        (setf (aref arr ptr) nil)))))

(defmacro with-stack-size ((size) &body body)
  `(let (#+Lispworks(sys:*sg-default-size* ,size) 
         #-Lispworks())
     ,@body))

;;; From port
(defun make-process (name function &rest args)
  "Create a new process and start it."
   (apply #'mp:process-run-function name '() function args))

;;; From Port
(defun process-wait (whostate predicate &rest args)
  "Sleep until PREDICATE becomes true."
  (apply #'mp:process-wait whostate predicate args))

;;; From port
(defun process-name (process)
  "PROCESS' name."
   (mp:process-name process))

;;; From port
(defun all-processes ()
   (mp:list-all-processes))
 
(defmacro big-stack (&body body) 
  "Runs the body in a big stack process, waiting for completion."
  (with-gensyms (pname)
    `(with-stack-size (256000) ; LW default is only 16000!
       (let ((,pname (format nil "Big Stack ~A" (string (gensym)))))
         (make-process
          ,pname
          (let ((sout *standard-output*)
                (eout *error-output*))
            #'(lambda () 
                (let ((*standard-output* sout)
                      (*error-output* eout))
                  ,@body))))
         (process-wait
          (format nil "Waiting for ~A" ,pname)
          #'(lambda () (not (find ,pname (mp:list-all-processes) :key #'process-name :test #'string=))))))))

#|
(defun serialize (input)
  "Flatten out a list replacing open and close parentheses with constants :o and :c."
  (labels ((s-internal (input &optional (new t) accum)
             (cond ((null input) (cons :c accum)) 
                   ((atom input) (cons input accum))
                   (new
                     (cons :o
                           (s-internal (first input) t
                                       (s-internal (rest input) (consp (first input)) accum))))
                   (t 
                     (s-internal (first input) t
                                 (s-internal (rest input) nil accum))))))
    (butlast (cdr (s-internal input)))))
|#

