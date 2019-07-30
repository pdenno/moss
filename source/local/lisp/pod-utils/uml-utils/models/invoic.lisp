;;; Created by MOSS tools at 2009-03-09 16:33:33.


(IN-PACKAGE :INVOIC)


(DEF-MM-CLASS
 |INVOICcontainer|
 :INVOIC
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShippingMarks_SG32|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 32 content of the conceptual object ShippingMarks_SG32.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.SG32(1460)"
 NIL)


(DEF-MM-CLASS
 |ProcessingInformation_SG49|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 49 content of the conceptual object ProcessingInformation_SG49.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49(2070)"
 NIL)


(DEF-MM-CLASS
 |Item_SG47|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 47 content of the conceptual object Item_SG47.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47(1990)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_SG35|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 35 content of the conceptual object ContainerStuffingLocation_SG35.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ](1590)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_SG35|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 35 content of the conceptual object ItemManufacturer_SG35.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=MF](1590)"
 NIL)


(DEF-MM-CLASS
 |ItemTax_SG34|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 34 content of the conceptual object ItemTax_SG34.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG34(1550)"
 NIL)


(DEF-MM-CLASS
 |Packaging_SG31|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 31 content of the conceptual object Packaging_SG31.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31(1420)"
 NIL)


(DEF-MM-CLASS
 |ItemDeliveryOrderNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemDeliveryOrderNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAJ](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportationDocumentNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemTransportationDocumentNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAS](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemDeliveryScheduleNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemDeliveryScheduleNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAN](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemAccountNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemAccountNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ADE](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemPreviousDeliveryInstructions_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemPreviousDeliveryInstructions_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AIF](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemProcurementBudgetNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemProcurementBudgetNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ALA](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemCustomerReferenceNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemCustomerReferenceNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=CR](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersOrderNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemBuyersOrderNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ON](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemReleaseNumber_SG30|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ItemReleaseNumber_SG30.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=RE](1390)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_SG29|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 29 content of the conceptual object ItemPriceDetails_SG29.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG29(1330)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_SG28|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 28 content of the conceptual object PaymentTerms_SG28.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28(1280)"
 NIL)


(DEF-MM-CLASS
 |ItemUnitValue_SG27|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 27 content of the conceptual object ItemUnitValue_SG27.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27(1250)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object CustomsBrokerContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object CustomsBrokerContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object FreightForwarderContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object FreightForwarderParty_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ManufacturerContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ManufacturerContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |NotifyBuyer_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object NotifyBuyer_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object BuyerDeliveryContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=DL](330)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object BuyerContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=AHP](270)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ](270)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyVATNumber_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object BuyerPartyVATNumber_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=VA](270)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object TaxRepParty_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object TaxRepParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].SG3[RFF.1153=VA](270)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object InvoiceIssuerContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object InvoiceIssuerContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object InvoiceIssuerParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG3[RFF.1153=IV](270)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object InvoiceeContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object InvoiceeContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |LetterOfCredit_SG4|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object LetterOfCredit_SG4.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG4(300)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_SG3/3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object InvoiceeParty_SG3/3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=ADE](270)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_SG3/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object InvoiceeParty_SG3/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=AHP](270)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object InvoiceeParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=VA](270)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object UltimateConsigneeContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object UltimateConsigneeContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |PayeeContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object PayeeContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |PayeeContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object PayeeContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object PayeeParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG3[RFF.1153=ADE](270)"
 NIL)


(DEF-MM-CLASS
 |SellerScheduleContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerScheduleContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |SellerScheduleContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerScheduleContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SC](330)"
 NIL)


(DEF-MM-CLASS
 |SellerAccountingContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerAccountingContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=AD](330)"
 NIL)


(DEF-MM-CLASS
 |SellerContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object SellerSalesContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SR](330)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG3/3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object SellerParty_SG3/3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ADE](270)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG3/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object SellerParty_SG3/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=VA](270)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object SellerParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=AHP](270)"
 NIL)


(DEF-MM-CLASS
 |ExportClearanceInstructions_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportClearanceInstructions_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ABR](270)"
 NIL)


(DEF-MM-CLASS
 |ExportDeclaration_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportDeclaration_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ED](270)"
 NIL)


(DEF-MM-CLASS
 |ExportPermit_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportPermit_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=EP](270)"
 NIL)


