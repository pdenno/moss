;;; Created by MOSS tools at 2009-03-09 16:33:37.


(IN-PACKAGE :IFTMAN)


(DEF-MM-CLASS
 |IFTMANcontainer|
 :IFTMAN
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |TransportEquipment_SG38|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 38 content of the conceptual object TransportEquipment_SG38.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG38(1790)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG37|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 37 content of the conceptual object TransportEquipment_SG37.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG37(1750)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG33|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 33 content of the conceptual object ItemDangerousGoods_SG33.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG33(1500)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG31|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 31 content of the conceptual object ItemDangerousGoods_SG31.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG31(1440)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG30|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemDangerousGoods_SG30.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30(1410)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_SG29|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 29 content of the conceptual object ItemTransportCharges_SG29.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29(1320)"
 NIL)


(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SG27|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 27 content of the conceptual object ItemSplitGoodsPlacement_SG27.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG27(1270)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_SG23|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 23 content of the conceptual object ShippingMarks_SG23.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG23(1140)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_SG21|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 21 content of the conceptual object HandlingUnitLength_SG21.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG21(1080)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_SG20|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object GoodsVolume_SG20.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=ABJ](1050)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_SG20|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object ItemGrossWeight_SG20.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=G](1050)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_SG12/2|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object CustomsBrokerContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=NT](600)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_SG12|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object CustomsBrokerContact_SG12.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=IC](600)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG12|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object FreightForwarderContact_SG12.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=NT](600)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG12|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object FreightForwarderParty_SG12.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=IC](600)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG12|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object SellerSalesContact_SG12.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].SG12[CTA.3139=SR](600)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG12/2|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipFromContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=NT](600)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG12|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipFromContact_SG12.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=IC](600)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG15|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ShipToParty_SG15.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG15(740)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG12/2|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipToContact_SG12/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=NT](600)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG12|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object ShipToContact_SG12.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=IC](600)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_SG9|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PlaceOfReceipt_SG9.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=88](500)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_SG9|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PortOfLoading_SG9.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=9](500)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG9|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PlaceOfDelivery_SG9.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=7](500)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_SG9|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object PortOfDischarge_SG9.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=12](500)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG35|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 35 content of the conceptual object TransportEquipment_SG35.<br/> <strong>EDIpath:</strong> IFTMAN.SG35(1550)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG18|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 18 content of the conceptual object ItemDescription_SG18.<br/> <strong>EDIpath:</strong> IFTMAN.SG18(890)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_SG11|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object CustomsBrokerParty_SG11.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB](560)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG11|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object FreightForwarderParty_SG11.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW](560)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG11|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object CarrierParty_SG11.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CA](560)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG11|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object SellerParty_SG11.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE](560)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG11|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipFromParty_SG11.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF](560)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG11|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipToParty_SG11.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST](560)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_SG8|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object MainCarriageTransport_SG8.<br/> <strong>EDIpath:</strong> IFTMAN.SG8(460)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_SG7|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object TransportCharges_SG7.<br/> <strong>EDIpath:</strong> IFTMAN.SG7(360)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object OrderNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=OP](180)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object DeliveryOrderNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=AAJ](180)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ContractNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=CT](180)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BillOfLading_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BM](180)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BookingNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BN](180)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UniqueConsignmentReference_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=UCN](180)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ConsigneeFileNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=UC](180)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG3|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object TransportReference_SG3.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=SRN](180)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG2|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object DeliveryTerms_SG2.<br/> <strong>EDIpath:</strong> IFTMAN.SG2(150)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG1|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading_SG1.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=73](120)"
 NIL)


(DEF-MM-CLASS
 |LocationOfFreightPayment_SG1|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object LocationOfFreightPayment_SG1.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=57](120)"
 NIL)


(DEF-MM-CLASS
 |CountryOfDestination_SG1|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object CountryOfDestination_SG1.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=20](120)"
 NIL)


(DEF-MM-CLASS
 |CountryOfOrigin_SG1|
 :IFTMAN
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object CountryOfOrigin_SG1.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=27](120)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=132](50)"
 NIL)




