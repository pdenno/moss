;;; Created by MOSS tools at 2009-03-09 16:33:31.


(IN-PACKAGE :DELJIT)


(DEF-MM-CLASS
 |DELJITcontainer|
 :DELJIT
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |DespatchReference_SG13|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 13 content of the conceptual object DespatchReference_SG13.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SG13(490)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_SG12|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ItemQuantityToBeDelivered_SG12.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113](450)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityOrdered_SG12|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ItemQuantityOrdered_SG12.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21](450)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityPerPackage_SG12|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ItemQuantityPerPackage_SG12.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=52](450)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantity_SG12|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object CumulativeQuantity_SG12.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=3](450)"
 NIL)


(DEF-MM-CLASS
 |FlexibleQuantity_SG12|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object FlexibleQuantity_SG12.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=1](450)"
 NIL)


(DEF-MM-CLASS
 |ItemPartyLocation_SG10|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ItemPartyLocation_SG10.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=159](400)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDestination_SG10|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ItemPlaceOfDestination_SG10.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=7](400)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDischarge_SG10|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ItemPlaceOfDischarge_SG10.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=11](400)"
 NIL)


(DEF-MM-CLASS
 |OrderReference_SG8|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object OrderReference_SG8.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG8[RFF.1153=ON](340)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_SG6|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShippingMarks_SG6.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6(220)"
 NIL)


(DEF-MM-CLASS
 |ItemActionRequest_SG7|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object ItemActionRequest_SG7.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7(250)"
 NIL)


(DEF-MM-CLASS
 |Packaging_SG5|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object Packaging_SG5.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5(200)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object FreightForwarderContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=NT](120)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object FreightForwarderParty_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=IC](120)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ManufacturerContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].SG3[CTA.3139=IC](120)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG3/2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeContact_SG3/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=NT](120)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=IC](120)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG3/2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object MaterialReleaseContact_SG3/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=NT](120)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object MaterialReleaseContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=IC](120)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object SellerSalesContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE].SG3[CTA.3139=SR](120)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG3/2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipFromContact_SG3/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=NT](120)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipFromContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=IC](120)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG3/2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipToContact_SG3/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=NT](120)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipToContact_SG3.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=IC](120)"
 NIL)


(DEF-MM-CLASS
 |DeliverySequence_SG4|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object DeliverySequence_SG4.<br/> <strong>EDIpath:</strong> DELJIT.SG4(150)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PlaceOfDelivery_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL](80)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object FreightForwarderParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW](80)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF](80)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY](80)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD](80)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object MaterialReleaseParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI](80)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object SellerParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE](80)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF](80)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty_SG2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST](80)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=AHP](50)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BuyerPartyImporterOfRecordSSNumber_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=ARR](50)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=ADZ](50)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object OrderNumber_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=OP](50)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DeliveryOrderNumber_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=AAJ](50)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ContractNumber_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=CT](50)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG1|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object UniqueConsignmentReference_SG1.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=UCN](50)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |DeliverySequence_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliverySequence_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.DTM[DTM.2005=194](170)"
 NIL)




(DEF-MM-CLASS
 |OrderIssueDate_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderIssueDate_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=OP].DTM[DTM.2005=4](70)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> DELJIT.DTM[DTM.2005=137](30)"
 NIL)




(DEF-MM-CLASS
 |FlexibleQuantity_QTY|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FlexibleQuantity_QTY.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=1].QTY(460)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantity_QTY|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantity_QTY.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=3].QTY(460)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityPerPackage_QTY.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=52].QTY(460)"
 NIL)




(DEF-MM-CLASS
 |DespatchReference_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DespatchReference_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SG13.DTM(510)"
 NIL)




(DEF-MM-CLASS
 |DespatchReference_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DespatchReference_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SG13.RFF(500)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].QTY(460)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityOrdered_QTY|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityOrdered_QTY.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21].QTY(460)"
 NIL)




(DEF-MM-CLASS
 |ItemRequestedDeliveryDate_DTM/2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemRequestedDeliveryDate_DTM/2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].DTM[DTM.2005=10](480)"
 NIL)




(DEF-MM-CLASS
 |ItemRevisionDate_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemRevisionDate_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.DTM(330)"
 NIL)




