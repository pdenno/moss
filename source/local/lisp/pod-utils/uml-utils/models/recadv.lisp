;;; Created by MOSS tools at 2009-03-09 16:33:38.


(IN-PACKAGE :RECADV)


(DEF-MM-CLASS
 |RECADVcontainer|
 :RECADV
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemShippingMarks_SG34|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 34 content of the conceptual object ItemShippingMarks_SG34.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG34(1120)"
 NIL)


(DEF-MM-CLASS
 |OrderReference_SG33|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 33 content of the conceptual object OrderReference_SG33.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=ON](1060)"
 NIL)


(DEF-MM-CLASS
 |ImportLicense_SG33|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 33 content of the conceptual object ImportLicense_SG33.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=ILI](1060)"
 NIL)


(DEF-MM-CLASS
 |DeliveryNoteReference_SG33|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 33 content of the conceptual object DeliveryNoteReference_SG33.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=DQ](1060)"
 NIL)


(DEF-MM-CLASS
 |LineItemQuantityDiscrepancy_SG28|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 28 content of the conceptual object LineItemQuantityDiscrepancy_SG28.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG28(930)"
 NIL)


(DEF-MM-CLASS
 |ItemKanban_SG23|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 23 content of the conceptual object ItemKanban_SG23.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20.SG21.SG23(720)"
 NIL)


(DEF-MM-CLASS
 |PackageQuantityDiscrepancy_SG22|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 22 content of the conceptual object PackageQuantityDiscrepancy_SG22.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.SG22(690)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_SG21|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 21 content of the conceptual object ShippingMarks_SG21.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21(660)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG25|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 25 content of the conceptual object ItemDescription_SG25.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25(770)"
 NIL)


(DEF-MM-CLASS
 |PackagingAids_SG20|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object PackagingAids_SG20.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=37](630)"
 NIL)


(DEF-MM-CLASS
 |Packaging_SG20|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 20 content of the conceptual object Packaging_SG20.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35](630)"
 NIL)


(DEF-MM-CLASS
 |Seal_SG13|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 13 content of the conceptual object Seal_SG13.<br/> <strong>EDIpath:</strong> RECADV.SG11.SG13(440)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object FreightForwarderContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object FreightForwarderParty_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ManufacturerContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |NotifyBuyer_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object NotifyBuyer_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object BuyerDeliveryContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=DL](240)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object BuyerContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_SG5|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_SG5.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG5[RFF.1153=ADZ](210)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG6/2|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object UltimateConsigneeContact_SG6/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object UltimateConsigneeContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG6/2|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object MaterialReleaseContact_SG6/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object MaterialReleaseContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object SellerSalesContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE].SG6[CTA.3139=SR](240)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_SG6/2|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ConsolidatorContact_SG6/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ConsolidatorContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG6/2|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShipFromContact_SG6/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShipFromContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG6/2|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShipToContact_SG6/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=NT](240)"
 NIL)


(DEF-MM-CLASS
 |ExpeditorContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ExpeditorContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=EX](240)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG6|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ShipToContact_SG6.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=IC](240)"
 NIL)


(DEF-MM-CLASS
 |Item_SG16|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 16 content of the conceptual object Item_SG16.<br/> <strong>EDIpath:</strong> RECADV.SG16(520)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG11|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object TransportEquipment_SG11.<br/> <strong>EDIpath:</strong> RECADV.SG11(390)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_SG10|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object OceanCarriageTransport_SG10.<br/> <strong>EDIpath:</strong> RECADV.SG10(350)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG7|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object DeliveryTerms_SG7.<br/> <strong>EDIpath:</strong> RECADV.SG7(270)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object FreightForwarderParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW](180)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object CarrierParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CA](180)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ManufacturerParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF](180)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object BuyerParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY](180)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object UltimateConsigneeParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD](180)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object MaterialReleaseParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI](180)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object SellerParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE](180)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ConsolidatorParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS](180)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ShipFromParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF](180)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG4|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object ShipToParty_SG4.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST](180)"
 NIL)


(DEF-MM-CLASS
 |DiscrepancyDocument_SG2|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object DiscrepancyDocument_SG2.<br/> <strong>EDIpath:</strong> RECADV.SG2(130)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object OrderNumber_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=OP](70)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DeliveryOrderNumber_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAJ](70)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ContractNumber_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=CT](70)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BM](70)"
 NIL)


(DEF-MM-CLASS
 |HouseBill_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object HouseBill_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BH](70)"
 NIL)


