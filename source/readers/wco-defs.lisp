

;;; Purpose: Definitions of the columns in the WCO data set. 

(defcolumn wco-cdm1-wco-id
  :position 1
  :key t
  :readable-name "WCO data element key field"
  :description
"A unique number identifying the data element.
N.B. in this version of the WCO CDM, there is no such item, but
the row numbering of the spread sheet provides the equivalent.
In implementation a prefix 'wco-cdm2-' will be prepended.")

(defcolumn wco-cdm1-section
  :position 2
  :readable-name "section"
  :short-description "a domain categorization of the data element"
  :description 
"Describes a domain categorization of the data element.
In the spreadsheet it is a field containing a non-normative code:
   a = commodity/shipment identifiers
   b = duty/tax calculation
   c = general
   d = country/place/origin
   e = persons/parties
   f = transportation information
   g = value/commercial transaction information")

(defcolumn wco-cdm1-utded-code
  :position 3
  :readable-name "UTDED code"
  :short-description "a reference to the normative code by which the value is interpreted"
  :description 
"Provides a reference to the normative code by which the value is to be interpreted.
The UNTDED (Trade Data Element Directory ISO 7372:1993
 http://www.unece.org/cefact/standar/docs/tded.htm code value 
defining the value space for this data element.")

(defcolumn wco-cdm1-name
  :position 4
  :readable-name "data element name"
  :short-description "A human-readable name for this data element.")
  :description "A human-readable name for this data element.")

(defcolumn wco-cdm1-description
  :position 5
  :readable-name "data element definition"
  :short-description "data element definition"
  :description "Text describing the intended meaning of the data element.")

(defcolumn wco-cdm1-im1-mandate
  :position 6
  :readable-name "IM1 procedure mandate"
  :short-description "mandatory/optional/not-required for IM1 procedure"
  :description 
"IM1 is the one-step import procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-im12-mandate
  :position 7
  :readable-name "IM12 procedure mandate"
  :short-description "mandatory/optional/not-required for IM12 procedure"
  :description 
"IM12 is the first step of the two-step import procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-im22-mandate
  :position 8
  :readable-name "IM22 procedure mandate"
  :short-description "mandatory/optional/not-required for IM22 procedure"
  :description 
"IM22 is the second step of the two-step import procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-ex1-mandate
  :position 9
  :readable-name "EX1 procedure mandate"
  :short-description "mandatory/optional/not-required for EX1 procedure"
  :description 
"EX1 is the one-step export procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-ex12-mandate
  :position 10
  :readable-name "EX12 procedure mandate"
  :short-description "mandatory/optional/not-required for EX1 procedure"
  :description 
"EX12 is the first step of the two-step export procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-ex22-mandate
  :position 11
  :readable-name "EX22 procedure mandate"
  :short-description "mandatory/optional/not-required for EX22 procedure"
  :description 
"EX22 is the second step of the two-step export procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-cri-mandate
  :position 12
  :readable-name "CRI procedure mandate"
  :short-description "mandatory/optional/not-required for import cargo report"
  :description 
"CRI is the import cargo report procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure.")

(defcolumn wco-cdm1-cre-mandate
  :position 13
  :readable-name "CRE procedure mandate"
  :short-description "mandatory/optional/not-required for export cargo report"
  :description 
"CRE is the export cargo report procedure described by the WCO. 
The code signifying whether the value is 'core' to the data model,
or 'optional' (that is required under certain conditions, depending
on the administration,  or 'not required' by any administration for the
given customs procedure")

(defcolumn wco-cdm1-code-standards
  :position 14
  :readable-name "Data element code standard"
  :short-description "Recommended code for the data element "
  :description 
"Defines the recommended code standard defining the value space
and interpretation of values for the data element.")

(defcolumn wco-cdm1-remarks
  :position 15
  :readable-name "remarks"
  :short-description "miscellanous notes regarding the data element"
  :description "miscellanous notes regarding the data element")

(deffact-type wco-cdm1-data-element
  :domains (wco-cdm1-wco-id))

(deffact-type wco-cdm1-de.domain-category
  :domains (wco-cdm1-wco-id wco-cdm1-section))

(deffact-type wco-cdm1-de.utded-code
  :domains (wco-cdm1-wco-id wco-cdm1-utded-code))

(deffact-type wco-cdm1-de.element-name
  :domains (wco-cdm1-wco-id wco-cdm1-name))

(deffact-type wco-cdm1-de.element-description
  :domains (wco-cdm1-wco-id wco-cdm1-description))

(deffact-type wco-cdm1-de.im1-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-im1-mandate))

(deffact-type wco-cdm1-de.im12-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-im12-mandate))

(deffact-type wco-cdm1-de.im22-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-im22-mandate))

(deffact-type wco-cdm1-de.ex1-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-ex1-mandate))

(deffact-type wco-cdm1-de.ex12-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-ex12-mandate))

(deffact-type wco-cdm1-de.ex22-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-ex22-mandate))

(deffact-type wco-cdm1-de.cri-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-cri-mandate))

(deffact-type wco-cdm1-de.cre-mandate
  :domains (wco-cdm1-wco-id wco-cdm1-cre-mandate))

(deffact-type wco-cdm1-de.code-standard
  :domains (wco-cdm1-wco-id wco-cdm1-code-standard))

(deffact-type wco-cdm1-de.remarks
  :domains (wco-cdm1-wco-id wco-cdm1-remarks))


  










   
    

