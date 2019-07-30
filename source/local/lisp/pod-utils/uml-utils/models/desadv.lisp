;;; Created by MOSS tools at 2009-03-09 16:33:32.


(IN-PACKAGE :DESADV)


(DEF-MM-CLASS
 |DESADVcontainer|
 :DESADV
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemShippingMarks_SG22|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 22 content of the conceptual object ItemShippingMarks_SG22.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG22(1000)"
 NIL)


(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SG21|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 21 content of the conceptual object ItemSplitGoodsPlacement_SG21.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG21(970)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfPick-up_SG20|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object ItemPlaceOfPick-up_SG20.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=117](920)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDestination_SG20|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object ItemPlaceOfDestination_SG20.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=7](920)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDischarge_SG20|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object ItemPlaceOfDischarge_SG20.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=11](920)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG19|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 19 content of the conceptual object ItemDangerousGoods_SG19.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19(880)"
 NIL)


(DEF-MM-CLASS
 |ItemDeliveryScheduleNumber_SG18|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 18 content of the conceptual object ItemDeliveryScheduleNumber_SG18.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN](830)"
 NIL)


(DEF-MM-CLASS
 |DeliveryNoteReference_SG18|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 18 content of the conceptual object DeliveryNoteReference_SG18.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=DQ](830)"
 NIL)


(DEF-MM-CLASS
 |ItemSetID_SG15|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 15 content of the conceptual object ItemSetID_SG15.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.SG13.SG15(570)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_SG13|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 13 content of the conceptual object ShippingMarks_SG13.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].SG13(500)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG17|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 17 content of the conceptual object ItemDescription_SG17.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17(650)"
 NIL)


(DEF-MM-CLASS
 |Packaging_SG11|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object Packaging_SG11.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35](430)"
 NIL)


(DEF-MM-CLASS
 |PackagingAids_SG11|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object PackagingAids_SG11.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=37](430)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object FreightForwarderContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object FreightForwarderParty_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ManufacturerContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |NotifyBuyer_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object NotifyBuyer_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object BuyerDeliveryContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=DL](170)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object BuyerContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=AHP](140)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordSSNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=ARR](140)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ](140)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyVATNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyVATNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=VA](140)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG4/2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object UltimateConsigneeContact_SG4/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object UltimateConsigneeContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeIRSNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeIRSNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=AHP](140)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeSSNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeSSNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=ARR](140)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeCBPNumber_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeCBPNumber_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=ADZ](140)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG4/2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object MaterialReleaseContact_SG4/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object MaterialReleaseContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object SellerSalesContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG4[CTA.3139=SR](170)"
 NIL)


(DEF-MM-CLASS
 |ExportDeclaration_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportDeclaration_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=ED](140)"
 NIL)


(DEF-MM-CLASS
 |ExportPermit_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportPermit_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=EP](140)"
 NIL)


(DEF-MM-CLASS
 |ExportLicense_SG3|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportLicense_SG3.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=EX](140)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_SG4/2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ConsolidatorContact_SG4/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ConsolidatorContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG4/2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ShipFromContact_SG4/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ShipFromContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG4/2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ShipToContact_SG4/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=NT](170)"
 NIL)


(DEF-MM-CLASS
 |ExpeditorContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ExpeditorContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=EX](170)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG4|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ShipToContact_SG4.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=IC](170)"
 NIL)


(DEF-MM-CLASS
 |Item_SG10|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object Item_SG10.<br/> <strong>EDIpath:</strong> DESADV.SG10(390)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG8|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object TransportEquipment_SG8.<br/> <strong>EDIpath:</strong> DESADV.SG8(310)"
 NIL)


(DEF-MM-CLASS
 |On-CarriageTransport_SG6|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object On-CarriageTransport_SG6.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=30](240)"
 NIL)


(DEF-MM-CLASS
 |Pre-CarriageTransport_SG6|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object Pre-CarriageTransport_SG6.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=10](240)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_SG6|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object OceanCarriageTransport_SG6.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20](240)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG5|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object DeliveryTerms_SG5.<br/> <strong>EDIpath:</strong> DESADV.SG5(200)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PlaceOfDelivery_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL](110)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object FreightForwarderParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW](110)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object CarrierParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CA](110)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF](110)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY](110)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD](110)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object MaterialReleaseParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI](110)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object SellerParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE](110)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ConsolidatorParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS](110)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF](110)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty_SG2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST](110)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object OrderNumber_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=OP](80)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DeliveryOrderNumber_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAJ](80)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ContractNumber_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=CT](80)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BM](80)"
 NIL)


