;;; Created by MOSS tools at 2009-03-09 16:33:35.


(IN-PACKAGE :IFTMBC)


(DEF-MM-CLASS
 |IFTMBCcontainer|
 :IFTMBC
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemDangerousGoods_SG16|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 16 content of the conceptual object ItemDangerousGoods_SG16.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.SG16(670)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG15|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ItemDangerousGoods_SG15.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15(640)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_SG12|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object HandlingUnitLength_SG12.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG12(550)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG7|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object FreightForwarderContact_SG7.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=NT](300)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG7|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object FreightForwarderParty_SG7.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=IC](300)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG7/2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object ShipFromContact_SG7/2.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=NT](300)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG7|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object ShipFromContact_SG7.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=IC](300)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG7/2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object ShipToContact_SG7/2.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=NT](300)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG7|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object ShipToContact_SG7.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=IC](300)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_SG4|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object PlaceOfReceipt_SG4.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=88](210)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_SG4|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object PortOfLoading_SG4.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=9](210)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG4|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object PlaceOfDelivery_SG4.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=7](210)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_SG4|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object PortOfDischarge_SG4.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=12](210)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG18|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 18 content of the conceptual object TransportEquipment_SG18.<br/> <strong>EDIpath:</strong> IFTMBC.SG18(730)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG9|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object ItemDescription_SG9.<br/> <strong>EDIpath:</strong> IFTMBC.SG9(390)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG6|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object FreightForwarderParty_SG6.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW](270)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG6|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object CarrierParty_SG6.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=CA](270)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG6|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShipFromParty_SG6.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF](270)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG6|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShipToParty_SG6.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST](270)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_SG3|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object MainCarriageTransport_SG3.<br/> <strong>EDIpath:</strong> IFTMBC.SG3(170)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object OrderNumber_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=OP](130)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object DeliveryOrderNumber_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=AAJ](130)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ContractNumber_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=CT](130)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BookingNumber_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=BN](130)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UniqueConsignmentReference_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=UCN](130)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ConsigneeFileNumber_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=UC](130)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG2|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object TransportReference_SG2.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=SRN](130)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG1|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading_SG1.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=73](100)"
 NIL)


(DEF-MM-CLASS
 |LocationOfFreightPayment_SG1|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object LocationOfFreightPayment_SG1.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=57](100)"
 NIL)


(DEF-MM-CLASS
 |CountryOfDestination_SG1|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object CountryOfDestination_SG1.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=20](100)"
 NIL)


(DEF-MM-CLASS
 |CountryOfOrigin_SG1|
 :IFTMBC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object CountryOfOrigin_SG1.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=27](100)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ClosingDOSDate_DTM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ClosingDOSDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.DTM[DTM.2005=180](190)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDOSDate_DTM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDOSDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.DTM[DTM.2005=133](190)"
 NIL)




(DEF-MM-CLASS
 |DischargeDate_DTM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DischargeDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBC.DTM[DTM.2005=96](50)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBC.DTM[DTM.2005=137](50)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_COM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_COM.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.SG16.COM(690)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_PCD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_PCD.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.PCD(470)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQN|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQN.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.EQN(750)"
 NIL)




(DEF-MM-CLASS
 |Transport_TSR|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TSR.<br/> <strong>EDIpath:</strong> IFTMBC.TSR(60)"
 NIL)




(DEF-MM-CLASS
 |TransportReference_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=SRN].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=UC].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=UCN].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_DTM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_DTM.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=BN].DTM(150)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=BN].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=CT].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=AAJ].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=OP].RFF(140)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=IC].COM(320)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=IC].COM(320)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=IC].COM(320)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].NAD(280)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=IC].CTA(310)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=NT].CTA(310)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].NAD(280)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=IC].CTA(310)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=NT].CTA(310)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_NAD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=CA].NAD(280)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].NAD(280)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=IC].CTA(310)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=NT].CTA(310)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> IFTMBC.FTX(70)"
 NIL)




(DEF-MM-CLASS
 |CountryOfOrigin_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CountryOfOrigin_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=27].LOC(110)"
 NIL)




(DEF-MM-CLASS
 |CountryOfDestination_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=20].LOC(110)"
 NIL)




(DEF-MM-CLASS
 |LocationOfFreightPayment_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LocationOfFreightPayment_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=57].LOC(110)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=73].LOC(110)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD/2|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD/2.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.TMD(440)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.TMD(760)"
 NIL)