(DEF-MM-CLASS
 |MasterBill_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object MasterBill_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=MB](70)"
 NIL)


(DEF-MM-CLASS
 |HouseWaybill_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object HouseWaybill_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=HWB](70)"
 NIL)


(DEF-MM-CLASS
 SID_SG1
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object SID_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=SI](70)"
 NIL)


(DEF-MM-CLASS
 |DespatchNote_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DespatchNote_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAU](70)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BookingNumber_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BN](70)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object UniqueConsignmentReference_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=UCN](70)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ConsigneeFileNumber_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=UC](70)"
 NIL)


(DEF-MM-CLASS
 |PackingList_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object PackingList_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=PK](70)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object FiscalNote_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ARG](70)"
 NIL)


(DEF-MM-CLASS
 |InternalAccount_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object InternalAccount_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ADE](70)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG1|
 :RECADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object TransportReference_SG1.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=SRN](70)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |LineItemQuantityDiscrepancy_QVR|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LineItemQuantityDiscrepancy_QVR.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QVR(820)"
 NIL)




(DEF-MM-CLASS
 |PackageQuantityDiscrepancy_QVR|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackageQuantityDiscrepancy_QVR.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].QVR(650)"
 NIL)




(DEF-MM-CLASS
 |DiscrepancyDocument_DOC|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DiscrepancyDocument_DOC.<br/> <strong>EDIpath:</strong> RECADV.SG2.DOC(140)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=17](30)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=137](30)"
 NIL)




(DEF-MM-CLASS
 |DeliveryNoteReference_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryNoteReference_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=DQ].RFF(1070)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantity_QTY|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantity_QTY.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=3](810)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityPerPackage_QTY.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=52](810)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityReceived_QTY|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityReceived_QTY.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=48](810)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityShortShipped_QTY|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityShortShipped_QTY.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=119](810)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityDespatched_QTY.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=12](810)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=113](810)"
 NIL)




(DEF-MM-CLASS
 |ItemExpirationDate_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemExpirationDate_DTM.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.DTM[DTM.2005=36](830)"
 NIL)




(DEF-MM-CLASS
 |ItemProductionDate_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductionDate_DTM.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.DTM[DTM.2005=94](830)"
 NIL)




(DEF-MM-CLASS
 |ImportLicense_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ImportLicense_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=ILI].RFF(1070)"
 NIL)




(DEF-MM-CLASS
 |OrderReference_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderReference_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=ON].RFF(1070)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_IMD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_IMD.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.IMD(800)"
 NIL)




(DEF-MM-CLASS
 |ActualShipDate_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ActualShipDate_DTM.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=11](30)"
 NIL)




(DEF-MM-CLASS
 |RequestedDeliveryDate_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object RequestedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=2](30)"
 NIL)




(DEF-MM-CLASS
 |Packaging_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.RFF(680)"
 NIL)




(DEF-MM-CLASS
 |TransportReference_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=SRN].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |InternalAccount_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InternalAccount_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ADE].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |FiscalNote_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FiscalNote_DTM.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ARG].DTM(90)"
 NIL)




(DEF-MM-CLASS
 |FiscalNote_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FiscalNote_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ARG].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |PackingList_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackingList_DTM.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=PK].DTM(90)"
 NIL)




(DEF-MM-CLASS
 |PackingList_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackingList_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=PK].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=UC].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=UCN].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_DTM.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BN].DTM(90)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BN].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |DespatchNote_DTM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DespatchNote_DTM.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAU].DTM(90)"
 NIL)




(DEF-MM-CLASS
 |DespatchNote_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DespatchNote_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAU].RFF(80)"
 NIL)




(DEF-MM-CLASS
 SID_RFF
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SID_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=SI].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |HouseWaybill_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HouseWaybill_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=HWB].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |MasterBill_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MasterBill_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=MB].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |HouseBill_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HouseBill_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BH].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BM].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=CT].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAJ].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=OP].RFF(80)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=DL].COM(260)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG5[RFF.1153=ADZ].RFF(220)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE].SG6[CTA.3139=SR].COM(260)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |ExpeditorContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExpeditorContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=EX].COM(260)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=IC].COM(260)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ExpeditorContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExpeditorContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=EX].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_CTA/2|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_CTA/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ConsolidatorContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsolidatorContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE].SG6[CTA.3139=SR].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA/2|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA/2|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA/2.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |BuyerParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=DL].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |NotifyBuyer_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NotifyBuyer_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |CarrierParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CarrierParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CA].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].NAD(190)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=IC].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=NT].CTA(250)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> RECADV.SG7.TOD(280)"
 NIL)




