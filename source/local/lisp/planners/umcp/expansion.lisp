;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- expansion.lisp 
;;; Created by Kutluhan Erol 7/6/95
;;; (expand-each) modified  by R.Tsuneto 12/02/96

;;;; expansion.lisp
;;;; contains  the functions for expanding task-networks

(in-package "UMCP")

(defun expand (tn tnode)
"Retrieve the list of methods associated with the task node tnode, and then
return a list of task networks computed by expanding tn according
to each method. Expand must not alter tn destructively"
(let ((tlist (mapcarlist  #'expand-each (get-methods tnode)   tn tnode)))
  ;if tnode is a goal task, we need to add a phantom expansion
  (if (not (compound-task-symbol? (tasknode-task-symbol tnode)))
      (push (copy-tnet tn 
		       ;add the constraint that goal is already true
		       :formula (combine-formula 
				 (tnet-formula tn)
				 `(before ,
				   (cons (tasknode-task-symbol tnode)
					 (tasknode-args tnode))
				   (first ,(tasknode-label tnode))))
		       :tasklist (cons
				  (copy-tasknode tnode :task-symbol 'DO-NOTHING
						       :args NIL)
				  
				  (remove tnode (tnet-tasklist tn) 
					  :test #'equalp))
		       :NumNonPrimitive (1- (tnet-NumNonPrimitive tn)))
       tlist))
  tlist))
;--------------------------------------------------------------------

(defun expand-each (M TN N )
  "Returns a new task-network by expanding node N of TN with method M"

  (let*  ((m-tn (meth-tn  M))
	  (m-tlist (tnet-tasklist m-tn))
	  (m-labels (meth-node-labels M)))
    (copy-tnet TN

     ; add the tasks from method to the copy of tasks from the
     ; original task network. the tasklist from method is brand new,
     ; thus it can be altered destructively

					; copy while removing N
	                                ; and adjusting the ordering on tn
     :tasklist (reverse ;; added to make LIFO selection
              (dolist 
		(tnode (tnet-tasklist TN) m-tlist)
		(unless (eq (tasknode-label tnode)(tasknode-label N))
			(push 
			 (copy-tasknode 
			  tnode 
			  :before
			  (if (member (tasknode-label N)(tasknode-before tnode))
			      (append m-labels 
				      (remove (tasknode-label N)
					      (tasknode-before tnode)))
			    (tasknode-before tnode))
			  :after
			  (if (member (tasknode-label N)(tasknode-after tnode))
			      (append m-labels 
				      (remove (tasknode-label N)
					      (tasknode-after tnode)))
			    (tasknode-after tnode)))
			  m-tlist))))
		
     ; combine the original formula with the one from the method
     :formula  (combine-formula  (tnet-formula m-tn)	
				 ;original formula needs to be updated.
				 (expand-formula 
				  (tnet-formula TN)		
				  (tasknode-label N)		
				  m-labels))
     :variables (add-vars (tnet-variables tn) (meth-vars M))
     :CTBNYR-ord (expand-CTBNYR-ord
		  (tnet-CTBNYR-ord tn)
		  (tasknode-label N) 
		  m-labels)
     :promissory (expand-promissory 
		  (tnet-promissory tn)
		  (tasknode-label N) 
		  m-labels)
     :numnonprimitive (+  (tnet-numnonprimitive TN)
			  (tnet-numnonprimitive m-tn)
			  -1))))



