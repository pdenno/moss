
;;; The "SysML" and :uml packages WILL BE DELETED by the call to ensure-model. 
;;; But the following is needed to enable compilations

(defpackage :uml
  (:use :cl :pod :ocl :mofi)
  (:nicknames "http://schema.omg.org/spec/UML/2.1.1")
  (:shadow #:|Type| #:|PrimitiveType|  #:|Variable|
	   #:|Element| #:|NamedElement|
	   #:|Operation| #:|Class| #:|Property| #:|Package|
	   #:|Integer| #:|Boolean| #:|UnlimitedNatural| #:|String|)
  (:export #:|Integer| #:|Boolean| #:|UnlimitedNatural| #:|String|))


;  (:shadow #:|Type| #:|PrimitiveType| #:|UnlimitedNatural| #:|Variable|
;	   #:|Boolean| #:|Integer| #:|String| #:|Element| #:|NamedElement|
;	   #:|Operation| #:|Class| #:|Property| #:|Package|))

;;; pod7 Of course this would use :uml but then deleting it would produce an error. 
(defpackage "SysML"
  (:use :cl :pod :uml))

(defpackage :EDI (:use :cl :pod :mof :mofi)
   (:export |ProtoContainer| |Container| |SegmentContainer| |SegmentGroupContainer|
	    |MessageContainer| |CompositeContainer| |status| |ediPath|
	    %parent %content %segment-name
	    %payload-segments %header-segments %trailer-segments
	    iso-9735-string x12-string populate-segment-name-enumeration))

	    
(defpackage :|MossDataElements| (:use :cl :pod :mof :mofi :edi))
(defpackage :INVOIC (:use :cl :pod :mof :mofi :edi :|MossDataElements|))
(defpackage :DELJIT (:use :cl :pod :mof :mofi :edi :|MossDataElements|))
(defpackage :DESADV (:use :cl :pod :mof :mofi :edi :|MossDataElements|))



