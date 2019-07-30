;;; -*- Package: "XHTML"; -*-

dont' expect this to work yet. i'm in the midst of writing it...


#|
<DOCUMENTATION>
 <DESCRIPTION>
  <p>this file contains macros and generic functions which generate xhtml.
   </p>
  <p>the macros examine their arguments to generate code for the provided
   attributes only. the functions build on the xmlp:xml macro, which checks
   at runtime. in order to limit the overhead, attributes are segregated
   into two classes, generic and element-specific - as noted in the xhtml spec.
  
  </DESCRIPTION>
 <COPYRIGHT YEAR='2001' AUTHOR='james adam anderson' MARK='(C)'
            href='file://xml/sysdcl.lisp' />
 <CHRONOLOGY>
  <DELTA DATE='20020121'>WD-xhtml1-20011004</DELTA>
  </CHRONOLOGY>
 </DOCUMENTATION>
|#

(in-package "XHTML")

(defParameter *strict-system-id* "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd")
(defParameter *frameset-system-id* "http://www.w3.org/TR/xhtml1/DTD/xhtml1-frameset.dtd")
(defParameter *strict-public-id* "-//W3C//DTD XHTML 1.0 Strict//EN")
(defParameter *frameset-public-id* "-//W3C//DTD XHTML 1.0 Frameset//EN")
(defParameter *xhtml-namespace-name* "http://www.w3.org/1999/xhtml")
(defParameter *xhtml-media-type* :text/xml)
(defParameter *xhtml-media-types* '(:text/xml :text/html :application/xml :xml :html))


(defMacro |i18n| (&key lang xml-lang dir)
  "generate encodings for internationalization attributes"
  `(progn ,@(when lang `((encode-attribute-name-value '{xhtml}lang ,lang)))
          ,@(when lang `((encode-attribute-name-value '{xml}lang ,xml-lang)))
          ,@(when lang `((encode-attribute-name-value '{xhtml}dir ,dir)))))
  
(defun i18n-encoder (&key lang xml-lang dir)
  #'(lambda ()
      (|i18n| :lang lang :xml-lang xml-lang :dir dir)))

(defMacro |events| (&key onclick ondblclick onmousedown onmouseup onmouseover
                         onmousemove onmouseout onkeypress onkeydown onkeyup)
  "generate encoding for event attributes"
  `(progn ,@(when onclick `((encode-attribute-name-value '{xhtml}onclick ,onclick)))
          ,@(when ondblclick `((encode-attribute-name-value '{xml}ondblclick ,ondblclick)))
          ,@(when onmousedown `((encode-attribute-name-value '{xhtml}onmousedown ,onmousedown)))
          ,@(when onmouseup `((encode-attribute-name-value '{xhtml}onmouseup ,onmouseup)))
          ,@(when onmouseover `((encode-attribute-name-value '{xml}onmouseover ,onmouseover)))
          ,@(when onmousemove `((encode-attribute-name-value '{xhtml}onmousemove ,onmousemove)))
          ,@(when onmouseout `((encode-attribute-name-value '{xhtml}onmouseout ,onmouseout)))
          ,@(when onkeypress `((encode-attribute-name-value '{xml}onkeypress ,onkeypress)))
          ,@(when onkeydown `((encode-attribute-name-value '{xhtml}onkeydown ,onkeydown)))
          ,@(when onkeyup `((encode-attribute-name-value '{xhtml}onkeyup ,onkeyup)))))

(defMacro events-encoder (&key onclick ondblclick onmousedown onmouseup onmouseover
                               onmousemove onmouseout onkeypress onkeydown onkeyup)
  #'(lambda ()
      (|events| :onclick onclick :ondblclick ondblclick :onmousedown onmousedown
                :onmouseup onmouseup :onmouseover onmouseover :onmousemove onmousemove
                :onmouseout onmouseout :onkeypress onkeypress :onkeydown onkeydown
                :onkeyup onkeyup)))
                  

;;
;; generation functions and

(defGeneric xhtml:a (datum &key &allow-other-keys)
  (:method ((datum null) &key &allow-other-keys) )
  (:method ((datum string) &rest args)
           (apply #'xhtml:a #'(lambda () (encode-string datum)) args))
  (:method ((datum url) &rest args)
           (apply #'xhtml:a #'(lambda () (encode-string (name-string datum)))
                  :href datum args))
  (:method ((datum pathname) &rest args
            &aux (type (or (pathname-type datum) :txt)) (url nil))
           (cond ((probe-file datum)
                  (setf datum (translate-logical-pathname datum))
                  (setf url (intern-pathname-as-url datum :http))
                  (unless (translation-method url)
                    (export-url url (export-type-for-pathname-type type)
                                :pathname datum))
                  (apply #'xhtml:a
                         #'(lambda () (encode-string (file-namestring datum)))
                         :href (name-string url) args))
                 (t
                  (encode-node (namestring datum)))))
  (:method ((generator function) &key href target onclick)
           (unless (or href onclick)
             (error "attribute HREF or ONCLICK required."))
           (xml ({xhtml}a ({xhtml}href href)
                          ({xhtml}onclick onclick)
                          ({xhtml}target target))
                (funcall generator))))

(defGeneric xhtml:b (datum &key)
  (:method ((datum t) &rest args)
           (apply #'xhtml:b #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (id nil))
           (xml ({xhtml}b ({xhtml}id id)) (funcall generator))))

(defGeneric xhtml:body (datum &key)
  (:method ((instance t) &key)
           (xml {xhtml}BODY
                (xhtml:div instance))))

(defGeneric xhtml:button (datum &key)
  (:method ((datum t) &rest args)
           (apply #'xhtml:button #'(lambda () (encode-node datum)) args))
  (:method ((generator function)
            &key id name onclick title (type "SUBMIT") value)
           (xml ({xhtml}button ({xhtml}id id)
                               ({xhtml}name name)
                               ({xhtml}onclick onclick)
                               ({xhtml}title title)
                               ({xhtml}type type)
                               ({xhtml}value value))
                (funcall generator))))

(defun xhtml:br (&key id style count)
  (if count
    (dotimes (x count)
      (encode-char #\space) (xml {xhtml}BR))
    (xml ({xhtml}BR ({xhtml}id id) ({xhtml}style style)))))

(defGeneric xhtml:div (datum &key)
  (:method ((datum t) &rest args)
           (apply #'xhtml:div #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (id nil))
           (xml ({xhtml}DIV ({xhtml}id id)) (funcall generator))))

(defGeneric xhtml:dd (datum &key)
  (:method ((datum t) &rest args)
           (apply #'xhtml:dd #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (id nil))
           (xml ({xhtml}DD ({xhtml}id id)) (funcall generator))))

(defGeneric xhtml:dl (datum &key)
  (:method ((datum string) &rest args)
           (apply #'xhtml:dl #'(lambda () (encode-string datum)) args))
  (:method ((generator function) &key (id nil))
           (xml ({xhtml}DL ({xhtml}id id)) (funcall generator))))

(defun xhtml:doctype (&key (public-id *strict-public-id*)
                           (system-id *strict-system-id*)
                           (entities nil))
  (format *xml-writer-stream* "<!DOCTYPE HTML PUBLIC ~s ~s"
          public-id system-id)
  (when entities
    (encode-char #\space)
    (encode-char #\[)
    (etypecase entities
      (hash-table (maphash #'(lambda (key entity)
                               (declare (ignore key))
                               (encode-newline) (encode-node entity))
                           entities))
      (sequence (map nil #'(lambda (entity)
                               (encode-newline) (encode-node entity))
                     entities)))
    (encode-newline)
    (encode-char #\]))
  (encode-char #\>)
  (encode-newline))

(defGeneric xhtml:dt (datum &key)
  (:method ((datum t) &rest args)
           (apply #'xhtml:dt #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (id nil))
           (xml ({xhtml}DT ({xhtml}id id)) (funcall generator))))

(defun xhtml:entity (name)
  (format *xml-writer-stream* "&~a;" name))

(defGeneric xhtml:font (datum &key)
  (:method ((datum t) &rest args)
           (apply #'xhtml:font #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key id size)
           (xml ({xhtml}FONT ({xhtml}id id) ({xhtml}size size))
                (funcall generator))))

(defGeneric xhtml:form (datum &key)
  (:method ((generator function) &key name action method
            onsubmit target title)
           (xml ({xhtml}FORM ({xhtml}action action)
                             ({xhtml}method method)
                             ({xhtml}name name)
                             ({xhtml}onsubmit onsubmit)
                             ({xhtml}target target)
                             ({xhtml}title title))
                (funcall generator))))

(defun xhtml:hr (&key id style)
  (xml ({xhtml}HR ({xhtml}id id) ({xhtml}style style))))

(defGeneric xhtml:head (datum &key)
  (:method ((instance t) &key)
           (xml {xhtml}HEAD
                (xhtml:meta instance)
                (xhtml:title instance))))

(defGeneric html (datum &key stream i18n id xmlns)
  (:method ((generator function) &key stream i18n id (xmlns *xhtml-namespace-name*))
           (flet ((do-element ()
                    (xml ({xhtml}html i18n ({xhtml}id id) ({xmlns}|| xmlns))
                         (funcall generator))))
             (if stream
               (with-xml-writer (stream) (do-element))
               (do-element))))
  (:method ((instance t) &rest args)
           (declare (dynamic-extent args))
           (apply #'html #'(lambda () 
                             (head instance)
                             (body instance))
                  args)))

(defun xhtml:img (&key border href src)
  (xml ({xhtml}IMG ({xhtml}border border) ({xhtml}src src) ({xhtml}href href))))

(defGeneric xhtml:input (datum &key name type value size readonly disabled
                               label)
  (:method ((datum string)  &rest args &key (value datum) &allow-other-keys)
           (apply #'xhtml:input #'(lambda ()) :value value args))
  (:method ((datum number)  &rest args)
           (apply #'xhtml:input (write-to-string datum) args))
  (:method ((generator function) &key name readonly type value width src
            (size width) disabled onclick label title)
           (xml ({xhtml}input ({xhtml}disabled disabled)
                              ({xhtml}name name)
                              ({xhtml}label label)
                              ({xhtml}onclick onclick)
                              ({xhtml}type type)
                              ({xhtml}readonly readonly)
                              ({xhtml}size size)
                              ({xhtml}src src)
                              ({xhtml}title title)
                              ({xhtml}value value))
                (funcall generator))))

(defGeneric xhtml:li (datum &key)
  (:method ((generator function) &key id)
           (xml ({xhtml}LI ({xhtml}id id)) (funcall generator))))

(defGeneric xhtml:meta (datum &key)
  (:method ((instance t) &key)))

(defun xhtml:nbsp (&key (count 1))
  (dotimes (x count)
    (encode-string "&nbsp;")))

(defGeneric xhtml:option (datum &key selected label value)
  (:method ((datum string) &rest args)
           (apply #'xhtml:option #'(lambda () (encode-string datum)) args))
  (:method ((generator function) &key selected label value)
           (xml ({xhtml}OPTION ({xhtml}selected selected)
                               ({xhtml}label label)
                               ({xhtml}value value))
                (funcall generator))))

(defGeneric xhtml:p (datum &key id &allow-other-keys)
  (:method ((datum t) &rest args)
           (apply #'xhtml:p #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (id nil))
           (xml ({xhtml}p ({xhtml}id id))
                (funcall generator))))

(defGeneric xhtml:script (datum &key &allow-other-keys)
  (:method ((datum string) &rest args)
           (apply #'xhtml:script #'(lambda () (encode-string datum)) args))
  (:method ((generator function) &key (type "text/javascript"))
           (xml ({xhtml}script ({xhtml}type type))
                (funcall generator))))

(defGeneric xhtml:select (datum &key options name width readonly)
  (:method ((datum symbol) &rest args)
           (apply #'xhtml:select (string datum) args))
  (:method ((datum null) &rest args)
           (apply #'xhtml:select "" args))
  (:method ((datum string) &rest args &key options &allow-other-keys)
           (apply #'xhtml:select
                  #'(lambda (&aux label value)
                      (dolist (option options)
                        (if (consp option)
                          (setf label (first option)
                                value (second option))
                          (setf label option
                                value option))
                        (xhtml:option (string label)
                                      :label label
                                      :value value
                                      :selected (when (string= value datum)
                                                  "TRUE"))))
                  args))
  (:method ((generator function) &key name readonly width &allow-other-keys)
           (xml ({xhtml}SELECT ({xhtml}name name) 
                              ({xhtml}readonly readonly) ({xhtml}width width)
                              )
                (funcall generator))))


(defGeneric xhtml:table (datum &key)
  (:method ((datum string) &rest args)
           (apply #'xhtml:table #'(lambda () (encode-string datum)) args))
  (:method ((generator function) &key background (border "0") (cell-padding "0")
            (cell-spacing "0") (width "100%"))
           (xml ({xhtml}TABLE ({xhtml}bgcolor background)
                              ({xhtml}border border)
                              ({xhtml}cellpadding cell-padding)
                              ({xhtml}cellspacing cell-spacing)
                              ({xhtml}width width))
                (funcall generator))))

(defGeneric xhtml:td (datum &key align background
                            valign width style colspan rowspan)
  (:method ((datum t) &rest args)
           (apply #'xhtml:td #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (align "center") background (valign nil)
            (width nil) style colspan rowspan)
           (xml ({xhtml}td ({xhtml}align align)
                           ({xhtml}bgcolor background)
                           ({xhtml}colspan colspan)
                           ({xhtml}rowspan rowspan)
                           ({xhtml}style style)
                           ({xhtml}valign valign)
                           ({xhtml}width width))
                (funcall generator))))

(defGeneric xhtml:textarea (datum &key columns name value rows readonly disabled)
  (:method ((datum string)  &rest args &key (value datum) &allow-other-keys)
           (apply #'xhtml:textarea #'(lambda () (encode-string value)) args))
  (:method ((generator function) &key columns name readonly rows value disabled)
           (xml ({xhtml}TEXTAREA ({xhtml}cols columns)
                                 ({xhtml}disabled disabled)
                                 ({xhtml}name name)
                                 ({xhtml}readonly readonly)
                                 ({xhtml}rows rows)
                                 ({xhtml}value value))
                (funcall generator))))

(defGeneric xhtml:th (datum &key align valign width background)
  (:method ((datum t) &rest args)
           (apply #'xhtml:th #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key (align "center") (valign nil)
            (width nil) background)
           (xml ({xhtml}TH ({xhtml}align align)
                           ({xhtml}background background)
                           ({xhtml}valign valign)
                           ({xhtml}width width))
                (funcall generator))))

(defGeneric xhtml:title (datum &key)
  (:method ((datum t) &rest args)
           (declare (dynamic-extent args))
           (apply #'xhtml:title (write-to-string datum) args))
  (:method ((datum string) &rest args)
           (declare (dynamic-extent args))
           (apply #'xhtml:title #'(lambda () (encode-node datum)) args))
  (:method ((generator function) &key i18n id)
           (xml ({xhtml}title i18n ({xhtml}id id)) (funcall generator))))

(defGeneric xhtml:tr (datum &key)
  (:method ((generator function) &key (valign "TOP"))
           (xml ({xhtml}TR ({xhtml}valign valign)) (funcall generator))))

(defGeneric xhtml:ul (datum &key)
  (:method ((generator function) &key i18n id)
           (xml ({xhtml}UL ({xhtml}id id)) (funcall generator))))


#|
(with-xml-writer (*trace-output*)
  (html #'(lambda () (encode-string "testing"))
        :i18n (i18n-encoder :lang "EN")
        :id "anId"))

|#

:EOF
