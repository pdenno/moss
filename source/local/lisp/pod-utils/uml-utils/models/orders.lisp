;;; Created by MOSS tools at 2009-03-09 16:33:30.


(IN-PACKAGE :ORDERS)


(DEF-MM-CLASS
 |ORDERScontainer|
 :ORDERS
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemAllowance_SG57|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 57 content of the conceptual object ItemAllowance_SG57.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56.SG57(2240)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_SG46|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 46 content of the conceptual object ItemAllowance_SG46.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG46(1880)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_SG45|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 45 content of the conceptual object ItemAllowance_SG45.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG45(1850)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_SG44|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 44 content of the conceptual object ItemAllowance_SG44.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG44(1820)"
 NIL)


(DEF-MM-CLASS
 |ItemContactInformation_SG42|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 42 content of the conceptual object ItemContactInformation_SG42.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG42(1750)"
 NIL)


(DEF-MM-CLASS
 |ItemAccountNumber_SG40|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 40 content of the conceptual object ItemAccountNumber_SG40.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG40(1690)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_SG58|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 58 content of the conceptual object ItemDangerousGoods_SG58.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG58(2270)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_SG56|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 56 content of the conceptual object ItemAllowance_SG56.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56(2220)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_SG43|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 43 content of the conceptual object ItemAllowance_SG43.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43(1780)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_SG39|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 39 content of the conceptual object ItemManufacturer_SG39.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39(1650)"
 NIL)


(DEF-MM-CLASS
 |ItemDuty/Tax/FeeDetails_SG38|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 38 content of the conceptual object ItemDuty/Tax/FeeDetails_SG38.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38(1610)"
 NIL)


(DEF-MM-CLASS
 |Packaging_SG34|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 34 content of the conceptual object Packaging_SG34.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34(1430)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_SG32|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 32 content of the conceptual object ItemPriceDetails_SG32.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32(1320)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_SG30|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object PaymentTerms_SG30.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG30(1250)"
 NIL)


(DEF-MM-CLASS
 |RatePerUnit_SG23|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 23 content of the conceptual object RatePerUnit_SG23.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG23(860)"
 NIL)


(DEF-MM-CLASS
 |Allowances_SG22|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 22 content of the conceptual object Allowances_SG22.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG22(830)"
 NIL)


(DEF-MM-CLASS
 |Allowances_SG21|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 21 content of the conceptual object Allowances_SG21.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG21(800)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG5/2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ManufacturerContact_SG5/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ManufacturerContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=IC](220)"
 NIL)


(DEF-MM-CLASS
 |NotifyBuyer_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object NotifyBuyer_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object BuyerDeliveryContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=DL](220)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object BuyerContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=IC](220)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_SG3|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_SG3.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=AHP](160)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_SG3|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordSSNumber_SG3.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=ARR](160)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_SG3|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_SG3.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ](160)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG5/2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object UltimateConsigneeContact_SG5/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object UltimateConsigneeContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=IC](220)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeIRSNumber_SG3|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeIRSNumber_SG3.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=AHP](160)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeSSNumber_SG3|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeSSNumber_SG3.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=ARR](160)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeCBPNumber_SG3|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object UltimateConsigneeCBPNumber_SG3.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=ADZ](160)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG5/2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object MaterialReleaseContact_SG5/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object MaterialReleaseContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=IC](220)"
 NIL)


(DEF-MM-CLASS
 |SellerScheduleContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerScheduleContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerSalesContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=SR](220)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG5/2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipFromContact_SG5/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipFromContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=IC](220)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG5/2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipToContact_SG5/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=NT](220)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG5|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipToContact_SG5.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=IC](220)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG28|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 28 content of the conceptual object ItemDescription_SG28.<br/> <strong>EDIpath:</strong> ORDERS.SG28(1030)"
 NIL)


(DEF-MM-CLASS
 |Allowances_SG19|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 19 content of the conceptual object Allowances_SG19.<br/> <strong>EDIpath:</strong> ORDERS.SG19(730)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG12|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object DeliveryTerms_SG12.<br/> <strong>EDIpath:</strong> ORDERS.SG12(460)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_SG10|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object OceanCarriageTransport_SG10.<br/> <strong>EDIpath:</strong> ORDERS.SG10(410)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_SG8|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object PaymentTerms_SG8.<br/> <strong>EDIpath:</strong> ORDERS.SG8(330)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_SG7|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object PaymentInstructions_SG7.<br/> <strong>EDIpath:</strong> ORDERS.SG7(290)"
 NIL)


