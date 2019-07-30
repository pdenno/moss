
;;; Automatically generated from /local/lisp/pod-utils/uml-utils/models/moss-cm.lisp by UML Testbed tools on 2008-08-09 19:06:12
;;; Load this file with ensure-model and load-model, not load.
;;; Before editing, consider whether edits belong in the generator rather than here.

(in-package "MOSScm")

(def-mm-primitive |CodeTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Name|) 
   "")

(def-mm-primitive |LloydsRegisterNumber|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL 
   "")

(def-mm-primitive |Name|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL 
   "")

(def-mm-primitive |NaturalNumber|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL 
   "")

(def-mm-primitive |ShipperReferenceNumber|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|NaturalNumber|) 
   "")

(def-mm-primitive |Timepoint|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL 
   "")

(def-mm-primitive URI
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Name|) 
   "")

(def-mm-enum |CodeList|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |ContainerIDTypeTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (ISO-6346 )
    "")

(def-mm-enum |ContainerLengthTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |ContractCarriageEDIFACT4065Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |ControlTotalEDIFACT6069Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |EquipmentTypeEDIFACT8179Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |INCOTERMS2000Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (CFR CIF CIP CPT 
   DAF DDP DDU DEQ DES 
   EXW FAS FCA FOB )
    "                    <p>      &lt;ol&gt;    </p>    <p>      &lt;li&gt;EXW
  - Ex Works (...named place)    </p>    <p>      &lt;li&gt;FCA - Free Carrier
  (...named place)    </p>    <p>      &lt;li&gt;FAS - Free Alongside Ship
  (...named port of shipment)    </p>    <p>      &lt;li&gt;FOB - Free On
  Board (...named port of shipment)    </p>    <p>      &lt;li&gt;CFR - Cost
  and FReight (...named port of destination)    </p>    <p>      &lt;li&gt;CIF
  - Cost, Insurance, Freight (...named port of destination)    </p>    <p>
       &lt;li&gt;CPT - Carriage Paid To (...named place of destination) 
    </p>    <p>      &lt;li&gt;CIP - Carriage and Insurance Paid to (...named
  place of destination)    </p>    <p>      &lt;li&gt;DAF - Delivered at
  Frontier (...named place)    </p>    <p>      &lt;li&gt;DES - Delivered
  Ex Ship (...named port of destination)    </p>    <p>      &lt;li&gt;DEQ
  - Delivered Ex Quay (...named port of destination)    </p>    <p>     
  &lt;li&gt;DDU - Delivered Duty Unpaid (...named place of destination) 
    </p>    <p>      &lt;li&gt;DDP - Delivered Duty Paid (...named place
  of destination)    </p>    <p>      &lt;/ol&gt;    </p>    ")

(def-mm-enum |ISO3166CountryTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |ISO4217CurrencyTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |ItemUnits|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (|instance| )
    "")

(def-mm-enum |MOSSRec24SubsetTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |PaymentRole|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (|Duty| |GoodsPurchase| |ServiceFee| |Tax| )
    "")

(def-mm-enum |QuantityRoleTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (|packingQuantity| |salesQuantity| |tariffQuantity| |transportQuantity| )
    "")

(def-mm-enum |SIBaseUnitsTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (|ampere| |candela| |kelvin| |kilogram| 
   |meter| |mole| |second| )
    "                    <p>      MOSS Recommendation: All quantities shall be
  expressed based on SI       Unites.    </p>    ")

(def-mm-enum |SealConditionEDIFACT4517Term|
 ("MOSScm" "Suppy Chain" "Transport") () (|1-ok| |2-damaged| |3-missing| |4-broken| 
   |5-faulty-electronic| )
    "")

(def-mm-enum |ServiceRequirementEDIFACT7273Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |TransportMilestoneTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () (ACC ADC APA APD 
   CEC CIC DCC DIM DOS 
   DTD HEC HIC LDC LOC 
   OPA PAS PCP PDC RCC 
   RDC )
    "")

(def-mm-enum |TransportPriorityEDIFACT4219Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |UN/CEFACT Rec 20|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |UNLocodeTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "                    <p>      UN Locode term, http://www.unece.org/cefact/locode/
     </p>    ")

(def-mm-enum |UNRec21AnnexVTerm|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "                    <p>      Terms describing packaging as two alphanumeric
  characters. Defined in       UN/CEFACT Rec 21, Annex V. (e.g. 'BX' is 'box').
  Note that there is also       a two digit numeric code, but EDIFACT does
  not use it. UNTDED 7065.    </p>    ")

(def-mm-enum |UNRec24Term|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")

(def-mm-enum |Units|
 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") () ()
    "")



(def-mm-DATATYPE |AlternateSchemeUCR| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (UCR)
   ""
  ())


(def-mm-DATATYPE |CodeType| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-DATATYPE |ConsignmentID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |ContactInfo| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-DATATYPE |ContainerID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
"                    <p>      From Wikipedia:    </p>    <p>          </p>
     <p>      ISO 6346 is an international standard for assigning unique
  codes to       freight containers, commonly known as BIC codes.    </p>
     <p>          </p>    <p>      The structure of an ISO 6346 code is:
     </p>    <p>          </p>    <p>      * owner code, consisting of three
  capital letters    </p>    <p>      * product group code, consisting of
  one of the following three capital       letters:    </p>    <p>      
     </p>    <p>      U - for all freight containers<br>J - for detachable
  freight       container-related equipment<br>Z - for trailers and chassis
     </p>    <p>          </p>    <p>      * 6 numeric digits, assigned by
  the owner or operator, uniquely       identifying the container within
  that owner/operator's fleet.    </p>    <p>      * a seventh check digit
     </p>    "
  ((|containerIDType| :range |ContainerIDTypeTerm| :multiplicity (1 1)
    :documentation
   "                    <p>      From Wikipedia:    </p>    <p>          </p>
     <p>      ISO 6346 is an international standard for assigning unique
  codes to       freight containers, commonly known as BIC codes.    </p>
     <p>      I    </p>    <p>      The structure of an ISO 6346 code is:
     </p>    <p>          </p>    <p>      * owner code, consisting of three
  capital letters    </p>    <p>      * product group code, consisting of
  one of the following three capital       letters:    </p>    <p>      
     </p>    <p>      U - for all freight containers J - for detachable freight
        container-related equipment Z - for trailers and chassis    </p>
     <p>          </p>    <p>      * 6 numeric digits, assigned by the owner
  or operator, uniquely       identifying the container within that owner/operator's
  fleet.    </p>    <p>      * a seventh check digit    </p>    ")
   (|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE DUNSID ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|PartyID|)
   ""
  ())


(def-mm-DATATYPE |Email| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ContactInfo|)
   ""
  ((|address| :range URI :multiplicity (1 1))))


(def-mm-DATATYPE |EquipmentID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1)
    :documentation
   "                    <p>      This could be a vessel number, etc    </p> 
    ")))


(def-mm-DATATYPE |GoodsMovementID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
"                    <p>      The GoodsMovementID is an identifier that may
  be the concatenation of       the UCR and a Transport Reference as described
  in the WCO UCR       recommendation, June, 2004.    </p>    "
  ((|shipment| :range |ShipmentID| :multiplicity (1 1))
   (|transportLevelID| :range |WaybillID| :multiplicity (1 1))))


(def-mm-DATATYPE INCOTERM2000 ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ((|location| :range |INCOTERMSLocation| :multiplicity (1 1))
   (|term| :range |INCOTERMS2000Term| :multiplicity (1 1))))


(def-mm-DATATYPE |INCOTERMSLocation| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-DATATYPE |ISO 6346-based Identifier| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ContainerID|)
"                    <p>      From Wikipedia:    </p>    <p>          </p>
     <p>      ISO 6346 is an international standard for assigning unique
  codes to       freight containers, commonly known as BIC codes.    </p>
     <p>          </p>    <p>      The structure of an ISO 6346 code is:
     </p>    <p>          </p>    <p>      * owner code, consisting of three
  capital letters    </p>    <p>      * product group code, consisting of
  one of the following three capital       letters:    </p>    <p>      
     </p>    <p>      U - for all freight containers J - for detachable freight
        container-related equipment Z - for trailers and chassis    </p>
     <p>          </p>    <p>      * 6 numeric digits, assigned by the owner
  or operator, uniquely       identifying the container within that owner/operator's
  fleet.    </p>    <p>      * a seventh check digit    </p>    "
  ())


(def-mm-DATATYPE |Identifier| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-DATATYPE |Instance| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|UnitsOfMeasure|)
   ""
  ((|denominatorUnits| :range |Units| :multiplicity (1 NIL))
   (|instances| :range |ItemUnits| :multiplicity (1 1))))


(def-mm-DATATYPE |ItemID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |ItemQuantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Quantity|)
   ""
  ((|units| :range |Instance| :multiplicity (1 1))))


(def-mm-DATATYPE |LengthQuantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Quantity|)
   ""
  ((|lengthUnits| :range |LengthUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |LengthUnitsOfMeasure| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|UnitsOfMeasure|)
   ""
  ((|denominatorUnits| :range NIL :multiplicity (1 NIL))
   (|length| :range |SIBaseUnitsTerm| :multiplicity (1 1))))


(def-mm-DATATYPE |Location| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ((|moreGeneralLocation| :range |Location| :multiplicity (1 1))
   (|moreSpecificLocation| :range |Location| :multiplicity (1 1))))


(def-mm-DATATYPE |LocationStyleDUNS| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|INCOTERMSLocation|)
"                    <p>      A &quot;DUNS number&quot; used to describe a
  Location. Of course this assumes a       special interpretation of the
  DUNS number, and will only be appropriate       when the DUNS number uniquely
  identifies a location (e.g. a       manufacturing plant, not the more general
  DUNS of the manufacturer).<br><br>N.B.: &quot;DUNS number&quot; is NOT
  a number but a 9-character string. The string shall       be padded on
  the left with zeros to 9-characters.    </p>    "
  ())


(def-mm-DATATYPE |LocationStyleLocode| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|INCOTERMSLocation| |Port| |Location|)
   ""
  ((|locode| :range |LocationStyleLocode| :multiplicity (1 1))))


(def-mm-DATATYPE |LocationStyleStreet| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Location|)
   ""
  ((|city| :range |String| :multiplicity (1 1))
   (|country| :range |String| :multiplicity (1 1))
   (|postalCode| :range |String| :multiplicity (1 1))
   (|region| :range |String| :multiplicity (1 1))
   (|stateOrProvince| :range |String| :multiplicity (1 1))
   (|street| :range |String| :multiplicity (1 1):is-readonly-p t )
   (|streetNumber| :range |String| :multiplicity (1 1))))