(DEF-MM-CLASS
 |OceanCarriageTransport_TDT|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OceanCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> RECADV.SG10.TDT(360)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> RECADV.SG11.EQD(400)"
 NIL)




(DEF-MM-CLASS
 |Seal_SEL|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Seal_SEL.<br/> <strong>EDIpath:</strong> RECADV.SG11.SG13.SEL(450)"
 NIL)




(DEF-MM-CLASS
 |Item_CPS|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_CPS.<br/> <strong>EDIpath:</strong> RECADV.SG16.CPS(530)"
 NIL)




(DEF-MM-CLASS
 |ShippingMarks_PCI|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShippingMarks_PCI.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.PCI(670)"
 NIL)




(DEF-MM-CLASS
 |Packaging_PAC|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].PAC(640)"
 NIL)




(DEF-MM-CLASS
 |PackagingAids_PAC|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackagingAids_PAC.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=37].PAC(640)"
 NIL)




(DEF-MM-CLASS
 |MessageMaterialFlowType_ALI|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageMaterialFlowType_ALI.<br/> <strong>EDIpath:</strong> RECADV.ALI(40)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_LIN|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_LIN.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.LIN(780)"
 NIL)




(DEF-MM-CLASS
 |ItemKanban_GIN|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemKanban_GIN.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20.SG21.SG23.GIN(730)"
 NIL)




(DEF-MM-CLASS
 |ItemShippingMarks_PCI|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemShippingMarks_PCI.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG34.PCI(1130)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.4347=12](790)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=VN](790)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=AA](790)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=AB](790)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=BL](790)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=BM](790)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=BQ](790)"
 NIL)




(DEF-MM-CLASS
 |ItemHTS_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHTS_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=HS](790)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=DR](790)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=EC](790)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=GB](790)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=MP](790)"
 NIL)




(DEF-MM-CLASS
 |DeliveryInstructions_FTX|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryInstructions_FTX.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.FTX(860)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> RECADV.BGM(20)"
 NIL)




(DEF-MM-CLASS
 |PackageQuantityDiscrepancy_CDI|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackageQuantityDiscrepancy_CDI.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.SG22.CDI(700)"
 NIL)




(DEF-MM-CLASS
 |LineItemQuantityDiscrepancy_CDI|
 :RECADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LineItemQuantityDiscrepancy_CDI.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG28.CDI(940)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |ExpeditorContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExpeditorContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=EX].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |ExpeditorContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExpeditorContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=ST].SG6[CTA.3139=EX].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SF].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |ConsolidatorContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsolidatorContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CS].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE].SG6[CTA.3139=SR].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=SE].SG6[CTA.3139=SR].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_NAD_C058|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseParty_NAD_C058.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].NAD.C058(190:30)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MI].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=UD].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG5[RFF.1153=ADZ].RFF.C506(220:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=DL].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=BY].SG6[CTA.3139=DL].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=MF].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CA].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CA].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CA].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |CarrierParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CarrierParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=CA].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].NAD.C082(190:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].NAD.C080(190:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].NAD.C059(190:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].NAD.C819(190:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=IC].CTA.C056(250:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> RECADV.SG4[NAD.3035=FW].SG6[CTA.3139=IC].COM.C076(260:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=OP].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAJ].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=CT].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BM].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |HouseBill_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HouseBill_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BH].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |MasterBill_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MasterBill_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=MB].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |HouseWaybill_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HouseWaybill_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=HWB].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 SID_RFF_C506
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SID_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=SI].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |DespatchNote_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DespatchNote_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAU].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |DespatchNote_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DespatchNote_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=AAU].DTM.C507(90:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BN].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |BookingNumber_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingNumber_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=BN].DTM.C507(90:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=UCN].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |ConsigneeFileNumber_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConsigneeFileNumber_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=UC].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |PackingList_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackingList_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=PK].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |PackingList_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackingList_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=PK].DTM.C507(90:10)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FiscalNote_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ARG].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FiscalNote_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ARG].DTM.C507(90:10)"
 NIL)