(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_SG6|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object Duty/Tax/FeeDetails_SG6.<br/> <strong>EDIpath:</strong> ORDERS.SG6(250)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PlaceOfDelivery_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL](120)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF](120)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY](120)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD](120)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object MaterialReleaseParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI](120)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object SellerParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE](120)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF](120)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG2|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty_SG2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST](120)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG1|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object OrderNumber_SG1.<br/> <strong>EDIpath:</strong> ORDERS.SG1[RFF.1153=OP](90)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG1|
 :ORDERS
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ContractNumber_SG1.<br/> <strong>EDIpath:</strong> ORDERS.SG1[RFF.1153=CT](90)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |Stage_MOA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Stage_MOA.<br/> <strong>EDIpath:</strong> ORDERS.MOA(2340)"
 NIL)




(DEF-MM-CLASS
 |RatePerUnit_RTE|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object RatePerUnit_RTE.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG23.RTE(870)"
 NIL)




(DEF-MM-CLASS
 |Allowances_MOA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Allowances_MOA.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG22.MOA(840)"
 NIL)




(DEF-MM-CLASS
 |Allowances_PCD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Allowances_PCD.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG21.PCD(810)"
 NIL)




(DEF-MM-CLASS
 |PaymentDetails_PCD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentDetails_PCD.<br/> <strong>EDIpath:</strong> ORDERS.SG8.PCD(360)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_CUX|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_CUX.<br/> <strong>EDIpath:</strong> ORDERS.SG7.CUX(300)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_PAI|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_PAI.<br/> <strong>EDIpath:</strong> ORDERS.PAI(40)"
 NIL)




(DEF-MM-CLASS
 |OrderIssueDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderIssueDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=4](30)"
 NIL)




(DEF-MM-CLASS
 |MessageValidityEndDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageValidityEndDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=36](30)"
 NIL)




(DEF-MM-CLASS
 |MessageValidityStartDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageValidityStartDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=157](30)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=137](30)"
 NIL)




(DEF-MM-CLASS
 |PackageChangeDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackageChangeDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=7](1110)"
 NIL)




(DEF-MM-CLASS
 |FlexibleQuantity_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FlexibleQuantity_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=273](1110)"
 NIL)




(DEF-MM-CLASS
 |Quantity_QTY|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Quantity_QTY.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=135](1080)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantityEnd_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantityEnd_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=52](1110)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantityStart_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantityStart_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=51](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_PCD/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_PCD/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PCD(1090)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_MOA/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_MOA/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56.SG57.MOA(2260)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_QTY/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_QTY/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56.SG57.QTY(2250)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_MOA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_MOA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG46.MOA(1890)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_PCD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_PCD.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG45.PCD(1860)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_QTY|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_QTY.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG44.QTY(1830)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.DTM(1810)"
 NIL)




(DEF-MM-CLASS
 |ItemPriceDetails_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPriceDetails_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.DTM(1370)"
 NIL)




(DEF-MM-CLASS
 |ItemPriceDetails_PRI|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPriceDetails_PRI.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.PRI(1330)"
 NIL)




(DEF-MM-CLASS
 |ItemTax_MOA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTax_MOA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.MOA(1630)"
 NIL)




(DEF-MM-CLASS
 |ItemUnitValue_MOA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemUnitValue_MOA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MOA[MOA.5025=146](1120)"
 NIL)




(DEF-MM-CLASS
 |ItemTotalValue_MOA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTotalValue_MOA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MOA[MOA.5025=203](1120)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityPerPackage_QTY.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34.QTY(1460)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityDespatched_QTY.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=12](1080)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=113](1080)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityOrdered_QTY|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityOrdered_QTY.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=21](1080)"
 NIL)




(DEF-MM-CLASS
 |ItemContactInformation_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemContactInformation_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG42.COM(1770)"
 NIL)




(DEF-MM-CLASS
 |ItemAccountNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAccountNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG40.RFF(1700)"
 NIL)