(DEF-MM-CLASS
 |HouseBill_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object HouseBill_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BH](80)"
 NIL)


(DEF-MM-CLASS
 |MasterBill_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object MasterBill_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=MB](80)"
 NIL)


(DEF-MM-CLASS
 |HouseWaybill_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object HouseWaybill_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=HWB](80)"
 NIL)


(DEF-MM-CLASS
 SID_SG1
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object SID_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SI](80)"
 NIL)


(DEF-MM-CLASS
 |DespatchNote_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DespatchNote_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAU](80)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BookingNumber_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN](80)"
 NIL)


(DEF-MM-CLASS
 |ExportReferenceNumber_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ExportReferenceNumber_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=RF](80)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object UniqueConsignmentReference_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UCN](80)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ConsigneeFileNumber_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UC](80)"
 NIL)


(DEF-MM-CLASS
 |PackingList_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object PackingList_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=PK](80)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object FiscalNote_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ARG](80)"
 NIL)


(DEF-MM-CLASS
 |InternalAccount_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object InternalAccount_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ADE](80)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG1|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object TransportReference_SG1.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SRN](80)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |EstimatedArrivalDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedArrivalDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=132](30)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=17](30)"
 NIL)




(DEF-MM-CLASS
 |MessageCalculationDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageCalculationDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=257](30)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=137](30)"
 NIL)




(DEF-MM-CLASS
 |DeliveryNoteReference_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryNoteReference_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=DQ].RFF(840)"
 NIL)




(DEF-MM-CLASS
 |ReferenceDates_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ReferenceDates_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN].DTM(870)"
 NIL)




(DEF-MM-CLASS
 |FlexibleQuantity_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FlexibleQuantity_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=1](700)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantity_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantity_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=3](700)"
 NIL)




(DEF-MM-CLASS
 |QuantityStackable_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object QuantityStackable_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].QTY(460)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityPerPackage_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=52](700)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityShortShipped_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityShortShipped_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=119](700)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityDespatched_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=12](700)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=113](700)"
 NIL)




(DEF-MM-CLASS
 |ItemExpectedDeliveryDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemExpectedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=191](750)"
 NIL)




(DEF-MM-CLASS
 |ItemDeliveryScheduleNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDeliveryScheduleNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN].RFF(840)"
 NIL)




(DEF-MM-CLASS
 |ItemExpirationDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemExpirationDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=36](750)"
 NIL)




(DEF-MM-CLASS
 |ItemProductionDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductionDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=94](750)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_IMD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_IMD.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.IMD(680)"
 NIL)




(DEF-MM-CLASS
 |ActualShipDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ActualShipDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=11](30)"
 NIL)




(DEF-MM-CLASS
 |RequestedDeliveryDate_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object RequestedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=2](30)"
 NIL)




(DEF-MM-CLASS
 |Packaging_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].SG13.RFF(520)"
 NIL)




(DEF-MM-CLASS
 |GoodsFreight_MOA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsFreight_MOA.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=64](60)"
 NIL)




(DEF-MM-CLASS
 |GoodsDeductions_MOA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsDeductions_MOA.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=46](60)"
 NIL)




(DEF-MM-CLASS
 |GoodsPackingCost_MOA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsPackingCost_MOA.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=107](60)"
 NIL)




(DEF-MM-CLASS
 |TotalCustomsValue_MOA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCustomsValue_MOA.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=40](60)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_PCD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_PCD.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20].PCD(260)"
 NIL)




(DEF-MM-CLASS
 |TransportReference_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SRN].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |InternalAccount_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InternalAccount_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ADE].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |FiscalNote_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FiscalNote_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ARG].DTM(100)"
 NIL)




(DEF-MM-CLASS
 |FiscalNote_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FiscalNote_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ARG].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |PackingList_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackingList_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=PK].DTM(100)"
 NIL)




