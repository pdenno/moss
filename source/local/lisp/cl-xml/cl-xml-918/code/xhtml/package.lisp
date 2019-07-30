;;; -*- Mode: lisp; Syntax: ansi-common-lisp; Base: 10; Package: cl-user; -*-

#|
<DOCUMENTATION>
 <p>package definition for xhtml</p>
 <COPYRIGHT YEAR='2002' AUTHOR='james adam anderson' MARK='(C)'
            href='file://xml/sysdcl.lisp' />
 <CHRONOLOGY>
  <DELTA DATE='20020121'>WD-xhtml1-20011004</DELTA>
  </CHRONOLOGY>
 </DOCUMENTATION>
|#

(in-package "CL-USER")

(defPackage "XHTML"
  (:use "XMLP")
  (:export
   "A" "a"
   "B" "b" "BODY" "body" "BR" "br" "BUTTON" "button"
   "DD" "DIV" "DL" "DOCTYPE" "DT"
   "ENTITY"
   "FONT" "FORM"
   "HEAD" "HR" "HTML" "IMG" "INPUT" "LI" "META"
   "NBSP" "NEWLINE" "OPTION" "P"
   "SCRIPT" "SELECT" "TABLE" "TD" "TEXTAREA" "TH" "TITLE" "TR"
   "UL"
   
   "*STRICT-SYSTEM-ID*"
   "*FRAMESET-SYSTEM-ID*"
   "*STRICT-PUBLIC-ID*"
   "*FRAMESET-PUBLIC-ID*"
   "*XHTML-NAMESPACE-NAME*"
   ))


:EOF