(def-mm-DATATYPE |MonetaryQuantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Quantity|)
   ""
  ((|currency| :range |MonetaryUnitsOfMeasure| :multiplicity (1 1))
   (|paymentRole| :range |PaymentRole| :multiplicity (1 1))))

(def-mm-constraint "MonetaryQuantityHasMoneyUnits" |MonetaryQuantity| 
    ""
    :operation-body "self.units.numeratorUnits.size = 1 AND codeTypeCheck('ISO4217CurrencyTerm') AND self.units.denominatorUnits.isEmpty()")


(def-mm-DATATYPE |MonetaryUnitsOfMeasure| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|UnitsOfMeasure|)
   ""
  ((|currencyUnits| :range |ISO4217CurrencyTerm| :multiplicity (1 1))
   (|denominatorUnits| :range NIL :multiplicity (1 NIL))))


(def-mm-DATATYPE |PartNumber| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ItemID|)
   ""
  ())


(def-mm-DATATYPE |PartyID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |Port| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
"                    <p>      A LocationStyleLocode for which the UNLOCODE
  identifies a sea port.    </p>    "
  ())


(def-mm-DATATYPE |PrivateReference| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
"                    <p>      A reference that cannot be resolved in the scope
  of concerns of this       model, but may be included in messages nonetheless,
  for internal       tracking purposes. UNTDED 1154    </p>    "
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |PurchaseOrderID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (UCR)
   ""
  ())