(DEF-MM-CLASS
 |ExportLicense_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ExportLicense_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=EX](270)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipFromContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipFromContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG3/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipFromParty_SG3/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG3[RFF.1153=ADE](270)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipFromParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG3[RFF.1153=VA](270)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG5/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipToContact_SG5/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=NT](330)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_SG5|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object ShipToContact_SG5.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=IC](330)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG3/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipToParty_SG3/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG3[RFF.1153=AHP](270)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipToParty_SG3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG3[RFF.1153=VA](270)"
 NIL)


(DEF-MM-CLASS
 |TotalInvoiceValue_SG50|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 50 content of the conceptual object TotalInvoiceValue_SG50.<br/> <strong>EDIpath:</strong> INVOIC.SG50(2200)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_SG26|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 26 content of the conceptual object ItemDescription_SG26.<br/> <strong>EDIpath:</strong> INVOIC.SG26(1090)"
 NIL)


(DEF-MM-CLASS
 |ActionRequired_SG25|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 25 content of the conceptual object ActionRequired_SG25.<br/> <strong>EDIpath:</strong> INVOIC.SG25(1060)"
 NIL)


(DEF-MM-CLASS
 |Adjustment_SG24|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 24 content of the conceptual object Adjustment_SG24.<br/> <strong>EDIpath:</strong> INVOIC.SG24(1030)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_SG14|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 14 content of the conceptual object GrossWeight_SG14.<br/> <strong>EDIpath:</strong> INVOIC.SG14(650)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG13|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 13 content of the conceptual object TransportEquipment_SG13.<br/> <strong>EDIpath:</strong> INVOIC.SG13(620)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG12|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object DeliveryTerms_SG12.<br/> <strong>EDIpath:</strong> INVOIC.SG12(590)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_SG9|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object MainCarriageTransport_SG9.<br/> <strong>EDIpath:</strong> INVOIC.SG9(500)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_SG8|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object PaymentTerms_SG8.<br/> <strong>EDIpath:</strong> INVOIC.SG8(430)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_SG7/3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object PaymentInstructions_SG7/3.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=4](400)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_SG7/2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object PaymentInstructions_SG7/2.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=11](400)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_SG7|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object PaymentInstructions_SG7.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=3](400)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PlaceOfDelivery_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL](220)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object CustomsBrokerParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB](220)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object FreightForwarderParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW](220)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF](220)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY](220)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object TaxRepParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC](220)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object InvoiceIssuerParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II](220)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object InvoiceeParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV](220)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD](220)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PayeeParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE](220)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object SellerParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE](220)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF](220)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty_SG2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST](220)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object OrderNumber_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=OP](120)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DeliveryOrderNumber_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=AAJ](120)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ContractNumber_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=CT](120)"
 NIL)


(DEF-MM-CLASS
 SID_SG1
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object SID_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=SI](120)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object UniqueConsignmentReference_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=UCN](120)"
 NIL)


(DEF-MM-CLASS
 |PackingList_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object PackingList_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=PK](120)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object FiscalNote_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ARG](120)"
 NIL)


(DEF-MM-CLASS
 |InternalAccount_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object InternalAccount_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ADE](120)"
 NIL)


(DEF-MM-CLASS
 |ApplicationReferenceNumber_SG1|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ApplicationReferenceNumber_SG1.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=AGK](120)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ActionRequired_INP|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ActionRequired_INP.<br/> <strong>EDIpath:</strong> INVOIC.SG25.INP(1070)"
 NIL)




(DEF-MM-CLASS
 |PaymentDetails_PCD/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentDetails_PCD/2.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PCD(1160)"
 NIL)




(DEF-MM-CLASS
 |PaymentDetails_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentDetails_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG8.MOA(470)"
 NIL)




(DEF-MM-CLASS
 |PaymentDetails_PCD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentDetails_PCD.<br/> <strong>EDIpath:</strong> INVOIC.SG8.PCD(460)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_DTM/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_DTM/2.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=3].DTM(420)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_CUX/3|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_CUX/3.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=3].CUX(410)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_CUX/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_CUX/2.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=11].CUX(410)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=4].DTM(420)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_CUX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_CUX.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=4].CUX(410)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_PAI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_PAI.<br/> <strong>EDIpath:</strong> INVOIC.PAI(40)"
 NIL)




(DEF-MM-CLASS
 |LatestCollectionDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LatestCollectionDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=235](30)"
 NIL)




(DEF-MM-CLASS
 |EarliestCollectionDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EarliestCollectionDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=234](30)"
 NIL)




(DEF-MM-CLASS
 |HorizonEndDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HorizonEndDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=159](30)"
 NIL)




(DEF-MM-CLASS
 |HorizonStartDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HorizonStartDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=158](30)"
 NIL)