(DEF-MM-CLASS
 |MainCarriageTransport_TDT|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MainCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.TDT(180)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.EQD(740)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_DIM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_DIM.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.DIM(780)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_FTX|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_FTX.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.FTX(820)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=12].LOC(220)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=7].LOC(220)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=9].LOC(220)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfReceipt_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfReceipt_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=88].LOC(220)"
 NIL)




(DEF-MM-CLASS
 |GrossWeight_MEA|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.MEA(770)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_GID|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_GID.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.GID(400)"
 NIL)




(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.LOC(450)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_TMP|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_TMP.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.TMP(420)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_RNG|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_RNG.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.RNG(430)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_DGS|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_DGS.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.DGS(650)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.FTX(660)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_CTA|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_CTA.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.SG16.CTA(680)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitLength_DIM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitLength_DIM.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG12.DIM(560)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :IFTMBC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> IFTMBC.BGM(20)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].NAD.C082(280:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].NAD.C080(280:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].NAD.C059(280:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].NAD.C819(280:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=IC].CTA.C056(310:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=ST].SG7[CTA.3139=IC].COM.C076(320:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].NAD.C082(280:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].NAD.C080(280:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].NAD.C059(280:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].NAD.C819(280:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=IC].CTA.C056(310:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=SF].SG7[CTA.3139=IC].COM.C076(320:10)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C082|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=CA].NAD.C082(280:20)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C080|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=CA].NAD.C080(280:40)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C059|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=CA].NAD.C059(280:50)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C819|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=CA].NAD.C819(280:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].NAD.C082(280:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].NAD.C080(280:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].NAD.C059(280:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].NAD.C819(280:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=IC].CTA.C056(310:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBC.SG6[NAD.3035=FW].SG7[CTA.3139=IC].COM.C076(320:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=OP].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=AAJ].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=CT].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=BN].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_DTM_C507|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=BN].DTM.C507(150:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=UCN].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneeFileNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=UC].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBC.SG2[RFF.1153=SRN].RFF.C506(140:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBC.FTX.C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |CountryOfOrigin_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CountryOfOrigin_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=27].LOC.C517(110:20)"
 NIL)


(DEF-MM-CLASS
 |CountryOfDestination_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=20].LOC.C517(110:20)"
 NIL)


(DEF-MM-CLASS
 |LocationOfFreightPayment_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LocationOfFreightPayment_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=57].LOC.C517(110:20)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG1[LOC.3227=73].LOC.C517(110:20)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219/2|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219/2.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.TMD.C219(440:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.TMD.C219(760:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C536|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C536.<br/> <strong>EDIpath:</strong> IFTMBC.TSR.C536(60:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C703|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C703.<br/> <strong>EDIpath:</strong> IFTMBC.TSR.C703(60:40)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C233|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C233.<br/> <strong>EDIpath:</strong> IFTMBC.TSR.C233(60:20)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.TDT.C040(180:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C222|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.TDT.C222(180:80)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.TDT.C220(180:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.EQD.C224(740:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.EQD.C237(740:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQN_C523|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQN_C523.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.EQN.C523(750:10)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_DIM_C211|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.DIM.C211(780:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C107|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C107.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.FTX.C107(820:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C108|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.FTX.C108(820:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=12].LOC.C517(220:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=12].LOC.C519(220:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=7].LOC.C517(220:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=7].LOC.C519(220:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=7].LOC.C553(220:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=9].LOC.C517(220:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfReceipt_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.SG4[LOC.3227=88].LOC.C517(220:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.MEA.C502(770:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMBC.SG18.MEA.C174(770:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_GID_C213|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_GID_C213.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.GID.C213(400:20)"
 NIL)


(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC_C517|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.LOC.C517(450:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_TMP_C239|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_TMP_C239.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.TMP.C239(420:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_RNG_C280|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_RNG_C280.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.RNG.C280(430:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_PCD_C501|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_PCD_C501.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.PCD.C501(470:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C205|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C205.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.DGS.C205(650:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C234|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C234.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.DGS.C234(650:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C223|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C223.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.DGS.C223(650:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.FTX.C108(660:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_CTA_C056|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.SG16.CTA.C056(680:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_COM_C076|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG15.SG16.COM.C076(690:10)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_DIM_C211|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMBC.SG9.SG12.DIM.C211(560:20)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> IFTMBC.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> IFTMBC.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBC.DTM[DTM.2005=137].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |DischargeDate_DTM_C507|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DischargeDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBC.DTM[DTM.2005=96].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM_C507|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.DTM[DTM.2005=133].C507(190:10)"
 NIL)


(DEF-MM-CLASS
 |ClosingDOSDate_DTM_C507|
 :IFTMBC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ClosingDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBC.SG3.DTM[DTM.2005=180].C507(190:10)"
 NIL)