(def-mm-DATATYPE |Quantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ((|magnitude| :range |Real Number| :multiplicity (1 1))
   (|units| :range NIL :multiplicity (1 1))))


(def-mm-DATATYPE |RailBillOfLadingID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|WaybillID|)
   ""
  ())


(def-mm-DATATYPE |Real Number| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-DATATYPE |SCACCode| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
"                    Standard Carrier Alpha Codes - a two-to-four-letter code
  used to idntify     transportation companies. The values are managed by
  the National Motor     Freight Traffic Association, Inc. (US).    "
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |SealID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
"                    <p>      Identifies a Seal, UNTDED 9308, WCO 165    </p>
     "
  ())


(def-mm-DATATYPE |Sequence Number| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-DATATYPE |ShipmentID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
"                    <p>      .    </p>    "
  ((|sid| :range |ShipperReferenceNumber| :multiplicity (1 1))
   (|ucr| :range UCR :multiplicity (1 1))))


(def-mm-DATATYPE |ShipperSuppliedShipmentID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ShipmentID|)
"                    <p>      An ShipmentID generated by shipper. Also known
  as a SID.    </p>    "
  ())


(def-mm-DATATYPE |TariffItemID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ItemID|)
   ""
  ())


(def-mm-DATATYPE |TariffMagnitude| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Real Number|)
"                    <p>      Viewpoint on quantity for customs tariff purposes.
     </p>    "
  ())


(def-mm-DATATYPE |TelephoneNumber| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ContactInfo|)
   ""
  ((|areaCode| :range |NaturalNumber| :multiplicity (1 1))
   (|countryCode| :range |NaturalNumber| :multiplicity (1 1))
   (|localNumber| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |TruckerProbillID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|WaybillID|)
   ""
  ())


(def-mm-DATATYPE UCR ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|ConsignmentID|)
"                    <p>      Unique number assigned to goods, based on &quot;WCO
  Unique Consignment       Reference (UCR)&quot; (June, 2004), which indicate
  that the necessary and       sufficient conditions of being a UCR are:<br>1)
  that it is found in an       association with every link in the chain of
  transport references<br>2)       that it is found in an association with
  the &quot;Contract of Sale&quot; (WCO       term) (Invoice?)    </p>  
   <p>      <br>      Can be used:<br>- 1 UCR with 1 transport reference<br>-
  many UCR under 1       transport reference (consolidation)<br>- part shipped
  under many       transport references<br>    </p>    <p>      If a 3PL
  issues a tracking number that is used 'through' by other       parties,
  it is a UCR.<br><br>The WCO guide states that the ISO 15459-1       &quot;transport
  unit&quot; is equivalent to a &quot;consignment&quot; as used in the WCO
        document. N.B. The WCO document defines a consignment as identifying
        &quot;the total number of items specified in a commercial contract
  between       the supplier and the customer and transported in a single
  or multiple       shipments&quot;<br><br>The UCR need not be ISO 15459-1
  conformant       (conformance I believe includes registering as a party
  authorized to       issue UCRs).<br>    </p>    <p>      MOSS May recommend
  UCR = PO# + SID + DUNS + Check digit<br><br>POD I       think &quot;C-TPAT&quot;
  effectively mandates that shipping is tracked by what is       effectively
  a UCR.    </p>    "
  ())


(def-mm-DATATYPE |UnitsOfMeasure| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ((|denominatorUnits| :range |Units| :multiplicity (1 5))
   (|numeratorUnits| :range |Units| :multiplicity (1 5))))


(def-mm-DATATYPE |VolumeQuantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Quantity|)
   ""
  ((|volumeUnits| :range |VolumeUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |VolumeUnitsOfMeasure| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|UnitsOfMeasure|)
   ""
  ((|numeratorUnits| :range |Units| :multiplicity (1 NIL))
   (|volume| :range |SIBaseUnitsTerm| :multiplicity (3 3))))