(DEF-MM-CLASS
 |LastDeliveryDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LastDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=128](30)"
 NIL)




(DEF-MM-CLASS
 |FirstDeliveryDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FirstDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=117](30)"
 NIL)




(DEF-MM-CLASS
 |PaymentDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG8.DTM(450)"
 NIL)




(DEF-MM-CLASS
 |ShipNoLaterDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipNoLaterDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=38](30)"
 NIL)




(DEF-MM-CLASS
 |OrderIssueDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderIssueDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=4](30)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=17](30)"
 NIL)




(DEF-MM-CLASS
 |MessageValidityStartDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageValidityStartDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=157](30)"
 NIL)




(DEF-MM-CLASS
 |MessageCalculationDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageCalculationDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=257](30)"
 NIL)




(DEF-MM-CLASS
 |MessageDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=3](30)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantityEnd_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantityEnd_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.DTM[DTM.2005=52](1180)"
 NIL)




(DEF-MM-CLASS
 |CumulativeQuantityStart_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CumulativeQuantityStart_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.DTM[DTM.2005=51](1180)"
 NIL)




(DEF-MM-CLASS
 |ItemPriceDetails_PRI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPriceDetails_PRI.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG29.PRI(1340)"
 NIL)




(DEF-MM-CLASS
 |ItemTax_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTax_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG34.MOA(1570)"
 NIL)




(DEF-MM-CLASS
 |ItemUnitValue_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemUnitValue_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.MOA[MOA.5025=146](1260)"
 NIL)




(DEF-MM-CLASS
 |ItemTotalValue_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTotalValue_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.MOA[MOA.5025=203](1260)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityPerPackage_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=52](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantitySplit_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantitySplit_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=11](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityManifested_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityManifested_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=118](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityLanded_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityLanded_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=117](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityReceived_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityReceived_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=48](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityLoaded_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityLoaded_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=128](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityShortShipped_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityShortShipped_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=119](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityDespatched_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=12](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemExpectedDeliveryDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemExpectedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.DTM[DTM.2005=191](2110)"
 NIL)




(DEF-MM-CLASS
 |ItemReleaseNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemReleaseNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=RE].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersOrderNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersOrderNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ON].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemCustomerReferenceNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemCustomerReferenceNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=CR].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemProcurementBudgetNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProcurementBudgetNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ALA].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemPreviousDeliveryInstructions_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPreviousDeliveryInstructions_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AIF].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemAccountNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAccountNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ADE].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemDeliveryScheduleNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDeliveryScheduleNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAN].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemTransportationDocumentNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTransportationDocumentNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAS].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |ItemDeliveryOrderNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAJ].RFF(1400)"
 NIL)




(DEF-MM-CLASS
 |LetterOfCredit_DOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object LetterOfCredit_DOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG4.DOC[DOC.1001=431](310)"
 NIL)




(DEF-MM-CLASS
 |OrderReference_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderReference_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.RFF(2090)"
 NIL)




(DEF-MM-CLASS
 |ItemRequestedDeliveryDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemRequestedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.DTM[DTM.2005=2](1180)"
 NIL)




(DEF-MM-CLASS
 |ItemInstallmentPaymentDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemInstallmentPaymentDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28.DTM[DTM.2005=18](1300)"
 NIL)




(DEF-MM-CLASS
 |ItemPaymentDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemPaymentDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28.DTM[DTM.2005=140](1300)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityDamaged_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityDamaged_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=124](1150)"
 NIL)




(DEF-MM-CLASS
 |ItemQuantityInvoiced_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemQuantityInvoiced_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=47](1150)"
 NIL)




(DEF-MM-CLASS
 |Item_TOD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_TOD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.TOD(2000)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_IMD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_IMD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.IMD(1130)"
 NIL)




(DEF-MM-CLASS
 |ApplicationReferenceNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ApplicationReferenceNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=AGK].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |TaxDate_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TaxDate_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=131](30)"
 NIL)




(DEF-MM-CLASS
 |Packaging_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.SG32.RFF(1480)"
 NIL)




(DEF-MM-CLASS
 |ShippingMarks_PCI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShippingMarks_PCI.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.SG32.PCI(1470)"
 NIL)




(DEF-MM-CLASS
 |TotalInvoiceValue_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalInvoiceValue_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG50.MOA(2210)"
 NIL)




(DEF-MM-CLASS
 |InternalAccount_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InternalAccount_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ADE].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |FiscalNote_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FiscalNote_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ARG].DTM(140)"
 NIL)




(DEF-MM-CLASS
 |FiscalNote_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FiscalNote_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ARG].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |PackingList_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackingList_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=PK].DTM(140)"
 NIL)




