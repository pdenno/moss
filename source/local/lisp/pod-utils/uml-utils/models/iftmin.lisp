;;; Created by MOSS tools at 2009-03-09 16:33:34.


(IN-PACKAGE :IFTMIN)


(DEF-MM-CLASS
 |IFTMINcontainer|
 :IFTMIN
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemDangerousGoods_SG35|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 35 content of the conceptual object ItemDangerousGoods_SG35.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG35(1600)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG33|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 33 content of the conceptual object ItemDangerousGoods_SG33.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG33(1540)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG32|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 32 content of the conceptual object ItemDangerousGoods_SG32.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32(1510)"
 NIL)


(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SG29|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 29 content of the conceptual object ItemSplitGoodsPlacement_SG29.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG29(1370)"
 NIL)


(DEF-MM-CLASS
 |ItemShippingMarks_SG23|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 23 content of the conceptual object ItemShippingMarks_SG23.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23(1150)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_SG21|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 21 content of the conceptual object HandlingUnitLength_SG21.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG21(1090)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_SG20|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object GoodsVolume_SG20.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=ABJ](1060)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_SG20|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object ItemGrossWeight_SG20.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=G](1060)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_SG12/2|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object CustomsBrokerContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object CustomsBrokerContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=IC](610)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object FreightForwarderContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object FreightForwarderParty_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=IC](610)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object CarrierParty_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG12/2|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object UltimateConsigneeContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object UltimateConsigneeContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=IC](610)"
 NIL)


(DEF-MM-CLASS
 |PayerContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object PayerContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |ExportClearanceInstructions_SG15|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ExportClearanceInstructions_SG15.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=ABR](750)"
 NIL)


(DEF-MM-CLASS
 |ExportDeclaration_SG15|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ExportDeclaration_SG15.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=ED](750)"
 NIL)


(DEF-MM-CLASS
 |ExportPermit_SG15|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ExportPermit_SG15.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=EP](750)"
 NIL)


(DEF-MM-CLASS
 |ExportLicense_SG15|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ExportLicense_SG15.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=EX](750)"
 NIL)


(DEF-MM-CLASS
 |SellerScheduleContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object SellerScheduleContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object SellerSalesContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=SR](610)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_SG12/2|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ConsolidatorContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ConsolidatorContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=IC](610)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG12/2|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipFromContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipFromContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=IC](610)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG12/2|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipToContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=NT](610)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG12|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipToContact_SG12.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=IC](610)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_SG10|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object BookingNumber_SG10.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=BN](540)"
 NIL)


(DEF-MM-CLASS
 |ExportReferenceNumber_SG10|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ExportReferenceNumber_SG10.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=RF](540)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_SG10|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ConsigneeFileNumber_SG10.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=UC](540)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG10|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object TransportReference_SG10.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=SRN](540)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_SG9|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PlaceOfReceipt_SG9.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=88](510)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_SG9|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PortOfLoading_SG9.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=9](510)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG9|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object DeliveryTerms_SG9.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=1](510)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG9|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PlaceOfDelivery_SG9.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=7](510)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_SG9|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PortOfDischarge_SG9.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=12](510)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG37|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 37 content of the conceptual object TransportEquipment_SG37.<br/> <strong>EDIpath:</strong> IFTMIN.SG37(1650)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG18|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 18 content of the conceptual object ItemDescription_SG18.<br/> <strong>EDIpath:</strong> IFTMIN.SG18(900)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object CustomsBrokerParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB](570)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object FreightForwarderParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW](570)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object CarrierParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA](570)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object UltimateConsigneeParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD](570)"
 NIL)


(DEF-MM-CLASS
 |PayerParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object PayerParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR](570)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object SellerParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE](570)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ConsolidatorParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS](570)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipFromParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF](570)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG11|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipToParty_SG11.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST](570)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_SG8|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object MainCarriageTransport_SG8.<br/> <strong>EDIpath:</strong> IFTMIN.SG8(470)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG3|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object OrderNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=OP](190)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG3|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object DeliveryOrderNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=AAJ](190)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG3|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ContractNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=CT](190)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG3|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BillOfLading_SG3.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=BM](190)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG3|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UniqueConsignmentReference_SG3.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=UCN](190)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG2|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object DeliveryTerms_SG2.<br/> <strong>EDIpath:</strong> IFTMIN.SG2(160)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG1|
 :IFTMIN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading_SG1.<br/> <strong>EDIpath:</strong> IFTMIN.SG1(130)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.DTM[DTM.2005=132](490)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDOSDate_DTM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDOSDate_DTM.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.DTM[DTM.2005=133](490)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> IFTMIN.DTM(50)"
 NIL)




