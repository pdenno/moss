
;;; Automatically generated from the UML Metamodel by UML Testbed tools on 2008-03-31 17:03:06
;;; Load this file with ensure-model and load-model, not load
;;; Before editing, consider whether edits belong in the generator rather than here.

(in-package "MOSScm")

(def-mm-primitive |CodeTerm|
 "MOSScm" (|Name|) 
   "")

(def-mm-primitive |LloydsRegisterNumber|
 "MOSScm" NIL 
   "")

(def-mm-primitive |Name|
 "MOSScm" NIL 
   "")

(def-mm-primitive |NaturalNumber|
 "MOSScm" NIL 
   "")

(def-mm-primitive |ShipperReferenceNumber|
 "MOSScm" (|NaturalNumber|) 
   "")

(def-mm-primitive |Timepoint|
 "MOSScm" NIL 
   "")

(def-mm-primitive URI
 "MOSScm" (|Name|) 
   "")

(def-mm-enum |CodeList|
 "MOSScm" () ()
    "")

(def-mm-enum |ContainerIDTypeTerm|
 "MOSScm" () (ISO-6346 )
    "")

(def-mm-enum |ContainerLengthTerm|
 "MOSScm" () ()
    "")

(def-mm-enum |ContractCarriageEDIFACT4065Term|
 "MOSScm" () ()
    "")

(def-mm-enum |ControlTotalEDIFACT6069Term|
 "MOSScm" () ()
    "")

(def-mm-enum |EquipmentTypeEDIFACT8179Term|
 "MOSScm" () ()
    "")

