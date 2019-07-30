;;; Created by MOSS tools at 2009-03-09 16:33:35.


(IN-PACKAGE :IFTMBF)


(DEF-MM-CLASS
 |IFTMBFcontainer|
 :IFTMBF
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemDangerousGoods_SG30|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemDangerousGoods_SG30.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG30(1210)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG28|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 28 content of the conceptual object ItemDangerousGoods_SG28.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG28(1150)"
 NIL)


(DEF-MM-CLASS
 NIL_SG27
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 27 content of the conceptual object NIL_SG27.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27(1120)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_SG19|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 19 content of the conceptual object HandlingUnitLength_SG19.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG19(880)"
 NIL)


(DEF-MM-CLASS
 |Transport_SG15|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object Transport_SG15.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG15(640)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG11|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object FreightForwarderContact_SG11.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=NT](490)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG11|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object FreightForwarderParty_SG11.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=IC](490)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG11/2|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object MaterialReleaseContact_SG11/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=NT](490)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG11|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object MaterialReleaseContact_SG11.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=IC](490)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG11|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object SellerSalesContact_SG11.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].SG11[CTA.3139=SR](490)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG11/2|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipFromContact_SG11/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=NT](490)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG11|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipFromContact_SG11.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=IC](490)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG11/2|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipToContact_SG11/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=NT](490)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG11|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ShipToContact_SG11.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=IC](490)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_SG8|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object PlaceOfReceipt_SG8.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=88](400)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_SG8|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object PortOfLoading_SG8.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=9](400)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG8|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object PlaceOfDelivery_SG8.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=7](400)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_SG8|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object PortOfDischarge_SG8.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=12](400)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG32|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 32 content of the conceptual object TransportEquipment_SG32.<br/> <strong>EDIpath:</strong> IFTMBF.SG32(1260)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG16|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 16 content of the conceptual object ItemDescription_SG16.<br/> <strong>EDIpath:</strong> IFTMBF.SG16(700)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG10|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object FreightForwarderParty_SG10.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW](460)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG10|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object CarrierParty_SG10.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=CA](460)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_SG10|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object MaterialReleaseParty_SG10.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI](460)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG10|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object SellerParty_SG10.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE](460)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG10|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ShipFromParty_SG10.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF](460)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG10|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object ShipToParty_SG10.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST](460)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_SG7|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object MainCarriageTransport_SG7.<br/> <strong>EDIpath:</strong> IFTMBF.SG7(360)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object OrderNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=OP](170)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object DeliveryOrderNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=AAJ](170)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ContractNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=CT](170)"
 NIL)


(DEF-MM-CLASS
 SID_SG3
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object SID_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=SI](170)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BookingNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=BN](170)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UniqueConsignmentReference_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=UCN](170)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ConsigneeFileNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=UC](170)"
 NIL)


(DEF-MM-CLASS
 |FreightForwardersShipmentRefrenceNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object FreightForwardersShipmentRefrenceNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=FF](170)"
 NIL)


(DEF-MM-CLASS
 |ConsigneesShipmentReferenceNumber_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ConsigneesShipmentReferenceNumber_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=AAO](170)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG3|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object TransportReference_SG3.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=SRN](170)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG1|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading_SG1.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=73](110)"
 NIL)


(DEF-MM-CLASS
 |LocationOfFreightPayment_SG1|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object LocationOfFreightPayment_SG1.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=57](110)"
 NIL)


(DEF-MM-CLASS
 |CountryOfDestination_SG1|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object CountryOfDestination_SG1.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=20](110)"
 NIL)


(DEF-MM-CLASS
 |CountryOfOrigin_SG1|
 :IFTMBF
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object CountryOfOrigin_SG1.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=27](110)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDOSDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.DTM[DTM.2005=133](380)"
 NIL)




(DEF-MM-CLASS
 |LatestDeliveryDate_DTM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LatestDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBF.DTM[DTM.2005=63](50)"
 NIL)




(DEF-MM-CLASS
 |DischargeDate_DTM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DischargeDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBF.DTM[DTM.2005=96](50)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.DTM[DTM.2005=17](380)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> IFTMBF.DTM[DTM.2005=137](50)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_COM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_COM.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG28.COM(1170)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_PCD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_PCD.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.PCD(800)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQN|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQN.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.EQN(1280)"
 NIL)




