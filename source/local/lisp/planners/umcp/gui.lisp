;;; -*- Mode: Lisp; Syntax: Common-Lisp ; Package: UMCP -*-

;;; UMCP Planning System -- gui.lisp
;;; Created by Sze Yuen Wong 12/31/96

;;;; Module GUI
;;;; This module implements the graphic user interface to trace and interact
;;;; with search in UMCP

(in-package "UMCP")
;;;******* LOAD UMCP MOVED TO HEAP.LISP BECAUSE OF FREQUENT UPDATE OF GUI**
;;;(load "/fs/drink2/plusgrp/Lisp/Public/Garnet/garnet-loader")
;;;(load user::garnet-aggregraphs-loader)


(defun turn-on-gui (&optional (switch T))
  (if switch
      (progn
	(setq *gui-on* T)		;T if GUI is on.
        (setq *main-win-flag* nil)      ;flag for main window, T if main
					;window already opened
        (setq *htn-win-flag* T)		;flag for htn window, T if htn window
					;already opened
        (setq *refinement-win-flag* nil);flag for refinement window, T if
					;refinement window already opened
        (setq *info-win-flag* nil)	;flag for information window, T if
					;information window already opened
        (setq *search-tree-win-flag* nil);flag for search tree window, T if
					;search tree window already opened
        (setq *print-pretty* T)
        (setq *run-to-finish* nil))
      (progn
	(setq *gui-on* nil)
	(setq *run-to-finish* T))))

;;; Default htn-font set by Kutluhan
;;; Two other fonts are used by Sze Wong
;;;
(defvar *htn-font* 
    (kr:create-instance NIL opal:font-from-file
		    (:font-name "6x10")))