(DEF-MM-CLASS
 |PackingList_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackingList_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=PK].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UC].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UCN].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |ExportLicense_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportLicense_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=EX].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |ExportPermit_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportPermit_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=EP].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |ExportDeclaration_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportDeclaration_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=ED].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |ExportReferenceNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportReferenceNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=RF].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN].DTM(100)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |DespatchNote_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DespatchNote_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAU].DTM(100)"
 NIL)




(DEF-MM-CLASS
 |DespatchNote_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DespatchNote_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAU].RFF(90)"
 NIL)




(DEF-MM-CLASS
 SID_RFF
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SID_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SI].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |HouseWaybill_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HouseWaybill_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=HWB].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |MasterBill_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MasterBill_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=MB].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |HouseBill_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HouseBill_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BH].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BM].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=CT].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAJ].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=OP].RFF(90)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=DL].COM(190)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyVATNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyVATNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=VA].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordSSNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=ARR].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=AHP].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeCBPNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeCBPNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=ADZ].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeSSNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeSSNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=ARR].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeIRSNumber_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeIRSNumber_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=AHP].RFF(150)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG4[CTA.3139=SR].COM(190)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |ExpeditorContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExpeditorContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=EX].COM(190)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=IC].COM(190)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ExpeditorContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExpeditorContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=EX].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_CTA/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_CTA/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG4[CTA.3139=SR].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA/2.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |BuyerParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=DL].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |NotifyBuyer_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NotifyBuyer_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CA].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=IC].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=NT].CTA(180)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> DESADV.SG5.TOD(210)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> DESADV.SG5.FTX[FTX.4451=AAR](230)"
 NIL)




(DEF-MM-CLASS
 |OceanCarriageTransport_TDT|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OceanCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20].TDT(250)"
 NIL)




(DEF-MM-CLASS
 |Pre-CarriageTransport_TDT|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Pre-CarriageTransport_TDT.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=10].TDT(250)"
 NIL)




(DEF-MM-CLASS
 |On-CarriageTransport_TDT|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object On-CarriageTransport_TDT.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=30].TDT(250)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> DESADV.SG8.EQD(320)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA/5|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA/5.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=LN](330)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA/4|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA/4.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=WD](330)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA/3|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA/3.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=HT](330)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA/2.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=G](330)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=AAL](330)"
 NIL)




(DEF-MM-CLASS
 |Seal_SEL|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Seal_SEL.<br/> <strong>EDIpath:</strong> DESADV.SG8.SEL(340)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].NAD(120)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=12](130)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=7](130)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=1](130)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=9](130)"
 NIL)




(DEF-MM-CLASS
 |GrossWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAD](50)"
 NIL)




(DEF-MM-CLASS
 |GoodsNetWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsNetWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAL](50)"
 NIL)




(DEF-MM-CLASS
 |GoodsLoadingMeters_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsLoadingMeters_MEA.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=LMT](50)"
 NIL)




(DEF-MM-CLASS
 |Item_CPS|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_CPS.<br/> <strong>EDIpath:</strong> DESADV.SG10.CPS(400)"
 NIL)




(DEF-MM-CLASS
 |ShippingMarks_PCI|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShippingMarks_PCI.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].SG13.PCI(510)"
 NIL)




(DEF-MM-CLASS
 |Packaging_PAC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].PAC(440)"
 NIL)




(DEF-MM-CLASS
 |PackagingAids_PAC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackagingAids_PAC.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=37].PAC(440)"
 NIL)




(DEF-MM-CLASS
 |MessageMaterialFlowType_ALI|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageMaterialFlowType_ALI.<br/> <strong>EDIpath:</strong> DESADV.ALI(40)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_LIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_LIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.LIN(660)"
 NIL)




(DEF-MM-CLASS
 |ItemManufacturer_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemManufacturer_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=MF](760)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialConditions_ALI|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialConditions_ALI.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.ALI(710)"
 NIL)




(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContainerStuffingLocation_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=DEJ](760)"
 NIL)




(DEF-MM-CLASS
 |ItemSerialNumber_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSerialNumber_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=BN](720)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineNumber_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineNumber_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=EE](720)"
 NIL)




(DEF-MM-CLASS
 |ItemVehicleNumber_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVehicleNumber_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=VV](720)"
 NIL)