(DEF-MM-CLASS
 |InternalAccount_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InternalAccount_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=ADE].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG1[RFF.1153=SRN].RFF.C506(80:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> RECADV.SG7.TOD.C100(280:30)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> RECADV.SG10.TDT.C040(360:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> RECADV.SG10.TDT.C220(360:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> RECADV.SG11.EQD.C237(400:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> RECADV.SG11.EQD.C224(400:30)"
 NIL)


(DEF-MM-CLASS
 |Seal_SEL_C215|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Seal_SEL_C215.<br/> <strong>EDIpath:</strong> RECADV.SG11.SG13.SEL.C215(450:20)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C210|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.PCI.C210(670:20)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C827|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C827.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.PCI.C827(670:40)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C531|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C531.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].PAC.C531(640:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C202|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C202.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].PAC.C202(640:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C402|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C402.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].PAC.C402(640:40)"
 NIL)


(DEF-MM-CLASS
 |PackagingAids_PAC_C531|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackagingAids_PAC_C531.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=37].PAC.C531(640:20)"
 NIL)


(DEF-MM-CLASS
 |PackagingAids_PAC_C202|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackagingAids_PAC_C202.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=37].PAC.C202(640:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.RFF.C506(680:10)"
 NIL)


(DEF-MM-CLASS
 |RequestedDeliveryDate_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object RequestedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=2].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |ActualShipDate_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ActualShipDate_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=11].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_LIN_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_LIN_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.LIN.C212(780:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_IMD_C273|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_IMD_C273.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.IMD.C273(800:30)"
 NIL)


(DEF-MM-CLASS
 |OrderReference_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderReference_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=ON].RFF.C506(1070:10)"
 NIL)


(DEF-MM-CLASS
 |ImportLicense_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ImportLicense_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=ILI].RFF.C506(1070:10)"
 NIL)


(DEF-MM-CLASS
 |ItemKanban_GIN_C208|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemKanban_GIN_C208.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20.SG21.SG23.GIN.C208(730:20)"
 NIL)


(DEF-MM-CLASS
 |ItemShippingMarks_PCI_C210|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG34.PCI.C210(1130:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.4347=12].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=VN].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=AA].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=AB].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=BL].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=BM].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=BQ].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemHTS_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHTS_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=HS].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=DR].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=EC].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=GB].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.PIA[PIA.7143=MP].C212(790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductionDate_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductionDate_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.DTM[DTM.2005=94].C507(830:10)"
 NIL)


(DEF-MM-CLASS
 |ItemExpirationDate_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemExpirationDate_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.DTM[DTM.2005=36].C507(830:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY_C186|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY_C186.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=113].C186(810:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY_C186|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityDespatched_QTY_C186.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=12].C186(810:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityShortShipped_QTY_C186|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityShortShipped_QTY_C186.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=119].C186(810:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityReceived_QTY_C186|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityReceived_QTY_C186.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=48].C186(810:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY_C186|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityPerPackage_QTY_C186.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=52].C186(810:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantity_QTY_C186|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantity_QTY_C186.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QTY[QTY.6063=3].C186(810:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryNoteReference_RFF_C506|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryNoteReference_RFF_C506.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG33[RFF.1153=DQ].RFF.C506(1070:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryInstructions_FTX_C108|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryInstructions_FTX_C108.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.FTX.C108(860:40)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> RECADV.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> RECADV.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=137].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM_C507|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> RECADV.DTM[DTM.2005=17].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |DiscrepancyDocument_DOC_C002|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DiscrepancyDocument_DOC_C002.<br/> <strong>EDIpath:</strong> RECADV.SG2.DOC.C002(140:10)"
 NIL)


(DEF-MM-CLASS
 |DiscrepancyDocument_DOC_C503|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DiscrepancyDocument_DOC_C503.<br/> <strong>EDIpath:</strong> RECADV.SG2.DOC.C503(140:20)"
 NIL)


(DEF-MM-CLASS
 |PackageQuantityDiscrepancy_QVR_C279|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackageQuantityDiscrepancy_QVR_C279.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].QVR.C279(650:10)"
 NIL)


(DEF-MM-CLASS
 |PackageQuantityDiscrepancy_CDI_C564|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackageQuantityDiscrepancy_CDI_C564.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG20[PAC.7233=35].SG21.SG22.CDI.C564(700:20)"
 NIL)


(DEF-MM-CLASS
 |LineItemQuantityDiscrepancy_QVR_C279|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LineItemQuantityDiscrepancy_QVR_C279.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.QVR.C279(820:10)"
 NIL)


(DEF-MM-CLASS
 |LineItemQuantityDiscrepancy_CDI_C564|
 :RECADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LineItemQuantityDiscrepancy_CDI_C564.<br/> <strong>EDIpath:</strong> RECADV.SG16.SG25.SG28.CDI.C564(940:20)"
 NIL)