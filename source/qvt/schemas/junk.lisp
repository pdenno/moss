
;;; Automatically generated from the UML Metamodel by UML Testbed tools on 2007-12-13 12:31:41
;;; Load this file with ensure-model and load-model, not load
;;; Before editing, consider whether edits belong in the generator rather than here.

(in-package "MOSScm")




(def-mm-enum |AmericanUnitsTerm|
 "MOSScm" () (|NotPartOfMOSSRecommendation!| ))


(def-mm-enum |CodeList|
 "MOSScm" () ())


(def-mm-enum |ContainerIDTypeTerm|
 "MOSScm" () (ISO-6346 ))


(def-mm-enum |ContainerLengthTerm|
 "MOSScm" () ())


(def-mm-enum |ContractCarriageEDIFACT4065Term|
 "MOSScm" () ())


(def-mm-enum |ControlTotalEDIFACT6069Term|
 "MOSScm" () ())


(def-mm-enum |EquipmentTypeEDIFACT8179Term|
 "MOSScm" () ())


(def-mm-enum |INCOTERMS2000Term|
 "MOSScm" () (CFR CIF CIP CPT 
   DAF DDP DDU DEQ DES 
   EXW FAS FCA FOB ))


(def-mm-enum |ISO3166CountryTerm|
 "MOSScm" () ())


(def-mm-enum |ISO4217CurrencyTerm|
 "MOSScm" () ())


(def-mm-enum |ItemUnits|
 "MOSScm" () (|instance| ))


(def-mm-enum |MOSSRec24SubsetTerm|
 "MOSScm" () ())


(def-mm-enum |PaymentRole|
 "MOSScm" () (|Duty| |GoodsPurchase| |ServiceFee| |Tax| ))


(def-mm-enum |QuantityRoleTerm|
 "MOSScm" () (|packingQuantity| |salesQuantity| |tariffQuantity| |transportQuantity| ))


(def-mm-enum |SIBaseUnitsTerm|
 "MOSScm" () (|ampere| |candela| |kelvin| |kilogram| 
   |meter| |mole| |second| ))


(def-mm-enum |SealConditionEDIFACT4517Term|
 "MOSScm" () (|1-ok| |2-damaged| |3-missing| |4-broken| 
   |5-faulty-electronic| ))


(def-mm-enum |ServiceRequirementEDIFACT7273Term|
 "MOSScm" () ())


(def-mm-enum |TransportMilestoneTerm|
 "MOSScm" () (ACC ADC APA APD 
   CEC CIC DCC DIM DOS 
   DTD HEC HIC LDC LOC 
   OPA PAS PCP PDC RCC 
   RDC ))


(def-mm-enum |TransportPriorityEDIFACT4219Term|
 "MOSScm" () ())


(def-mm-enum |UN/CEFACT Rec 20|
 "MOSScm" () ())


(def-mm-enum |UNLocodeTerm|
 "MOSScm" () ())


(def-mm-enum |UNRec21AnnexVTerm|
 "MOSScm" () ())


(def-mm-enum |UNRec24Term|
 "MOSScm" () ())


(def-mm-enum |Units|
 "MOSScm" () ())


(def-mm-enum |UnitsOfMeasure|
 "MOSScm" () ())



(def-mm-DATATYPE | UNTDED 6350 (unit qty)| "MOSScm" (|Real Number|)
   ""
  ())


(def-mm-DATATYPE |AlternateSchemeUCR| "MOSScm" (UCR)
   ""
  ())


(def-mm-DATATYPE |BuyersGoodsMovementID| "MOSScm" (|GoodsMovementID|)
   ""
  ((SID :range |ShipperSuppliedShipmentID| :multiplicity (1 1))
   (|leg| :range NIL :multiplicity (0 1))))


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
   ""
  ((NIL :range NIL :multiplicity (1 1))
   (|containerIDType| :range |ContainerIDTypeTerm| :multiplicity (1 1))
   (|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE DUNSID "MOSScm" (|PartyID|)
   ""
  ())


(def-mm-DATATYPE |Email| "MOSScm" (|ContactInfo|)
   ""
  ((|address| :range URI :multiplicity (1 1))))


(def-mm-DATATYPE |EquipmentID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))
   (|issuingAgency| :range NIL :multiplicity (1 1))))