(DEF-MM-CLASS
 |ItemKanban_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemKanban_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=AL](720)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersPackage_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersPackage_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=BU](720)"
 NIL)




(DEF-MM-CLASS
 |ItemLabelNumber_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemLabelNumber_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=ML](720)"
 NIL)




(DEF-MM-CLASS
 |ItemShippingMarks_PCI|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemShippingMarks_PCI.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG22.PCI(1010)"
 NIL)




(DEF-MM-CLASS
 |ItemPlaceOfDischarge_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPlaceOfDischarge_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=11].LOC(930)"
 NIL)




(DEF-MM-CLASS
 |ItemPlaceOfDestination_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPlaceOfDestination_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=7].LOC(930)"
 NIL)




(DEF-MM-CLASS
 |ItemPlaceOfPick-up_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPlaceOfPick-up_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=117].LOC(930)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.4347=12](670)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=VN](670)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=AA](670)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=AB](670)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=BL](670)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=BM](670)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=BQ](670)"
 NIL)




(DEF-MM-CLASS
 |ItemHTS_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHTS_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=HS](670)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=DR](670)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=EC](670)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=GB](670)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=MP](670)"
 NIL)




(DEF-MM-CLASS
 |ItemContactInformation_CTA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemContactInformation_CTA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN].CTA(860)"
 NIL)




(DEF-MM-CLASS
 |ItemSetID_GIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSetID_GIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.SG13.SG15.GIN(580)"
 NIL)




(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SGP|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSplitGoodsPlacement_SGP.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG21.SGP(980)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_DGS|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_DGS.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.DGS(890)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX/2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX/2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.FTX[FTX.4451=HAZ](910)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_FTX|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_FTX.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.FTX[FTX.4451=DCL](910)"
 NIL)




(DEF-MM-CLASS
 |ItemGrossWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=G](690)"
 NIL)




(DEF-MM-CLASS
 |ItemNetWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemNetWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAL](690)"
 NIL)




(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=ABJ](450)"
 NIL)




(DEF-MM-CLASS
 |GoodsGrossWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsGrossWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=G](450)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitLength_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitLength_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=LN](450)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitWidth_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitWidth_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=WD](450)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitHeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitHeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=HT](450)"
 NIL)




(DEF-MM-CLASS
 |DeliveryInstructions_FTX|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryInstructions_FTX.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.FTX(800)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> DESADV.BGM(20)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |ExpeditorContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExpeditorContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=EX].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |ExpeditorContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExpeditorContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].SG4[CTA.3139=EX].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CS].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG4[CTA.3139=SR].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG4[CTA.3139=SR].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C058|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C058.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].NAD.C058(120:30)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MI].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeIRSNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeIRSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=AHP].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeSSNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeSSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=ARR].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeCBPNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG3[RFF.1153=ADZ].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=AHP].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordSSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=ARR].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyVATNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyVATNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG3[RFF.1153=VA].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=DL].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].SG4[CTA.3139=DL].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CA].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CA].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CA].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CA].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].NAD.C059(120:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].NAD.C819(120:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=IC].CTA.C056(180:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=FW].SG4[CTA.3139=IC].COM.C076(190:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=OP].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAJ].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=CT].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BM].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |HouseBill_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HouseBill_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BH].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |MasterBill_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MasterBill_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=MB].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |HouseWaybill_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HouseWaybill_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=HWB].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 SID_RFF_C506
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SID_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SI].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |DespatchNote_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DespatchNote_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAU].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |DespatchNote_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DespatchNote_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=AAU].DTM.C507(100:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN].DTM.C507(100:10)"
 NIL)


(DEF-MM-CLASS
 |ExportReferenceNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportReferenceNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=RF].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |ExportDeclaration_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportDeclaration_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=ED].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |ExportPermit_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportPermit_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=EP].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |ExportLicense_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportLicense_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SE].SG3[RFF.1153=EX].RFF.C506(150:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UCN].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneeFileNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UC].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |PackingList_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackingList_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=PK].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |PackingList_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackingList_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=PK].DTM.C507(100:10)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FiscalNote_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ARG].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FiscalNote_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ARG].DTM.C507(100:10)"
 NIL)