(DEF-MM-CLASS
 |Transport_TSR|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TSR.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG15.TSR(650)"
 NIL)




(DEF-MM-CLASS
 |TransportReference_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=SRN].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |ConsigneesShipmentReferenceNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneesShipmentReferenceNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=AAO].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |FreightForwardersShipmentRefrenceNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwardersShipmentRefrenceNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=FF].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=UC].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=UCN].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_DTM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_DTM.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=BN].DTM(190)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=BN].RFF(180)"
 NIL)




(DEF-MM-CLASS
 SID_RFF
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SID_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=SI].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=CT].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=AAJ].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=OP].RFF(180)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=IC].COM(510)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_COM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_COM.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=IC].COM(510)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].SG11[CTA.3139=SR].COM(510)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=IC].COM(510)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=IC].COM(510)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].NAD(470)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=IC].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=NT].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].NAD(470)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=IC].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=NT].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].NAD(470)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].SG11[CTA.3139=SR].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseParty_NAD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].NAD(470)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA/2|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=IC].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=NT].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_NAD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=CA].NAD(470)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].NAD(470)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=IC].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=NT].CTA(500)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> IFTMBF.FTX(80)"
 NIL)




(DEF-MM-CLASS
 |CountryOfOrigin_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CountryOfOrigin_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=27].LOC(120)"
 NIL)




(DEF-MM-CLASS
 |CountryOfDestination_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=20].LOC(120)"
 NIL)




(DEF-MM-CLASS
 |LocationOfFreightPayment_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LocationOfFreightPayment_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=57].LOC(120)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=73].LOC(120)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD/2|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.TMD(750)"
 NIL)




(DEF-MM-CLASS
 |Transport_TMD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Transport_TMD.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.TMD(1290)"
 NIL)




(DEF-MM-CLASS
 |MainCarriageTransport_TDT|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MainCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.TDT(370)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.EQD(1270)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_DIM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_DIM.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.DIM(1310)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_FTX|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_FTX.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.FTX(1350)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=12].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=7].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=9].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfReceipt_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfReceipt_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=88].LOC(410)"
 NIL)




(DEF-MM-CLASS
 |GrossWeight_MEA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.MEA[MEA.6313=AAD](1300)"
 NIL)




(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.MEA[MEA.6313=ABJ](1300)"
 NIL)




(DEF-MM-CLASS
 |GoodsDescription_FTX|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsDescription_FTX.<br/> <strong>EDIpath:</strong> IFTMBF.FTX[FTX.4451=AAA](80)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_GID|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_GID.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.GID(710)"
 NIL)




(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCountryOfDestination_LOC.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.LOC[LOC.3227=28](760)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_TMP|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_TMP.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.TMP(730)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportTemperature_RNG|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportTemperature_RNG.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.RNG(740)"
 NIL)




(DEF-MM-CLASS
 NIL_DGS
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NIL_DGS.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.DGS(1130)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.FTX(1140)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_CTA|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_CTA.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG28.CTA(1160)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_SGP|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_SGP.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG30.SGP(1220)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitLength_DIM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitLength_DIM.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG19.DIM(890)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :IFTMBF
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> IFTMBF.BGM(20)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].NAD.C082(470:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].NAD.C080(470:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].NAD.C059(470:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].NAD.C819(470:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=IC].CTA.C056(500:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=ST].SG11[CTA.3139=IC].COM.C076(510:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].NAD.C082(470:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].NAD.C080(470:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].NAD.C059(470:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].NAD.C819(470:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=IC].CTA.C056(500:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SF].SG11[CTA.3139=IC].COM.C076(510:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C082|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].NAD.C082(470:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C080|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].NAD.C080(470:40)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C059|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].NAD.C059(470:50)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C819|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].NAD.C819(470:70)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].SG11[CTA.3139=SR].CTA.C056(500:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=SE].SG11[CTA.3139=SR].COM.C076(510:10)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_CTA_C056|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=IC].CTA.C056(500:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_COM_C076|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=MI].SG11[CTA.3139=IC].COM.C076(510:10)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C082|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=CA].NAD.C082(470:20)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C080|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=CA].NAD.C080(470:40)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C059|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=CA].NAD.C059(470:50)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C819|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=CA].NAD.C819(470:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].NAD.C082(470:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].NAD.C080(470:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].NAD.C059(470:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].NAD.C819(470:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=IC].CTA.C056(500:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG11[CTA.3139=IC].COM.C076(510:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=OP].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=AAJ].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=CT].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 SID_RFF_C506
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SID_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=SI].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=BN].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_DTM_C507|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=BN].DTM.C507(190:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=UCN].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneeFileNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=UC].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |FreightForwardersShipmentRefrenceNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwardersShipmentRefrenceNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=FF].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneesShipmentReferenceNumber_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneesShipmentReferenceNumber_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=AAO].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> IFTMBF.SG3[RFF.1153=SRN].RFF.C506(180:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBF.FTX.C108(80:40)"
 NIL)