(def-mm-enum |INCOTERMS2000Term|
 "MOSScm" () (CFR CIF CIP CPT 
   DAF DDP DDU DEQ DES 
   EXW FAS FCA FOB )
    "                      &lt;ol&gt;        
       &lt;li&gt;EXW - Ex Works (...named place)              &lt;li&gt;FCA
  - Free Carrier (...named place)              &lt;li&gt;FAS - Free
  Alongside Ship (...named port of shipment)              &lt;li&gt;FOB
  - Free On Board (...named port of shipment)              &lt;li&gt;CFR
  - Cost and FReight (...named port of destination)              &lt;li&gt;CIF
  - Cost, Insurance, Freight (...named port of destination)        
       &lt;li&gt;CPT - Carriage Paid To (...named place of destination) 
              &lt;li&gt;CIP - Carriage and Insurance Paid to (...named
  place of destination)              &lt;li&gt;DAF - Delivered at
  Frontier (...named place)              &lt;li&gt;DES - Delivered
  Ex Ship (...named port of destination)              &lt;li&gt;DEQ
  - Delivered Ex Quay (...named port of destination)             
  &lt;li&gt;DDU - Delivered Duty Unpaid (...named place of destination) 
              &lt;li&gt;DDP - Delivered Duty Paid (...named place
  of destination)              &lt;/ol&gt;      ")

(def-mm-enum |ISO3166CountryTerm|
 "MOSScm" () ()
    "")

(def-mm-enum |ISO4217CurrencyTerm|
 "MOSScm" () ()
    "")

(def-mm-enum |ItemUnits|
 "MOSScm" () (|instance| )
    "")

(def-mm-enum |MOSSRec24SubsetTerm|
 "MOSScm" () ()
    "")

(def-mm-enum |PaymentRole|
 "MOSScm" () (|Duty| |GoodsPurchase| |ServiceFee| |Tax| )
    "")

(def-mm-enum |QuantityRoleTerm|
 "MOSScm" () (|packingQuantity| |salesQuantity| |tariffQuantity| |transportQuantity| )
    "")

(def-mm-enum |SIBaseUnitsTerm|
 "MOSScm" () (|ampere| |candela| |kelvin| |kilogram| 
   |meter| |mole| |second| )
    "                      MOSS Recommendation: All
  quantities shall be expressed based on SI       Unites. ")

(def-mm-enum |SealConditionEDIFACT4517Term|
 "MOSScm" () (|1-ok| |2-damaged| |3-missing| |4-broken| 
   |5-faulty-electronic| )
    "")

(def-mm-enum |ServiceRequirementEDIFACT7273Term|
 "MOSScm" () ()
    "")

(def-mm-enum |TransportMilestoneTerm|
 "MOSScm" () (ACC ADC APA APD 
   CEC CIC DCC DIM DOS 
   DTD HEC HIC LDC LOC 
   OPA PAS PCP PDC RCC 
   RDC )
    "")

(def-mm-enum |TransportPriorityEDIFACT4219Term|
 "MOSScm" () ()
    "")

(def-mm-enum |UN/CEFACT Rec 20|
 "MOSScm" () ()
    "")

(def-mm-enum |UNLocodeTerm|
 "MOSScm" () ()
    "                      UN Locode term, http://www.unece.org/cefact/locode/
       ")

(def-mm-enum |UNRec21AnnexVTerm|
 "MOSScm" () ()
    "                      Terms describing packaging
  as two alphanumeric characters. Defined in       UN/CEFACT Rec 21, Annex
  V. (e.g. 'BX' is 'box'). Note that there is also       a two digit numeric
  code, but EDIFACT does not use it. UNTDED 7065.      ")

(def-mm-enum |UNRec24Term|
 "MOSScm" () ()
    "")

(def-mm-enum |Units|
 "MOSScm" () ()
    "")

(def-mm-enum |UnitsOfMeasure|
 "MOSScm" () ()
    "")



(def-mm-DATATYPE |AlternateSchemeUCR| "MOSScm" (UCR)
   ""
  ())


(def-mm-DATATYPE |CodeType| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |ConsignmentID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |ContactInfo| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |ContainerID| "MOSScm" (|Identifier|)
"                      From Wikipedia:    
                         ISO 6346 is an international standard
  for assigning unique codes to       freight containers, commonly known
  as BIC codes.                            The structure of
  an ISO 6346 code is:                            * owner code,
  consisting of three capital letters              * product group
  code, consisting of one of the following three capital       letters: 
                            U - for all freight containers<br>J
  - for detachable freight       container-related equipment<br>Z - for trailers
  and chassis                            * 6 numeric digits,
  assigned by the owner or operator, uniquely       identifying the container
  within that owner/operator's fleet.              * a seventh check
  digit      "
  ((|containerIDType| :range |ContainerIDTypeTerm| :multiplicity (1 1)
    :documentation
   "                      From Wikipedia:    
                         ISO 6346 is an international standard
  for assigning unique codes to       freight containers, commonly known
  as BIC codes.              I              The structure of
  an ISO 6346 code is:                            * owner code,
  consisting of three capital letters              * product group
  code, consisting of one of the following three capital       letters: 
                            U - for all freight containers
  J - for detachable freight       container-related equipment Z - for trailers
  and chassis                            * 6 numeric digits,
  assigned by the owner or operator, uniquely       identifying the container
  within that owner/operator's fleet.              * a seventh check
  digit      ")
   (|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE DUNSID "MOSScm" (|PartyID|)
   ""
  ())


(def-mm-DATATYPE |Email| "MOSScm" (|ContactInfo|)
   ""
  ((|address| :range URI :multiplicity (1 1))))


(def-mm-DATATYPE |EquipmentID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1)
    :documentation
   "                      This could be a vessel
  number, etc      ")))


(def-mm-DATATYPE |GoodsMovementID| "MOSScm" (|Identifier|)
"                      The GoodsMovementID is
  an identifier that may be the concatenation of       the UCR and a Transport
  Reference as described in the WCO UCR       recommendation, June, 2004.
       "
  ((|shipment| :range |ShipmentID| :multiplicity (1 1))
   (|transportLevelID| :range |WaybillID| :multiplicity (1 1))))


(def-mm-DATATYPE INCOTERM2000 "MOSScm" NIL
   ""
  ((|location| :range |INCOTERMSLocation| :multiplicity (1 1))
   (|term| :range |INCOTERMS2000Term| :multiplicity (1 1))))


(def-mm-DATATYPE |INCOTERMSLocation| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |ISO 6346-based Identifier| "MOSScm" (|ContainerID|)
"                      From Wikipedia:    
                         ISO 6346 is an international standard
  for assigning unique codes to       freight containers, commonly known
  as BIC codes.                            The structure of
  an ISO 6346 code is:                            * owner code,
  consisting of three capital letters              * product group
  code, consisting of one of the following three capital       letters: 
                            U - for all freight containers
  J - for detachable freight       container-related equipment Z - for trailers
  and chassis                            * 6 numeric digits,
  assigned by the owner or operator, uniquely       identifying the container
  within that owner/operator's fleet.              * a seventh check
  digit      "
  ())


(def-mm-DATATYPE |Identifier| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |Instance| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|denominatorUnits| :range |Units| :multiplicity (1 NIL))
   (|instances| :range |ItemUnits| :multiplicity (1 1))))


(def-mm-DATATYPE |ItemID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |ItemQuantity| "MOSScm" (|Quantity|)
   ""
  ((|units| :range |Instance| :multiplicity (1 1))))


(def-mm-DATATYPE |LengthQuantity| "MOSScm" (|Quantity|)
   ""
  ((|lengthUnits| :range |LengthUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |LengthUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|denominatorUnits| :range NIL :multiplicity (1 NIL))
   (|length| :range |SIBaseUnitsTerm| :multiplicity (1 1))))


(def-mm-DATATYPE |LloydsRegisterNumber| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |Location| "MOSScm" NIL
   ""
  ((|moreGeneralLocation| :range |Location| :multiplicity (1 1))
   (|moreSpecificLocation| :range |Location| :multiplicity (1 1))))


(def-mm-DATATYPE |LocationStyleDUNS| "MOSScm" (|INCOTERMSLocation|)
"                      A &quot;DUNS number&quot;
  used to describe a Location. Of course this assumes a       special interpretation
  of the DUNS number, and will only be appropriate       when the DUNS number
  uniquely identifies a location (e.g. a       manufacturing plant, not the
  more general DUNS of the manufacturer).<br><br>N.B.: &quot;DUNS number&quot;
  is NOT a number but a 9-character string. The string shall       be padded
  on the left with zeros to 9-characters.      "
  ())


(def-mm-DATATYPE |LocationStyleLocode| "MOSScm" (|INCOTERMSLocation| |Port| |Location|)
   ""
  ((|locode| :range |LocationStyleLocode| :multiplicity (1 1))))


(def-mm-DATATYPE |LocationStyleStreet| "MOSScm" (|Location|)
   ""
  ((|city| :range |String| :multiplicity (1 1))
   (|country| :range |String| :multiplicity (1 1))
   (|postalCode| :range |String| :multiplicity (1 1))
   (|region| :range |String| :multiplicity (1 1))
   (|stateOrProvince| :range |String| :multiplicity (1 1))
   (|street| :range |String| :multiplicity (1 1))
   (|street| :range |String| :multiplicity (1 1))
   (|streetNumer| :range |String| :multiplicity (1 1))))


(def-mm-DATATYPE |MonetaryQuantity| "MOSScm" (|Quantity|)
   ""
  ((|currency| :range |MonetaryUnitsOfMeasure| :multiplicity (1 1))
   (|paymentRole| :range |PaymentRole| :multiplicity (1 1))))

(def-mm-constraint "MonetaryQuantityHasMoneyUnits" |MonetaryQuantity| 
    ""
    :operation-body "self.units.numeratorUnits.size = 1 AND codeTypeCheck('ISO4217CurrencyTerm') AND self.units.denominatorUnits.isEmpty()")


(def-mm-DATATYPE |MonetaryUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|currencyUnits| :range |ISO4217CurrencyTerm| :multiplicity (1 1))
   (|denominatorUnits| :range NIL :multiplicity (1 NIL))))


(def-mm-DATATYPE |PartNumber| "MOSScm" (|ItemID|)
   ""
  ())


(def-mm-DATATYPE |PartyID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |Port| "MOSScm" NIL
"                      A LocationStyleLocode for
  which the UNLOCODE identifies a sea port.      "
  ())


(def-mm-DATATYPE |PrivateReference| "MOSScm" (|Identifier|)
"                      A reference that cannot
  be resolved in the scope of concerns of this       model, but may be included
  in messages nonetheless, for internal       tracking purposes. UNTDED 1154
       "
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |PurchaseOrderID| "MOSScm" (UCR)
   ""
  ())


(def-mm-DATATYPE |Quantity| "MOSScm" NIL
   ""
  ((|magnitude| :range |Real Number| :multiplicity (1 1))
   (|units| :range |UnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |RailBillOfLadingID| "MOSScm" (|WaybillID|)
   ""
  ())


(def-mm-DATATYPE |Real Number| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |SCACCode| "MOSScm" (|Identifier|)
"                Standard Carrier Alpha Codes - a
  two-to-four-letter code used to idntify     transportation companies. The
  values are managed by the National Motor     Freight Traffic Association,
  Inc. (US).  "
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |SealID| "MOSScm" (|Identifier|)
"                      Identifies a Seal, UNTDED
  9308, WCO 165      "
  ())


(def-mm-DATATYPE |Sequence Number| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |ShipmentID| "MOSScm" (|Identifier|)
"                      .      "
  ((|sid| :range |ShipperReferenceNumber| :multiplicity (1 1))
   (|ucr| :range UCR :multiplicity (1 1))))


(def-mm-DATATYPE |ShipperSuppliedShipmentID| "MOSScm" (|ShipmentID|)
"                      An ShipmentID generated
  by shipper. Also known as a SID.      "
  ())


(def-mm-DATATYPE |TariffItemID| "MOSScm" (|ItemID|)
   ""
  ())


(def-mm-DATATYPE |TariffMagnitude| "MOSScm" (|Real Number|)
"                      Viewpoint on quantity for
  customs tariff purposes.      "
  ())


(def-mm-DATATYPE |TelephoneNumber| "MOSScm" (|ContactInfo|)
   ""
  ((|areaCode| :range |NaturalNumber| :multiplicity (1 1))
   (|countryCode| :range |NaturalNumber| :multiplicity (1 1))
   (|localNumber| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |TruckerProbillID| "MOSScm" (|WaybillID|)
   ""
  ())


(def-mm-DATATYPE UCR "MOSScm" (|ConsignmentID|)
"                      Unique number assigned
  to goods, based on &quot;WCO Unique Consignment       Reference (UCR)&quot;
  (June, 2004), which indicate that the necessary and       sufficient conditions
  of being a UCR are:<br>1) that it is found in an       association with
  every link in the chain of transport references<br>2)       that it is
  found in an association with the &quot;Contract of Sale&quot; (WCO    
    term) (Invoice?)              <br>      Can be used:<br>- 1 UCR
  with 1 transport reference<br>- many UCR under 1       transport reference
  (consolidation)<br>- part shipped under many       transport references<br>
               If a 3PL issues a tracking number that is used 'through'
  by other       parties, it is a UCR.<br><br>The WCO guide states that the
  ISO 15459-1       &quot;transport unit&quot; is equivalent to a &quot;consignment&quot;
  as used in the WCO       document. N.B. The WCO document defines a consignment
  as identifying       &quot;the total number of items specified in a commercial
  contract between       the supplier and the customer and transported in
  a single or multiple       shipments&quot;<br><br>The UCR need not be ISO
  15459-1 conformant       (conformance I believe includes registering as
  a party authorized to       issue UCRs).<br>              MOSS May
  recommend UCR = PO# + SID + DUNS + Check digit<br><br>POD I       think
  &quot;C-TPAT&quot; effectively mandates that shipping is tracked by what
  is       effectively a UCR.      "
  ())


(def-mm-DATATYPE |UnitsOfMeasure| "MOSScm" NIL
   ""
  ((|denominatorUnits| :range |Units| :multiplicity (1 5))
   (|numeratorUnits| :range |Units| :multiplicity (1 5))))


(def-mm-DATATYPE |VolumeQuantity| "MOSScm" (|Quantity|)
   ""
  ((|volumeUnits| :range |VolumeUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |VolumeUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|numeratorUnits| :range |Units| :multiplicity (1 NIL))
   (|volume| :range |SIBaseUnitsTerm| :multiplicity (3 3))))


(def-mm-DATATYPE |WaybillID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |WeightQuantity| "MOSScm" (|Quantity|)
   ""
  ((|weightUnits| :range |WeightUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |WeightUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|numeratorUnits| :range |Units| :multiplicity (1 NIL))
   (|weight| :range |SIBaseUnitsTerm| :multiplicity (1 1))))


(def-mm-CLASS 3PL "MOSScm" (|SupplyChainRole|)
"                      AKA Materials Manager 
      "
  ())


(def-mm-CLASS AES "MOSScm" (|ExportInformation|)
   ""
  ())


(def-mm-CLASS ASN "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |Action| "MOSScm" NIL
"                      POD The dateCode and eventPlace
  code don't really belong here. dateCode       covers dates of events --
  events more encompassing that Action.       eventPlaceCode (e.g. Port of
  Discharge) is used.      "
  ((|actsOn| :range |ObjectOfAction| :multiplicity (1 1))
   (|endTime| :range |Timepoint| :multiplicity (1 1))
   (|postEvent| :range |MOSSRec24SubsetTerm| :multiplicity (1 1))
   (|preEvent| :range |MOSSRec24SubsetTerm| :multiplicity (1 1))
   (|startTime| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |ArrivalNotice| "MOSScm" (|Document|)
   ""
  ())


(def-mm-CLASS |AuthorizationToShip| "MOSScm" (|ItemReferencingDocument| |Instructions|)
   ""
  ((|incoterm| :range INCOTERM2000 :multiplicity (1 1))
   (|orderContainsItem| :range |OrderItem| :multiplicity (1 -1))
   (|orderDate| :range |Date| :multiplicity (1 1))
   (|orderID| :range |Identifier| :multiplicity (1 1))
   (|shipmentOfOrder| :range |Shipment| :multiplicity (1 -1))))


(def-mm-CLASS |Booking| "MOSScm" NIL
"                      A Booking is an agreement
  between a Consignor and a CarrierParty to       provide for the movement
  of one or more Loads over one or more Legs of       their transport.  
     "
  ((|authorizingAct| :range |Leg| :multiplicity (1 -1))
   (|bookingID| :range |Identifier| :multiplicity (1 1))
   (|clientParty| :range |Consignee| :multiplicity (1 1))
   (|methodOfPayment| :range INCOTERM2000 :multiplicity (1 1))
   (|performingParty| :range |CarrierRole| :multiplicity (1 1))
   (|transportationCharges| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |BookingConfirmation| "MOSScm" (|Instructions| |Document|)
   ""
  ())


(def-mm-CLASS |BusinessProcess| "MOSScm" NIL
   ""
  ((|involves| :range |Role| :multiplicity (1 -1))))


(def-mm-CLASS |CarrierParty| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |CarrierRole| "MOSScm" (|SupplyChainRole|)
   ""
  ((|playedBy| :range |CarrierParty| :multiplicity (1 1))))


(def-mm-CLASS |CommercialInvoice| "MOSScm" (|Invoice|)
"                      A Commercial Invoice represents
  a contract between a buyer and a seller.              An invoice
  contains an itemized list of goods shipped to a buyer,       stating quantities,
  prices, shipping charges, etc.      "
  ((|references| :range |TradeItem| :multiplicity (1 -1))))


(def-mm-CLASS |Consignee| "MOSScm" (|SupplyChainRole|)
   ""
  ((|nominalUltimateConsignee| :range |Boolean| :multiplicity (1 1))))


(def-mm-CLASS |Consignment| "MOSScm" NIL
"                      A Consignment represents
  &quot;the items specified in the commercial contract       between the
  supplier and the customer and transported in a single or in       multiple
  shipments&quot; WCO Universal Consignment Reference (UCR), June,      
  2004. The Consignment is the point of interrelation between the       Customer,
  the Supplier, the Invoice, the and the Shipment. Consignment       thus
  is a Customs Authority view of one or more Shipments.<br>        
       The UCR is the identifier to be used where UNTDED 1202       Consignment.identifier
  is required. However of most concern to MOSS is       the visibility of
  the Shipment, not Consignment. Thus if there is to be       a universal
  identifier in MOSS, it shall be associated with the       Shipment, not
  the Consignment.      "
  ((|clientParty| :range |Consignee| :multiplicity (1 -1))
   (|consignmentID| :range UCR :multiplicity (1 1))
   (|deliveryTerms| :range INCOTERM2000 :multiplicity (1 1))
   (|goodsQuantitySum| :range |NaturalNumber| :multiplicity (1 1))
   (|item| :range |CustomsTransportItem| :multiplicity (1 -1))
   (|performingParty| :range |Consignor| :multiplicity (1 1))
   (|shipment| :range |Shipment| :multiplicity (1 -1))
   (|totalPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |Consignor| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |Consolidator| "MOSScm" (|WarehouseRep|)
   ""
  ())


(def-mm-CLASS |Contact| "MOSScm" NIL
   ""
  ((|email-address| :range |Email| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1))
   (|telephoneNumber| :range |TelephoneNumber| :multiplicity (1 1))))


(def-mm-CLASS |Container| "MOSScm" (|ConveyanceEquipment|)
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
   "                      Length of container. Simply
  an Integer to easily map to the 8154, 8155       container type.    
   ")))


(def-mm-CLASS |ContractualTransportInstructions| "MOSScm" (|TransportInstructions|)
   ""
  ())


(def-mm-CLASS |ConveyanceEquipment| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Customer| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |CustomsAuthority| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |CustomsBroker| "MOSScm" (|SupplyChainRole|)
"                      A SupplyChainRole concerned
  with &quot;transactions related to the entry and       admissibility of
  merchandise; its classification and valuation; the       payment of duties,
  taxes, or other charges assessed or collected; or the       refund, rebate,
  or drawback thereof.&quot;<br>      http://www.export.gov/logistics/exp_whatis_freight_forwarder.asp
       "
  ())


(def-mm-CLASS |CustomsDescription| "MOSScm" NIL
   ""
  ((|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))))


(def-mm-CLASS |CustomsEntry| "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |CustomsTransportItem| "MOSScm" NIL
   ""
  ((|item| :range |TransportItem| :multiplicity (1 -1))
   (|tariffQuantity| :range |Quantity| :multiplicity (1 1))))


(def-mm-CLASS |Date| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Deconsolidator| "MOSScm" (|WarehouseRep|)
   ""
  ())


(def-mm-CLASS |Document| "MOSScm" NIL
"                      A Document is a structured
  collection of information that facilitates a       business process.  
      "
  ((|preparationDate| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |DocumentMessageType| "MOSScm" (|MessageType|)
"  A message type which represents one of the following:OrderDespatch AdviceInvoiceLoad
  TenderBill of LadingCustoms Declaration (Import or Export)Forwarder InstructionsBooking
  Request"
  ((|documentInformation| :range |Document| :multiplicity (1 1))))


(def-mm-CLASS |DrayageCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |Dwell| "MOSScm" (|Action|)
   ""
  ((|atLocation| :range |Location| :multiplicity (1 1))))


(def-mm-CLASS |EDIFACTMessageType| "MOSScm" (|MessageType|)
   ""
  ((|controlingAgency| :range |String| :multiplicity (1 1))
   (|messageHeader| :range |MessageHeader| :multiplicity (1 1))
   (|messageHeader| :range |MessageHeader| :multiplicity (1 1))
   (|referenceNumber| :range |String| :multiplicity (1 1)
    :documentation
   "  A 'unique' string assigned by the sender, identifying the message.")
   (|subsetIdentification| :range |String| :multiplicity (1 1)
    :documentation
   "                      Coded identification of
  a message subset, assigned by its controlling       agency.      ")
   (|subsetReleaseNumber| :range |String| :multiplicity (1 1)
    :documentation
   "                      Release number within the
  message subset version number      ")
   (|subsetVersionNumber| :range |String| :multiplicity (1 1))))


(def-mm-CLASS EX1 "MOSScm" (|ExportInformation|)
   ""
  ())


(def-mm-CLASS |EntryCustoms| "MOSScm" (|ImportCustoms|)
   ""
  ())


(def-mm-CLASS |ExportCustoms| "MOSScm" (|CustomsAuthority|)
   ""
  ())


(def-mm-CLASS |ExportInformation| "MOSScm" NIL
   ""
  ((|exportID| :range |Identifier| :multiplicity (1 1))))


(def-mm-CLASS |ExportInvoice| "MOSScm" (|Invoice|)
"                      An Invoice required by
  some exporting countries (especially in Europe       and China?) to gain
  authorization to export.      "
  ())


(def-mm-CLASS |FCLBooking| "MOSScm" (|Booking|)
"                      Full Container Load (FCL)
  Load - a Booking for a process in which the       Party responsible for
  the Legs of the transport does NOT have the right       to combine the
  Shipments of &quot;this&quot; Consignor with Shipments from other     
   Consignors, or to other Consignees. FCL transport implies a process that
        differs from LCL transport in this respect.      "
  ())


(def-mm-CLASS |Facility | "MOSScm" NIL
   ""
  ((|facilityName| :range |Name| :multiplicity (1 1))
   (|forParty| :range |Party| :multiplicity (1 1))
   (|locatedAt| :range |Location| :multiplicity (1 1))
   (|locationAddress| :range |LocationStyleStreet| :multiplicity (1 1))
   (|locationCode| :range |LocationStyleLocode| :multiplicity (1 1))))


(def-mm-CLASS |FeederLeg| "MOSScm" (|Leg|)
   ""
  ())


(def-mm-CLASS |ForeignRailCarrier| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |ForeignTrucker| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |FreightForwarder| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |ImportCustoms| "MOSScm" (|CustomsAuthority|)
   ""
  ())


(def-mm-CLASS |InlandDomesticCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |InlandForeignCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |Instructions| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Invoice| "MOSScm" (|ItemReferencingDocument| |Document|)
   ""
  ((|consignment| :range |Consignment| :multiplicity (1 1))
   (|invoiceID| :range |Identifier| :multiplicity (1 1))
   (|salesTerms| :range INCOTERM2000 :multiplicity (1 1))))


(def-mm-CLASS |ItemReferencingDocument| "MOSScm" (|Document|)
"                      These documents all have
  &quot;line items&quot;      "
  ((|transportItem| :range |TransportItem| :multiplicity (1 -1))))


(def-mm-CLASS |LCLBooking| "MOSScm" (|Booking|)
"                      Less than Container Load
  (LCL) Transpot - a Booking for a process in       which the Party responsible
  for this Leg of the transport has the right       to consolidate the Shipments
  of &quot;this&quot; Consignor with Shipments from       other Consignors,
  or to other Consignees. LCL transport implies a       process that differs
  from FCL transport in this respect.      "
  ())


(def-mm-CLASS |Leg| "MOSScm" NIL
"                      A Leg is a plan to move,
  during a stated time period, one or more Loads       between an origin
  Location and a destination Location using a single       mode of transport.
       "
  ((|destination| :range |Location| :multiplicity (1 1))
   (|legID| :range |Identifier| :multiplicity (1 1))
   (|ofBooking| :range |Booking| :multiplicity (1 1))
   (|ofLoad| :range |Load| :multiplicity (1 1))
   (|origin| :range |Location| :multiplicity (1 1))
   (|plannedDateOfArrival| :range |Timepoint| :multiplicity (1 1))
   (|plannedDateOfDeparture| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |LineDescription| "MOSScm" NIL
"                      This is regretable, and
  I'll investigate whether lineItemTotalPrice is       always deriavable
  as unit-price*quantity. In the meantime...      "
  ())


(def-mm-CLASS |Load| "MOSScm" NIL
"                      A Load is a collection
  of one or more Shipments that are moved as a unit       between one origin
  and one destination (a leg). In other words, triples       of &lt;Shipment,
  Load, Leg&gt; are unique.      "
  ((|authorizingParty| :range |ProofOfVanningRole| :multiplicity (1 1))
   (|containedIn| :range |Container| :multiplicity (1 1))
   (|conveys| :range |Shipment| :multiplicity (1 -1))
   (|loadID| :range |GoodsMovementID| :multiplicity (1 1))
   (|performingParty| :range |VanningRole| :multiplicity (1 1))
   (|placeOfVanning| :range |Location| :multiplicity (1 1))
   (|placeOfVanningDescription| :range |LocationStyleStreet| :multiplicity (1 1))
   (|travels| :range |Leg| :multiplicity (1 -1))))


(def-mm-CLASS |MainCarriageLeg| "MOSScm" (|Leg|)
   ""
  ((|portOfArrival| :range |Port| :multiplicity (1 1))
   (|portOfDeparture| :range |Port| :multiplicity (1 1))
   (|voyageID| :range |Identifier| :multiplicity (1 1))))


(def-mm-CLASS |Manifest| "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |ManufacturerParty| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |MessageHeader| "MOSScm" NIL
   ""
  ((|ofMessage| :range |EDIFACTMessageType| :multiplicity (1 1))))


(def-mm-CLASS |MessageType| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Move| "MOSScm" (|Action|)
   ""
  ((|fromLocation| :range |Location| :multiplicity (1 1))
   (|toLocation| :range |Location| :multiplicity (1 1))))


(def-mm-CLASS |MultimodalServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |NonNegotiableSeaWaybill| "MOSScm" (|Waybill|)
   ""
  ())


(def-mm-CLASS |OAGISBusinessObjectDocument| "MOSScm" (|MessageType|)
   ""
  ())


(def-mm-CLASS |ObjectOfAction| "MOSScm" NIL
   ""
  ((|subjectedTo| :range |Action| :multiplicity (1 -1))))


(def-mm-CLASS |OceanBillOfLading| "MOSScm" (|ContractualTransportInstructions|)
   ""
  ())


(def-mm-CLASS |OceanCarrier | "MOSScm" (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |OceanCarrierServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |OnCarriageLeg| "MOSScm" (|Leg|)
   ""
  ())


(def-mm-CLASS |Order| "MOSScm" (|AuthorizationToShip|)
"                      An Order is a request for
  quantities of one or more TradeItem.      "
  ())


(def-mm-CLASS |OrderItem| "MOSScm" NIL
   ""
  ((|itemOfOrder| :range |AuthorizationToShip| :multiplicity (1 1))
   (|itemOrdered| :range |TradeItem| :multiplicity (1 1))
   (|lineItemNumber| :range |NaturalNumber| :multiplicity (1 1)
    :documentation
   "                      We are currently investigating
  whether it is feasbile to use       lineItemNumbers to consistely identify
  TransportItems across       ItemReferencingDocuments. That is, if TransportItem.lineItemNumber
  of a       ASN ItemReferencingDocument refers to 200 widgets (the TransportItem),
        lineItemNumber of every other ItemReferencingDocument of that Shipment
        also refers to that 200 widgets.      ")
   (|lineItemTotalPrice| :range |MonetaryQuantity| :multiplicity (1 1))
   (|orderQuantity| :range |ItemQuantity| :multiplicity (1 1))
   (|shippedItem| :range |TransportItem| :multiplicity (1 -1))
   (|unitPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |Packaging| "MOSScm" NIL
   ""
  ((|cubeMeasure| :range |VolumeQuantity| :multiplicity (1 1))
   (|enclosingPackage| :range |Packaging| :multiplicity (1 1))
   (|height| :range |LengthQuantity| :multiplicity (1 1))
   (|length| :range |LengthQuantity| :multiplicity (1 1))
   (|quantityPerPackage| :range |NaturalNumber| :multiplicity (1 1))
   (|typeOfPackagingTerm| :range |UNRec21AnnexVTerm| :multiplicity (1 1))
   (|typeOfPackagingText| :range |String| :multiplicity (1 1))
   (|width| :range |LengthQuantity| :multiplicity (1 1))))


(def-mm-CLASS |PackingCube| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Party| "MOSScm" NIL
   ""
  ((|facility| :range |Facility | :multiplicity (1 -1))
   (|hasContact| :range |Contact| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1)
    :documentation
   "                      The name of the organization.
       ")
   (|partyID| :range |PartyID| :multiplicity (1 1))))


(def-mm-CLASS |PortAuthority| "MOSScm" (|SupplyChainRole|)
"                      PortAuthority role is played
  by either port authority personnel or       terminal operators.    
   "
  ())


(def-mm-CLASS |PortOfArrivalParty| "MOSScm" (|PortAuthority|)
   ""
  ())


(def-mm-CLASS |PortOfDepartureParty| "MOSScm" (|PortAuthority|)
   ""
  ())


(def-mm-CLASS |PreCarriageLeg| "MOSScm" (|Leg|)
   ""
  ())


(def-mm-CLASS |PrimaryConveyanceEquipment| "MOSScm" (|ConveyanceEquipment|)
   ""
  ((|carrierName| :range |String| :multiplicity (1 1))
   (|equipmentID| :range |EquipmentID| :multiplicity (1 1)
    :documentation
   "                      <br>      EquipmentID is
  specialized to &quot;Tractor ID&quot; for trucks and &quot;VesselName&quot;
        for Ships.<br>              <br>      Trailer ID number is
  like a container.      ")
   (|equipmentTypeCode| :range |EquipmentTypeEDIFACT8179Term| :multiplicity (1 1))))


(def-mm-CLASS |ProFormaInvoice| "MOSScm" (|Invoice|)
"                      &quot;A detailed quotation
  prepared so as to resemble the actual commercial       invoice likely to
  result if the quotation is successful....it gives       buyers who open
  letters of credit a model document against which teh       letter of credit
  can be structured&quot; -- Reynolds &quot;INCOTERMS for Americans&quot;<br>
       "
  ())


(def-mm-CLASS |ProofOfVanningRole| "MOSScm" (|SupplyChainRole|)
"                      This corresponds to the
  CBP 10+2 Consolidator name and address (for LCL).      "
  ())


(def-mm-CLASS |RFIDSeal| "MOSScm" (|Seal|)
   ""
  ())


(def-mm-CLASS |RailBillOfLading| "MOSScm" (|ContractualTransportInstructions|)
   ""
  ())


(def-mm-CLASS |RailCar| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ())


(def-mm-CLASS |RailCarrier| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |RailServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |RealNumber| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Role| "MOSScm" NIL
   ""
  ((|hasContact| :range |Contact| :multiplicity (1 -1))
   (|inProcess| :range |BusinessProcess| :multiplicity (1 1))
   (|playedBy| :range |Party| :multiplicity (1 1))))


(def-mm-CLASS |Seal| "MOSScm" NIL
   ""
  ((|sealCondition| :range |SealConditionEDIFACT4517Term| :multiplicity (1 1))
   (|sealID| :range |SealID| :multiplicity (1 1))
   (|sealOfContainer| :range |Container| :multiplicity (1 1))))


(def-mm-CLASS |SecondaryCarrier| "MOSScm" (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |ShipAuthorization| "MOSScm" (|AuthorizationToShip|)
   ""
  ())


(def-mm-CLASS |Shipment| "MOSScm" NIL
"                      A Shipment is a collection
  of TransportItem that is a response to the       Customer's request for
  quantities of the TradeItems.<br><br>              <br>        
             <br>      <br>      .      "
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
   "                      An Identifier that uniquely
  identifies the Shipment, typically an ASN       number.<br><br><br>   
            <br>                    <br>      ")))


(def-mm-CLASS |Split| "MOSScm" (|Action|)
   ""
  ((|newLoads| :range |Load| :multiplicity (2 -1))
   (|oldLoad| :range |Load| :multiplicity (1 1))))


(def-mm-CLASS |StatusMessageType| "MOSScm" (|MessageType|)
"  A MessageType that conveys status information and no details of the Shipment.
  Specifically an EDIFACT IFTSTA, ANSI X12 315 or OASIS BOD equivalent."
  ())


(def-mm-CLASS |SteamShip| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ((|flag| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|lloydsNumber| :range |LloydsRegisterNumber| :multiplicity (1 1)
    :documentation
   "                      An alternative method (to
  equipmentID) of identification, specific to       SteamShips.<br><br> 
              EquipmentID of a SteamShip is typically called &quot;VesselName&quot;
       ")
   (|vesselName| :range |String| :multiplicity (1 1))))


(def-mm-CLASS |Supplier| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |SupplyChainEvent| "MOSScm" NIL
   ""
  ((|eventPlace| :range |Location| :multiplicity (1 1))
   (|milestoneTerm| :range |TransportMilestoneTerm| :multiplicity (1 1))
   (|subjectOfEvent| :range |Load| :multiplicity (1 -1))
   (|subjectOfEvent| :range |Shipment| :multiplicity (1 -1))
   (|timeOfOccurrence| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |SupplyChainParty| "MOSScm" (|CarrierParty| |Party|)
   ""
  ())


(def-mm-CLASS |SupplyChainRole| "MOSScm" (|Role|)
   ""
  ())


(def-mm-CLASS |TariffItem| "MOSScm" NIL
"  A TariffItem is an equivalence class of TradeItems, those that are identically
  classified by the Harmonized Tariff Schedule."
  ((|HTSnumber| :range |TariffItemID| :multiplicity (1 1))))


(def-mm-CLASS |TradeItem| "MOSScm" NIL
"                      A TradeItem is a description
  of a class of thing sought from the       Supplier. For practical purposes
  this &#8220;class&#8221; must describe what is       sought well enough
  that the Supplier knows what to send. <br><br>              This
  viewpoint on ItemNotion aligns with the activities of inventory       management
  and payment and therefore is not central to MOSS. The       TradeItem is
  what is referred to in communication between the Supplier       and Customer
  unless actual instances of the item in transit are intended       (for
  example, in an Order, or in payment-related documents).      "
  ((|classifiedAs| :range |TariffItem| :multiplicity (1 1))
   (|description| :range |String| :multiplicity (1 1))
   (|detailedDescription| :range |String| :multiplicity (1 1))
   (|itemID| :range |PartNumber| :multiplicity (1 1)
    :documentation
   "                      Item Identification is
  a part number or other description that uniquely       identifies the item
  in the context of the buyer (e.g. The OEM's part       number).    
   ")
   (|manufacturer| :range |ManufacturerParty| :multiplicity (1 1))
   (|referenced in| :range |CommercialInvoice| :multiplicity (1 1))
   (|revision| :range |Name| :multiplicity (1 1))))


(def-mm-CLASS |Trailer| "MOSScm" (|ConveyanceEquipment|)
   ""
  ())


(def-mm-CLASS |TransportInstructions| "MOSScm" (|Instructions| |ItemReferencingDocument| |Document|)
"                      A TransportInstructions
  is a Document issued by a carrier giving details       and instructions
  relating to the shipment of a consignment of goods.      "
  ((|container| :range |Container| :multiplicity (1 -1))
   (|contractConditions| :range |ContractCarriageEDIFACT4065Term| :multiplicity (1 1))
   (|enabling| :range |PrimaryConveyanceEquipment| :multiplicity (1 1))
   (|priorityCode| :range |TransportPriorityEDIFACT4219Term| :multiplicity (1 1))
   (|serviceProvider| :range |CarrierParty| :multiplicity (1 1))
   (|serviceRequirement| :range |ServiceRequirementEDIFACT7273Term| :multiplicity (1 1))
   (|shipment| :range |Shipment| :multiplicity (1 1))
   (|voyage| :range |Leg| :multiplicity (1 1))
   (|waybillID| :range |WaybillID| :multiplicity (1 1))))


(def-mm-CLASS |TransportItem| "MOSScm" NIL
"                      A quantity of a TradeItem
  that is in transit, or being prepared for       transport from the Supplier.
       "
  ((|controlTotalType| :range |ControlTotalEDIFACT6069Term| :multiplicity (1 1))
   (|countryOfOrigin| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|enclosingPackage| :range |Packaging| :multiplicity (1 1))
   (|grossWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|isPartialShipment| :range |Boolean| :multiplicity (1 1)
  :is-derived-p t 
    :documentation
   "                      True if the shipQuantity
  value is not identical with       TransportItem.itemInResponseTo.orderQuantity.
       ")
   (|netWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))
   (|ofShipment| :range |Shipment| :multiplicity (1 1))
   (|orderedItem| :range |OrderItem| :multiplicity (1 1))
   (|partEnclosingPackage| :range |Packaging| :multiplicity (1 -1))
   (|serialNumbers| :range |Name| :multiplicity (1 -1))
   (|shipQuantity| :range |ItemQuantity| :multiplicity (1 1))
   (|tradeItem| :range |TradeItem| :multiplicity (1 1))))


(def-mm-CLASS |Truck| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ((|SCACCodeString| :range |SCACCode| :multiplicity (1 1))))


(def-mm-CLASS |TruckerProbill| "MOSScm" (|Waybill|)
"                      A TruckerProBill is &quot;a
  [D]ocument which is made by the trucking company       from the bill of
  lading. It is a company control document describing the       handling
  of a shipment of goods and usually contains information on       origin,
  destination, commodity description, weight (or other       measurement),
  rate, revenues and interlining. A probill is sometimes       referred to
  as a waybill.&quot;-- Trucking in Canada, 2005, Statistics Canada     
   &#8211; Catalogue no. 53-222. "
  ())


(def-mm-CLASS |TruckingServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |UN/CEFACT Rec 20 Field of Application
Quantity| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |VanningRole| "MOSScm" (|SupplyChainRole|)
" The party that stuffs the Container, or otherwise assigns the Load to conveyance equipment."
  ())


(def-mm-CLASS |WarehouseRep| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |Waybill| "MOSScm" (|TransportInstructions| |Document|)
"                      A WayBill is a TransportationInstructions
  that has no legal significance. "
  ())

(with-slots (mofi::abstract-classes) *model*
    (setf mofi::abstract-classes '(|ContractualTransportInstructions| |SecondaryCarrier| |SupplyChainRole| UCR |AlternateSchemeUCR| |Location| |ItemReferencingDocument| |CustomsAuthority| |PartyID| |Role| |ObjectOfAction| |Identifier| |CarrierRole| |ItemID| |Container| |Invoice| |TransportInstructions| |WarehouseRep| |AuthorizationToShip| |ExportInformation| |CodeType| |ConsignmentID| |PortAuthority| |ContactInfo| |Action| |Document|))) 

;;; End of Output