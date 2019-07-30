(in-package "UMCP")
(defun layout-tree (graph)
  ;; reset bookkeeping information
  (opal:do-components (kr:g-value graph :nodes)
    #'(lambda (n)
        (kr:s-value n :layout-info-appears-in-top-sortp nil)
        (kr:s-value n :layout-info-left-setp nil)
        (kr:s-value n :layout-info-top-setp nil)))
  (kr:s-value graph :layout-info-rect-conflict-object
              (make-rectangle-conflict-object))
  (multiple-value-bind (parent-child-top-sort child-parent-top-sort) 
                       (top-sort graph (kr:g-value graph :graph-roots))
    ;; compute :left value for each node
;    (format t "~&computing :left value for each node")
    (dolist (node parent-child-top-sort)
;      (format t "~&:left for node:  ~A" (kr:g-value node :info))
      (let* ((parent-links (kr:g-value node :links-to-me))
             (parents (mapcar #'(lambda (link) (kr:g-value link :from))
                              parent-links))
             (parents-with-left-set
              (remove-if #'(lambda (node)
                             (not (kr:g-value node :layout-info-left-setp)))
                         parents)))
        (if (not (null parents-with-left-set))
            (kr:s-value node :left
                        (+ (map-reduce #'max
                                       #'(lambda (parent)
                                           (+ (kr:g-value parent :left)
                                              (kr:g-value parent :width)))
                                       parents-with-left-set)
                           (kr:g-value graph :h-spacing)))
            (kr:s-value node :left (kr:g-value graph :left)))
        (kr:s-value node :layout-info-left-setp t)))
    ;; compute :top value for each node
    ;;   for each node from the children to the root give nodes with
    ;;   (effectively) no children the next available space.  If (some of)a
    ;;   node's children have already been given a y-value, then center the
    ;;   node over those children.
    (let ((current-y (kr:g-value graph :top))) ;; next place to put
                                               ;; node if no other info 
;      (format t "~&computing :top value for each node")
      (dolist (node child-parent-top-sort)
;        (format t "~&:top for node:  ~A" (kr:g-value node :info))
        (let* ((children-links (kr:g-value node :links-from-me))
               (children (mapcar #'(lambda (link) (kr:g-value link :to))
                                 children-links))
               (children-with-top-set
                (remove-if #'(lambda (node)
                               (not (kr:g-value node :layout-info-top-setp)))
                           children)))
          (cond
            ;; if there are (effectively) no children for this node then just
            ;; give it the next available y position and update the next
            ;; available y position.
            ((null children-with-top-set)
             (let ((top (find-good-y-near-desired-y graph node current-y)))
               ;; update the current-y to be the position under this
               ;; node.  (Will work well for trees because
               ;; find-good-y-near-desired-y will just place the node
               ;; at current-y.  This means that the leaves are just
               ;; placed one right after another.  It may or may not
               ;; work well for dags and graphs.)
               (setf current-y (+ current-y
                                  (kr:g-value node :height)
                                  (kr:g-value graph
                                              :v-spacing)))
               (kr:s-value node :top top)))
            ;; otherwise center the node over it's (effective) children
            (t 
             (let ((total-centers 0))
               (dolist (child children-with-top-set)
                 (setf total-centers
                       (+ total-centers
                          (kr:g-value child :top)
                          (floor (kr:g-value child :height) 2))))
               (let ((desired-y (- (floor total-centers
                                          (length children-with-top-set))
                                   (floor (kr:g-value node :height) 2))))
                 (kr:s-value node :top
                         (find-good-y-near-desired-y graph node desired-y))))))
          (kr:s-value node :layout-info-top-setp t)))))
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
                      
