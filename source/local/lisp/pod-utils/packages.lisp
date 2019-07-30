
(in-package :cl-user)

;;; POD FIX THIS! Must re-evaluate ~/projects/moss/source/utils/project-utils.lisp
;;; after reloading this file!

(defpackage pod-utils
  (:nicknames :pod)
  (:use :cl)
;  #+cells(:shadow utils-kt:define-constant utils-kt:with-gensyms utils-kt:ensure-gethash
;		  utils-kt:trc)
  (:export 
   ;; from utils.lisp
   #:*null-stream* 
   #:basic-ascii-string
   #:before 
   #:breadth-first-search 
   #:break-line-at 
   #:c-name2lisp 
   #:chop 
   #:clear-memoize 
   #:combinations 
   #:copy-file 
   #:dbind 
   #:debug-memo 
   #:declare-ignore 
   #:decode-time-interval 
   #:define-constant 
   #:definition
   #:defmemo 
   #:defmemo-equal 
   #:defun-memoize 
   #:depth-first-search 
   #:duplicate 
   #:elip
   #:equiv-classes
   #:fail 
   #:file-size 
   #:find2 
   #:flatten 
   #:found-at-pos
   #:gather-duplicates
   #:group 
   #:ht2list 
   #:if-bind 
   #:intersect-predicates 
   #:kintern 
   #:last1 
   #:lisp-name2c 
   #:load-ht 
   #:longer 
   #:mac 
   #:mac2 
   #:macroexpand-all 
   #:map-in 
   #:mapappend 
   #:mapnconc 
   #:memo 
   #:memoize 
   #:mklist 
   #:mvb 
   #:mvs 
   #:name2initials 
   #:new-reslist 
   #:now 
   #:ordinal
   #:pairs 
   #:pprint-symbols 
   #:pprint-without-strings 
   #:prepend 
   #:prune 
   #:pushnew-last
   #:push-last
   #:read-string-to-list 
   #:reinit-singleton 
   #:remove-extra-spaces 
   #:reslist-arr 
   #:reslist-fillptr 
   #:reslist-pop 
   #:reslist-push 
   #:reuse-cons 
   #:setx 
   #:single-p 
   #:singleton 
   #:sintern 
   #:split 
   #:split-if 
   #:strcat 
   #:strcat* 
   #:string-integer-p 
   #:substitute-string 
   #:substring 
   #:system-add-memoized-fn 
   #:system-clear-memoized-fns 
   #:system-forget-memoized-fns 
   #:system-list-memoized-fns 
   #:tree-search 
   #:tree-search-path 
   #:update 
   #:usr-bin-file 
   #:utils-parse-error
   #:vars 
   #:vector-count-if 
   #:when-bind 
   #:when-bind* 
   #:with-gensyms 
   #:with-stack-size
   ;; from debugging.lisp
   #:*debugging* 
   #:*dbg-tags* 
   #:*debug-stream* 
   #:clear-debugging 
   #:dbg-funcall 
   #:dbg-message dbg-pprint
   #:full-debugging 
   #:get-debugging 
   #:if-debugging 
   #:show-debugging 
   #:set-debugging
   #:when-debugging 
   #:with-debugging
   ;; from parsing/parsing.lisp
   #:%%children
   #:%%ids
   #:%%name
   #:%%parent
   #:%%scope
   #:%%type
   #:*bcounter-ends*
   #:*bcounter-starts*
   #:*line-number*
   #:*scope*
   #:*tags-trace*
   #:token
   #:*token-stream*
   #:token-stream-stream
   #:add-type
   #:assert-token
   #:assert-token-str
   #:char-buffered
   #:check-bcounters
   #:check-token
   #:def-parse-error
   #:describe-scopes
   #:find-child-scope
   #:init-bcounters
   #:make-string-const
   #:parse
   #:parse-data
   #:parse-error-with-token
   #:parse-token-error
   #:parse1-data
   #:parse2-data
   #:peek-token
   #:print-parse-stack
   #:processing-results
   #:read-char-buffered
   #:read-fn
   #:read-token
   #:recent-token-positions
   #:string-const-p
   #:string-const--value
   #:switched-out-p
   #:token-balance-error
   #:token-is
   #:token-position 
   #:token-scope 
   #:token-stream 
   #:toplevel-scope
   #:unread-char-buffered
   #:utils-parse-error
   #:with-other-reader
   ;; from html/html-utils.lisp
   #:app-page-wrapper
   #:*application-authorization-fn* 
   #:*application-title*
   #:*application-url-prefix*
   #:hvars
   #:model-under-test
   #:mk-mnode 
   #:nist-exit-url 
   #:session-models
   #:session-vo
   #:*spare-session-vo*
   #:*sidebox-menu* 
   #:safe-get-parameter
   #:safe-leaf
   #:safe-post-parameter
   #:sidebox-menu 
   #:view-objects
   #:with-html 
   #:with-vo
   ;; from xml/xml-utils.lisp
   #:def-parse 
   #:dtd-find-child 
   #:dself
   #:string-squeeze 
   #:with-xml-attrs 
   #:xcar
   #:xnth
   #:xml-elem-name 
   #:xml-elem-namespace 
   #:xml-find-cdata-child 
   #:xml-find-child 
   #:xml-find-children 
   #:xml-find-string-child 
   #:xml-get-attr 
   #:xml-indent 
   #:xml-make-node 
   #:xml-siblings 
   #:xml-typep
   #:xml-typep-2
   #:xml-follow-back))

;;; Because this file is used by many applications, it is not possible to use 
;;; #:+iface-http (a compile time thing) to specify the package use-lisp
(when (find :iface-http *features*)
  (use-package :cl-who :pod-utils)
  (use-package :tbnl :pod-utils))