(DEF-MM-CLASS
 |OrderReference_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderReference_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG8[RFF.1153=ON].RFF(350)"
 NIL)




(DEF-MM-CLASS
 |ItemRequestedDeliveryDate_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemRequestedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21].DTM[DTM.2005=2](480)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_IMD/2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_IMD/2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.IMD(280)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_IMD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_IMD.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.IMD[IMD.4451=AAA](280)"
 NIL)




(DEF-MM-CLASS
 |RequestedShipDate_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object RequestedShipDate_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.DTM[DTM.2005=10](170)"
 NIL)




(DEF-MM-CLASS
 |RequestedDeliveryDate_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object RequestedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.DTM[DTM.2005=2](170)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=UCN].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=CT].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=AAJ].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=OP].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=IC].COM(140)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].SG3[CTA.3139=IC].COM(140)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=ADZ].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordSSNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=ARR].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=AHP].RFF(60)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=IC].COM(140)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=IC].COM(140)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE].SG3[CTA.3139=SR].COM(140)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=IC].COM(140)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=IC].COM(140)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=IC].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=NT].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=IC].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=NT].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE].SG3[CTA.3139=SR].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA/2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=IC].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=NT].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA/2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA/2.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=IC].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=NT].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |BuyerParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].SG3[CTA.3139=IC].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=IC].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=NT].CTA(130)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> DELJIT.FTX[FTX.4451=AAR](40)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].NAD(90)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=12](100)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=7](100)"
 NIL)




(DEF-MM-CLASS
 |ShippingMarks_PCI|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShippingMarks_PCI.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.PCI(230)"
 NIL)




(DEF-MM-CLASS
 |Packaging_PAC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.PAC(210)"
 NIL)




(DEF-MM-CLASS
 |ItemActionRequest_LIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemActionRequest_LIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.LIN(260)"
 NIL)




(DEF-MM-CLASS
 |ItemCountryOfOrigin_ALI|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCountryOfOrigin_ALI.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.ALI(290)"
 NIL)




(DEF-MM-CLASS
 |Item_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BB](270)"
 NIL)




(DEF-MM-CLASS
 |ItemSerialNumber_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSerialNumber_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=BN](240)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineNumber_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineNumber_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=EE](240)"
 NIL)




(DEF-MM-CLASS
 |ItemVehicleNumber_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVehicleNumber_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=VV](240)"
 NIL)




(DEF-MM-CLASS
 |ItemKanban_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemKanban_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=AL](240)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersPackage_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersPackage_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=BU](240)"
 NIL)




(DEF-MM-CLASS
 |ItemLabelNumber_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemLabelNumber_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=ML](240)"
 NIL)




(DEF-MM-CLASS
 |ItemPlaceOfDischarge_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPlaceOfDischarge_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=11].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |ItemPlaceOfDestination_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPlaceOfDestination_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=7].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.4347=12](270)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=VN](270)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=AA](270)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=AB](270)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BL](270)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BM](270)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BQ](270)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=DR](270)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=EC](270)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=GB](270)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=MP](270)"
 NIL)




(DEF-MM-CLASS
 |ItemPartyLocation_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPartyLocation_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=159].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |ItemSetID_GIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSetID_GIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=AB](240)"
 NIL)




(DEF-MM-CLASS
 |SchedulingConditions_SCC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SchedulingConditions_SCC.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SCC(470)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> DELJIT.BGM(20)"
 NIL)




(DEF-MM-CLASS
 |DeliverySequence_SEQ|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliverySequence_SEQ.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SEQ(160)"
 NIL)




(DEF-MM-CLASS
 |SetID_GIR|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SetID_GIR.<br/> <strong>EDIpath:</strong> DELJIT.SG4.GIR(180)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=IC].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].SG3[CTA.3139=IC].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=IC].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].SG3[CTA.3139=IC].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE].SG3[CTA.3139=SR].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SE].SG3[CTA.3139=SR].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C058|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C058.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].NAD.C058(90:30)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=IC].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MI].SG3[CTA.3139=IC].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=IC].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].SG3[CTA.3139=IC].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=AHP].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordSSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=ARR].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=ADZ].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].SG3[CTA.3139=IC].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].SG3[CTA.3139=IC].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=IC].CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=FW].SG3[CTA.3139=IC].COM.C076(140:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=OP].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=AAJ].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=CT].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=UCN].RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> DELJIT.FTX[FTX.4451=AAR].C108(40:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=12].C517(100:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=12].C519(100:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=7].C517(100:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=7].C519(100:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL].LOC[LOC.3227=7].C553(100:40)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C210|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.PCI.C210(230:20)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C827|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C827.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.PCI.C827(230:40)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C531|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C531.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.PAC.C531(210:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C402|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C402.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.PAC.C402(210:40)"
 NIL)


