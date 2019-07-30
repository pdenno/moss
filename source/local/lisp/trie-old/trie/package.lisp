
(in-package :cl-user)

(defpackage TR
  (:nicknames :trie)
  (:use cl pod-utils)
  (:shadowing-import-from :cl and or not equal) ; POD ???
  (:export trie-add trie-delete trie-query trie-query-all with-literal subst-bindings 
	   current-trie-db lt-query))