(DEF-MM-CLASS
 |ItemInstallmentPaymentDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemInstallmentPaymentDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=18](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemPaymentDate_DTM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPaymentDate_DTM.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=140](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_IMD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_IMD.<br/> <strong>EDIpath:</strong> ORDERS.SG28.IMD(1060)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG1[RFF.1153=CT].RFF(100)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG1[RFF.1153=OP].RFF(100)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=IC].COM(240)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=DL].COM(240)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=IC].COM(240)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ].RFF(170)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordSSNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=ARR].RFF(170)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=AHP].RFF(170)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=IC].COM(240)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeCBPNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeCBPNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=ADZ].RFF(170)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeSSNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeSSNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=ARR].RFF(170)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeIRSNumber_RFF|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeIRSNumber_RFF.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=AHP].RFF(170)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=IC].COM(240)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=SR].COM(240)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=IC].COM(240)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=IC].COM(240)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=IC].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=IC].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=SR].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |SellerScheduleContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerScheduleContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=IC].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |MaterialReleaseContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MaterialReleaseContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=IC].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |BuyerParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=IC].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=DL].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |NotifyBuyer_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NotifyBuyer_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA/2.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=IC].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=NT].CTA(230)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> ORDERS.SG12.TOD(470)"
 NIL)




(DEF-MM-CLASS
 |OceanCarriageTransport_TDT|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OceanCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> ORDERS.SG10.TDT(420)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].NAD(130)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=12](140)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=7](140)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_LOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_LOC.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=1](140)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_LIN|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_LIN.<br/> <strong>EDIpath:</strong> ORDERS.SG28.LIN(1040)"
 NIL)




(DEF-MM-CLASS
 |Packaging_PAC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34.PAC(1440)"
 NIL)




(DEF-MM-CLASS
 |ItemManufacturer_NAD|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemManufacturer_NAD.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.NAD(1660)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.4347=12](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=VN](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=AA](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=AB](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=BL](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=BM](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=BQ](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemHTS_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHTS_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=HS](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=DR](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=EC](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=GB](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=MP](1050)"
 NIL)




(DEF-MM-CLASS
 |ItemContactInformation_CTA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemContactInformation_CTA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG42.CTA(1760)"
 NIL)




(DEF-MM-CLASS
 |ItemPartyLocation_LOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPartyLocation_LOC.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.LOC(1670)"
 NIL)




(DEF-MM-CLASS
 |ItemMovementCertificate_DOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemMovementCertificate_DOC.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DOC(1170)"
 NIL)




(DEF-MM-CLASS
 |ItemDangerousGoods_DGS|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDangerousGoods_DGS.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG58.DGS(2280)"
 NIL)




(DEF-MM-CLASS
 |ItemGrossWeight_MEA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_MEA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MEA[MEA.6313=G](1070)"
 NIL)




(DEF-MM-CLASS
 |ItemNetWeight_MEA|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemNetWeight_MEA.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MEA[MEA.6313=AAL](1070)"
 NIL)




(DEF-MM-CLASS
 |PaymentTerms_PYT/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentTerms_PYT/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG30.PYT(1260)"
 NIL)




(DEF-MM-CLASS
 |ItemPriceDetails_CUX|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPriceDetails_CUX.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.CUX(1340)"
 NIL)




(DEF-MM-CLASS
 |ItemPriceDetails_APR|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPriceDetails_APR.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.APR(1350)"
 NIL)




(DEF-MM-CLASS
 |ItemPriceDetails_RNG|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPriceDetails_RNG.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.RNG(1360)"
 NIL)




(DEF-MM-CLASS
 |ItemDuty/Tax/FeeDetails_TAX|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDuty/Tax/FeeDetails_TAX.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.TAX(1620)"
 NIL)




(DEF-MM-CLASS
 |ItemDuty/TaxFeeLocation_LOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDuty/TaxFeeLocation_LOC.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.LOC(1640)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_ALC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_ALC.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.ALC(1790)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_RNG/3|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_RNG/3.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG44.RNG(1840)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_RNG/2|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_RNG/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG45.RNG(1870)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_RNG|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_RNG.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG46.RNG(1900)"
 NIL)