(DEF-MM-CLASS
 |PackingList_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PackingList_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=PK].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=UCN].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |ExportLicense_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportLicense_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=EX].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ExportPermit_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportPermit_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=EP].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ExportDeclaration_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportDeclaration_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ED].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ExportClearanceInstructions_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportClearanceInstructions_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ABR].RFF(280)"
 NIL)




(DEF-MM-CLASS
 SID_RFF
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SID_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=SI].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=CT].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=AAJ].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=OP].RFF(130)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=DL].COM(350)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyVATNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyVATNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=VA].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |BuyerParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=AHP].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |TaxRepParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TaxRepParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].SG3[RFF.1153=VA].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |InvoiceIssuerContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceIssuerContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |InvoiceNumber_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceNumber_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG3[RFF.1153=IV].DTM(290)"
 NIL)




(DEF-MM-CLASS
 |InvoiceIssuerParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceIssuerParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG3[RFF.1153=IV].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeParty_RFF/3|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeParty_RFF/3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=VA].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeParty_RFF/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeParty_RFF/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=AHP].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=ADE].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |PayeeContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayeeContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |PayeeParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayeeParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG3[RFF.1153=ADE].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |SellerScheduleContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerScheduleContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |SellerAccountingContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerAccountingContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=AD].COM(350)"
 NIL)




(DEF-MM-CLASS
 |SellerContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SR].COM(350)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_RFF/3|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_RFF/3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=AHP].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_RFF/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_RFF/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=VA].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ADE].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_RFF/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_RFF/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG3[RFF.1153=VA].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG3[RFF.1153=ADE].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_COM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_COM.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=IC].COM(350)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_RFF/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_RFF/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG3[RFF.1153=VA].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG3[RFF.1153=AHP].RFF(280)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |ShipToContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |ShipFromContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_FII|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_FII.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].FII(250)"
 NIL)




(DEF-MM-CLASS
 |SellerSalesContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerSalesContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SR].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |SellerContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |SellerAccountingContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerAccountingContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=AD].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |SellerScheduleContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerScheduleContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |SellerScheduleContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerScheduleContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |PayeeParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayeeParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |PayeeParty_FII|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayeeParty_FII.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].FII(250)"
 NIL)




(DEF-MM-CLASS
 |PayeeContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayeeContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |PayeeContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PayeeContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |InvoiceeContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceeContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |InvoiceIssuerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceIssuerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |InvoiceIssuerContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceIssuerContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |InvoiceIssuerContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object InvoiceIssuerContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |TaxRepParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TaxRepParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |TaxRepParty_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TaxRepParty_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |BuyerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |BuyerContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerDeliveryContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=DL].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |NotifyBuyer_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NotifyBuyer_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |ManufacturerContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderParty_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |FreightForwarderContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_CTA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_CTA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=IC].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |CustomsBrokerContact_CTA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object CustomsBrokerContact_CTA.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=NT].CTA(340)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> INVOIC.SG12.TOD(600)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=AAR](70)"
 NIL)




(DEF-MM-CLASS
 |MainCarriageTransport_TDT|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MainCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT(510)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> INVOIC.SG13.EQD(630)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].NAD(230)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=12](240)"
 NIL)




(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=7](240)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=1](240)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=9](240)"
 NIL)




(DEF-MM-CLASS
 |GrossWeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAD](670)"
 NIL)




(DEF-MM-CLASS
 |GoodsNetWeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsNetWeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAL](670)"
 NIL)




(DEF-MM-CLASS
 |GoodsVolume_MEA/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA/2.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=ABJ](670)"
 NIL)




(DEF-MM-CLASS
 |GoodsDescription_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsDescription_FTX.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=AAA](70)"
 NIL)




(DEF-MM-CLASS
 |ItemDescription_LIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDescription_LIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.LIN(1100)"
 NIL)




(DEF-MM-CLASS
 |Packaging_PAC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.PAC(1430)"
 NIL)




(DEF-MM-CLASS
 |Item_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.LOC(2010)"
 NIL)




(DEF-MM-CLASS
 |ItemManufacturer_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemManufacturer_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=MF].NAD(1600)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialConditions_ALI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialConditions_ALI.<br/> <strong>EDIpath:</strong> INVOIC.SG26.ALI(1170)"
 NIL)




(DEF-MM-CLASS
 |Item_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BB](1110)"
 NIL)




(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContainerStuffingLocation_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ].NAD(1600)"
 NIL)