(DEF-MM-CLASS
 |InternalAccount_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InternalAccount_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ADE].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SRN].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> DESADV.SG5.TOD.C100(210:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> DESADV.SG5.FTX[FTX.4451=AAR].C108(230:40)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20].TDT.C040(250:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20].TDT.C220(250:30)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C222|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20].TDT.C222(250:80)"
 NIL)


(DEF-MM-CLASS
 |Pre-CarriageTransport_TDT_C040|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Pre-CarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=10].TDT.C040(250:50)"
 NIL)


(DEF-MM-CLASS
 |Pre-CarriageTransport_TDT_C220|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Pre-CarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=10].TDT.C220(250:30)"
 NIL)


(DEF-MM-CLASS
 |On-CarriageTransport_TDT_C040|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object On-CarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=30].TDT.C040(250:50)"
 NIL)


(DEF-MM-CLASS
 |On-CarriageTransport_TDT_C220|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object On-CarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=30].TDT.C220(250:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> DESADV.SG8.EQD.C237(320:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> DESADV.SG8.EQD.C224(320:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502/5|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502/5.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=LN].C502(330:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174/5|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174/5.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=LN].C174(330:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502/4|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502/4.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=WD].C502(330:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174/4|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174/4.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=WD].C174(330:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502/3|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502/3.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=HT].C502(330:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174/3|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174/3.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=HT].C174(330:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502/2|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502/2.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=G].C502(330:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174/2|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174/2.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=G].C174(330:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=AAL].C502(330:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG8.MEA[MEA.6313=AAL].C174(330:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_PCD_C501|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_PCD_C501.<br/> <strong>EDIpath:</strong> DESADV.SG6[TDT.8051=20].PCD.C501(260:10)"
 NIL)


(DEF-MM-CLASS
 |Seal_SEL_C215|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Seal_SEL_C215.<br/> <strong>EDIpath:</strong> DESADV.SG8.SEL.C215(340:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=12].C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=12].C519(130:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=7].C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=7].C519(130:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=7].C553(130:40)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=1].C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=9].C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C519|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C519.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=9].C519(130:30)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C553|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C553.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL].LOC[LOC.3227=9].C553(130:40)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAD].C502(50:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAD].C174(50:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsNetWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAL].C502(50:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsNetWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAL].C174(50:30)"
 NIL)


(DEF-MM-CLASS
 |TotalCustomsValue_MOA_C516|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCustomsValue_MOA_C516.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=40].C516(60:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsLoadingMeters_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsLoadingMeters_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=LMT].C174(50:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsPackingCost_MOA_C516|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsPackingCost_MOA_C516.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=107].C516(60:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsDeductions_MOA_C516|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsDeductions_MOA_C516.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=46].C516(60:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsFreight_MOA_C516|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsFreight_MOA_C516.<br/> <strong>EDIpath:</strong> DESADV.MOA[MOA.5025=64].C516(60:10)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C210|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].SG13.PCI.C210(510:20)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C827|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C827.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].SG13.PCI.C827(510:40)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C531|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C531.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].PAC.C531(440:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C202|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C202.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].PAC.C202(440:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C402|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C402.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].PAC.C402(440:40)"
 NIL)


(DEF-MM-CLASS
 |PackagingAids_PAC_C531|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackagingAids_PAC_C531.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=37].PAC.C531(440:20)"
 NIL)


(DEF-MM-CLASS
 |PackagingAids_PAC_C202|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackagingAids_PAC_C202.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=37].PAC.C202(440:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].SG13.RFF.C506(520:10)"
 NIL)


(DEF-MM-CLASS
 |RequestedDeliveryDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object RequestedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=2].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |ActualShipDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ActualShipDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=11].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_LIN_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_LIN_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.LIN.C212(660:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_IMD_C273|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_IMD_C273.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.IMD.C273(680:30)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=MF].C082(760:20)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=MF].C080(760:40)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=MF].C059(760:50)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C819|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C819.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=MF].C819(760:70)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=DEJ].C082(760:20)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C059|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C059.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.NAD[NAD.3035=DEJ].C059(760:50)"
 NIL)


(DEF-MM-CLASS
 |ItemSerialNumber_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSerialNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=BN].C208(720:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineNumber_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=EE].C208(720:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVehicleNumber_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVehicleNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=VV].C208(720:20)"
 NIL)