(def-mm-DATATYPE |GoodsMovementID| "MOSScm" (|Identifier|)
   ""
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
   ""
  ())


(def-mm-DATATYPE |Identifier| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |Instance| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|denominatorUnits| :range |Units| :multiplicity (0 0))
   (|instances| :range |ItemUnits| :multiplicity (1 1))))


(def-mm-DATATYPE |ItemID| "MOSScm" (|Identifier| |Object Identifier|)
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
  ((|denominatorUnits| :range NIL :multiplicity (0 0))
   (|length| :range |SIBaseUnitsTerm| :multiplicity (1 1))))


(def-mm-DATATYPE |LloydsRegisterNumber| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |Location| "MOSScm" NIL
   ""
  ((|moreGeneralLocation| :range |Location| :multiplicity (1 1))
   (|moreSpecificLocation| :range |Location| :multiplicity (1 1))))


(def-mm-DATATYPE |LocationStyleDUNS| "MOSScm" (|INCOTERMSLocation|)
   ""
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
   (|streetNumer| :range |String| :multiplicity (1 1))))


(def-mm-DATATYPE |MonetaryQuantity| "MOSScm" (|Quantity|)
   ""
  ((|currency| :range |MonetaryUnitsOfMeasure| :multiplicity (1 1))
   (|paymentRole| :range |PaymentRole| :multiplicity (0 1))))

(def-mm-constraint NIL |MonetaryQuantity| 
    ""
    :body NIL)

(def-mm-constraint NIL |MonetaryQuantity| 
    ""
    :body NIL)


(def-mm-DATATYPE |MonetaryUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|currencyUnits| :range |ISO4217CurrencyTerm| :multiplicity (1 1))
   (|denominatorUnits| :range NIL :multiplicity (0 0))))


(def-mm-DATATYPE |Object Identifier| "MOSScm" (|Identifier|)
   ""
  ())


(def-mm-DATATYPE |OceanBillOfLadingID| "MOSScm" (|WaybillID|)
   ""
  ())


(def-mm-DATATYPE |PartNumber| "MOSScm" (|ItemID|)
   ""
  ())


(def-mm-DATATYPE |PartyID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |Port| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |PrivateReference| "MOSScm" (|Identifier|)
   ""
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
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |SealID| "MOSScm" (|Identifier|)
   ""
  ())


(def-mm-DATATYPE |Sequence Number| "MOSScm" NIL
   ""
  ())


(def-mm-DATATYPE |ShipmentID| "MOSScm" (|Identifier|)
   ""
  ((|sid| :range |ShipperReferenceNumber| :multiplicity (1 1))
   (|ucr| :range UCR :multiplicity (1 1))))


(def-mm-DATATYPE |ShipperSuppliedShipmentID| "MOSScm" (|ShipmentID|)
   ""
  ())


(def-mm-DATATYPE |TariffItemID| "MOSScm" (|ItemID|)
   ""
  ())


(def-mm-DATATYPE |TariffMagnitude| "MOSScm" (|Real Number|)
   ""
  ())