(DEF-MM-CLASS
 |ActualDOSDate_DTM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ActualDOSDate_DTM.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=186](50)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDOSDate_DTM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDOSDate_DTM.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=133](50)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=137](50)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportCharges_QTY|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportCharges_QTY.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.QTY(1390)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportCharges_MOA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportCharges_MOA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.MOA(1380)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportCharges_PCD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportCharges_PCD.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.PCD(1370)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportCharges_PRI|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportCharges_PRI.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.PRI(1350)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportCharges_TCC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportCharges_TCC.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.TCC(1330)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_COM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_COM.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG31.COM(1460)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_PCD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_PCD.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PCD(990)"
 NIL)




(DEF-MM-CLASS
 |ShippingMarks_PCI|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShippingMarks_PCI.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG23.PCI(1150)"
 NIL)




(DEF-MM-CLASS
 |TotalCustomsValue_MOA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCustomsValue_MOA.<br/> <strong>EDIpath:</strong> IFTMAN.MOA[MOA.5025=40](80)"
 NIL)




(DEF-MM-CLASS
 |TotalCarriageValue_MOA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCarriageValue_MOA.<br/> <strong>EDIpath:</strong> IFTMAN.MOA[MOA.5025=44](80)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQN/2|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQN/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG38.EQN(1810)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQN|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQN.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.EQN(1570)"
 NIL)




(DEF-MM-CLASS
 |Transport_TSR|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TSR.<br/> <strong>EDIpath:</strong> IFTMAN.TSR(60)"
 NIL)




(DEF-MM-CLASS
 |TransportReference_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=SRN].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_QTY|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_QTY.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.QTY(450)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_MOA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_MOA.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.MOA(440)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_PCD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_PCD.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.PCD(430)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_PRI|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_PRI.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.PRI(410)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_TCC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_TCC.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.TCC(370)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=UC].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=UCN].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_DTM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_DTM.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BN].DTM(200)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BN].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BM].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=CT].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=AAJ].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=OP].RFF(190)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_COM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_COM.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].COM(620)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].COM(620)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].COM(620)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].COM(620)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].COM(620)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_RFF|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_RFF.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG15.RFF(750)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].NAD(570)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=NT].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].NAD(570)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=NT].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].NAD(570)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CA].NAD(570)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].NAD(570)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=NT].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerParty_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerParty_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].NAD(570)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_CTA/2|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=NT].CTA(610)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.LOC(380)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_FTX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_FTX.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.FTX(390)"
 NIL)




(DEF-MM-CLASS
 |TransportCharges_CUX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportCharges_CUX.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.CUX(400)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> IFTMAN.SG2.TOD(160)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> IFTMAN.FTX[FTX.4451=AAR](90)"
 NIL)




(DEF-MM-CLASS
 |CountryOfOrigin_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CountryOfOrigin_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=27].LOC(130)"
 NIL)




(DEF-MM-CLASS
 |CountryOfDestination_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=20].LOC(130)"
 NIL)




(DEF-MM-CLASS
 |LocationOfFreightPayment_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LocationOfFreightPayment_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=57].LOC(130)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=73].LOC(130)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD/2|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.TMD(940)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.TMD(1580)"
 NIL)




(DEF-MM-CLASS
 |MainCarriageTransport_TDT|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MainCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.TDT(470)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.EQD(1560)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA/2|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6316=G](1590)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6316=AAL](1590)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_DIM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_DIM.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.DIM(1600)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_FTX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_FTX.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.FTX(1650)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_NAD|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_NAD.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG37.NAD(1760)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQA.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG38.EQA(1800)"
 NIL)




(DEF-MM-CLASS
 |Seal_SEL|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Seal_SEL.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SEL(1610)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=12].LOC(510)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=7].LOC(510)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=9].LOC(510)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfReceipt_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfReceipt_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=88].LOC(510)"
 NIL)




(DEF-MM-CLASS
 |GrossWeight_MEA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6313=AAD](1590)"
 NIL)




(DEF-MM-CLASS
 |TotalInvoiceValue_CUX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalInvoiceValue_CUX.<br/> <strong>EDIpath:</strong> IFTMAN.CUX(70)"
 NIL)




(DEF-MM-CLASS
 |GoodsDescription_FTX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsDescription_FTX.<br/> <strong>EDIpath:</strong> IFTMAN.FTX[FTX.4451=AAA](90)"
 NIL)




(DEF-MM-CLASS
 |Packaging_MEA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_MEA.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6313=SQ](1590)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_GID|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_GID.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.GID(900)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_FTX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_FTX.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.FTX(980)"
 NIL)




(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.LOC(950)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.4347=12](970)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=VN](970)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=AA](970)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=AB](970)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=BL](970)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=BM](970)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=BQ](970)"
 NIL)