(def-mm-DATATYPE |WaybillID| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |WeightQuantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|Quantity|)
   ""
  ((|weightUnits| :range |WeightUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |WeightUnitsOfMeasure| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") (|UnitsOfMeasure|)
   ""
  ((|numeratorUnits| :range |Units| :multiplicity (1 NIL))
   (|weight| :range |SIBaseUnitsTerm| :multiplicity (1 1))))


(def-mm-CLASS 3PL ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
"                    <p>      AKA Materials Manager    </p>    "
  ())


(def-mm-CLASS AES ("MOSScm" "Suppy Chain" "Documents") (|ExportInformation|)
   ""
  ())


(def-mm-CLASS ASN ("MOSScm" "Suppy Chain" "Documents") (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |Action| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      POD The dateCode and eventPlace code don't really
  belong here. dateCode       covers dates of events -- events more encompassing
  that Action.       eventPlaceCode (e.g. Port of Discharge) is used.   
  </p>    "
  ((|actsOn| :range |ObjectOfAction| :multiplicity (1 1))
   (|endTime| :range |Timepoint| :multiplicity (1 1))
   (|postEvent| :range |MOSSRec24SubsetTerm| :multiplicity (1 1))
   (|preEvent| :range |MOSSRec24SubsetTerm| :multiplicity (1 1))
   (|startTime| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |ArrivalNotice| ("MOSScm" "Suppy Chain" "Documents") (|Document|)
   ""
  ())


(def-mm-CLASS |AuthorizationToShip| ("MOSScm" "Suppy Chain" "Documents") (|ItemReferencingDocument| |Instructions|)
   ""
  ((|incoterm| :range INCOTERM2000 :multiplicity (1 1))
   (|orderContainsItem| :range |OrderItem| :multiplicity (1 -1))
   (|orderDate| :range |Date| :multiplicity (1 1))
   (|orderID| :range |Identifier| :multiplicity (1 1))
   (|shipmentOfOrder| :range |Shipment| :multiplicity (1 -1))))


(def-mm-CLASS |Booking| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      A Booking is an agreement between a Consignor
  and a CarrierParty to       provide for the movement of one or more Loads
  over one or more Legs of       their transport.    </p>    "
  ((|authorizingAct| :range |Leg| :multiplicity (1 -1))
   (|bookingID| :range |Identifier| :multiplicity (1 1))
   (|clientParty| :range |Consignee| :multiplicity (1 1))
   (|methodOfPayment| :range INCOTERM2000 :multiplicity (1 1))
   (|performingParty| :range |CarrierRole| :multiplicity (1 1))
   (|transportationCharges| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |BookingConfirmation| ("MOSScm" "Suppy Chain" "Documents") (|Instructions| |Document|)
   ""
  ())


(def-mm-CLASS |BusinessProcess| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ((|involves| :range |Role| :multiplicity (1 -1))))


(def-mm-CLASS |CarrierParty| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ())


(def-mm-CLASS |CarrierRole| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
  ((|playedBy| :range |CarrierParty| :multiplicity (1 1))))


(def-mm-CLASS |CommercialInvoice| ("MOSScm" "Suppy Chain" "Documents") (|Invoice|)
"                    <p>      A Commercial Invoice represents a contract between
  a buyer and a seller.    </p>    <p>      An invoice contains an itemized
  list of goods shipped to a buyer,       stating quantities, prices, shipping
  charges, etc.    </p>    "
  ((|references| :range |TradeItem| :multiplicity (1 -1))))


(def-mm-CLASS |Consignee| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
  ((|nominalUltimateConsignee| :range |Boolean| :multiplicity (1 1))))


(def-mm-CLASS |Consignment| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      A Consignment represents &quot;the items specified
  in the commercial contract       between the supplier and the customer
  and transported in a single or in       multiple shipments&quot; WCO Universal
  Consignment Reference (UCR), June,       2004. The Consignment is the point
  of interrelation between the       Customer, the Supplier, the Invoice,
  the and the Shipment. Consignment       thus is a Customs Authority view
  of one or more Shipments.<br>    </p>    <p>      The UCR is the identifier
  to be used where UNTDED 1202       Consignment.identifier is required.
  However of most concern to MOSS is       the visibility of the Shipment,
  not Consignment. Thus if there is to be       a universal identifier in
  MOSS, it shall be associated with the       Shipment, not the Consignment.
     </p>    "
  ((|clientParty| :range |Consignee| :multiplicity (1 -1))
   (|consignmentID| :range UCR :multiplicity (1 1))
   (|deliveryTerms| :range INCOTERM2000 :multiplicity (1 1))
   (|goodsQuantitySum| :range |NaturalNumber| :multiplicity (1 1))
   (|item| :range |CustomsTransportItem| :multiplicity (1 -1))
   (|performingParty| :range |Consignor| :multiplicity (1 1))
   (|shipment| :range |Shipment| :multiplicity (1 -1))
   (|totalPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |Consignor| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
   ())
;POD 2008-08-09 not investigated  ((NIL :range NIL :multiplicity (1 1))))


(def-mm-CLASS |Consolidator| ("MOSScm" "Suppy Chain" "Roles") (|WarehouseRep|)
   ""
  ())


(def-mm-CLASS |Contact| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ((|email-address| :range |Email| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1))
   (|telephoneNumber| :range |TelephoneNumber| :multiplicity (1 1))))


(def-mm-CLASS |Container| ("MOSScm" "Suppy Chain" "Transport") (|ConveyanceEquipment|)
"  Container - Article of transport equipmenta) of a permanent character and
  accordingly strong enough to be suitable for repeated useb) specially designed
  to facilitate the carriage of goods by one or more models of transport,
  without intermediate reloading;c) fitted with devices permitting its ready
  handling, particularly its transfer from one mode of transport to another;d)
  so designed as to be easy to fill and emptye) having an internal volume
  of 1m^3 or more.The term 'container' includes neither vehicles nor conventional
  packing- ISO 668:1995"
  ((|containerID| :range |ContainerID| :multiplicity (1 1))
   (|hasSeal| :range |Seal| :multiplicity (1 -1))
   (|lengthTerm| :range |ContainerLengthTerm| :multiplicity (1 1)
    :documentation
   "                    <p>      Length of container. Simply an Integer to easily
  map to the 8154, 8155       container type.    </p>    ")))


(def-mm-CLASS |ContractualTransportInstructions| ("MOSScm" "Suppy Chain" "Documents") (|TransportInstructions|)
   ""
  ())


(def-mm-CLASS |ConveyanceEquipment| ("MOSScm" "Suppy Chain" "Documents") NIL
   ""
  ())


(def-mm-CLASS |CustomsAuthority| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |CustomsBroker| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
"                    <p>      A SupplyChainRole concerned with &quot;transactions
  related to the entry and       admissibility of merchandise; its classification
  and valuation; the       payment of duties, taxes, or other charges assessed
  or collected; or the       refund, rebate, or drawback thereof.&quot;<br>
       http://www.export.gov/logistics/exp_whatis_freight_forwarder.asp 
    </p>    "
  ())


(def-mm-CLASS |CustomsDescription| ("MOSScm" "Suppy Chain" "Goods") NIL
   ""
  ((|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))))


(def-mm-CLASS |CustomsEntry| ("MOSScm" "Suppy Chain" "Roles") (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |CustomsTransportItem| ("MOSScm" "Suppy Chain" "Goods") NIL
   ""
  ((|item| :range |TransportItem| :multiplicity (1 -1))
   (|tariffQuantity| :range |Quantity| :multiplicity (1 1))))


(def-mm-CLASS |Date| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-CLASS |Deconsolidator| ("MOSScm" "Suppy Chain" "Roles") (|WarehouseRep|)
   ""
  ())


(def-mm-CLASS |Document| ("MOSScm" "Suppy Chain" "Documents") NIL
"                    <p>      A Document is a structured collection of information
  that facilitates a       business process.    </p>    "
  ((|preparationDate| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |DocumentMessageType| ("MOSScm" "Suppy Chain" "Documents") (|MessageType|)
"  A message type which represents one of the following:OrderDespatch AdviceInvoiceLoad
  TenderBill of LadingCustoms Declaration (Import or Export)Forwarder InstructionsBooking
  Request"
  ((|documentInformation| :range |Document| :multiplicity (1 1))))


(def-mm-CLASS |DrayageCarrier| ("MOSScm" "Suppy Chain" "Roles") (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |Dwell| ("MOSScm" "Suppy Chain" "Transport") (|Action|)
   ""
  ((|atLocation| :range |Location| :multiplicity (1 1))))


(def-mm-CLASS |EDIFACTMessageType| ("MOSScm" "Suppy Chain" "Documents") (|MessageType|)
   ""
  ((|controlingAgency| :range |String| :multiplicity (1 1))
   (|messageHeader| :range |MessageHeader| :multiplicity (1 1))
   (|referenceNumber| :range |String| :multiplicity (1 1)
    :documentation
   "  A 'unique' string assigned by the sender, identifying the message.")
   (|subsetIdentification| :range |String| :multiplicity (1 1)
    :documentation
   "                    <p>      Coded identification of a message subset, assigned
  by its controlling       agency.    </p>    ")
   (|subsetReleaseNumber| :range |String| :multiplicity (1 1)
    :documentation
   "                    <p>      Release number within the message subset version
  number    </p>    ")
   (|subsetVersionNumber| :range |String| :multiplicity (1 1))))


(def-mm-CLASS EX1 ("MOSScm" "Suppy Chain" "Documents") (|ExportInformation|)
   ""
  ())


(def-mm-CLASS |EntryCustoms| ("MOSScm" "Suppy Chain" "Roles") (|ImportCustoms|)
   ""
  ())


(def-mm-CLASS |ExportCustoms| ("MOSScm" "Suppy Chain" "Roles") (|CustomsAuthority|)
   ""
  ())


(def-mm-CLASS |ExportInformation| ("MOSScm" "Suppy Chain" "Documents") NIL
   ""
  ((|exportID| :range |Identifier| :multiplicity (1 1))))


(def-mm-CLASS |ExportInvoice| ("MOSScm" "Suppy Chain" "Documents") (|Invoice|)
"                    <p>      An Invoice required by some exporting countries
  (especially in Europe       and China?) to gain authorization to export.
     </p>    "
  ())


(def-mm-CLASS |FCLBooking| ("MOSScm" "Suppy Chain" "Transport") (|Booking|)
"                    <p>      Full Container Load (FCL) Load - a Booking for
  a process in which the       Party responsible for the Legs of the transport
  does NOT have the right       to combine the Shipments of &quot;this&quot;
  Consignor with Shipments from other       Consignors, or to other Consignees.
  FCL transport implies a process that       differs from LCL transport in
  this respect.    </p>    "
  ())


(def-mm-CLASS |Facility| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ((|facilityName| :range |Name| :multiplicity (1 1))
   (|forParty| :range |Party| :multiplicity (1 1))
   (|locatedAt| :range |Location| :multiplicity (1 1))
   (|locationAddress| :range |LocationStyleStreet| :multiplicity (1 1))
   (|locationCode| :range |LocationStyleLocode| :multiplicity (1 1))))


(def-mm-CLASS |FeederLeg| ("MOSScm" "Suppy Chain" "Transport") (|Leg|)
   ""
  ())


(def-mm-CLASS |ForeignRailCarrier| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ())


(def-mm-CLASS |ForeignTrucker| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ())


(def-mm-CLASS |FreightForwarder| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |ImportCustoms| ("MOSScm" "Suppy Chain" "Roles") (|CustomsAuthority|)
   ""
  ())


(def-mm-CLASS |InlandDomesticCarrier| ("MOSScm" "Suppy Chain" "Roles") (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |InlandForeignCarrier| ("MOSScm" "Suppy Chain" "Roles") (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |Instructions| ("MOSScm" "Suppy Chain" "Documents") NIL
   ""
  ())


(def-mm-CLASS |Invoice| ("MOSScm" "Suppy Chain" "Documents") (|ItemReferencingDocument| |Document|)
   ""
  ((|consignment| :range |Consignment| :multiplicity (1 1))
   (|invoiceID| :range |Identifier| :multiplicity (1 1))
   (|salesTerms| :range INCOTERM2000 :multiplicity (1 1))))


(def-mm-CLASS |ItemReferencingDocument| ("MOSScm" "Suppy Chain" "Documents") (|Document|)
"                    <p>      These documents all have &quot;line items&quot;
     </p>    "
  ((|transportItem| :range |TransportItem| :multiplicity (1 -1))))


(def-mm-CLASS |LCLBooking| ("MOSScm" "Suppy Chain" "Transport") (|Booking|)
"                    <p>      Less than Container Load (LCL) Transpot - a
  Booking for a process in       which the Party responsible for this Leg
  of the transport has the right       to consolidate the Shipments of &quot;this&quot;
  Consignor with Shipments from       other Consignors, or to other Consignees.
  LCL transport implies a       process that differs from FCL transport in
  this respect.    </p>    "
  ())


(def-mm-CLASS |Leg| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      A Leg is a plan to move, during a stated time
  period, one or more Loads       between an origin Location and a destination
  Location using a single       mode of transport.    </p>    "
  ((|destination| :range |Location| :multiplicity (1 1))
   (|legID| :range |Identifier| :multiplicity (1 1))
   (|ofBooking| :range |Booking| :multiplicity (1 1))
   (|ofLoad| :range |Load| :multiplicity (1 1))
   (|origin| :range |Location| :multiplicity (1 1))
   (|plannedDateOfArrival| :range |Timepoint| :multiplicity (1 1))
   (|plannedDateOfDeparture| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |LineDescription| ("MOSScm" "Suppy Chain" "Goods") NIL
"                    <p>      This is regretable, and I'll investigate whether
  lineItemTotalPrice is       always deriavable as unit-price*quantity. In
  the meantime...    </p>    "
  ())


(def-mm-CLASS |Load| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      A Load is a collection of one or more Shipments
  that are moved as a unit       between one origin and one destination (a
  leg). In other words, triples       of &lt;Shipment, Load, Leg&gt; are
  unique.    </p>    "
  ((|authorizingParty| :range |ProofOfVanningRole| :multiplicity (1 1))
   (|containedIn| :range |Container| :multiplicity (1 1))
   (|conveys| :range |Shipment| :multiplicity (1 -1))
   (|loadID| :range |GoodsMovementID| :multiplicity (1 1))
   (|performingParty| :range |VanningRole| :multiplicity (1 1))
   (|placeOfVanning| :range |Location| :multiplicity (1 1))
   (|placeOfVanningDescription| :range |LocationStyleStreet| :multiplicity (1 1))
   (|travels| :range |Leg| :multiplicity (1 -1))))


(def-mm-CLASS |MainCarriageLeg| ("MOSScm" "Suppy Chain" "Transport") (|Leg|)
   ""
  ((|portOfArrival| :range |Port| :multiplicity (1 1))
   (|portOfDeparture| :range |Port| :multiplicity (1 1))
   (|voyageID| :range |Identifier| :multiplicity (1 1))))


(def-mm-CLASS |Manifest| ("MOSScm" "Suppy Chain" "Documents") (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |ManufacturerParty| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ())


(def-mm-CLASS |MessageHeader| ("MOSScm" "Suppy Chain" "Documents") NIL
   ""
  ((|ofMessage| :range |EDIFACTMessageType| :multiplicity (1 1))))


(def-mm-CLASS |MessageType| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ())


(def-mm-CLASS |Move| ("MOSScm" "Suppy Chain" "Transport") (|Action|)
   ""
  ((|fromLocation| :range |Location| :multiplicity (1 1))
   (|toLocation| :range |Location| :multiplicity (1 1))))


(def-mm-CLASS |MultimodalServiceProvider| ("MOSScm" "Suppy Chain" "Roles") (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |NonNegotiableSeaWaybill| ("MOSScm" "Suppy Chain" "Documents") (|Waybill|)
   ""
  ())


(def-mm-CLASS |OAGISBusinessObjectDocument| ("MOSScm" "Suppy Chain" "Roles") (|MessageType|)
   ""
  ())


(def-mm-CLASS |ObjectOfAction| ("MOSScm" "Suppy Chain" "Transport") NIL
   ""
  ((|subjectedTo| :range |Action| :multiplicity (1 -1))))


(def-mm-CLASS |OceanBillOfLading| ("MOSScm" "Suppy Chain" "Documents") (|ContractualTransportInstructions|)
   ""
  ())


(def-mm-CLASS |OceanCarrier| ("MOSScm" "Suppy Chain" "Roles") (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |OceanCarrierServiceProvider| ("MOSScm" "Suppy Chain" "Roles") (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |OnCarriageLeg| ("MOSScm" "Suppy Chain" "Transport") (|Leg|)
   ""
  ())


(def-mm-CLASS |Order| ("MOSScm" "Suppy Chain" "Documents") (|AuthorizationToShip|)
"                    <p>      An Order is a request for quantities of one
  or more TradeItem.    </p>    "
  ())


(def-mm-CLASS |OrderItem| ("MOSScm" "Suppy Chain" "Goods") NIL
   ""
  ((|itemOfOrder| :range |AuthorizationToShip| :multiplicity (1 1))
   (|itemOrdered| :range |TradeItem| :multiplicity (1 1))
   (|lineItemNumber| :range |NaturalNumber| :multiplicity (1 1)
    :documentation
   "                    <p>      We are currently investigating whether it is
  feasbile to use       lineItemNumbers to consistely identify TransportItems
  across       ItemReferencingDocuments. That is, if TransportItem.lineItemNumber
  of a       ASN ItemReferencingDocument refers to 200 widgets (the TransportItem),
        lineItemNumber of every other ItemReferencingDocument of that Shipment
        also refers to that 200 widgets.    </p>    ")
   (|lineItemTotalPrice| :range |MonetaryQuantity| :multiplicity (1 1))
   (|orderQuantity| :range |ItemQuantity| :multiplicity (1 1))
   (|shippedItem| :range |TransportItem| :multiplicity (1 -1))
   (|unitPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |Packaging| ("MOSScm" "Suppy Chain" "Goods") NIL
   ""
  ((|cubeMeasure| :range |VolumeQuantity| :multiplicity (1 1))
   (|enclosingPackage| :range |Packaging| :multiplicity (1 1))
   (|height| :range |LengthQuantity| :multiplicity (1 1))
   (|length| :range |LengthQuantity| :multiplicity (1 1))
   (|quantityPerPackage| :range |NaturalNumber| :multiplicity (1 1))
   (|typeOfPackagingTerm| :range |UNRec21AnnexVTerm| :multiplicity (1 1))
   (|typeOfPackagingText| :range |String| :multiplicity (1 1))
   (|width| :range |LengthQuantity| :multiplicity (1 1))))


(def-mm-CLASS |PackingCube| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-CLASS |Party| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ((|facility| :range |Facility| :multiplicity (1 -1))
   (|hasContact| :range |Contact| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1)
    :documentation
   "                    <p>      The name of the organization.    </p>    ")
   (|partyID| :range |PartyID| :multiplicity (1 1))))


(def-mm-CLASS |PortAuthority| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
"                    <p>      PortAuthority role is played by either port
  authority personnel or       terminal operators.    </p>    "
  ())


(def-mm-CLASS |PortOfArrivalParty| ("MOSScm" "Suppy Chain" "Roles") (|PortAuthority|)
   ""
  ())


(def-mm-CLASS |PortOfDepartureParty| ("MOSScm" "Suppy Chain" "Roles") (|PortAuthority|)
   ""
  ())


(def-mm-CLASS |PreCarriageLeg| ("MOSScm" "Suppy Chain" "Transport") (|Leg|)
   ""
  ())


(def-mm-CLASS |PrimaryConveyanceEquipment| ("MOSScm" "Suppy Chain" "Transport") (|ConveyanceEquipment|)
   ""
  ((|carrierName| :range |String| :multiplicity (1 1))
   (|equipmentID| :range |EquipmentID| :multiplicity (1 1)
    :documentation
   "                    <p>      <br>      EquipmentID is specialized to &quot;Tractor
  ID&quot; for trucks and &quot;VesselName&quot;       for Ships.<br>   
  </p>    <p>      <br>      Trailer ID number is like a container.    </p>
     ")
   (|equipmentTypeCode| :range |EquipmentTypeEDIFACT8179Term| :multiplicity (1 1))))


(def-mm-CLASS |ProFormaInvoice| ("MOSScm" "Suppy Chain" "Documents") (|Invoice|)
"                    <p>      &quot;A detailed quotation prepared so as to
  resemble the actual commercial       invoice likely to result if the quotation
  is successful....it gives       buyers who open letters of credit a model
  document against which teh       letter of credit can be structured&quot;
  -- Reynolds &quot;INCOTERMS for Americans&quot;<br>    </p>    "
  ())


(def-mm-CLASS |ProofOfVanningRole| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
"                    <p>      This corresponds to the CBP 10+2 Consolidator
  name and address (for LCL).    </p>    "
  ())


(def-mm-CLASS |RFIDSeal| ("MOSScm" "Suppy Chain" "Transport") (|Seal|)
   ""
  ())


(def-mm-CLASS |RailBillOfLading| ("MOSScm" "Suppy Chain" "Documents") (|ContractualTransportInstructions|)
   ""
  ())


(def-mm-CLASS |RailCar| ("MOSScm" "Suppy Chain" "Transport") (|PrimaryConveyanceEquipment|)
   ""
  ())


(def-mm-CLASS |RailCarrier| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ())


(def-mm-CLASS |RailServiceProvider| ("MOSScm" "Suppy Chain" "Roles") (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |RealNumber| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-CLASS |Role| ("MOSScm" "Suppy Chain" "Roles") NIL
   ""
  ((|hasContact| :range |Contact| :multiplicity (1 -1))
   (|inProcess| :range |BusinessProcess| :multiplicity (1 1))
   (|playedBy| :range |Party| :multiplicity (1 1))))


(def-mm-CLASS |Seal| ("MOSScm" "Suppy Chain" "Transport") NIL
   ""
  ((|sealCondition| :range |SealConditionEDIFACT4517Term| :multiplicity (1 1))
   (|sealID| :range |SealID| :multiplicity (1 1))
   (|sealOfContainer| :range |Container| :multiplicity (1 1))))


(def-mm-CLASS |SecondaryCarrier| ("MOSScm" "Suppy Chain" "Roles") (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |ShipAuthorization| ("MOSScm" "Suppy Chain" "Documents") (|AuthorizationToShip|)
   ""
  ())


(def-mm-CLASS |Shipment| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      A Shipment is a collection of TransportItem
  that is a response to the       Customer's request for quantities of the
  TradeItems.<br><br>    </p>    <p>      <br>          </p>    <p>     
  <br>      <br>      .    </p>    "
  ((|authorizingAct| :range |TransportInstructions| :multiplicity (1 -1))
   (|conveyedIn| :range |Load| :multiplicity (1 -1))
   (|countryOfDestination| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|goodsGrossWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|goodsNetWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|goodsTotalValue| :range |MonetaryQuantity| :multiplicity (1 1))
   (|itemShipped| :range |TransportItem| :multiplicity (1 -1))
   (|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))
   (|orderOfShipment| :range |AuthorizationToShip| :multiplicity (1 1))
   (|portOfDischarge| :range |Port| :multiplicity (1 1))
   (|portOfLoading| :range |Port| :multiplicity (1 1))
   (|shipFromAddress| :range |LocationStyleStreet| :multiplicity (1 1))
   (|shipFromCode| :range |LocationStyleLocode| :multiplicity (1 1))
   (|shipToAddress| :range |LocationStyleStreet| :multiplicity (1 1))
   (|shipToCode| :range |LocationStyleLocode| :multiplicity (1 1))
   (|shipmentID| :range |ShipmentID| :multiplicity (1 1)
    :documentation
   "                    <p>      An Identifier that uniquely identifies the Shipment,
  typically an ASN       number.<br><br><br>    </p>    <p>      <br>   
        </p>    <p>      <br>    </p>    ")))


(def-mm-CLASS |Split| ("MOSScm" "Suppy Chain" "Transport") (|Action|)
   ""
  ((|newLoads| :range |Load| :multiplicity (2 -1))
   (|oldLoad| :range |Load| :multiplicity (1 1))))


(def-mm-CLASS |StatusMessageType| ("MOSScm" "Suppy Chain" "Documents") (|MessageType|)
"  A MessageType that conveys status information and no details of the Shipment.
  Specifically an EDIFACT IFTSTA, ANSI X12 315 or OASIS BOD equivalent."
  ())


(def-mm-CLASS |SteamShip| ("MOSScm" "Suppy Chain" "Transport") (|PrimaryConveyanceEquipment|)
   ""
  ((|flag| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|lloydsNumber| :range NIL :multiplicity (1 1)
    :documentation
   "                    <p>      An alternative method (to equipmentID) of identification,
  specific to       SteamShips.<br><br>    </p>    <p>      EquipmentID of
  a SteamShip is typically called &quot;VesselName&quot;    </p>    ")
   (|vesselName| :range |String| :multiplicity (1 1))))


(def-mm-CLASS |Supplier| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |SupplyChainEvent| ("MOSScm" "Suppy Chain" "Transport") NIL
   ""
  ((|eventPlace| :range |Location| :multiplicity (1 1))
   (|loadOfEvent| :range |Load| :multiplicity (1 -1))
   (|milestoneTerm| :range |TransportMilestoneTerm| :multiplicity (1 1))
   (|shipmentOfEvent| :range |Shipment| :multiplicity (1 -1))
   (|timeOfOccurrence| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |SupplyChainParty| ("MOSScm" "Suppy Chain" "Roles") (|CarrierParty| |Party|)
   ""
  ())


(def-mm-CLASS |SupplyChainRole| ("MOSScm" "Suppy Chain" "Roles") (|Role|)
   ""
  ())


(def-mm-CLASS |TariffItem| ("MOSScm" "Suppy Chain" "Goods") NIL
"  A TariffItem is an equivalence class of TradeItems, those that are identically
  classified by the Harmonized Tariff Schedule."
  ((|HTSnumber| :range |TariffItemID| :multiplicity (1 1))))


(def-mm-CLASS |TradeItem| ("MOSScm" "Suppy Chain" "Transport") NIL
"                    <p>      A TradeItem is a description of a class of thing
  sought from the       Supplier. For practical purposes this &#8220;class&#8221;
  must describe what is       sought well enough that the Supplier knows
  what to send. <br><br>    </p>    <p>      This viewpoint on ItemNotion
  aligns with the activities of inventory       management and payment and
  therefore is not central to MOSS. The       TradeItem is what is referred
  to in communication between the Supplier       and Customer unless actual
  instances of the item in transit are intended       (for example, in an
  Order, or in payment-related documents).    </p>    "
  ((|classifiedAs| :range |TariffItem| :multiplicity (1 1))
   (|description| :range |String| :multiplicity (1 1))
   (|detailedDescription| :range |String| :multiplicity (1 1))
   (|itemID| :range |PartNumber| :multiplicity (1 1)
    :documentation
   "                    <p>      Item Identification is a part number or other
  description that uniquely       identifies the item in the context of the
  buyer (e.g. The OEM's part       number).    </p>    ")
   (|manufacturer| :range |ManufacturerParty| :multiplicity (1 1))
   (|referenced in| :range |CommercialInvoice| :multiplicity (1 1))
   (|revision| :range |Name| :multiplicity (1 1))))


(def-mm-CLASS |Trailer| ("MOSScm" "Suppy Chain" "Transport") (|ConveyanceEquipment|)
   ""
  ())


(def-mm-CLASS |TransportInstructions| ("MOSScm" "Suppy Chain" "Documents") (|Instructions| |ItemReferencingDocument| |Document|)
"                    <p>      A TransportInstructions is a Document issued
  by a carrier giving details       and instructions relating to the shipment
  of a consignment of goods.    </p>    "
  ((|container| :range |Container| :multiplicity (1 -1))
   (|contractConditions| :range |ContractCarriageEDIFACT4065Term| :multiplicity (1 1))
   (|enabling| :range |PrimaryConveyanceEquipment| :multiplicity (1 1))
   (|priorityCode| :range |TransportPriorityEDIFACT4219Term| :multiplicity (1 1))
   (|serviceProvider| :range |CarrierParty| :multiplicity (1 1))
   (|serviceRequirement| :range |ServiceRequirementEDIFACT7273Term| :multiplicity (1 1))
   (|shipment| :range |Shipment| :multiplicity (1 1))
   (|voyage| :range |Leg| :multiplicity (1 1))
   (|waybillID| :range |WaybillID| :multiplicity (1 1))))


(def-mm-CLASS |TransportItem| ("MOSScm" "Suppy Chain" "Goods") NIL
"                    <p>      A quantity of a TradeItem that is in transit,
  or being prepared for       transport from the Supplier.    </p>    "
  ((|controlTotalType| :range |ControlTotalEDIFACT6069Term| :multiplicity (1 1))
   (|countryOfOrigin| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|enclosingPackage| :range |Packaging| :multiplicity (1 1))
   (|grossWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|isPartialShipment| :range |Boolean| :multiplicity (1 1)
  :is-derived-p t 
    :documentation
   "                    <p>      True if the shipQuantity value is not identical
  with       TransportItem.itemInResponseTo.orderQuantity.    </p>    ")
   (|netWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))
   (|ofShipment| :range |Shipment| :multiplicity (1 1))
   (|orderedItem| :range |OrderItem| :multiplicity (1 1))
   (|partEnclosingPackage| :range |Packaging| :multiplicity (1 -1))
   (|serialNumbers| :range |Name| :multiplicity (1 -1))
   (|shipQuantity| :range |ItemQuantity| :multiplicity (1 1))
   (|tradeItem| :range |TradeItem| :multiplicity (1 1))))


(def-mm-CLASS |Truck| ("MOSScm" "Suppy Chain" "Transport") (|PrimaryConveyanceEquipment|)
   ""
  ((|SCACCodeString| :range |SCACCode| :multiplicity (1 1))))


(def-mm-CLASS |TruckerProbill| ("MOSScm" "Suppy Chain" "Documents") (|Waybill|)
"                    <p>      A TruckerProBill is &quot;a [D]ocument which
  is made by the trucking company       from the bill of lading. It is a
  company control document describing the       handling of a shipment of
  goods and usually contains information on       origin, destination, commodity
  description, weight (or other       measurement), rate, revenues and interlining.
  A probill is sometimes       referred to as a waybill.&quot;-- Trucking
  in Canada, 2005, Statistics Canada       &#8211; Catalogue no. 53-222.
     </p>    "
  ())


(def-mm-CLASS |TruckingServiceProvider| ("MOSScm" "Suppy Chain" "Roles") (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |UN/CEFACT Rec 20 Field of Application
Quantity| ("MOSScm" "Suppy Chain" "Supply Chain Data Types") NIL
   ""
  ())


(def-mm-CLASS |VanningRole| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
"                    <p>      The party that stuffs the Container, or otherwise
  assigns the Load to       conveyance equipment.    </p>    "
  ())


(def-mm-CLASS |WarehouseRep| ("MOSScm" "Suppy Chain" "Roles") (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |Waybill| ("MOSScm" "Suppy Chain" "Documents") (|TransportInstructions|)
"                    <p>      A WayBill is a TransportationInstructions that
  has no legal significance.    </p>    "
  ())

(with-slots (mofi::abstract-classes) *model*
    (setf mofi::abstract-classes '(|ObjectOfAction| |Identifier| |AlternateSchemeUCR| |ConsignmentID| |ExportInformation| |CarrierRole| |Document| |SupplyChainRole| UCR |Action| |ContactInfo| |TransportInstructions| |PartyID| |WarehouseRep| |PortAuthority| |CodeType| |Invoice| |AuthorizationToShip| |Container| |ItemReferencingDocument| |Role| |ContractualTransportInstructions| |ItemID| |Location| |SecondaryCarrier| |CustomsAuthority|))) 

;;; End of Output