(DEF-MM-CLASS
 |ItemCustomsValue_MOA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCustomsValue_MOA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.MOA[MOA.5025=40](970)"
 NIL)




(DEF-MM-CLASS
 |ItemCarriageValue_MOA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCarriageValue_MOA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.MOA[MOA.5025=44](970)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG33.COM(1560)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_PCD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_PCD.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PCD(1000)"
 NIL)




(DEF-MM-CLASS
 |ItemShippingMarks_PCI|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemShippingMarks_PCI.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.PCI(1160)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQN|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQN.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.EQN(1670)"
 NIL)




(DEF-MM-CLASS
 |Transport_TSR|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TSR.<br/> <strong>EDIpath:</strong> IFTMIN.TSR(60)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnit_GDS|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnit_GDS.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.GDS(1050)"
 NIL)




(DEF-MM-CLASS
 |TransportReference_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=SRN].RFF(550)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=UC].RFF(550)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=UCN].RFF(200)"
 NIL)




(DEF-MM-CLASS
 |ExportLicense_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportLicense_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=EX].RFF(760)"
 NIL)




(DEF-MM-CLASS
 |ExportPermit_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportPermit_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=EP].RFF(760)"
 NIL)




(DEF-MM-CLASS
 |ExportDeclaration_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportDeclaration_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=ED].RFF(760)"
 NIL)




(DEF-MM-CLASS
 |ExportClearanceInstructions_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportClearanceInstructions_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=ABR].RFF(760)"
 NIL)




(DEF-MM-CLASS
 |ExportReferenceNumber_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportReferenceNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=RF].RFF(550)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_DTM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_DTM.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=BN].DTM(560)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=BN].RFF(550)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=BM].RFF(200)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=CT].RFF(200)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=AAJ].RFF(200)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=OP].RFF(200)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].COM(630)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].COM(630)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=IC].COM(630)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].COM(630)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=IC].COM(630)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].COM(630)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].COM(630)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_CTA/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=IC].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |SellerScheduleContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerScheduleContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |PayerParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayerParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |PayerContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayerContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=IC].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerParty_NAD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerParty_NAD.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].NAD(580)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_CTA/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=NT].CTA(620)"
 NIL)




(DEF-MM-CLASS
 |TransportAdditionalInformation_FTX|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportAdditionalInformation_FTX.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=BLC](90)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> IFTMIN.SG2.TOD(170)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=AAR](90)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG1.LOC(140)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.TMD(950)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.TMD(1680)"
 NIL)




(DEF-MM-CLASS
 |MainCarriageTransport_TDT|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MainCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.TDT(480)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.EQD(1660)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=AET](1690)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=T](1690)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_DIM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_DIM.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.DIM(1700)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_FTX|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_FTX.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.FTX(1750)"
 NIL)




(DEF-MM-CLASS
 |Seal_SEL|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Seal_SEL.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.SEL(1710)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=12].LOC(520)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=7].LOC(520)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=1].LOC(520)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=9].LOC(520)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfReceipt_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfReceipt_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=88].LOC(520)"
 NIL)




(DEF-MM-CLASS
 |GrossWeight_MEA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=G](1690)"
 NIL)




(DEF-MM-CLASS
 |GoodsDescription_FTX|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsDescription_FTX.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=AAA](90)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_GID|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_GID.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.GID(910)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_FTX|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_FTX.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.FTX[FTX.4451=AAA](990)"
 NIL)




(DEF-MM-CLASS
 |ItemCountryOfOrigin_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCountryOfOrigin_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.LOC[LOC.3227=27](960)"
 NIL)




(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.LOC[LOC.3227=28](960)"
 NIL)