(DEF-MM-CLASS
 |ProcessingInformation_GEI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ProcessingInformation_GEI.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.GEI(2080)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialConditions_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialConditions_FTX.<br/> <strong>EDIpath:</strong> INVOIC.SG26.FTX[FTX.4451=SPH](1230)"
 NIL)




(DEF-MM-CLASS
 |ItemSerialNumber_GIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSerialNumber_GIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=BN](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineNumber_GIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineNumber_GIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=EE](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemVehicleNumber_GIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVehicleNumber_GIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=VV](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemKanban_GIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemKanban_GIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=AL](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersPackage_GIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersPackage_GIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=BU](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemLabelNumber_GIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemLabelNumber_GIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=ML](1190)"
 NIL)




(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.4347=12](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemVendorItem_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVendorItem_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=VN](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemProductVersion_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductVersion_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=AA](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemAssemblyID_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemAssemblyID_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=AB](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemControlID_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemControlID_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BL](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemSpecialMaterialID_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BM](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemVariableMeasureID_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BQ](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemHTS_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHTS_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=HS](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemDrawingRevision_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemDrawingRevision_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=DR](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=EC](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemBuyersProductID_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemBuyersProductID_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=GB](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemProductServiceID_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemProductServiceID_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=MP](1110)"
 NIL)




(DEF-MM-CLASS
 |ItemGrossWeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=G](1140)"
 NIL)




(DEF-MM-CLASS
 |ItemNetWeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemNetWeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=AAL](1140)"
 NIL)




(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=ABJ](1440)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitLength_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitLength_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=LN](1440)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitWidth_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitWidth_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=WD](1440)"
 NIL)




(DEF-MM-CLASS
 |HandlingUnitHeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object HandlingUnitHeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=HT](1440)"
 NIL)




(DEF-MM-CLASS
 |ItemTax_TAX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemTax_TAX.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG34.TAX(1560)"
 NIL)




(DEF-MM-CLASS
 |PaymentTerms_PYT/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentTerms_PYT/2.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28.PYT(1290)"
 NIL)




(DEF-MM-CLASS
 |Message_BGM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> INVOIC.BGM(20)"
 NIL)




(DEF-MM-CLASS
 |PaymentInstructions_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentInstructions_FTX.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=ABB](70)"
 NIL)




(DEF-MM-CLASS
 |TransportInstructions_FTX/3|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportInstructions_FTX/3.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=CCI](70)"
 NIL)




(DEF-MM-CLASS
 |TransportInstructions_FTX/2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportInstructions_FTX/2.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=DUT](70)"
 NIL)




(DEF-MM-CLASS
 |TransportInstructions_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportInstructions_FTX.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=REG](70)"
 NIL)




(DEF-MM-CLASS
 |PaymentTerms_PYT|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PaymentTerms_PYT.<br/> <strong>EDIpath:</strong> INVOIC.SG8.PYT(440)"
 NIL)




(DEF-MM-CLASS
 |Ship-ToProcessingInformation_GEI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Ship-ToProcessingInformation_GEI.<br/> <strong>EDIpath:</strong> INVOIC.GEI(90)"
 NIL)




(DEF-MM-CLASS
 |Adjustment_AJT|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Adjustment_AJT.<br/> <strong>EDIpath:</strong> INVOIC.SG24.AJT(1040)"
 NIL)




(DEF-MM-CLASS
 |Adjustment_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Adjustment_FTX.<br/> <strong>EDIpath:</strong> INVOIC.SG24.FTX(1050)"
 NIL)




(DEF-MM-CLASS
 |DisputeInvoice_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DisputeInvoice_FTX.<br/> <strong>EDIpath:</strong> INVOIC.SG25.FTX(1080)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_RFF_C506/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_RFF_C506/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG3[RFF.1153=AHP].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG3[RFF.1153=VA].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_RFF_C506/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_RFF_C506/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG3[RFF.1153=ADE].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG3[RFF.1153=VA].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_RFF_C506/3|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_RFF_C506/3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ADE].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_RFF_C506/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_RFF_C506/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=VA].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=AHP].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_FII_C078|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_FII_C078.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].FII.C078(250:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_FII_C088|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_FII_C088.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].FII.C088(250:30)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SR].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |SellerSalesContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerSalesContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SR].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |SellerContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |SellerContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |SellerAccountingContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerAccountingContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=AD].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |SellerAccountingContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerAccountingContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=AD].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |SellerScheduleContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerScheduleContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |SellerScheduleContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerScheduleContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG5[CTA.3139=SC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG3[RFF.1153=ADE].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_FII_C078|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_FII_C078.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].FII.C078(250:20)"
 NIL)