(def-mm-DATATYPE |TelephoneNumber| "MOSScm" (|ContactInfo|)
   ""
  ((|areaCode| :range NIL :multiplicity (1 1))
   (|countryCode| :range NIL :multiplicity (0 1))
   (|localNumber| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |TruckerProbillID| "MOSScm" (|WaybillID|)
   ""
  ())


(def-mm-DATATYPE UCR "MOSScm" (|ConsignmentID|)
   ""
  ())


(def-mm-DATATYPE UNTDED\ 1154 "MOSScm" (|PrivateReference|)
   ""
  ())


(def-mm-DATATYPE |UNTDED 6102 
(tariff qty)| "MOSScm" (|TariffMagnitude|)
   ""
  ())


(def-mm-DATATYPE UNTDED\ 7357 "MOSScm" (|TariffItemID|)
   ""
  ())


(def-mm-DATATYPE |UnitsOfMeasure| "MOSScm" NIL
   ""
  ((|denominatorUnits| :range |Units| :multiplicity (0 5))
   (|numeratorUnits| :range |Units| :multiplicity (1 5))))


(def-mm-DATATYPE |VolumeQuantity| "MOSScm" (|Quantity|)
   ""
  ((|volumeUnits| :range |VolumeUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |VolumeUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|numeratorUnits| :range |Units| :multiplicity (0 0))
   (|volume| :range |SIBaseUnitsTerm| :multiplicity (3 3))))


(def-mm-DATATYPE |WCO 130 
(tariff qty)| "MOSScm" (|TariffMagnitude|)
   ""
  ())


(def-mm-DATATYPE WCO\ 145 "MOSScm" (|TariffItemID|)
   ""
  ())


(def-mm-DATATYPE |WaybillID| "MOSScm" (|Identifier|)
   ""
  ((|idString| :range |Name| :multiplicity (1 1))))


(def-mm-DATATYPE |WeightQuantity| "MOSScm" (|Quantity|)
   ""
  ((|weightUnits| :range |WeightUnitsOfMeasure| :multiplicity (1 1))))


(def-mm-DATATYPE |WeightUnitsOfMeasure| "MOSScm" (|UnitsOfMeasure|)
   ""
  ((|numeratorUnits| :range |Units| :multiplicity (0 0))
   (|weight| :range |SIBaseUnitsTerm| :multiplicity (1 1))))


(def-mm-CLASS 3PL "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS AES "MOSScm" (|ExportInformation|)
   ""
  ())


(def-mm-CLASS ASN "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-CLASS |Action| "MOSScm" NIL
   ""
  ((|actsOn| :range |ObjectOfAction| :multiplicity (1 1))
   (|endTime| :range |Timepoint| :multiplicity (0 1))
   (|postEvent| :range |MOSSRec24SubsetTerm| :multiplicity (0 1))
   (|preEvent| :range |MOSSRec24SubsetTerm| :multiplicity (0 1))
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
   (|shipmentOfOrder| :range |Shipment| :multiplicity (0 -1))))


(def-mm-CLASS |Booking| "MOSScm" NIL
   ""
  ((|authorizingAct| :range |Leg| :multiplicity (1 -1))
   (|bookingID| :range |Identifier| :multiplicity (1 1))
   (|clientParty| :range |ConsigneeRole| :multiplicity (1 1))
   (|methodOfPayment| :range NIL :multiplicity (1 1))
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


(def-mm-CLASS |Combine| "MOSScm" NIL
   ""
  ((|newLoadId| :range |BuyersGoodsMovementID| :multiplicity (1 1))
   (|oldLoadIDs| :range |BuyersGoodsMovementID| :multiplicity (2 -1))))


(def-mm-CLASS |CommercialInvoice| "MOSScm" (|Invoice|)
   ""
  ((|references| :range |TradeItem| :multiplicity (1 -1))))


(def-mm-CLASS |ConsigneeRole| "MOSScm" (|SupplyChainRole|)
   ""
  ((|nominalUltimateConsignee| :range |Boolean| :multiplicity (1 1))))


(def-mm-CLASS |Consignment| "MOSScm" NIL
   ""
  ((|clientParty| :range |ConsigneeRole| :multiplicity (1 -1))
   (|consignmentID| :range UCR :multiplicity (1 1))
   (|deliveryTerms| :range INCOTERM2000 :multiplicity (1 1))
   (|goodsQuantitySum| :range |NaturalNumber| :multiplicity (1 1))
   (|item| :range |CustomsTransportItem| :multiplicity (1 -1))
   (|performingParty| :range |ConsignorRole| :multiplicity (1 1))
   (|shipment| :range |Shipment| :multiplicity (1 -1))
   (|totalPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-CLASS |ConsignorRole| "MOSScm" (|SupplyChainRole|)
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
   ""
  ((|containerID| :range |ContainerID| :multiplicity (1 1))
   (|hasSeal| :range |Seal| :multiplicity (0 -1))
   (|lengthTerm| :range |ContainerLengthTerm| :multiplicity (1 1))))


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
   ""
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
   ""
  ((|preparationDate| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |DocumentMessageType| "MOSScm" (|MessageType|)
   ""
  ((|documentInformation| :range |Document| :multiplicity (1 1))))


(def-mm-CLASS |DrayageCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-CLASS |Dwell| "MOSScm" (|Action|)
   ""
  ((|atLocation| :range |Location| :multiplicity (1 1))))


(def-mm-CLASS |EDIFACTMessageType| "MOSScm" (|MessageType|)
   ""
  ((|controlingAgency| :range |String[3]| :multiplicity (1 1))
   (|messageHeader| :range |MessageHeader| :multiplicity (1 1))
   (|referenceNumber| :range |String[14]| :multiplicity (1 1))
   (|subsetIdentification| :range |String[14]| :multiplicity (1 1))
   (|subsetReleaseNumber| :range |String[3]| :multiplicity (1 1))
   (|subsetVersionNumber| :range |String[3]| :multiplicity (1 1))))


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
   ""
  ())


(def-mm-CLASS |FCLBooking| "MOSScm" (|Booking|)
   ""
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
   ""
  ((|transportItem| :range |TransportItem| :multiplicity (1 -1))))


(def-mm-CLASS |LCLBooking| "MOSScm" (|Booking|)
   ""
  ())


(def-mm-CLASS |Leg| "MOSScm" NIL
   ""
  ((|destination| :range |Location| :multiplicity (1 1))
   (|legID| :range |Identifier| :multiplicity (1 1))
   (|ofBooking| :range |Booking| :multiplicity (1 1))
   (|ofLoad| :range |Load| :multiplicity (1 1))
   (|origin| :range |Location| :multiplicity (1 1))
   (|plannedDateOfArrival| :range |Timepoint| :multiplicity (1 1))
   (|plannedDateOfDeparture| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |LineDescription| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Load| "MOSScm" NIL
   ""
  ((|authorizingParty| :range |ProofOfVanningRole| :multiplicity (1 1))
   (|containedIn| :range |Container| :multiplicity (0 1))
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
   (|voyageID| :range NIL :multiplicity (1 1))))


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
  ((|subjectedTo| :range |Action| :multiplicity (0 -1))))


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
   ""
  ())


(def-mm-CLASS |OrderItem| "MOSScm" NIL
   ""
  ((|itemOfOrder| :range |AuthorizationToShip| :multiplicity (1 1))
   (|itemOrdered| :range |TradeItem| :multiplicity (1 1))
   (|lineItemNumber| :range |NaturalNumber| :multiplicity (1 1))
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


(def-mm-CLASS |PartNumber| "MOSScm" (|ItemID|)
   ""
  ())


(def-mm-CLASS |Party| "MOSScm" NIL
   ""
  ((|facility| :range |Facility | :multiplicity (1 -1))
   (|hasContact| :range |Contact| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1))
   (|partyID| :range |PartyID| :multiplicity (1 1))))


(def-mm-CLASS |PortAuthority| "MOSScm" (|SupplyChainRole|)
   ""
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
   (|equipmentID| :range |EquipmentID| :multiplicity (1 1))
   (|equipmentTypeCode| :range |EquipmentTypeEDIFACT8179Term| :multiplicity (1 1))))


(def-mm-CLASS |ProFormaInvoice| "MOSScm" (|Invoice|)
   ""
  ())


(def-mm-CLASS |ProofOfVanningRole| "MOSScm" (|SupplyChainRole|)
   ""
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
   (|sealOfContainer| :range |Container| :multiplicity (0 1))))


(def-mm-CLASS |SecondaryCarrier| "MOSScm" (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |ShipAuthorization| "MOSScm" (|AuthorizationToShip|)
   ""
  ())


(def-mm-CLASS |ShipToParty| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |Shipment| "MOSScm" NIL
   ""
  ((|authorizingAct| :range |TransportInstructions| :multiplicity (0 -1))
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
   (|shipmentID| :range |ShipmentID| :multiplicity (1 1))))


(def-mm-CLASS |Split| "MOSScm" (|Action|)
   ""
  ((|newLoads| :range |Load| :multiplicity (2 -1))
   (|oldLoad| :range |Load| :multiplicity (1 1))))


(def-mm-CLASS |StatusMessageType| "MOSScm" (|MessageType|)
   ""
  ())


(def-mm-CLASS |SteamShip| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ((|flag| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|lloydsNumber| :range |LloydsRegisterNumber| :multiplicity (1 1))
   (|vesselName| :range |String| :multiplicity (1 1))))


(def-mm-CLASS |String[14]| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |String[3]| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |Supplier| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |SupplyChainEvent| "MOSScm" NIL
   ""
  ((|eventPlaceCode| :range UNTDED3227 :multiplicity (1 1))
   (|milestoneTerm| :range |TransportMilestoneTerm| :multiplicity (1 1))
   (|subjectOfEvent| :range |Load| :multiplicity (0 -1))
   (|timeOfOccurrence| :range |Timepoint| :multiplicity (1 1))))


(def-mm-CLASS |SupplyChainParty| "MOSScm" (|CarrierParty| |Party|)
   ""
  ())


(def-mm-CLASS |SupplyChainRole| "MOSScm" (|Role|)
   ""
  ())


(def-mm-CLASS |TariffItem| "MOSScm" NIL
   ""
  ((|HTSnumber| :range |TariffItemID| :multiplicity (1 1))))


(def-mm-CLASS |TradeItem| "MOSScm" NIL
   ""
  ((|classifiedAs| :range |TariffItem| :multiplicity (1 1))
   (|description| :range |String| :multiplicity (1 1))
   (|detailedDescription| :range |String| :multiplicity (1 1))
   (|itemID| :range |PartNumber| :multiplicity (1 1))
   (|manufacturer| :range |ManufacturerParty| :multiplicity (1 1))
   (|referenced in| :range |CommercialInvoice| :multiplicity (1 1))
   (|revision| :range |Name| :multiplicity (0 1))))


(def-mm-CLASS |Trailer| "MOSScm" (|ConveyanceEquipment|)
   ""
  ())


(def-mm-CLASS |TransportInstructions| "MOSScm" (|Instructions| |ItemReferencingDocument| |Document|)
   ""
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
   ""
  ((|controlTotalType| :range |ControlTotalEDIFACT6069Term| :multiplicity (1 1))
   (|countryOfOrigin| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|enclosingPackage| :range |Packaging| :multiplicity (1 1))
   (|grossWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|isPartialShipment| :range |Boolean| :multiplicity (1 1)
  :is-derived-p t )
   (|netWeight| :range |WeightQuantity| :multiplicity (1 1))
   (|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))
   (|ofShipment| :range |Shipment| :multiplicity (1 1))
   (|orderedItem| :range |OrderItem| :multiplicity (1 1))
   (|partEnclosingPackage| :range |Packaging| :multiplicity (1 -1))
   (|serialNumbers| :range |Name| :multiplicity (0 -1))
   (|shipQuantity| :range |ItemQuantity| :multiplicity (1 1))
   (|tradeItem| :range |TradeItem| :multiplicity (1 1))))


(def-mm-CLASS |Truck| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ((|SCACCodeString| :range |SCACCode| :multiplicity (1 1))))


(def-mm-CLASS |TruckerProbill| "MOSScm" (|Waybill|)
   ""
  ())


(def-mm-CLASS |TruckingServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-CLASS |UN/CEFACT Rec 20 Field of Application
Quantity| "MOSScm" NIL
   ""
  ())


(def-mm-CLASS UNTDED2005 "MOSScm" NIL
   ""
  ())


(def-mm-CLASS UNTDED3227 "MOSScm" NIL
   ""
  ())


(def-mm-CLASS UNTDED9308 "MOSScm" NIL
   ""
  ())


(def-mm-CLASS |VanningRole| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |WarehouseRep| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-CLASS |Waybill| "MOSScm" (|TransportInstructions| |Document|)
   ""
  ())

(with-slots (mof::abstract-classes) *model*
    (setf mof::abstract-classes '(|AlternateSchemeUCR| |Location| |Role| |ExportInformation| |PortAuthority| |ItemID| |ContractualTransportInstructions| |Container| |ContactInfo| |ObjectOfAction| |Identifier| |TransportInstructions| |CustomsAuthority| |SecondaryCarrier| |WarehouseRep| |AuthorizationToShip| |Invoice| |CarrierRole| UCR |ConsignmentID| |SupplyChainRole| |CodeType| |Document| |Action| |ItemReferencingDocument| |PartyID|))) 

;;; End of Output