(DEF-MM-CLASS
 |ItemSerialNumber_GIN|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSerialNumber_GIN.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.GIN[GIN.7405=BN](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineNumber_GIN|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineNumber_GIN.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.GIN[GIN.7405=EE](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemVehicleNumber_GIN|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVehicleNumber_GIN.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.GIN[GIN.7405=VV](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.4347=12](980)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=VN](980)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=AA](980)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=AB](980)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=BL](980)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=BM](980)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=BQ](980)"
 NIL)




(DEF-MM-CLASS
 |ItemHTS_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHTS_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=HS](980)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=DR](980)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=EC](980)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=GB](980)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=MP](980)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_TMP|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_TMP.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.TMP(930)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_RNG|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_RNG.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.RNG(940)"
 NIL)




(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SGP|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSplitGoodsPlacement_SGP.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG29.SGP(1380)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_DGS|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_DGS.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.DGS(1520)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX/3|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX/3.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.FTX[FTX.4451=HAZ](1530)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX/2|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.FTX[FTX.4451=AAD](1530)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.FTX[FTX.4451=DCL](1530)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_CTA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_CTA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG33.CTA(1550)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_SGP|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_SGP.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG35.SGP(1610)"
 NIL)




(DEF-MM-CLASS
 |ItemGrossWeight_MEA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_MEA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=G].MEA(1070)"
 NIL)




(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=ABJ].MEA(1070)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitLength_DIM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitLength_DIM.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG21.DIM(1100)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :IFTMIN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> IFTMIN.BGM(20)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=IC].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CS].SG12[CTA.3139=IC].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |PayerParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayerParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |PayerParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayerParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |PayerParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayerParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |PayerParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayerParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=PR].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C058|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C058.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].NAD.C058(580:30)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=IC].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=UD].SG12[CTA.3139=IC].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CA].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C082|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].NAD.C082(580:20)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C080|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].NAD.C080(580:40)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C059|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].NAD.C059(580:50)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C819|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].NAD.C819(580:70)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].CTA.C056(620:20)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].COM.C076(630:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=OP].RFF.C506(200:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=AAJ].RFF.C506(200:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=CT].RFF.C506(200:10)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=BM].RFF.C506(200:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=BN].RFF.C506(550:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_DTM_C507|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=BN].DTM.C507(560:10)"
 NIL)


(DEF-MM-CLASS
 |ExportReferenceNumber_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportReferenceNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=RF].RFF.C506(550:10)"
 NIL)


(DEF-MM-CLASS
 |ExportClearanceInstructions_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportClearanceInstructions_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=ABR].RFF.C506(760:10)"
 NIL)


(DEF-MM-CLASS
 |ExportDeclaration_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportDeclaration_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=ED].RFF.C506(760:10)"
 NIL)


(DEF-MM-CLASS
 |ExportPermit_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportPermit_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=EP].RFF.C506(760:10)"
 NIL)


