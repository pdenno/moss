
;;; Automatically generated from the UML Metamodel by UML Testbed tools on 2007-12-12 08:02:43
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



(def-mm-class 3PL "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class AES "MOSScm" (|ExportInformation|)
   ""
  ())


(def-mm-class ASN "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-class |Action| "MOSScm" NIL
   ""
  ((|actsOn| :range |ObjectOfAction| :multiplicity (1 1))
   (|endTime| :range |Timepoint| :multiplicity (0 1))
   (|postEvent| :range |MOSSRec24SubsetTerm| :multiplicity (0 1))
   (|preEvent| :range |MOSSRec24SubsetTerm| :multiplicity (0 1))
   (|startTime| :range |Timepoint| :multiplicity (1 1))))


(def-mm-class |ArrivalNotice| "MOSScm" (|Document|)
   ""
  ())


(def-mm-class |AuthorizationToShip| "MOSScm" (|ItemReferencingDocument| |Instructions|)
   ""
  ((|incoterm| :range INCOTERM2000 :multiplicity (1 1))
   (|orderContainsItem| :range |OrderItem| :multiplicity (1 -1))
   (|orderDate| :range |Date| :multiplicity (1 1))
   (|orderID| :range |Identifier| :multiplicity (1 1))
   (|shipmentOfOrder| :range |Shipment| :multiplicity (0 -1))))