(DEF-MM-CLASS
 |PayeeParty_FII_C088|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeParty_FII_C088.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].FII.C088(250:30)"
 NIL)


(DEF-MM-CLASS
 |PayeeContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |PayeeContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PayeeContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=PE].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C058|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C058.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD.C058(230:30)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_RFF_C506/3|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_RFF_C506/3.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=ADE].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_RFF_C506/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_RFF_C506/2.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=AHP].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG3[RFF.1153=VA].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |InvoiceeContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceeContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_NAD_C058|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerParty_NAD_C058.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].NAD.C058(230:30)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG3[RFF.1153=IV].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceNumber_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceNumber_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG3[RFF.1153=IV].DTM.C507(290:10)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |InvoiceIssuerContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InvoiceIssuerContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=II].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TaxRepParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TaxRepParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TaxRepParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TaxRepParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |TaxRepParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TaxRepParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=LC].SG3[RFF.1153=VA].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C058|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C058.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD.C058(230:30)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=AHP].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterOfRecordCBPNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterOfRecordCBPNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=ADZ].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyVATNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyVATNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG3[RFF.1153=VA].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=DL].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerDeliveryContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerDeliveryContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].SG5[CTA.3139=DL].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C058|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C058.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD.C058(230:30)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=FW].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].NAD.C082(230:20)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].NAD.C059(230:50)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerParty_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerParty_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].NAD.C819(230:70)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_CTA_C056|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerContact_CTA_C056.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=IC].CTA.C056(340:20)"
 NIL)


(DEF-MM-CLASS
 |CustomsBrokerContact_COM_C076|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CustomsBrokerContact_COM_C076.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CB].SG5[CTA.3139=IC].COM.C076(350:10)"
 NIL)


(DEF-MM-CLASS
 |OrderNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=OP].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryOrderNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=AAJ].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |ContractNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContractNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=CT].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 SID_RFF_C506
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SID_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=SI].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |ExportClearanceInstructions_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportClearanceInstructions_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ABR].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ExportDeclaration_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportDeclaration_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=ED].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ExportPermit_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportPermit_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=EP].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |ExportLicense_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportLicense_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SE].SG3[RFF.1153=EX].RFF.C506(280:10)"
 NIL)


(DEF-MM-CLASS
 |UniqueConsignmentReference_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UniqueConsignmentReference_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=UCN].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |PackingList_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackingList_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=PK].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |PackingList_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PackingList_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=PK].DTM.C507(140:10)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FiscalNote_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ARG].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |FiscalNote_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FiscalNote_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ARG].DTM.C507(140:10)"
 NIL)


(DEF-MM-CLASS
 |InternalAccount_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object InternalAccount_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=ADE].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> INVOIC.SG12.TOD.C100(600:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=AAR].C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C040|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT.C040(510:50)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C222|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT.C222(510:80)"
 NIL)


(DEF-MM-CLASS
 |OceanCarriageTransport_TDT_C220|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OceanCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT.C220(510:30)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> INVOIC.SG13.EQD.C237(630:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=12].C517(240:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C519|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C519.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=12].C519(240:30)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=7].C517(240:20)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C519|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C519.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=7].C519(240:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C553|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C553.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=7].C553(240:40)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=1].C517(240:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL].LOC[LOC.3227=9].C517(240:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAD].C502(670:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAD].C174(670:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsNetWeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAL].C502(670:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsNetWeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAL].C174(670:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502/2.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=ABJ].C502(670:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174/2.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=ABJ].C174(670:30)"
 NIL)


(DEF-MM-CLASS
 |TotalInvoiceValue_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalInvoiceValue_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG50.MOA.C516(2210:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsDescription_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsDescription_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=AAA].C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C210|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.SG32.PCI.C210(1470:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.SG32.RFF.C506(1480:10)"
 NIL)


(DEF-MM-CLASS
 |TaxDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TaxDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=131].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |ApplicationReferenceNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ApplicationReferenceNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG1[RFF.1153=AGK].RFF.C506(130:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_LIN_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_LIN_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.LIN.C212(1100:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C531|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C531.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.PAC.C531(1430:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C202|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C202.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.PAC.C202(1430:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C532|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C532.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.PAC.C532(1430:50)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C402|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C402.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.PAC.C402(1430:40)"
 NIL)


(DEF-MM-CLASS
 |ItemDescription_IMD_C273|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDescription_IMD_C273.<br/> <strong>EDIpath:</strong> INVOIC.SG26.IMD.C273(1130:30)"
 NIL)


(DEF-MM-CLASS
 |Item_TOD_C100|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_TOD_C100.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.TOD.C100(2000:30)"
 NIL)


(DEF-MM-CLASS
 |Item_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.LOC.C517(2010:20)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=MF].NAD.C082(1600:20)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=MF].NAD.C080(1600:40)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=MF].NAD.C059(1600:50)"
 NIL)


(DEF-MM-CLASS
 |ItemManufacturer_NAD_C819|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemManufacturer_NAD_C819.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=MF].NAD.C819(1600:70)"
 NIL)