(DEF-MM-CLASS
 |ItemKanban_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemKanban_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=AL].C208(720:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersPackage_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersPackage_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=BU].C208(720:20)"
 NIL)


(DEF-MM-CLASS
 |ItemLabelNumber_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemLabelNumber_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.GIN[GIN.7405=ML].C208(720:20)"
 NIL)


(DEF-MM-CLASS
 |ItemShippingMarks_PCI_C210|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG22.PCI.C210(1010:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDischarge_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=11].LOC.C517(930:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDischarge_LOC_C519|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=11].LOC.C519(930:30)"
 NIL)


(DEF-MM-CLASS
 NIL_LOC_C553/3
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_LOC_C553/3.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=11].LOC.C553(930:40)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfDestination_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfDestination_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=7].LOC.C517(930:20)"
 NIL)


(DEF-MM-CLASS
 NIL_LOC_C519/2
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_LOC_C519/2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=7].LOC.C519(930:30)"
 NIL)


(DEF-MM-CLASS
 NIL_LOC_C553/2
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_LOC_C553/2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=7].LOC.C553(930:40)"
 NIL)


(DEF-MM-CLASS
 |ItemPlaceOfPick-up_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPlaceOfPick-up_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=117].LOC.C517(930:20)"
 NIL)


(DEF-MM-CLASS
 NIL_LOC_C519
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_LOC_C519.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=117].LOC.C519(930:30)"
 NIL)


(DEF-MM-CLASS
 NIL_LOC_C553
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NIL_LOC_C553.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG20[LOC.3227=117].LOC.C553(930:40)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.4347=12].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=VN].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=AA].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=AB].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=BL].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=BM].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=BQ].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemHTS_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHTS_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=HS].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=DR].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=EC].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=GB].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.PIA[PIA.7143=MP].C212(670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductionDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductionDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=94].C507(750:10)"
 NIL)


(DEF-MM-CLASS
 |ItemExpirationDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemExpirationDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=36].C507(750:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDeliveryScheduleNumber_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDeliveryScheduleNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN].RFF.C506(840:10)"
 NIL)


(DEF-MM-CLASS
 |ItemContactInformation_CTA_C056|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemContactInformation_CTA_C056.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN].CTA.C056(860:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSetID_GIN_C208|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSetID_GIN_C208.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.SG13.SG15.GIN.C208(580:20)"
 NIL)


(DEF-MM-CLASS
 |ItemExpectedDeliveryDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemExpectedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=191].C507(750:10)"
 NIL)


(DEF-MM-CLASS
 |ItemSplitGoodsPlacement_SGP_C237|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSplitGoodsPlacement_SGP_C237.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG21.SGP.C237(980:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C205|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C205.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.DGS.C205(890:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C234|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C234.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.DGS.C234(890:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C223|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C223.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.DGS.C223(890:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108/2|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108/2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.FTX[FTX.4451=HAZ].C108(910:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_FTX_C108|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_FTX_C108.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG19.FTX[FTX.4451=DCL].C108(910:40)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=G].C502(690:20)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=G].C174(690:30)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAL].C502(690:20)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAL].C174(690:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=ABJ].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=ABJ].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsGrossWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=G].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsGrossWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=G].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitLength_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=LN].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitLength_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=LN].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitWidth_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitWidth_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=WD].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitWidth_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitWidth_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=WD].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=HT].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].MEA[MEA.6313=HT].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=113].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityDespatched_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=12].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityShortShipped_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityShortShipped_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=119].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityPerPackage_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=52].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |QuantityStackable_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object QuantityStackable_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11[PAC.7233=35].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantity_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantity_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=3].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |FlexibleQuantity_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FlexibleQuantity_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=1].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |ReferenceDates_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ReferenceDates_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=AAN].DTM.C507(870:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryNoteReference_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryNoteReference_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.SG18[RFF.1153=DQ].RFF.C506(840:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryInstructions_FTX_C108|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryInstructions_FTX_C108.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.FTX.C108(800:40)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> DESADV.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> DESADV.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=137].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |MessageCalculationDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageCalculationDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=257].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=17].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedArrivalDate_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedArrivalDate_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM[DTM.2005=132].C507(30:10)"
 NIL)