(DEF-MM-CLASS
 |RequestedDeliveryDate_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object RequestedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.DTM[DTM.2005=2].C507(170:10)"
 NIL)


(DEF-MM-CLASS
 |RequestedShipDate_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object RequestedShipDate_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.DTM[DTM.2005=10].C507(170:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_LIN_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_LIN_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.LIN.C212(260:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_IMD_C273/2|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_IMD_C273/2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.IMD[IMD.4451=AAA].C273(280:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_IMD_C273|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_IMD_C273.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.IMD.C273(280:30)"
 NIL)


(DEF-MM-CLASS
 |Item_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BB].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemRequestedDeliveryDate_DTM_C507/2|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemRequestedDeliveryDate_DTM_C507/2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21].DTM[DTM.2005=2].C507(480:10)"
 NIL)


(DEF-MM-CLASS
 |OrderReference_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderReference_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG8[RFF.1153=ON].RFF.C506(350:10)"
 NIL)


(DEF-MM-CLASS
 |ItemSerialNumber_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSerialNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=BN].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineNumber_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=EE].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVehicleNumber_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVehicleNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=VV].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemKanban_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemKanban_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=AL].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersPackage_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersPackage_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=BU].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemLabelNumber_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemLabelNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=ML].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemRevisionDate_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemRevisionDate_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.DTM.C507(330:10)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDischarge_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=11].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDischarge_LOC_C519|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=11].LOC.C519(410:30)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDestination_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=7].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.4347=12].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=VN].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=AA].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=AB].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BL].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BM].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=BQ].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=DR].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=EC].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=GB].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.PIA[PIA.7143=MP].C212(270:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPartyLocation_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPartyLocation_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=159].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPartyLocation_LOC_C519|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPartyLocation_LOC_C519.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG10[LOC.3227=159].LOC.C519(410:30)"
 NIL)


(DEF-MM-CLASS
 |ItemSetID_GIN_C208|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSetID_GIN_C208.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.GIN[GIN.7405=AB].C208(240:20)"
 NIL)


(DEF-MM-CLASS
 |ItemRequestedDeliveryDate_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemRequestedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].DTM[DTM.2005=10].C507(480:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityOrdered_QTY_C186|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityOrdered_QTY_C186.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY_C186|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY_C186.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |SchedulingConditions_SCC_C329|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SchedulingConditions_SCC_C329.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SCC.C329(470:30)"
 NIL)


(DEF-MM-CLASS
 |DespatchReference_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DespatchReference_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SG13.RFF.C506(500:10)"
 NIL)


(DEF-MM-CLASS
 |DespatchReference_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DespatchReference_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113].SG13.DTM.C507(510:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY_C186|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityPerPackage_QTY_C186.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=52].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantity_QTY_C186|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantity_QTY_C186.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=3].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |FlexibleQuantity_QTY_C186|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FlexibleQuantity_QTY_C186.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=1].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> DELJIT.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> DELJIT.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.DTM[DTM.2005=137].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |OrderIssueDate_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderIssueDate_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG1[RFF.1153=OP].DTM[DTM.2005=4].C507(70:10)"
 NIL)


(DEF-MM-CLASS
 |DeliverySequence_SEQ_C286|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliverySequence_SEQ_C286.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SEQ.C286(160:20)"
 NIL)


(DEF-MM-CLASS
 |DeliverySequence_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliverySequence_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.DTM[DTM.2005=194].C507(170:10)"
 NIL)


(DEF-MM-CLASS
 |SetID_GIR_C206|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SetID_GIR_C206.<br/> <strong>EDIpath:</strong> DELJIT.SG4.GIR.C206(180:20)"
 NIL)