(def-mm-class |Booking| "MOSScm" NIL
   ""
  ((|authorizingAct| :range |Leg| :multiplicity (1 -1))
   (|bookingID| :range |Identifier| :multiplicity (1 1))
   (|clientParty| :range |ConsigneeRole| :multiplicity (1 1))
   (|methodOfPayment| :range NIL :multiplicity (1 1))
   (|performingParty| :range |CarrierRole| :multiplicity (1 1))
   (|transportationCharges| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-class |BookingConfirmation| "MOSScm" (|Instructions| |Document|)
   ""
  ())


(def-mm-class |BusinessProcess| "MOSScm" NIL
   ""
  ((|involves| :range |Role| :multiplicity (1 -1))))


(def-mm-class |CarrierParty| "MOSScm" NIL
   ""
  ())


(def-mm-class |CarrierRole| "MOSScm" (|SupplyChainRole|)
   ""
  ((|playedBy| :range |CarrierParty| :multiplicity (1 1))))


(def-mm-class |Combine| "MOSScm" NIL
   ""
  ((|newLoadId| :range |BuyersGoodsMovementID| :multiplicity (1 1))
   (|oldLoadIDs| :range |BuyersGoodsMovementID| :multiplicity (2 -1))))


(def-mm-class |CommercialInvoice| "MOSScm" (|Invoice|)
   ""
  ((|references| :range |TradeItem| :multiplicity (1 -1))))


(def-mm-class |ConsigneeRole| "MOSScm" (|SupplyChainRole|)
   ""
  ((|nominalUltimateConsignee| :range |Boolean| :multiplicity (1 1))))


(def-mm-class |Consignment| "MOSScm" NIL
   ""
  ((|clientParty| :range |ConsigneeRole| :multiplicity (1 -1))
   (|consignmentID| :range UCR :multiplicity (1 1))
   (|deliveryTerms| :range INCOTERM2000 :multiplicity (1 1))
   (|goodsQuantitySum| :range |NaturalNumber| :multiplicity (1 1))
   (|item| :range |CustomsTransportItem| :multiplicity (1 -1))
   (|performingParty| :range |ConsignorRole| :multiplicity (1 1))
   (|shipment| :range |Shipment| :multiplicity (1 -1))
   (|totalPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-class |ConsignorRole| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |Consolidator| "MOSScm" (|WarehouseRep|)
   ""
  ())


(def-mm-class |Contact| "MOSScm" NIL
   ""
  ((|email-address| :range |Email| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1))
   (|telephoneNumber| :range |TelephoneNumber| :multiplicity (1 1))))


(def-mm-class |Container| "MOSScm" (|ConveyanceEquipment|)
   ""
  ((|containerID| :range |ContainerID| :multiplicity (1 1))
   (|hasSeal| :range |Seal| :multiplicity (0 -1))
   (|lengthTerm| :range |ContainerLengthTerm| :multiplicity (1 1))))


(def-mm-class |ContractualTransportInstructions| "MOSScm" (|TransportInstructions|)
   ""
  ())


(def-mm-class |ConveyanceEquipment| "MOSScm" NIL
   ""
  ())


(def-mm-class |Customer| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |CustomsAuthority| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |CustomsBroker| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |CustomsDescription| "MOSScm" NIL
   ""
  ((|numberOfPackages| :range |NaturalNumber| :multiplicity (1 1))))


(def-mm-class |CustomsEntry| "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-class |CustomsTransportItem| "MOSScm" NIL
   ""
  ((|item| :range |TransportItem| :multiplicity (1 -1))
   (|tariffQuantity| :range |Quantity| :multiplicity (1 1))))


(def-mm-class |Date| "MOSScm" NIL
   ""
  ())


(def-mm-class |Deconsolidator| "MOSScm" (|WarehouseRep|)
   ""
  ())


(def-mm-class |Document| "MOSScm" NIL
   ""
  ((|preparationDate| :range |Timepoint| :multiplicity (1 1))))


(def-mm-class |DocumentMessageType| "MOSScm" (|MessageType|)
   ""
  ((|documentInformation| :range |Document| :multiplicity (1 1))))


(def-mm-class |DrayageCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-class |Dwell| "MOSScm" (|Action|)
   ""
  ((|atLocation| :range |Location| :multiplicity (1 1))))


(def-mm-class |EDIFACTMessageType| "MOSScm" (|MessageType|)
   ""
  ((|controlingAgency| :range |String[3]| :multiplicity (1 1))
   (|messageHeader| :range |MessageHeader| :multiplicity (1 1))
   (|referenceNumber| :range |String[14]| :multiplicity (1 1))
   (|subsetIdentification| :range |String[14]| :multiplicity (1 1))
   (|subsetReleaseNumber| :range |String[3]| :multiplicity (1 1))
   (|subsetVersionNumber| :range |String[3]| :multiplicity (1 1))))


(def-mm-class EX1 "MOSScm" (|ExportInformation|)
   ""
  ())


(def-mm-class |EntryCustoms| "MOSScm" (|ImportCustoms|)
   ""
  ())


(def-mm-class |ExportCustoms| "MOSScm" (|CustomsAuthority|)
   ""
  ())


(def-mm-class |ExportInformation| "MOSScm" NIL
   ""
  ((|exportID| :range |Identifier| :multiplicity (1 1))))


(def-mm-class |ExportInvoice| "MOSScm" (|Invoice|)
   ""
  ())


(def-mm-class |FCLBooking| "MOSScm" (|Booking|)
   ""
  ())


(def-mm-class |Facility | "MOSScm" NIL
   ""
  ((|facilityName| :range |Name| :multiplicity (1 1))
   (|forParty| :range |Party| :multiplicity (1 1))
   (|locatedAt| :range |Location| :multiplicity (1 1))
   (|locationAddress| :range |LocationStyleStreet| :multiplicity (1 1))
   (|locationCode| :range |LocationStyleLocode| :multiplicity (1 1))))


(def-mm-class |FeederLeg| "MOSScm" (|Leg|)
   ""
  ())


(def-mm-class |ForeignRailCarrier| "MOSScm" NIL
   ""
  ())


(def-mm-class |ForeignTrucker| "MOSScm" NIL
   ""
  ())


(def-mm-class |FreightForwarder| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |ImportCustoms| "MOSScm" (|CustomsAuthority|)
   ""
  ())


(def-mm-class |InlandDomesticCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-class |InlandForeignCarrier| "MOSScm" (|SecondaryCarrier|)
   ""
  ())


(def-mm-class |Instructions| "MOSScm" NIL
   ""
  ())


(def-mm-class |Invoice| "MOSScm" (|ItemReferencingDocument| |Document|)
   ""
  ((|consignment| :range |Consignment| :multiplicity (1 1))
   (|invoiceID| :range |Identifier| :multiplicity (1 1))
   (|salesTerms| :range INCOTERM2000 :multiplicity (1 1))))


(def-mm-class |ItemReferencingDocument| "MOSScm" (|Document|)
   ""
  ((|transportItem| :range |TransportItem| :multiplicity (1 -1))))


(def-mm-class |LCLBooking| "MOSScm" (|Booking|)
   ""
  ())


(def-mm-class |Leg| "MOSScm" NIL
   ""
  ((|destination| :range |Location| :multiplicity (1 1))
   (|legID| :range |Identifier| :multiplicity (1 1))
   (|ofBooking| :range |Booking| :multiplicity (1 1))
   (|ofLoad| :range |Load| :multiplicity (1 1))
   (|origin| :range |Location| :multiplicity (1 1))
   (|plannedDateOfArrival| :range |Timepoint| :multiplicity (1 1))
   (|plannedDateOfDeparture| :range |Timepoint| :multiplicity (1 1))))


(def-mm-class |LineDescription| "MOSScm" NIL
   ""
  ())


(def-mm-class |Load| "MOSScm" NIL
   ""
  ((|authorizingParty| :range |ProofOfVanningRole| :multiplicity (1 1))
   (|containedIn| :range |Container| :multiplicity (0 1))
   (|conveys| :range |Shipment| :multiplicity (1 -1))
   (|loadID| :range |GoodsMovementID| :multiplicity (1 1))
   (|performingParty| :range |VanningRole| :multiplicity (1 1))
   (|placeOfVanning| :range |Location| :multiplicity (1 1))
   (|placeOfVanningDescription| :range |LocationStyleStreet| :multiplicity (1 1))
   (|travels| :range |Leg| :multiplicity (1 -1))))


(def-mm-class |MainCarriageLeg| "MOSScm" (|Leg|)
   ""
  ((|portOfArrival| :range |Port| :multiplicity (1 1))
   (|portOfDeparture| :range |Port| :multiplicity (1 1))
   (|voyageID| :range NIL :multiplicity (1 1))))


(def-mm-class |Manifest| "MOSScm" (|ItemReferencingDocument|)
   ""
  ())


(def-mm-class |ManufacturerParty| "MOSScm" NIL
   ""
  ())


(def-mm-class |MessageHeader| "MOSScm" NIL
   ""
  ((|ofMessage| :range |EDIFACTMessageType| :multiplicity (1 1))))


(def-mm-class |MessageType| "MOSScm" NIL
   ""
  ())


(def-mm-class |Move| "MOSScm" (|Action|)
   ""
  ((|fromLocation| :range |Location| :multiplicity (1 1))
   (|toLocation| :range |Location| :multiplicity (1 1))))


(def-mm-class |MultimodalServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-class |NonNegotiableSeaWaybill| "MOSScm" (|Waybill|)
   ""
  ())


(def-mm-class |OAGISBusinessObjectDocument| "MOSScm" (|MessageType|)
   ""
  ())


(def-mm-class |ObjectOfAction| "MOSScm" NIL
   ""
  ((|subjectedTo| :range |Action| :multiplicity (0 -1))))


(def-mm-class |OceanBillOfLading| "MOSScm" (|ContractualTransportInstructions|)
   ""
  ())


(def-mm-class |OceanCarrier | "MOSScm" (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-class |OceanCarrierServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-class |OnCarriageLeg| "MOSScm" (|Leg|)
   ""
  ())


(def-mm-class |Order| "MOSScm" (|AuthorizationToShip|)
   ""
  ())


(def-mm-class |OrderItem| "MOSScm" NIL
   ""
  ((|itemOfOrder| :range |AuthorizationToShip| :multiplicity (1 1))
   (|itemOrdered| :range |TradeItem| :multiplicity (1 1))
   (|lineItemNumber| :range |NaturalNumber| :multiplicity (1 1))
   (|lineItemTotalPrice| :range |MonetaryQuantity| :multiplicity (1 1))
   (|orderQuantity| :range |ItemQuantity| :multiplicity (1 1))
   (|shippedItem| :range |TransportItem| :multiplicity (1 -1))
   (|unitPrice| :range |MonetaryQuantity| :multiplicity (1 1))))


(def-mm-class |Packaging| "MOSScm" NIL
   ""
  ((|cubeMeasure| :range |VolumeQuantity| :multiplicity (1 1))
   (|enclosingPackage| :range |Packaging| :multiplicity (1 1))
   (|height| :range |LengthQuantity| :multiplicity (1 1))
   (|length| :range |LengthQuantity| :multiplicity (1 1))
   (|quantityPerPackage| :range |NaturalNumber| :multiplicity (1 1))
   (|typeOfPackagingTerm| :range |UNRec21AnnexVTerm| :multiplicity (1 1))
   (|typeOfPackagingText| :range |String| :multiplicity (1 1))
   (|width| :range |LengthQuantity| :multiplicity (1 1))))


(def-mm-class |PackingCube| "MOSScm" NIL
   ""
  ())


(def-mm-class |PartNumber| "MOSScm" NIL
   ""
  ())


(def-mm-class |Party| "MOSScm" NIL
   ""
  ((|facility| :range |Facility | :multiplicity (1 -1))
   (|hasContact| :range |Contact| :multiplicity (1 1))
   (|name| :range |Name| :multiplicity (1 1))
   (|partyID| :range |PartyID| :multiplicity (1 1))))


(def-mm-class |PortAuthority| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |PortOfArrivalParty| "MOSScm" (|PortAuthority|)
   ""
  ())


(def-mm-class |PortOfDepartureParty| "MOSScm" (|PortAuthority|)
   ""
  ())


(def-mm-class |PreCarriageLeg| "MOSScm" (|Leg|)
   ""
  ())


(def-mm-class |PrimaryConveyanceEquipment| "MOSScm" (|ConveyanceEquipment|)
   ""
  ((|carrierName| :range |String| :multiplicity (1 1))
   (|equipmentID| :range |EquipmentID| :multiplicity (1 1))
   (|equipmentTypeCode| :range |EquipmentTypeEDIFACT8179Term| :multiplicity (1 1))))


(def-mm-class |ProFormaInvoice| "MOSScm" (|Invoice|)
   ""
  ())


(def-mm-class |ProofOfVanningRole| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |RFIDSeal| "MOSScm" (|Seal|)
   ""
  ())


(def-mm-class |RailBillOfLading| "MOSScm" (|ContractualTransportInstructions|)
   ""
  ())


(def-mm-class |RailCar| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ())


(def-mm-class |RailCarrier| "MOSScm" NIL
   ""
  ())


(def-mm-class |RailServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-class |RealNumber| "MOSScm" NIL
   ""
  ())


(def-mm-class |Role| "MOSScm" NIL
   ""
  ((|hasContact| :range |Contact| :multiplicity (1 -1))
   (|inProcess| :range |BusinessProcess| :multiplicity (1 1))
   (|playedBy| :range |Party| :multiplicity (1 1))))


(def-mm-class |Seal| "MOSScm" NIL
   ""
  ((|sealCondition| :range |SealConditionEDIFACT4517Term| :multiplicity (1 1))
   (|sealID| :range |SealID| :multiplicity (1 1))
   (|sealOfContainer| :range |Container| :multiplicity (0 1))))


(def-mm-class |SecondaryCarrier| "MOSScm" (|CarrierRole| |SupplyChainRole|)
   ""
  ())


(def-mm-class |ShipAuthorization| "MOSScm" (|AuthorizationToShip|)
   ""
  ())


(def-mm-class |ShipToParty| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |Shipment| "MOSScm" NIL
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


(def-mm-class |Split| "MOSScm" (|Action|)
   ""
  ((|newLoads| :range |Load| :multiplicity (2 -1))
   (|oldLoad| :range |Load| :multiplicity (1 1))))


(def-mm-class |StatusMessageType| "MOSScm" (|MessageType|)
   ""
  ())


(def-mm-class |SteamShip| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ((|flag| :range |ISO3166CountryTerm| :multiplicity (1 1))
   (|lloydsNumber| :range |LloydsRegisterNumber| :multiplicity (1 1))
   (|vesselName| :range |String| :multiplicity (1 1))))


(def-mm-class |String[14]| "MOSScm" NIL
   ""
  ())


(def-mm-class |String[3]| "MOSScm" NIL
   ""
  ())


(def-mm-class |Supplier| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |SupplyChainEvent| "MOSScm" NIL
   ""
  ((|eventPlaceCode| :range UNTDED3227 :multiplicity (1 1))
   (|milestoneTerm| :range |TransportMilestoneTerm| :multiplicity (1 1))
   (|subjectOfEvent| :range |Load| :multiplicity (0 -1))
   (|timeOfOccurrence| :range |Timepoint| :multiplicity (1 1))))


(def-mm-class |SupplyChainParty| "MOSScm" (|CarrierParty| |Party|)
   ""
  ())


(def-mm-class |SupplyChainRole| "MOSScm" (|Role|)
   ""
  ())


(def-mm-class |TariffItem| "MOSScm" NIL
   ""
  ((|HTSnumber| :range |TariffItemID| :multiplicity (1 1))))


(def-mm-class |TradeItem| "MOSScm" NIL
   ""
  ((|classifiedAs| :range |TariffItem| :multiplicity (1 1))
   (|description| :range |String| :multiplicity (1 1))
   (|detailedDescription| :range |String| :multiplicity (1 1))
   (|itemID| :range |PartNumber| :multiplicity (1 1))
   (|manufacturer| :range |ManufacturerParty| :multiplicity (1 1))
   (|referenced in| :range |CommercialInvoice| :multiplicity (1 1))
   (|revision| :range |Name| :multiplicity (0 1))))


(def-mm-class |Trailer| "MOSScm" (|ConveyanceEquipment|)
   ""
  ())


(def-mm-class |TransportInstructions| "MOSScm" (|Instructions| |ItemReferencingDocument| |Document|)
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


(def-mm-class |TransportItem| "MOSScm" NIL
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


(def-mm-class |Truck| "MOSScm" (|PrimaryConveyanceEquipment|)
   ""
  ((|SCACCodeString| :range |SCACCode| :multiplicity (1 1))))


(def-mm-class |TruckerProbill| "MOSScm" (|Waybill|)
   ""
  ())


(def-mm-class |TruckingServiceProvider| "MOSScm" (|CarrierParty|)
   ""
  ())


(def-mm-class |UN/CEFACT Rec 20 Field of Application
Quantity| "MOSScm" NIL
   ""
  ())


(def-mm-class UNTDED2005 "MOSScm" NIL
   ""
  ())


(def-mm-class UNTDED3227 "MOSScm" NIL
   ""
  ())


(def-mm-class UNTDED9308 "MOSScm" NIL
   ""
  ())


(def-mm-class |VanningRole| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |WarehouseRep| "MOSScm" (|SupplyChainRole|)
   ""
  ())


(def-mm-class |Waybill| "MOSScm" (|TransportInstructions| |Document|)
   ""
  ())

(with-slots (mof::abstract-classes) *model*
    (setf mof::abstract-classes '(|AuthorizationToShip| |Invoice| |Container| |Role| |Action| |PortAuthority| |ItemReferencingDocument| |CustomsAuthority| |SecondaryCarrier| |ContractualTransportInstructions| |WarehouseRep| |ObjectOfAction| |TransportInstructions| |CarrierRole| |SupplyChainRole| |ExportInformation| |Document|))) 

;;; End of Output