(DEF-MM-CLASS
 |Item_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BB].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityInvoiced_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityInvoiced_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=47].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityDamaged_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityDamaged_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=124].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemPaymentDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPaymentDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28.DTM[DTM.2005=140].C507(1300:10)"
 NIL)


(DEF-MM-CLASS
 |ItemInstallmentPaymentDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemInstallmentPaymentDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28.DTM[DTM.2005=18].C507(1300:10)"
 NIL)


(DEF-MM-CLASS
 |ItemRequestedDeliveryDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemRequestedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.DTM[DTM.2005=2].C507(1180:10)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ].NAD.C082(1600:20)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C059|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C059.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ].NAD.C059(1600:50)"
 NIL)


(DEF-MM-CLASS
 |OrderReference_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderReference_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.RFF.C506(2090:10)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialConditions_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialConditions_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.SG26.FTX[FTX.4451=SPH].C108(1230:40)"
 NIL)


(DEF-MM-CLASS
 |LetterOfCredit_DOC_C002|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LetterOfCredit_DOC_C002.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG4.DOC[DOC.1001=431].C002(310:10)"
 NIL)


(DEF-MM-CLASS
 |LetterOfCredit_DOC_C503|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LetterOfCredit_DOC_C503.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=IV].SG4.DOC[DOC.1001=431].C503(310:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSerialNumber_GIN_C208|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSerialNumber_GIN_C208.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=BN].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineNumber_GIN_C208|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineNumber_GIN_C208.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=EE].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVehicleNumber_GIN_C208|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVehicleNumber_GIN_C208.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=VV].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemKanban_GIN_C208|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemKanban_GIN_C208.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=AL].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersPackage_GIN_C208|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersPackage_GIN_C208.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=BU].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemLabelNumber_GIN_C208|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemLabelNumber_GIN_C208.<br/> <strong>EDIpath:</strong> INVOIC.SG26.GIN[GIN.7405=ML].C208(1190:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSecondaryPartNumber_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSecondaryPartNumber_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.4347=12].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVendorItem_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVendorItem_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=VN].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductVersion_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductVersion_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=AA].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemAssemblyID_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAssemblyID_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=AB].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemControlID_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemControlID_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BL].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemSpecialMaterialID_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemSpecialMaterialID_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BM].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemVariableMeasureID_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemVariableMeasureID_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=BQ].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemHTS_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHTS_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=HS].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDrawingRevision_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDrawingRevision_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=DR].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemEngineeringChangeLevel_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemEngineeringChangeLevel_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=EC].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersProductID_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersProductID_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=GB].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemProductServiceID_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProductServiceID_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA[PIA.7143=MP].C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemDeliveryOrderNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDeliveryOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAJ].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTransportationDocumentNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTransportationDocumentNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAS].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemDeliveryScheduleNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemDeliveryScheduleNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AAN].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemAccountNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemAccountNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ADE].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemPreviousDeliveryInstructions_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPreviousDeliveryInstructions_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=AIF].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemProcurementBudgetNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemProcurementBudgetNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ALA].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemCustomerReferenceNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemCustomerReferenceNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=CR].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemBuyersOrderNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemBuyersOrderNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=ON].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemReleaseNumber_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemReleaseNumber_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=RE].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |ItemExpectedDeliveryDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemExpectedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.DTM[DTM.2005=191].C507(2110:10)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=G].C502(1140:20)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=G].C174(1140:30)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=AAL].C502(1140:20)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=AAL].C174(1140:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=ABJ].C502(1440:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=ABJ].C174(1440:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitLength_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=LN].C502(1440:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitLength_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitLength_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=LN].C174(1440:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitWidth_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitWidth_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=WD].C502(1440:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitWidth_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitWidth_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=WD].C174(1440:30)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=HT].C502(1440:20)"
 NIL)