(DEF-MM-CLASS
 |ItemAllowance_STG|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAllowance_STG.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56.STG(2230)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> ORDERS.BGM(20)"
 NIL)




(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_TAX|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Duty/Tax/FeeDetails_TAX.<br/> <strong>EDIpath:</strong> ORDERS.SG6.TAX(260)"
 NIL)




(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_LOC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Duty/Tax/FeeDetails_LOC.<br/> <strong>EDIpath:</strong> ORDERS.SG6.LOC(280)"
 NIL)




(DEF-MM-CLASS
 |PaymentTerms_PYT|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentTerms_PYT.<br/> <strong>EDIpath:</strong> ORDERS.SG8.PYT(340)"
 NIL)




(DEF-MM-CLASS
 |Allowances_ALC|
 :ORDERS
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Allowances_ALC.<br/> <strong>EDIpath:</strong> ORDERS.SG19.ALC(740)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].NAD.C082(130:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].NAD.C080(130:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].NAD.C059(130:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].NAD.C819(130:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=IC].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=ST].SG5[CTA.3139=IC].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].NAD.C082(130:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].NAD.C080(130:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].NAD.C059(130:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].NAD.C819(130:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=IC].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SF].SG5[CTA.3139=IC].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].NAD.C082(130:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].NAD.C080(130:40)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].NAD.C059(130:50)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].NAD.C819(130:70)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=SR].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=SE].SG5[CTA.3139=SR].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=IC].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |MaterialReleaseContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MaterialReleaseContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MI].SG5[CTA.3139=IC].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].NAD.C082(130:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].NAD.C080(130:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].NAD.C059(130:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].NAD.C819(130:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeIRSNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeIRSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=AHP].RFF.C506(170:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeSSNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeSSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=ARR].RFF.C506(170:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeCBPNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG3[RFF.1153=ADZ].RFF.C506(170:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=IC].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=UD].SG5[CTA.3139=IC].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].NAD.C082(130:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].NAD.C080(130:40)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].NAD.C059(130:50)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].NAD.C819(130:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordIRSNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordIRSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=AHP].RFF.C506(170:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordSSNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordSSNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=ARR].RFF.C506(170:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ].RFF.C506(170:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=IC].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=IC].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=DL].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=BY].SG5[CTA.3139=DL].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].NAD.C082(130:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].NAD.C080(130:40)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].NAD.C059(130:50)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].NAD.C819(130:70)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=IC].CTA.C056(230:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=MF].SG5[CTA.3139=IC].COM.C076(240:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG1[RFF.1153=OP].RFF.C506(100:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG1[RFF.1153=CT].RFF.C506(100:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> ORDERS.SG12.TOD.C100(470:30)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> ORDERS.SG10.TDT.C040(420:50)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=12].C517(140:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=12].C519(140:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=7].C517(140:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=7].C519(140:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=7].C553(140:40)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C517|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C517.<br/> <strong>EDIpath:</strong> ORDERS.SG2[NAD.3035=CL].LOC[LOC.3227=1].C517(140:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_LIN_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_LIN_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.LIN.C212(1040:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C531|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C531.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34.PAC.C531(1440:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C202|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C202.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34.PAC.C202(1440:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C402|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C402.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34.PAC.C402(1440:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_IMD_C273|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_IMD_C273.<br/> <strong>EDIpath:</strong> ORDERS.SG28.IMD.C273(1060:30)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C082|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C082.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.NAD.C082(1660:20)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C080|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C080.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.NAD.C080(1660:40)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C059|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C059.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.NAD.C059(1660:50)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C819|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C819.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.NAD.C819(1660:70)"
 NIL)


(DEF-MM-CLASS
 |ItemPaymentDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPaymentDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=140].C507(1110:10)"
 NIL)


(DEF-MM-CLASS
 |ItemInstallmentPaymentDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemInstallmentPaymentDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=18].C507(1110:10)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.4347=12].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=VN].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=AA].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=AB].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=BL].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=BM].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=BQ].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemHTS_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHTS_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=HS].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=DR].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=EC].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=GB].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PIA[PIA.7143=MP].C212(1050:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAccountNumber_RFF_C506|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAccountNumber_RFF_C506.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG40.RFF.C506(1700:10)"
 NIL)