(DEF-MM-CLASS
 |ExportLicense_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportLicense_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG11[NAD.3035=SE].SG15[RFF.1153=EX].RFF.C506(760:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG3[RFF.1153=UCN].RFF.C506(200:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneeFileNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=UC].RFF.C506(550:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG10[RFF.1153=SRN].RFF.C506(550:10)"
 NIL)


(DEF-MM-CLASS
 |TransportAdditionalInformation_FTX_C107|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportAdditionalInformation_FTX_C107.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=BLC].C107(90:30)"
 NIL)


(DEF-MM-CLASS
 |TransportAdditionalInformation_FTX_C108|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportAdditionalInformation_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=BLC].C108(90:40)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> IFTMIN.SG2.TOD.C100(170:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=AAR].C108(90:40)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG1.LOC.C517(140:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnit_GDS_C703|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnit_GDS_C703.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.GDS.C703(1050:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219/2|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.TMD.C219(950:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.TMD.C219(1680:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C536|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C536.<br/> <strong>EDIpath:</strong> IFTMIN.TSR.C536(60:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C703|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C703.<br/> <strong>EDIpath:</strong> IFTMIN.TSR.C703(60:40)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C233|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C233.<br/> <strong>EDIpath:</strong> IFTMIN.TSR.C233(60:20)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.TDT.C040(480:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C222|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.TDT.C222(480:80)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.TDT.C220(480:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.EQD.C224(1660:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.EQD.C237(1660:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQN_C523|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQN_C523.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.EQN.C523(1670:10)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502/2|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=AET].C502(1690:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174/2|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=AET].C174(1690:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=T].C502(1690:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=T].C174(1690:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_DIM_C211|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.DIM.C211(1700:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C107|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C107.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.FTX.C107(1750:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C108|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.FTX.C108(1750:40)"
 NIL)


(DEF-MM-CLASS
 |Seal_SEL_C215|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Seal_SEL_C215.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.SEL.C215(1710:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=12].LOC.C517(520:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=12].LOC.C519(520:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=7].LOC.C517(520:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=7].LOC.C519(520:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=7].LOC.C553(520:40)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=1].LOC.C517(520:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=9].LOC.C517(520:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfReceipt_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.SG9[LOC.3227=88].LOC.C517(520:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=G].C502(1690:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMIN.SG37.MEA[MEA.6313=G].C174(1690:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsDescription_FTX_C108|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsDescription_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMIN.FTX[FTX.4451=AAA].C108(90:40)"
 NIL)


(DEF-MM-CLASS
 |Packaging_GID_C213|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_GID_C213.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.GID.C213(910:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_FTX_C108|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.FTX[FTX.4451=AAA].C108(990:40)"
 NIL)


(DEF-MM-CLASS
 |ItemCountryOfOrigin_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCountryOfOrigin_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.LOC[LOC.3227=27].C517(960:20)"
 NIL)


(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC_C517|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.LOC[LOC.3227=28].C517(960:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSerialNumber_GIN_C208|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSerialNumber_GIN_C208.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.GIN[GIN.7405=BN].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineNumber_GIN_C208|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineNumber_GIN_C208.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.GIN[GIN.7405=EE].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVehicleNumber_GIN_C208|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVehicleNumber_GIN_C208.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.GIN[GIN.7405=VV].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemShippingMarks_PCI_C210|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG23.PCI.C210(1160:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.4347=12].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=VN].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=AA].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=AB].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=BL].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=BM].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=BQ].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemHTS_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHTS_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=HS].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=DR].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=EC].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=GB].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PIA[PIA.7143=MP].C212(980:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_TMP_C239|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_TMP_C239.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.TMP.C239(930:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_RNG_C280|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_RNG_C280.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.RNG.C280(940:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_PCD_C501|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_PCD_C501.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.PCD.C501(1000:10)"
 NIL)


(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SGP_C237|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSplitGoodsPlacement_SGP_C237.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG29.SGP.C237(1380:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C205|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C205.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.DGS.C205(1520:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C234|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C234.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.DGS.C234(1520:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C223|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C223.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.DGS.C223(1520:40)"
 NIL)


(DEF-MM-CLASS
 NIL_DGS_C235
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_DGS_C235.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.DGS.C235(1520:90)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108/3|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108/3.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.FTX[FTX.4451=HAZ].C108(1530:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108/2|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108/2.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.FTX[FTX.4451=AAD].C108(1530:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.FTX[FTX.4451=DCL].C108(1530:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_CTA_C056|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG33.CTA.C056(1550:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_COM_C076|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_COM_C076.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG33.COM.C076(1560:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SGP_C237|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_SGP_C237.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG32.SG35.SGP.C237(1610:10)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C502|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=G].MEA.C502(1070:20)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C174|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=G].MEA.C174(1070:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=ABJ].MEA.C502(1070:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG20[MEA.6313=ABJ].MEA.C174(1070:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_DIM_C211|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.SG21.DIM.C211(1100:20)"
 NIL)


(DEF-MM-CLASS
 |ItemCarriageValue_MOA_C516|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCarriageValue_MOA_C516.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.MOA[MOA.5025=44].C516(970:10)"
 NIL)


(DEF-MM-CLASS
 |ItemCustomsValue_MOA_C516|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCustomsValue_MOA_C516.<br/> <strong>EDIpath:</strong> IFTMIN.SG18.MOA[MOA.5025=40].C516(970:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> IFTMIN.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> IFTMIN.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMIN.DTM.C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM_C507|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.DTM[DTM.2005=133].C507(490:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM_C507|
 :IFTMIN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMIN.SG8.DTM[DTM.2005=132].C507(490:10)"
 NIL)