;;; A generic error-gadget, called when error raised.
;;; Error message is passed when call, window will contain a 'OK' button
;;;
(kr:create-instance 'umcp-error gg:error-gadget)

;;; A aggregraph object written by Kutluhan.
;;; This object change the Garnet graph from left-right
;;; to top-down. All UMCP graph use this object
(kr:create-instance 'top-down-pog opal:aggregraph
 (:link-prototype
    (kr:create-instance
     nil gg:arrow-line
     (:from nil)
     (:to nil)
   
     ;; graphics

     (:x1 (kr:o-formula (+ (kr:gvl :from :left) 
			   (floor (kr:gvl :from :width) 2))))
     (:y1 (kr:o-formula (+ (kr:gvl :from :top)
			   (kr:gvl :from :height) )))
     (:x2 (kr:o-formula (+ (kr:gvl :to :left)
			   (floor (kr:gvl :to :width) 2))))
     (:y2 (kr:o-formula  (kr:gvl :to :top)))))

   (:node-prototype 
    (kr:create-instance
     nil opal:aggregraph-node-prototype
     (:parts
      `((:box :modify
	      (:filling-style ,(kr:o-formula (if (kr:gvl :parent :interim-selected)
					      opal:black-fill
					    opal:white-fill)))
	      (:fast-redraw :rectangle)
	      (:fast-redraw-filling-style 
	       ,opal:white-fill)
					;(:draw-function :xor) (:fast-redraw-p T)
	      )
	(:text-al :modify
		  (:fast-redraw :rectangle)
		  (:fast-redraw-filling-style ,opal:white-fill)
		  (:line-style ,(kr:o-formula (if (kr:gvl :parent :interim-selected)
					       opal:white-line
					     opal:default-line-style))) 
		  (:font ,(kr:o-formula *htn-font*))
		  )))))
   
   )
				

;;; This function will create two objects and then put them into the htn-win. 
;;; First, the "print-main" button which print the whole main window
;;; (htn-win + info-win). The output is a postscript file named "UMCP-htn-output.ps"
;;; in the current directory.
;;; The second object is htn-pog which inheric from top-down-pog. htn-pog will be used to build the
;;; task network in htn-win, it also handle mouse click on the task-node.
;;; ****** This function have to be called after the htn-win and main-win have been created *****
;;; 
;;; *** Almost all UMCP's GUI objects are created this way i.e. inside a function.
;;; *** This is to make sure object get created only when needed and at run time.
(defun print-tn-win (tn)
  (kr:create-instance 'print-main gg:motif-text-button
		      (:string "Print")
		      (:left 0)
		      (:font (opal:get-standard-font :fixed :bold :medium))
		      (:top 0)
                      (:selection-function 
                      #'(lambda (gadget value)
			 (opal:make-ps-file (kr:gv main-win :inner-window) "UMCP-htn-output.ps"))))
			
  
  (kr:create-instance 
   'htn-pog top-down-pog
   (:layout-graph #'my-layout-tree)
   (:left 100)
   (:top 25)
   (:v-spacing 29)
   (:h-spacing 10)
       
   (:children-function #'(lambda (n y)
			   (mapcarlist
			    #'find-node
			    (cdr (simplify-position 
				  tn 
				  (cons 'first
					(tasknode-after n))))
			    tn)))
   (:info-function #'(lambda (n)
		       (format nil "~A:~% ~A~% ~:A" 
			       (tasknode-label n) 
			       (if (primitive-task-symbol? 
				    (tasknode-task-symbol n))
				   (string-downcase
				    (format nil "~A" (tasknode-task-symbol n)))
				 (tasknode-task-symbol n))
			       (tasknode-args n)
			       )))
   (:source-roots (mapcarlist
		   #'find-node
		   (cdr (simplify-position 
			 tn 
			 (remove 'I
				 (cons 'first 
				       (mapcar #'tasknode-label
					       (tnet-tasklist tn))))))
		   tn))
     (:node-prototype
       (kr:create-instance nil opal:aggregraph-node-prototype
	   (:parts
      	     `((:box :modify	   
              (:filling-style 
                ,(kr:o-formula (if (primitive-task-symbol?  
                  (tasknode-task-symbol (kr:gvl :parent :source-node))) 
				   opal:yellow-fill opal:white-fill))))
	       (:text-al :modify
		 (:font ,(kr:o-formula (if (primitive-task-symbol?  
                  (tasknode-task-symbol (kr:gvl :parent :source-node)))
                  *htn-font* (opal:get-standard-font :serif :bold :small)))))))))
    (:interactors
     `((:press ,inter:menu-interactor
	(:start-where ,(kr:o-formula (list :element-of
		      (kr:gvl :operates-on :nodes))
			       ))
        (:window ,(kr:o-formula (kr:gv-local :self :operates-on :window)))
        (:final-function
	  ,#'(lambda (inter node)
	       (setq resp nil)
	       (if (and (not (primitive-task-symbol? (tasknode-task-symbol (kr:gv node :source-node)))) (string-equal (kr:gv info-name :value) (kr:gv current-tn :text))) (progn    (setq resp 'a)
	       (setq inp (list 6 (tasknode-label (kr:gv node :source-node)))))
     (gg:display-error umcp-error "The task you have selected is not eligible for expansion. Either it is primitive or this is not UMCP's current task network")))))))	 
)

  (opal:add-component (kr:gv htn-win :inner-aggregate) print-main)
  (opal:add-component (kr:gv htn-win :inner-aggregate) htn-pog)
  (opal:update main-win)
  T
)   


;;; This function, called by htn-pog, calculate how to layout the nodes
;;; being pass in. the calculation is complicated and is ofcause, written
;;; by Kutluhan.
(defun my-layout-tree (graph)
  ;; reset bookkeeping information
  (opal:do-components (kr:g-value graph :nodes)
    #'(lambda (n)
        (kr:s-value n :layout-info-appears-in-top-sortp nil)
        (kr:s-value n :layout-info-left-setp nil)
        (kr:s-value n :layout-info-top-setp nil)))
  (kr:s-value graph :layout-info-rect-conflict-object
              (opal::make-rectangle-conflict-object))
  (multiple-value-bind (parent-child-top-sort child-parent-top-sort) 
                       (opal::top-sort graph (kr:g-value graph :graph-roots))
    (dolist (node parent-child-top-sort)
      (let* ((parent-links (kr:g-value node :links-to-me))
             (parents (mapcar #'(lambda (link) (kr:g-value link :from))
                              parent-links))
             (parents-with-top-set
              (remove-if #'(lambda (node)
                             (not (kr:g-value node :layout-info-top-setp)))
                         parents)))
        (if (not (null parents-with-top-set))
            (kr:s-value node :top
                        (+ (opal::map-reduce #'max
                                       #'(lambda (parent)
                                           (+ (kr:g-value parent :top)
                                              (kr:g-value parent :height)))
                                       parents-with-top-set)
                           (kr:g-value graph :v-spacing)))
            (kr:s-value node :top (kr:g-value graph :top)))
        (kr:s-value node :layout-info-top-setp t)))
    (let ((offset (kr:g-value graph :left))
	  (depth-info nil)) 
      (dolist (node child-parent-top-sort)
        (let* ((children-links (kr:g-value node :links-from-me))
               (children (mapcar #'(lambda (link) (kr:g-value link :to))
                                 children-links))
               (children-with-left-set
                (remove-if #'(lambda (node)
                               (not (kr:g-value node :layout-info-left-setp)))
                           children))
	       (current-x (cdr (assoc  (kr:g-value node :top) depth-info)))
	       (total-centers 0)
	       (desired-x 100)
	       )
	  (when (null current-x)
	    (setq current-x offset))
	  (dolist (child children-with-left-set)
                 (setf total-centers
                       (+ total-centers
                          (kr:g-value child :left)
                          (floor (kr:g-value child :width) 2))))
	  (unless (null children-with-left-set)
	    (setq total-centers (- (floor total-centers (length children-with-left-set))
				   (floor (kr:g-value node :width) 2))))
	  (setq desired-x 
	    (max current-x total-centers))
	  (kr:s-value node :left desired-x)
	  (kr:s-value node :layout-info-left-setp t)
	  (if (setq temp (assoc  (kr:g-value node :top) depth-info)) 
	      (rplacd temp 
		(+ desired-x (kr:g-value node :width) (kr:g-value graph :h-spacing)))
	    (push 
	     (cons (kr:g-value node :top) 
		   (+ desired-x (kr:g-value node :width) (kr:g-value graph :h-spacing)))
		 depth-info))
         ))))
  ;; initialize the cache for use with the :add-node method.  (see the
  ;; comment by the :layout-info-add-node-cache slot.)
  (kr:s-value graph :layout-info-add-node-cache
              ;; if no parents and no children, :left is :left of the
              ;; graph and only try to add things from the top of the
              ;; graph down starting at :top = :top of the graph.
              (vector nil                     
                      nil
                      (kr:g-value graph :left)
                      nil
                      (kr:g-value graph :top)
                      :high)))
;;; Variable set for save-tn
(setq *dir* "/fs/tulgey2/kutluhan/umcp/source/Examples/")

;;; Function written by Kutluhan for saving the htn-win
;;; Not called by anybody right now.
;;; 
(defun save-tn (tn)
  "saves the htn-win to a file"
  (kr:s-value (kr:g-value htn-win :inner-window) :title "HTN-WINDOW")
  (opal:make-ps-file (kr:g-value htn-win :inner-window)
		     (format nil "~A~A.eps"
			     *dir*
			     (tnet-name tn))
		     :clip-p nil
		     :borders-p nil
		     )
  
  )
 
;;; This function create the refinement-win and all it's components, then display on the screen
;;; The window only get created the first time.
;;; All other components will be refresh everytime the user hit the "go" button.
;;; Refresh is done by deleting them all and then create again with new data.
(defun print-refinement-win (suggestion tn)
  (in-package "UMCP")
  (if *refinement-win-flag* (opal:remove-component (kr:gv refinement-win :inner-aggregate) suggestion-text))
  (if *refinement-win-flag* (opal:remove-component (kr:gv refinement-win :inner-aggregate) last-refinement))
  (if *refinement-win-flag* (opal:remove-component (kr:gv refinement-win :inner-aggregate) current-tn))
  (unless *refinement-win-flag*
	  (setq *refinement-win-flag* T)
          (kr:create-instance 'X-BOX opal:aggregadget
                     (:visible nil)
                     (:left 930)
                     (:top 200)
                     (:width 50)
                     (:height 50)
                     (:parts
                      `((:box ,opal:rectangle
	                    (:left ,(kr:o-formula (kr:gvl :parent :left)))
	                    (:top  ,(kr:o-formula (kr:gvl :parent :top)))
	                     (:width ,(kr:o-formula (kr:gvl :parent :width)))
	                     (:height ,(kr:o-formula (kr:gvl :parent :height))))
                     (:mark ,opal:aggregadget
	               (:parts
	                  ((:line1 ,opal:line
		              (:x1 ,(kr:o-formula (horiz-prop 0.3)))
		              (:y1 ,(kr:o-formula (vert-prop 0.3)))
		              (:x2 ,(kr:o-formula (horiz-prop 0.7)))
		              (:y2 ,(kr:o-formula (vert-prop 0.7))))
	                   (:line2 ,opal:line
     		              (:x1 ,(kr:o-formula (horiz-prop 0.7)))
		              (:y1 ,(kr:o-formula (vert-prop 0.3)))
		              (:x2 ,(kr:o-formula (horiz-prop 0.3)))
		              (:y2 ,(kr:o-formula (vert-prop 0.7))))))))))

          (kr:create-instance 'O-BOX opal:aggregadget
                       (:visible nil)
                       (:left 930)
                       (:top 200)
                       (:width 50)
                       (:height 50)
                       (:parts
                        `((:box ,opal:rectangle
	                 (:left ,(kr:o-formula (kr:gvl :parent :left)))
	                 (:top  ,(kr:o-formula (kr:gvl :parent :top)))
	                 (:width ,(kr:o-formula (kr:gvl :parent :width)))
	                 (:height ,(kr:o-formula (kr:gvl :parent :height))))
                         (:mark ,opal:circle
	                   (:left ,(kr:o-formula (+ (kr:gvl :parent :left) 10)))
	                   (:top ,(kr:o-formula (+ (kr:gvl :parent :top) 10)))
	                   (:width 30)
	                   (:height 30)))))

	  (kr:create-instance 'refinement-win garnet-gadgets:motif-scrolling-window-with-bars
		       (:title "Refinement")
		       (:left (kr:o-formula (kr:gv main-win :left)))
		       (:top  (kr:o-formula (+ (kr:gv main-win :top) 610)))
		       (:width 1000)
		       (:height 250)
                       (:total-height (kr:o-formula (+ 20 (kr:gvl :inner-aggregate :height))))
		       (:h-scroll-bar-p nil)
		       )
	  (opal:update refinement-win)
	  (suggestion-but)
        )
 	
   (kr:create-instance 'current-tn h-output-box
 		        (:left 550)
		        (:top 10)
		        
                        (:label "Current Task Network:")
		        (:text  (kr:o-formula (line-size 30 (tnet-name tn)))))
   (kr:create-instance 'suggestion-text v-output-box
			(:left 0)
			(:top 0)
			(:label "Suggest Refinement:")
                        (:text (kr:o-formula (write-out (princ-to-string suggestion)))))
   (kr:create-instance 'last-refinement v-output-box
		       (:left 0)
		       (:top (kr:o-formula (+ (kr:gv suggestion-text :height) 50)))
		       (:label "Last Refinement:")
		       (:text (kr:o-formula (write-out (princ-to-string (tnet-last-refinement tn))))))
   (print-search-tree tn)
   (opal:add-component (kr:gv refinement-win :inner-aggregate) current-tn)
   (opal:add-component (kr:gv refinement-win :inner-aggregate) suggestion-text)
   (opal:add-component (kr:gv refinement-win :inner-aggregate) last-refinement)
   (opal:update refinement-win)
   T   T

)


;;; Return a list of all the tnet's name in the open list
;;;
;;;
(defun open-tn-name ()
(map 'list #'tnet-name *open-list*))

;;;Return a list of all the tnet's name in the closed list
;;;
;;;
(defun closed-tn-name ()
(map 'list #'tnet-name *closed-list*))

;;;
;;; Combine the open-tn-name and closed-tn-name to generate a list
;;; which consist of all the task network that UMCP had look at.
(defun all-tnet-name ()
(map 'list #'tnet-name (concatenate 'list *open-list* *closed-list*)))

;;; Givien the name of a task network, return all its children's name
;;; ** In the GUI level, all the task networks are reference by name only,
;;; ** thus all the calculation is done by string manipulation.
(defun get-children (tn-name)
   (setq result nil)
   (dolist (x (all-tnet-name) result)
           (if (and (= (- (length x) (length tn-name)) 2) 
		    (string-equal tn-name
				  (subseq x 0 (- (length x) 2))))
	       (push x result))))

;;; Givien the current task network (full structure), print out the whole
;;; search tree with each node representing one task-network.
;;; Note: O----tn in open-list, C----tn in close-list, X----current tn.
(defun print-search-tree (tn)
  (if *search-tree-win-flag* (opal:destroy search-tree))
  (unless *search-tree-win-flag*
   (setq *search-tree-win-flag* T)
   (kr:create-instance 'search-tree-win garnet-gadgets:motif-scrolling-window-with-bars
    (:title "UMCP Search Tree")
    (:top 120)
    (:left 10)
    (:width 300)
    (:height 300)
    (:total-width (kr:o-formula (+ 60 (kr:gvl :inner-aggregate :width))))
    (:total-height (kr:o-formula (+ 20 (kr:gvl :inner-aggregate :height)))))
   (opal:update search-tree-win))
    (kr:create-instance 'print-search gg:motif-text-button
		      (:string "Print")
		      (:left 210)
		      (:font (opal:get-standard-font :fixed :bold :medium))
		      (:top 0)
                      (:selection-function 
                      #'(lambda (gadget value)
			 (opal:make-ps-file (kr:gv search-tree-win :innerwindow) "UMCP-search-tree-output.ps"))))
			


   (kr:create-instance 'search-tree top-down-pog
     (:layout-graph #'my-layout-tree)
     (:children-function #'(lambda (source-node depth)
				     (get-children source-node)))
     (:source-roots (list "tn"))
     (:info-function #'(lambda (source-node) 
                               (cond ( (string-equal source-node (tnet-name (first *closed-list*))) "X")
				     ( (member source-node (open-tn-name) :test #'string-equal) "O")
				     ( (member source-node (closed-tn-name) :test #'string-equal) "C"))))
     (:node-prototype
       (kr:create-instance nil opal:aggregraph-node-prototype
	   (:parts
      	     `((:box :modify	   
              (:filling-style 
                ,(kr:o-formula (if (string-equal 
                  (kr:gvl :parent :source-node) (tnet-name tn)) opal:black-fill 
				opal:white-fill))))
	      :text-al))))
     (:interactors
      `((:press ,inter:menu-interactor
	(:window ,(kr:o-formula (kr:gv-local :self :operates-on :window)))
	(:start-where ,(kr:o-formula (list :element-of
					(kr:gvl :operates-on :nodes))))
	(:final-function
	 ,#'(lambda (inter node)
	      (print-tn-win-and-info (kr:gv node :source-node))))))))
    
;    (opal:add-component (kr:gv search-tree-win :inner-aggregate) print-search)
    (opal:add-component (kr:gv search-tree-win :inner-aggregate) search-tree)
    (opal:update search-tree-win))
       
;;; Print out the information components inside the main-win. (The info-win get generated in
;;; the print-main-win function.) All the components are being deleted and recreate again with
;;; new data.
(defun print-info-win (tn)
  (in-package "UMCP")
  (if *info-win-flag* (progn 
			    (opal:remove-component (kr:gv info-win :inner-aggregate) info-name)			    
			    (opal:remove-component (kr:gv info-win :inner-aggregate) num-nonprimitive-task)
			    (opal:remove-component (kr:gv info-win :inner-aggregate) formula-label)
			    (opal:remove-component (kr:gv info-win :inner-aggregate) poss-values-label)
			    (opal:remove-component (kr:gv info-win :inner-aggregate) disjoint-label)
			    (opal:remove-component (kr:gv info-win :inner-aggregate) postponed-ordering-label)
			    (opal:remove-component (kr:gv info-win :inner-aggregate) postponed-state-label)
			    (opal:remove-component (kr:gv info-win :inner-aggregate) var-map-label)))
   			   
    (setq *info-win-flag* T)
   (opal:update info-win)
   (kr:create-instance 'info-name gg:motif-scrolling-labeled-box
 		       (:left 10)
		       (:top 10)
		       (:width 300)
                       (:label-string "Task Network:")
		       (:value (kr:o-formula (tnet-name tn)))
		       (:selection-function 
                        #'(lambda (gadget value)
                             (print-tn-win-and-info (kr:gv gadget :value)))))
   (kr:create-instance 'num-nonprimitive-task h-output-box
		       (:left 10)
		       (:top 40)
		       (:label "Number of NonPrimitive Tasks:")
		       (:text (kr:o-formula (princ-to-string(tnet-NumNonPrimitive tn)))))
   (in-package "UMCP")
   (kr:create-instance 'formula-label v-output-box
		       (:left 10)
		       (:top 55)
		       (:label "Formula:")
                       (:text (kr:o-formula (princ-to-string (tnet-formula tn)))))
   (kr:create-instance 'poss-values-label v-output-box
		       (:left 10)
		       (:top (kr:o-formula (+ (kr:gv formula-label :height) (kr:gv formula-label :top) 30)))
		       (:label "Poss-values for Variables:")
		       (:text (kr:o-formula (princ-to-string 
					      (mapcar #'(lambda (x)
							  (cond 
							   ((not *vdisplay) (first x))
							   ((eq (cdr x) *constant-list*)
							    (list (first x) 'all))
							   (T x)))
						      (tnet-variables tn))))))
   (kr:create-instance 'disjoint-label v-output-box
		       (:left 10)
		       (:top (kr:o-formula (+  (kr:gv poss-values-label :height) (kr:gv poss-values-label :top) 30)))
		       (:label "Disjoint variables:")
		       (:text (kr:o-formula (princ-to-string (tnet-disjoint-list tn)))))
   (kr:create-instance 'postponed-ordering-label v-output-box
		       (:left 10)
		       (:top (kr:o-formula (+ (kr:gv disjoint-label :height) (kr:gv disjoint-label :top) 30)))
		       (:label "Postponed Ordering Constraints:")
		       (:text (kr:o-formula (princ-to-string (tnet-CTBNYR-ord tn)))))
   (kr:create-instance 'postponed-state-label v-output-box
		       (:left 10)
		       (:top (kr:o-formula (+ (kr:gv postponed-ordering-label :height) (kr:gv postponed-ordering-label :top) 30)))
		       (:label "Postponed State Constraints:")
		       (:text (kr:o-formula (princ-to-string (tnet-promissory tn)))))
   (kr:create-instance 'var-map-label v-output-box
		       (:left 10)
		       (:top (kr:o-formula (+ (kr:gv postponed-state-label :height) (kr:gv postponed-state-label :top) 30)))
		       (:label "Var-Map:")
		       (:text (kr:o-formula (princ-to-string (tnet-var-map tn)))))

   (opal:add-component (kr:gv info-win :inner-aggregate) info-name)
   (opal:add-component (kr:gv info-win :inner-aggregate) num-nonprimitive-task)
   (opal:add-component (kr:gv info-win :inner-aggregate) formula-label)
   (opal:add-component (kr:gv info-win :inner-aggregate) poss-values-label)
   (opal:add-component (kr:gv info-win :inner-aggregate) disjoint-label)
   (opal:add-component (kr:gv info-win :inner-aggregate) postponed-ordering-label)
   (opal:add-component (kr:gv info-win :inner-aggregate) postponed-state-label)
   (opal:add-component (kr:gv info-win :inner-aggregate) var-map-label)
   (opal:update main-win)
   T   T

)

;;; This function will destroy all the windows on the screen and reset all the flags.
;;; (Note: this function only destroy two windows, the main-win and search-tree-win
;;; because on normal situation, the refinement window will be closed when UMCP find an answer)
(defun destroy-all-windows ()
  (opal:destroy main-win)
  (opal:destroy search-tree-win)
  (setq *search-tree-win-flag* nil)
  (setq *refinement-win-flag* nil)
  (setq *main-win-flag* nil)
  (setq *info-win-flag* nil))

;;; Same as destroy-all-windows, but will also destroy the refinement window.
;;; This function is not called by the system. It is used when system exit abnormally
;;; and all the windows are still on the screen.
(defun destroy-windows ()
  (opal:destroy main-win)
  (opal:destroy refinement-win)
  (opal:destroy search-tree-win)
  (setq *search-tree-win-flag* nil)
  (setq *refinement-win-flag* nil)
  (setq *main-win-flag* nil)
  (setq *info-win-flag* nil))

;;; Givien a string (oldstring) and a integer (number), this function
;;; will return a new string with line breaks after every "number" of characters.
;;; This function was used to format the formulars in the info-win, but it does not
;;; look good so it is not using any more.
(defun line-size (number oldstring)
       (do ((newstring 
              (concatenate 'string 
                   (subseq oldstring 0 
                       (if (>= (length oldstring) number)
                            number (length oldstring)))
                       (string #\newline))
              (concatenate 'string newstring 
                   (subseq oldstring 0 
                       (if (>= (length oldstring) number)
                            number (length oldstring)))
                       (string #\newline))))
            ((<= (length oldstring) 0) 
                 (string-trim (string #\newline) newstring))
            (if (>= (length oldstring) number)
	    (setq oldstring (subseq oldstring number (length oldstring)))
            (setq oldstring "")))) 

;;; This function will create the "control panel" in the refinement window.
;;; The panel is consist of : a "GO" button, a selection button for other refinement options,
;;; a GUI-off button, a run-to-finish button, and a stop-button. It will also create two
;;; label box (one with 'X' and the other with 'O') to indicate system status.
(defun suggestion-but ()
        (setq resp nil)
	(kr:create-instance 'suggestion-label opal:text
		      (:top 80)
		      (:left 550)
		      (:font (opal:get-standard-font :serif :bold :medium))
		      (:string "Next Action to Perform:")
		      )

	(kr:create-instance 'as-button gg:motif-radio-button-panel
		      (:left 550)
		      (:top 100)
		      (:items '("Accept UMCP default action" "Other")))
	(kr:s-value as-button :value "Accept UMCP default action")
	(kr:s-value as-button :value (kr:o-formula (kr:gvl :value-obj :string)))



 
	(kr:create-instance 'selection-button gg:motif-option-button
		      (:left 610)
		      (:top 125)
		      (:label "")
		      (:items '("Critics" "Simplify Constraint Formula" "Propagate Variable Bindings" "Propagate Ordering Constraints" "Propagate State Constraints" "Expand Task" "Enforce Constraint" "Enforce and Simplify Constraint Formula" "Refine Constraint")))



        (kr:create-instance 'action-button gg:motif-text-button
                      (:string "GO")
		      (:left 920)
		      (:font (opal:get-standard-font :fixed :bold :medium))
		      (:top 120)
                      (:selection-function 
                      #'(lambda (gadget value)
			 (setq resp 'a)
			 (setq inp nil)

			 (print (kr:gv as-button :value))
                         (if (equal (kr:gv as-button :value) "Other") (progn
                             (if (equal (kr:gv selection-button :value) "Critics") (setq inp 1))
                             (if (equal (kr:gv selection-button :value) "Simplify Constraint Formula") (setq inp 2)) 
                             (if (equal (kr:gv selection-button :value) "Propagate Variable Bindings") (setq inp 3))
                             (if (equal (kr:gv selection-button :value) "Propagate Ordering Constraints") (setq inp 4))
                             (if (equal (kr:gv selection-button :value) "Propagate State Constraints") (setq inp 5))
                             (if (equal (kr:gv selection-button :value) "Expand Task") (setq inp 6))
                             (if (equal (kr:gv selection-button :value) "Enforce Constraint") (setq inp 7))
                             (if (equal (kr:gv selection-button :value) "Enforce and Simplify Constraint Formula") (setq inp 8))
                             (if (equal (kr:gv selection-button :value) "Refine Constraint") (setq inp 9)))))))

(kr:create-instance 'run-to-finish-button gg:motif-text-button
		      (:string "Run to finish")
		      (:left 550)
		      (:font (opal:get-standard-font :fixed :bold :medium))
		      (:top 180)
                      (:selection-function 
                      #'(lambda (gadget value)
			 (setq *run-to-finish* T)
			 (opal:destroy main-win)
			 (setq *main-win-flag* nil)
			 (setq *info-win-flag* nil)
			 (setq resp 'a))))

(kr:create-instance 'stop-button gg:motif-text-button
		      (:string "Stop")
		      (:left 550)
		      (:font (opal:get-standard-font :fixed :bold :medium))
		      (:top 210)
                      (:selection-function 
                      #'(lambda (gadget value)
			 (wait)
			 (print-main-win)
			 (print-info-win (first *closed-list*))
			 (print-tn-win (first *closed-list*))
			 (setq *run-to-finish* nil)
			 (go-ahead))))
(kr:create-instance 'gui-off-button gg:motif-text-button
		      (:string "Turn off GUI")
		      (:left 700)
		      (:font (opal:get-standard-font :fixed :bold :medium))
		      (:top 210)
                      (:selection-function 
                      #'(lambda (gadget value)
			 (setq *gui-on* nil)
			 (setq resp 'a)
			 (destroy-windows))))



        (opal:add-component (kr:gv refinement-win :inner-aggregate) stop-button)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) gui-off-button)
	(opal:add-component (kr:gv refinement-win :inner-aggregate) run-to-finish-button)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) as-button)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) suggestion-label)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) action-button)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) selection-button)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) X-BOX)
        (opal:add-component (kr:gv refinement-win :inner-aggregate) O-BOX)        
(opal:update refinement-win))


;;; This block of code create the query-gadget use to ask if user wants to
;;; search for another plan. This is one of a few objects that get created
;;; at load time.
(kr:create-instance 'search-again gg:motif-Query-Gadget
                      (:title "Solution")
                      (:left 300)
                      (:top 500)
                      (:string "Solution Found. Search Again?")
                      (:button-names '"Yes" "No")
		      (:selection-function 
                         #'(lambda (gadget value)
			     (setq final-question value))))
			     
;;; Givien a string, this function will chop of the last character if that character is not ")"
;;; This function is used by write-out to chop of the last number when converting a formular
;;; to text format.
(defun remove-number (istring)
   (if (string-equal (subseq istring (- (length istring) 1)) ")")
         (subseq istring 2 (- (length istring) 1))
         (subseq istring 2)))


;;; Givien a suggestion formula, this function convert the method to a 
;;; text format.
;;;
(defun write-out(suggestion)
  (setq test (read-from-string suggestion))
  (if (not (listp test)) (setq test (list test))) 
  (case (car test)
;;;;  (case (- (char-code (char (subseq suggestion 1 2) 0)) 48)
     (1  (concatenate 'string "Critics" (string #\newline)))

     (2  (concatenate 'string "Simplify Constraint Formula" (string #\newline) "   "))

     (3  (concatenate 'string "Propagate Variable Bindings" (string #\newline) "   "))

     (4  (concatenate 'string "Propagate Ordering Constraints" (string #\newline) "   "))

     (5  (concatenate 'string "Propagate state Constraints" (string #\newline) "   "))

     (6  (concatenate 'string "Expand the task with the label:" (string #\newline) "   "
                      (remove-number suggestion)))
     (7  (concatenate 'string "Enforce Constraint:" (string #\newline) "   "
                      (remove-number suggestion)))
     (8  (concatenate 'string "Enforce and Simplify constraint Formula" (string #\newline) "   "))

     (9  (concatenate 'string "Refine Constraint:" (string #\newline) "   "
                      (remove-number suggestion)))
     (25 "NIL")
     (nil "NIL")))


;;; This is a vertical output box with a label and a value.
;;; It is a base class for all the vertical output items.
;;; ** This object get created at load time.
(kr:create-instance 'v-output-box opal:aggregadget
   (:parts
     `((:label1 ,opal:text
                  (:left ,(kr:o-formula (kr:gvl :parent :left)))
                  (:top  ,(kr:o-formula (kr:gvl :parent :top)))
		  (:font ,(opal:get-standard-font :serif :bold :medium))
                  (:string ,(kr:o-formula (kr:gvl :parent :label))))
       (:text1  ,opal:text
                  (:left ,(kr:o-formula (+ (kr:gvl :parent :left) 10)))
                  (:top ,(kr:o-formula  (+ (kr:gvl :parent :top) 15)))
                  (:string ,(kr:o-formula (kr:gvl :parent :text))))))
   (:height (kr:o-formula (+ (kr:gvl :label1 :height) (kr:gvl :text1 :height) 
                             15)))
   (:width (kr:o-formula (max (kr:gvl :label1 :width) (kr:gvl :text1 :width)))))