(DEF-MM-CLASS
 |CountryOfOrigin_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CountryOfOrigin_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=27].LOC.C517(120:20)"
 NIL)


(DEF-MM-CLASS
 |CountryOfDestination_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=20].LOC.C517(120:20)"
 NIL)


(DEF-MM-CLASS
 |LocationOfFreightPayment_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LocationOfFreightPayment_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=57].LOC.C517(120:20)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG1[LOC.3227=73].LOC.C517(120:20)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219/2|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219/2.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.TMD.C219(750:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TMD_C219|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TMD_C219.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.TMD.C219(1290:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C536|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C536.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG15.TSR.C536(650:10)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C537|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C537.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG15.TSR.C537(650:30)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C703|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C703.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG15.TSR.C703(650:40)"
 NIL)


(DEF-MM-CLASS
 |Transport_TSR_C233|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Transport_TSR_C233.<br/> <strong>EDIpath:</strong> IFTMBF.SG10[NAD.3035=FW].SG15.TSR.C233(650:20)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.TDT.C040(370:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C222|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.TDT.C222(370:80)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.TDT.C220(370:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.EQD.C224(1270:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.EQD.C237(1270:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQN_C523|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQN_C523.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.EQN.C523(1280:10)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_DIM_C211|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.DIM.C211(1310:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C107|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C107.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.FTX.C107(1350:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_FTX_C108|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.FTX.C108(1350:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=12].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=12].LOC.C519(410:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=7].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=7].LOC.C519(410:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=7].LOC.C553(410:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=9].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfReceipt_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.SG8[LOC.3227=88].LOC.C517(410:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.MEA[MEA.6313=AAD].C502(1300:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.MEA[MEA.6313=AAD].C174(1300:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.MEA[MEA.6313=ABJ].C502(1300:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> IFTMBF.SG32.MEA[MEA.6313=ABJ].C174(1300:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsDescription_FTX_C108|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsDescription_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBF.FTX[FTX.4451=AAA].C108(80:40)"
 NIL)


(DEF-MM-CLASS
 |Packaging_GID_C213|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_GID_C213.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.GID.C213(710:20)"
 NIL)


(DEF-MM-CLASS
 |ItemCountryOfDestination_LOC_C517|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCountryOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.LOC[LOC.3227=28].C517(760:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_TMP_C239|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_TMP_C239.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.TMP.C239(730:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_RNG_C280|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_RNG_C280.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.RNG.C280(740:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportTemperature_PCD_C501|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportTemperature_PCD_C501.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.PCD.C501(800:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C205|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C205.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.DGS.C205(1130:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C234|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C234.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.DGS.C234(1130:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C223|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C223.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.DGS.C223(1130:40)"
 NIL)


(DEF-MM-CLASS
 NIL_DGS_C235
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_DGS_C235.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.DGS.C235(1130:90)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.FTX.C108(1140:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_CTA_C056|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_CTA_C056.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG28.CTA.C056(1160:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_COM_C076|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_COM_C076.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG28.COM.C076(1170:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SGP_C237|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_SGP_C237.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG27.SG30.SGP.C237(1220:10)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_DIM_C211|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_DIM_C211.<br/> <strong>EDIpath:</strong> IFTMBF.SG16.SG19.DIM.C211(890:20)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> IFTMBF.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> IFTMBF.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBF.DTM[DTM.2005=137].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM_C507|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.DTM[DTM.2005=17].C507(380:10)"
 NIL)


(DEF-MM-CLASS
 |DischargeDate_DTM_C507|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DischargeDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBF.DTM[DTM.2005=96].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |LatestDeliveryDate_DTM_C507|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LatestDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBF.DTM[DTM.2005=63].C507(50:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM_C507|
 :IFTMBF
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> IFTMBF.SG7.DTM[DTM.2005=133].C507(380:10)"
 NIL)