(DEF-MM-CLASS
 |HandlingUnitHeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HandlingUnitHeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG31.MEA[MEA.6313=HT].C174(1440:30)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityDespatched_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityDespatched_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=12].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityShortShipped_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityShortShipped_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=119].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityLoaded_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityLoaded_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=128].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityReceived_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityReceived_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=48].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityLanded_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityLanded_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=117].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityManifested_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityManifested_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=118].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantitySplit_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantitySplit_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=11].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemQuantityPerPackage_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemQuantityPerPackage_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=52].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTotalValue_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTotalValue_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.MOA[MOA.5025=203].C516(1260:10)"
 NIL)


(DEF-MM-CLASS
 |ItemUnitValue_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemUnitValue_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.MOA[MOA.5025=146].C516(1260:10)"
 NIL)


(DEF-MM-CLASS
 |ItemTax_TAX_C241|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTax_TAX_C241.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG34.TAX.C241(1560:20)"
 NIL)


(DEF-MM-CLASS
 |ItemTax_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemTax_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG34.MOA.C516(1570:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_PYT_C019/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentTerms_PYT_C019/2.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG28.PYT.C019(1290:20)"
 NIL)


(DEF-MM-CLASS
 |ItemPriceDetails_PRI_C509|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemPriceDetails_PRI_C509.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG29.PRI.C509(1340:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantityStart_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantityStart_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.DTM[DTM.2005=51].C507(1180:10)"
 NIL)


(DEF-MM-CLASS
 |CumulativeQuantityEnd_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object CumulativeQuantityEnd_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.DTM[DTM.2005=52].C507(1180:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> INVOIC.BGM.C002(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> INVOIC.BGM.C106(20:20)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=3].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |MessageCalculationDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageCalculationDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=257].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |MessageValidityStartDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageValidityStartDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=157].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=17].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |OrderIssueDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderIssueDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=4].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |ShipNoLaterDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipNoLaterDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=38].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG8.DTM.C507(450:10)"
 NIL)


(DEF-MM-CLASS
 |FirstDeliveryDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FirstDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=117].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |LastDeliveryDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LastDeliveryDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=128].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |HorizonStartDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HorizonStartDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=158].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |HorizonEndDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object HorizonEndDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=159].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |EarliestCollectionDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EarliestCollectionDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=234].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |LatestCollectionDate_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object LatestCollectionDate_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM[DTM.2005=235].C507(30:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_PAI_C534|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_PAI_C534.<br/> <strong>EDIpath:</strong> INVOIC.PAI.C534(40:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_CUX_C504/3|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_CUX_C504/3.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=4].CUX.C504(410:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_DTM_C507/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_DTM_C507/2.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=4].DTM.C507(420:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_CUX_C504/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_CUX_C504/2.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=11].CUX.C504(410:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_CUX_C504|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_CUX_C504.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=3].CUX.C504(410:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG7[CUX.6343=3].DTM.C507(420:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentInstructions_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentInstructions_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=ABB].C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |TransportInstructions_FTX_C108/3|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportInstructions_FTX_C108/3.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=CCI].C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |TransportInstructions_FTX_C108/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportInstructions_FTX_C108/2.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=DUT].C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |TransportInstructions_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportInstructions_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.FTX[FTX.4451=REG].C108(70:40)"
 NIL)


(DEF-MM-CLASS
 |PaymentTerms_PYT_C019|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentTerms_PYT_C019.<br/> <strong>EDIpath:</strong> INVOIC.SG8.PYT.C019(440:20)"
 NIL)


(DEF-MM-CLASS
 |PaymentDetails_PCD_C501/2|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentDetails_PCD_C501/2.<br/> <strong>EDIpath:</strong> INVOIC.SG8.PCD.C501(460:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentDetails_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentDetails_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG8.MOA.C516(470:10)"
 NIL)


(DEF-MM-CLASS
 |PaymentDetails_PCD_C501|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PaymentDetails_PCD_C501.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PCD.C501(1160:10)"
 NIL)


(DEF-MM-CLASS
 |Adjustment_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Adjustment_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.SG24.FTX.C108(1050:40)"
 NIL)


(DEF-MM-CLASS
 |ActionRequired_INP_C849|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ActionRequired_INP_C849.<br/> <strong>EDIpath:</strong> INVOIC.SG25.INP.C849(1070:10)"
 NIL)


(DEF-MM-CLASS
 |ActionRequired_INP_C522|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ActionRequired_INP_C522.<br/> <strong>EDIpath:</strong> INVOIC.SG25.INP.C522(1070:20)"
 NIL)


(DEF-MM-CLASS
 |DisputeInvoice_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DisputeInvoice_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.SG25.FTX.C108(1080:40)"
 NIL)