;;; 
;;; Same as v-output-box, only in horizontal
;;;
(kr:create-instance 'h-output-box opal:aggregadget
   (:parts
     `((:label1 ,opal:text
                  (:left ,(kr:o-formula (kr:gvl :parent :left)))
                  (:top  ,(kr:o-formula (kr:gvl :parent :top)))
		  (:font ,(opal:get-standard-font :serif :bold :medium))
                  (:string ,(kr:o-formula (kr:gvl :parent :label))))
       (:text1  ,opal:text
                  (:left ,(kr:o-formula (+ (kr:gvl :parent :left)
					   (opal:gvl-sibling :label1 :width) 10)))
                  (:top ,(kr:o-formula  (kr:gvl :parent :top)))
                  (:string ,(kr:o-formula (kr:gvl :parent :text))))))
        (:width (kr:o-formula (+ (kr:gvl :label1 :width) (kr:gvl :text1 :width) 10)))
	(:height 20))


;;; This function will create a input dialog box with (message) in it.
;;; Then it will wait for the user to input and when "OK" or "Cancel"
;;; is pressed, destroy the dialog box and return the string that user type in.
(defun get-arg(message)
  (setq clicked nil)
  (kr:create-instance 'arg-win gg:motif-scrolling-window-with-bars
     (:title "Input")
     (:top 200)
     (:left 200)
     (:height 200)
     (:width 500)
     (:h-scroll-bar-p nil)
     (:v-scroll-bar-p nil))
  (opal:update arg-win)
  (kr:create-instance 'arg-string opal:text
     (:top 10)
     (:left 5)
     (:string message)
     (:font (opal:get-standard-font :serif :bold :medium)))
  (kr:create-instance 'arg-input-box opal:multifont-text 
      (:word-wrap-p t)                         
      (:auto-scroll-p T)
      (:initial-text (list ""))
      (:fill-background-p T)
      (:fast-redraw-p :rectangle)
      (:fast-redraw-filling-style opal:motif-gray-fill)
      )
   (kr:create-instance 'scroll-win1 gg:motif-scrolling-window-with-bars
      (:left 0)
      (:top 30)
      (:width 460)
      (:height 120)
      (:parent-window (kr:gv arg-win :inner-window))
      (:total-width (kr:o-formula (+ (kr:gv arg-input-box :width) (kr:gv arg-input-box :left)) 200))
      (:total-height (kr:o-formula (+ (kr:gv arg-input-box :top) (kr:gv arg-input-box :height)) 200))
      (:h-scroll-bar-p nil)
      (:v-scroll-bar-p t))
   (kr:s-value arg-input-box :text-width (kr:o-formula (kr:gv scroll-win1 :clip-window :width)))
   (kr:s-value arg-input-box :scrolling-window scroll-win1)
   (opal:update scroll-win1)
   (opal:add-component (kr:g-value scroll-win1 :inner-aggregate) arg-input-box)
   (kr:create-instance 'focus-inter inter:focus-multifont-textinter
      (:window `(,(kr:gv arg-win :inner-window) ,(kr:g-value scroll-win1 :clip-window)
                 ,(kr:g-value scroll-win1 :inner-window)))
      (:match-obj message))
   (kr:create-instance 'mouse-inter inter:selection-interactor
      (:window `(,(kr:gv arg-win :inner-window) ,(kr:g-value scroll-win1 :clip-window)
                 ,(kr:g-value scroll-win1 :inner-window)))
      (:focus-interactor focus-inter)
      (:text-list `(,arg-input-box))
      (:start-where `(:list-element-of ,mouse-inter :text-list :type
                      ,opal:multifont-text))
      (:match-obj message))
   (inter:set-focus focus-inter arg-input-box)
   (kr:create-instance 'arg-ok-but gg:motif-text-button
     (:top 155)
     (:left 380)
     (:string "OK")
     (:selection-function
      #'(lambda (gadget value)
	  (setq argument (opal:get-string arg-input-box))
          (if (not (string-equal argument "")) (progn
                                                (setq clicked T)
	                                        (opal:destroy arg-win))))))
  (kr:create-instance 'arg-cancel-but gg:motif-text-button
     (:top 155)
     (:left 420)
     (:string "Cancel")
     (:selection-function
      #'(lambda (gadget value)
	  (setq argument nil)
	  (setq clicked T)
          (opal:destroy arg-win))))
  (opal:update arg-win)
  (opal:add-component (kr:gv arg-win :inner-aggregate) arg-string)
  (opal:add-component (kr:gv arg-win :inner-aggregate) arg-ok-but)
  (opal:add-component (kr:gv arg-win :inner-aggregate) arg-cancel-but)
  (opal:update arg-win)
  (loop (if clicked (return (gg:careful-read-from-string argument umcp-error))) (sleep 1)))

;;; Givien a task network (full structure), return a list of all the labels
;;; of the tasks in that task network.
;;;
(defun get-list-of-label (tn)
  (mapcar #'princ-to-string (remove 'I (mapcar #'tasknode-label (tnet-tasklist tn)))))

;;; Givien a task network (full structure), this function will create a window
;;; with all the tasks' labels of the task network in there, wait for the user
;;; to click on any one, then return the task label which the user click on.
(defun get-task-to-expand(tn)
  (setq clicked nil)
  (setq argument nil)
  (kr:create-instance 'gtask-menu gg:motif-menu
    (:top 10)
    (:left (kr:o-formula (round (/ (- 250 (kr:gvl :width)) 2))))
    (:items (get-list-of-label tn))
    (:selection-function 
    #'(lambda (gadget value)
        (setq clicked T)
	(setq argument   (kr:gv gadget :value))
	(opal:destroy gtask-win)))

     )
  (kr:create-instance 'gtask-win gg:motif-scrolling-window-with-bars
     (:title "Please select task to expand")
     (:top 200)
     (:left 200)
     (:height (kr:o-formula (+ (kr:gv gtask-menu :height) 20)))
     (:width  250)
     (:width 500)
     (:h-scroll-bar-p nil)
     (:v-scroll-bar-p nil))
 
  (opal:update gtask-win)
  (opal:add-component (kr:gv gtask-win :inner-aggregate) gtask-menu)
  (opal:update gtask-win)
  (loop (if clicked (return (read-from-string argument))) (sleep 1)))

;;; Givien a task network name, this function will update the tn-win,
;;; the info-win and the search-tree.
;;;
(defun print-tn-win-and-info (tn-name)
  (dolist (x (append *open-list* *closed-list*) nil)
	  (if (equal (tnet-name x) tn-name)
              (progn (wait)
		     (print-tn-win x)
                     (print-info-win x)
		     (print-search-tree x)
		     (go-ahead)))))
		     

;;; Givien a direction (up,down,left,right,root or current), this function will
;;; return the name of the task-network which is on that direction of the task-network
;;; currently displaying in the tn-window.
(defun search-name (direction)
    (in-package "UMCP")
    (setq temptn (kr:gv info-name :value))
    (setq hold (subseq temptn 0 (- (length temptn) 1)))
    (setq node-num (read-from-string (subseq temptn (- (length temptn) 1))))
    (case (read-from-string direction)
         (up       (setq hold (subseq hold 0 (- (length hold) 1)))
	           (setq node-num ""))
         (left     (if (integerp node-num) (setq node-num (princ-to-string (- node-num 1))) (setq node-num "not match")))
	 (right    (if (integerp node-num)(setq node-num (princ-to-string (+ node-num 1))) (setq node-num "not match")))    
	 (down     (if (integerp node-num)(setq node-num (concatenate 'string (princ-to-string node-num) "-1")) (progn (setq hold "tn-1") (setq node-num ""))))
	 (root     (progn (setq hold "tn") (setq node-num "")))
	 (current  (progn (setq hold (kr:gv current-tn :text)) (setq node-num ""))))
    (setq result (concatenate 'string hold node-num))
    (if (member result (all-tnet-name) :test #'string-equal) result  temptn))

;;; This function create the navagating buttons (up,down,left,right,root or current)
;;; for the user to navagate thru the search tree.
;;;
(defun create-navagating-button ()
     
     (kr:create-instance 'navagating-buttons gg:motif-text-button-panel
    (:left 0)
    (:top 545)
    (:h-spacing 0)
    (:h-align :center)
    (:fixed-width-p T)
    (:fixed-width-size 95)
    (:fixed-height-p T)
    (:fixed-height-size 30)
    (:direction :horizontal)
    (:font (opal:get-standard-font :fixed :bold :medium))
    (:items '("UP" "LEFT" "RIGHT" "DOWN" "ROOT" "CURRENT"))
    (:selection-function
          #'(lambda (gadget value)
	      (print-tn-win-and-info (search-name (kr:gv gadget :value))))))
    (opal:add-component (kr:gv main-win :inner-aggregate) navagating-buttons)
    (opal:update main-win))

;;; This function print out the print window ( With the task network window and
;;; the information window -- only the window, not their components)
;;;
(defun print-main-win()
  (unless *main-win-flag*
     (setq *main-win-flag* T)
     (setq *run-to-finish* nil)
  (kr:create-instance 'main-win garnet-gadgets:motif-scrolling-window-with-bars
    (:title "UMCP Task Network")
    (:top 0)
    (:left 100)
    (:width 1000)
    (:height 580)
    (:h-scroll-bar-p nil)
    (:v-scroll-bar-p nil)
;   (:total-width  (kr:o-formula 
;	           (kr:gvl :inner-aggregate :width) 200))
;    (:total-height 600)
    
   )
   (opal:update main-win)
   
;;**************************
  (kr:create-instance 'htn-win garnet-gadgets:motif-scrolling-window-with-bars
;;;    (:title "UMCP Working Task Network Window")
    (:top 0)
    (:left 0)
    (:width 600)
    (:height 540)
    (:total-width  (kr:o-formula 
     	       (+ 600 (kr:gvl :inner-aggregate :width))))
    (:total-height (kr:o-formula 
	       (+ 200 (kr:gvl :inner-aggregate :height))))
    (:parent-window (kr:gv main-win :inner-window)))
   (opal:update htn-win)
;;**************************
  (kr:create-instance 'info-win gg:motif-scrolling-window-with-bars
;;;    (:title "Task Info")
    (:left (kr:o-formula (+ (kr:gv htn-win :left) 600)))
    (:top  (kr:o-formula  (kr:gv htn-win :top)))
    (:width 400)
    (:height 580)
;;    (:h-scroll-bar-p)


    (:total-width (kr:o-formula (+ 50 (kr:gvl :inner-aggregate :width))))
    (:total-height (kr:o-formula (+ 200 (kr:gvl :inner-aggregate :width))))
    (:parent-window (kr:gv main-win :inner-window)))
    (opal:update info-win)
;;**************************  
  
  (create-navagating-button)
)
(opal:update main-win)
)

;;; This function return the position from the box's top to
;;; (1/frac) of it's height.
;;;
(defun vert-prop (frac)
  (+ (kr:gvl :parent :parent :box :top)
     (round (* (kr:gvl :parent :parent :box :height)
	       frac))))
;;; This function return the position from the box's left most side
;;; to (1/frac) of it's width.
;;;
(defun horiz-prop (frac)
  (+ (kr:gvl :parent :parent :box :left)
     (round (* (kr:gvl :parent :parent :box :width)
	       frac))))

;;; This function turn on the "X" label box,
;;; Indicating the system is busy.
;;;
(defun wait()
  (kr:s-value O-box :visible nil)
  (kr:s-value X-BOX :visible T)
  (opal:update refinement-win))

;;; This function turn on the "O" label box,
;;; Indicating user can enter input.
;;;
(defun go-ahead()
  (kr:s-value X-BOX :visible nil)
  (kr:s-value O-BOX :visible T)
  (opal:update refinement-win))


  