(DEF-MM-CLASS
 |ItemContactInformation_CTA_C056|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemContactInformation_CTA_C056.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG42.CTA.C056(1760:20)"
 NIL)


(DEF-MM-CLASS
 |ItemContactInformation_COM_C076|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemContactInformation_COM_C076.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.SG42.COM.C076(1770:10)"
 NIL)


(DEF-MM-CLASS
 |ItemPartyLocation_LOC_C517|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPartyLocation_LOC_C517.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.LOC.C517(1670:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPartyLocation_LOC_C519|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPartyLocation_LOC_C519.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG39.LOC.C519(1670:30)"
 NIL)


(DEF-MM-CLASS
 |ItemMovementCertificate_DOC_C002|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemMovementCertificate_DOC_C002.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DOC.C002(1170:10)"
 NIL)


(DEF-MM-CLASS
 |ItemMovementCertificate_DOC_C503|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemMovementCertificate_DOC_C503.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DOC.C503(1170:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C205|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C205.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG58.DGS.C205(2280:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C234|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C234.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG58.DGS.C234(2280:30)"
 NIL)


(DEF-MM-CLASS
 |ItemDangerousGoods_DGS_C223|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDangerousGoods_DGS_C223.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG58.DGS.C223(2280:40)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C502|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MEA[MEA.6313=G].C502(1070:20)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C174|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MEA[MEA.6313=G].C174(1070:30)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C502|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MEA[MEA.6313=AAL].C502(1070:20)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C174|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MEA[MEA.6313=AAL].C174(1070:30)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityOrdered_QTY_C186|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityOrdered_QTY_C186.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=21].C186(1080:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityToBeDelivered_QTY_C186|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityToBeDelivered_QTY_C186.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=113].C186(1080:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY_C186|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityDespatched_QTY_C186.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=12].C186(1080:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY_C186|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityPerPackage_QTY_C186.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG34.QTY.C186(1460:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTotalValue_MOA_C516|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTotalValue_MOA_C516.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MOA[MOA.5025=203].C516(1120:10)"
 NIL)


(DEF-MM-CLASS
 |ItemUnitValue_MOA_C516|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemUnitValue_MOA_C516.<br/> <strong>EDIpath:</strong> ORDERS.SG28.MOA[MOA.5025=146].C516(1120:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTax_MOA_C516|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTax_MOA_C516.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.MOA.C516(1630:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_PYT_C019/2|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentTerms_PYT_C019/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG30.PYT.C019(1260:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_PRI_C509|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_PRI_C509.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.PRI.C509(1330:10)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_CUX_C504|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_CUX_C504.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.CUX.C504(1340:10)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_APR_C138|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_APR_C138.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.APR.C138(1350:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_APR_C960|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_APR_C960.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.APR.C960(1350:30)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_RNG_C280|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_RNG_C280.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.RNG.C280(1360:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG32.DTM.C507(1370:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDuty/Tax/FeeDetails_TAX_C241|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDuty/Tax/FeeDetails_TAX_C241.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.TAX.C241(1620:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDuty/Tax/FeeDetails_TAX_C243|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDuty/Tax/FeeDetails_TAX_C243.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.TAX.C243(1620:50)"
 NIL)


(DEF-MM-CLASS
 |ItemDuty/TaxFeeLocation_LOC_C517|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDuty/TaxFeeLocation_LOC_C517.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.LOC.C517(1640:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDuty/TaxFeeLocation_LOC_C519|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDuty/TaxFeeLocation_LOC_C519.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG38.LOC.C519(1640:30)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_ALC_C552|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_ALC_C552.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.ALC.C552(1790:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_ALC_C214|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_ALC_C214.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.ALC.C214(1790:50)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.DTM.C507(1810:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_QTY_C186/2|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_QTY_C186/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG44.QTY.C186(1830:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_RNG_C280/3|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_RNG_C280/3.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG44.RNG.C280(1840:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_PCD_C501/2|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_PCD_C501/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG45.PCD.C501(1860:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_RNG_C280/2|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_RNG_C280/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG45.RNG.C280(1870:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_MOA_C516/2|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_MOA_C516/2.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG46.MOA.C516(1890:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_RNG_C280|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_RNG_C280.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG43.SG46.RNG.C280(1900:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_QTY_C186|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_QTY_C186.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56.SG57.QTY.C186(2250:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_MOA_C516|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_MOA_C516.<br/> <strong>EDIpath:</strong> ORDERS.SG28.SG56.SG57.MOA.C516(2260:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAllowance_PCD_C501|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAllowance_PCD_C501.<br/> <strong>EDIpath:</strong> ORDERS.SG28.PCD.C501(1090:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantityStart_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantityStart_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=51].C507(1110:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantityEnd_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantityEnd_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=52].C507(1110:10)"
 NIL)


(DEF-MM-CLASS
 |Quantity_QTY_C186|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Quantity_QTY_C186.<br/> <strong>EDIpath:</strong> ORDERS.SG28.QTY[QTY.6063=135].C186(1080:10)"
 NIL)


(DEF-MM-CLASS
 |FlexibleQuantity_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FlexibleQuantity_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=273].C507(1110:10)"
 NIL)


(DEF-MM-CLASS
 |PackageChangeDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackageChangeDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.SG28.DTM[DTM.2005=7].C507(1110:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> ORDERS.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> ORDERS.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=137].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |MessageValidityStartDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageValidityStartDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=157].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |MessageValidityEndDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageValidityEndDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=36].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |OrderIssueDate_DTM_C507|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderIssueDate_DTM_C507.<br/> <strong>EDIpath:</strong> ORDERS.DTM[DTM.2005=4].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_PAI_C534|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_PAI_C534.<br/> <strong>EDIpath:</strong> ORDERS.PAI.C534(40:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_CUX_C504|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_CUX_C504.<br/> <strong>EDIpath:</strong> ORDERS.SG7.CUX.C504(300:10)"
 NIL)


(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_TAX_C241|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Duty/Tax/FeeDetails_TAX_C241.<br/> <strong>EDIpath:</strong> ORDERS.SG6.TAX.C241(260:20)"
 NIL)


(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_TAX_C243|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Duty/Tax/FeeDetails_TAX_C243.<br/> <strong>EDIpath:</strong> ORDERS.SG6.TAX.C243(260:50)"
 NIL)


(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_LOC_C517|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Duty/Tax/FeeDetails_LOC_C517.<br/> <strong>EDIpath:</strong> ORDERS.SG6.LOC.C517(280:20)"
 NIL)


(DEF-MM-CLASS
 |Duty/Tax/FeeDetails_LOC_C519|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Duty/Tax/FeeDetails_LOC_C519.<br/> <strong>EDIpath:</strong> ORDERS.SG6.LOC.C519(280:30)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_PYT_C019|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentTerms_PYT_C019.<br/> <strong>EDIpath:</strong> ORDERS.SG8.PYT.C019(340:20)"
 NIL)


(DEF-MM-CLASS
 |PaymentDetails_PCD_C501|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentDetails_PCD_C501.<br/> <strong>EDIpath:</strong> ORDERS.SG8.PCD.C501(360:10)"
 NIL)


(DEF-MM-CLASS
 |Allowances_ALC_C552|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Allowances_ALC_C552.<br/> <strong>EDIpath:</strong> ORDERS.SG19.ALC.C552(740:20)"
 NIL)


(DEF-MM-CLASS
 |Allowances_ALC_C214|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Allowances_ALC_C214.<br/> <strong>EDIpath:</strong> ORDERS.SG19.ALC.C214(740:50)"
 NIL)


(DEF-MM-CLASS
 |Allowances_PCD_C501|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Allowances_PCD_C501.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG21.PCD.C501(810:10)"
 NIL)


(DEF-MM-CLASS
 |Allowances_MOA_C516|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Allowances_MOA_C516.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG22.MOA.C516(840:10)"
 NIL)


(DEF-MM-CLASS
 |RatePerUnit_RTE_C128|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object RatePerUnit_RTE_C128.<br/> <strong>EDIpath:</strong> ORDERS.SG19.SG23.RTE.C128(870:10)"
 NIL)


(DEF-MM-CLASS
 |Stage_MOA_C516|
 :ORDERS
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Stage_MOA_C516.<br/> <strong>EDIpath:</strong> ORDERS.MOA.C516(2340:10)"
 NIL)