(DEF-MM-CLASS
 |ItemHTS_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHTS_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=HS](970)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=DR](970)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=EC](970)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=GB](970)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=MP](970)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_TMP|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_TMP.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.TMP(920)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_RNG|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_RNG.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.RNG(930)"
 NIL)




(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SGP|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSplitGoodsPlacement_SGP.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG27.SGP(1280)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_DGS|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_DGS.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.DGS(1420)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.FTX(1430)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_CTA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_CTA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG31.CTA(1450)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_SGP|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_SGP.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG33.SGP(1510)"
 NIL)




(DEF-MM-CLASS
 |ItemGrossWeight_MEA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_MEA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=G].MEA(1060)"
 NIL)




(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=ABJ].MEA(1060)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitLength_DIM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitLength_DIM.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG21.DIM(1090)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportCharges_LOC|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportCharges_LOC.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.LOC(1400)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :IFTMAN
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> IFTMAN.BGM(20)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].NAD.C082(570:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].NAD.C080(570:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].NAD.C059(570:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].NAD.C819(570:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG15.RFF.C506(750:10)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].CTA.C056(610:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=ST].SG12[CTA.3139=IC].COM.C076(620:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].NAD.C082(570:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].NAD.C080(570:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].NAD.C059(570:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].NAD.C819(570:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].CTA.C056(610:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SF].SG12[CTA.3139=IC].COM.C076(620:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].NAD.C082(570:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].NAD.C080(570:40)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].NAD.C059(570:50)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].NAD.C819(570:70)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].CTA.C056(610:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=SE].SG12[CTA.3139=SR].COM.C076(620:10)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CA].NAD.C082(570:20)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CA].NAD.C080(570:40)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CA].NAD.C059(570:50)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CA].NAD.C819(570:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].NAD.C082(570:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].NAD.C080(570:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].NAD.C059(570:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].NAD.C819(570:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].CTA.C056(610:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=FW].SG12[CTA.3139=IC].COM.C076(620:10)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].NAD.C082(570:20)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].NAD.C080(570:40)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].NAD.C059(570:50)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].NAD.C819(570:70)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_CTA_C056|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].CTA.C056(610:20)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_COM_C076|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMAN.SG11[NAD.3035=CB].SG12[CTA.3139=IC].COM.C076(620:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=OP].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=AAJ].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=CT].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BM].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BN].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_DTM_C507|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=BN].DTM.C507(200:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=UCN].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneeFileNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=UC].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_TCC_C200|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_TCC_C200.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.TCC.C200(370:10)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_TCC_C528|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_TCC_C528.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.TCC.C528(370:30)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.LOC.C517(380:20)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_FTX_C108|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.FTX.C108(390:40)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_CUX_C504|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_CUX_C504.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.CUX.C504(400:10)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_PRI_C509|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_PRI_C509.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.PRI.C509(410:10)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_PCD_C501|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_PCD_C501.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.PCD.C501(430:10)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_MOA_C516|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_MOA_C516.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.MOA.C516(440:10)"
 NIL)


