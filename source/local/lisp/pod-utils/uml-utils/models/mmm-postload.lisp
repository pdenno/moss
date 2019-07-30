
(in-package :mofi)

(defpackage :mmmu
  (:use :cl :pod-utils :trie :readers :mmm)
  (:nicknames :mmm-user)
  (:shadowing-import-from :mmm %CONTENT %VALUE |value| ID %QUALIFIERS |name| |qualifiers|))