(DEF-MM-CLASS
 |TransportCharges_QTY_C186|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportCharges_QTY_C186.<br/> <strong>EDIpath:</strong> IFTMAN.SG7.QTY.C186(450:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMAN.SG3[RFF.1153=SRN].RFF.C506(190:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> IFTMAN.SG2.TOD.C100(160:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMAN.FTX[FTX.4451=AAR].C108(90:40)"
 NIL)


(DEF-MM-CLASS
 |CountryOfOrigin_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CountryOfOrigin_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=27].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |CountryOfDestination_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=20].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |LocationOfFreightPayment_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LocationOfFreightPayment_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=57].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG1[LOC.3227=73].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219/2|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.TMD.C219(940:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.TMD.C219(1580:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C536|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C536.<br/> <strong>EDIpath:</strong> IFTMAN.TSR.C536(60:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C703|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C703.<br/> <strong>EDIpath:</strong> IFTMAN.TSR.C703(60:40)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C233|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C233.<br/> <strong>EDIpath:</strong> IFTMAN.TSR.C233(60:20)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.TDT.C040(470:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C222|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.TDT.C222(470:80)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.TDT.C220(470:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.EQD.C224(1560:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.EQD.C237(1560:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQN_C523/2|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQN_C523/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.EQN.C523(1570:10)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502/2|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6316=G].C502(1590:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174/2|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174/2.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6316=G].C174(1590:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6316=AAL].C502(1590:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6316=AAL].C174(1590:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_DIM_C211|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.DIM.C211(1600:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C107|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C107.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.FTX.C107(1650:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C108|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.FTX.C108(1650:40)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_NAD_C082|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG37.NAD.C082(1760:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_NAD_C080|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG37.NAD.C080(1760:40)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_NAD_C059|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG37.NAD.C059(1760:50)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_NAD_C819|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG37.NAD.C819(1760:70)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQA_C237|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQA_C237.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG38.EQA.C237(1800:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQN_C523|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQN_C523.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SG38.EQN.C523(1810:10)"
 NIL)


(DEF-MM-CLASS
 |Seal_SEL_C215|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Seal_SEL_C215.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.SEL.C215(1610:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=12].LOC.C517(510:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=12].LOC.C519(510:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=7].LOC.C517(510:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=7].LOC.C519(510:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=7].LOC.C553(510:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=9].LOC.C517(510:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfReceipt_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG8.SG9[LOC.3227=88].LOC.C517(510:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6313=AAD].C502(1590:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6313=AAD].C174(1590:30)"
 NIL)


(DEF-MM-CLASS
 |TotalCarriageValue_MOA_C516|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCarriageValue_MOA_C516.<br/> <strong>EDIpath:</strong> IFTMAN.MOA[MOA.5025=44].C516(80:10)"
 NIL)


(DEF-MM-CLASS
 |TotalCustomsValue_MOA_C516|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCustomsValue_MOA_C516.<br/> <strong>EDIpath:</strong> IFTMAN.MOA[MOA.5025=40].C516(80:10)"
 NIL)


(DEF-MM-CLASS
 |TotalInvoiceValue_CUX_C504|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalInvoiceValue_CUX_C504.<br/> <strong>EDIpath:</strong> IFTMAN.CUX.C504(70:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsDescription_FTX_C108|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsDescription_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMAN.FTX[FTX.4451=AAA].C108(90:40)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C210|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG23.PCI.C210(1150:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_MEA_C502|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6313=SQ].C502(1590:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_MEA_C174|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMAN.SG35.MEA[MEA.6313=SQ].C174(1590:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_GID_C213|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_GID_C213.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.GID.C213(900:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_FTX_C108|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.FTX.C108(980:40)"
 NIL)


(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.LOC.C517(950:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.4347=12].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=VN].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=AA].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=AB].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=BL].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=BM].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=BQ].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemHTS_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHTS_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=HS].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=DR].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=EC].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=GB].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PIA[PIA.7143=MP].C212(970:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_TMP_C239|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_TMP_C239.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.TMP.C239(920:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_RNG_C280|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_RNG_C280.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.RNG.C280(930:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_PCD_C501|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_PCD_C501.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.PCD.C501(990:10)"
 NIL)


(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SGP_C237|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSplitGoodsPlacement_SGP_C237.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG27.SGP.C237(1280:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C205|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C205.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.DGS.C205(1420:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C234|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C234.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.DGS.C234(1420:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C223|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C223.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.DGS.C223(1420:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.FTX.C108(1430:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_CTA_C056|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG31.CTA.C056(1450:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_COM_C076|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_COM_C076.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG31.COM.C076(1460:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SGP_C237|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_SGP_C237.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG30.SG33.SGP.C237(1510:10)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C502|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=G].MEA.C502(1060:20)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C174|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=G].MEA.C174(1060:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=ABJ].MEA.C502(1060:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG20[MEA.6313=ABJ].MEA.C174(1060:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_DIM_C211|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG21.DIM.C211(1090:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_TCC_C200|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_TCC_C200.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.TCC.C200(1330:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_TCC_C528|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_TCC_C528.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.TCC.C528(1330:30)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_PRI_C509|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_PRI_C509.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.PRI.C509(1350:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_PCD_C501|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_PCD_C501.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.PCD.C501(1370:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_MOA_C516|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_MOA_C516.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.MOA.C516(1380:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_QTY_C186|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_QTY_C186.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.QTY.C186(1390:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportCharges_LOC_C517|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportCharges_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMAN.SG18.SG29.LOC.C517(1400:20)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> IFTMAN.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> IFTMAN.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=137].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM_C507|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=133].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |ActualDOSDate_DTM_C507|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ActualDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=186].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM_C507|
 :IFTMAN
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMAN.DTM[DTM.2005=132].C507(50:10)"
 NIL)