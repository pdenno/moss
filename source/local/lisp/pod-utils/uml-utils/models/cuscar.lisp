;;; Created by MOSS tools at 2008-07-24 11:45:55.


(IN-PACKAGE :CUSCAR)


(DEF-MM-CLASS
 |CUSCARcontainer|
 :CUSCAR
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemHandlingQuantity_SG14|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 14 content of the conceptual object ItemHandlingQuantity_SG14.<br/> <strong>EDIpath:</strong> CUSCAR.SG7SG8SG14(630)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG8|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object BillOfLading_SG8.<br/> <strong>EDIpath:</strong> CUSCAR.SG7SG8(370)"
 NIL)


(DEF-MM-CLASS
 |ContactInformation_SG3|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ContactInformation_SG3.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=FW]SG3(120)"
 NIL)


(DEF-MM-CLASS
 NULL-CNI_SG7
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object NULL-CNI_SG7.<br/> <strong>EDIpath:</strong> CUSCAR.SG7(340)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG5|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object TransportEquipment_SG5.<br/> <strong>EDIpath:</strong> CUSCAR.SG5(210)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_SG4|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object MainCarriageTransport_SG4.<br/> <strong>EDIpath:</strong> CUSCAR.SG4(160)"
 NIL)


(DEF-MM-CLASS
 |NotifyParty_SG2|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object NotifyParty_SG2.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=NI](90)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_SG2|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object FreightForwarderParty_SG2.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=FW](90)"
 NIL)


(DEF-MM-CLASS
 |SupplierParty_SG2|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object SupplierParty_SG2.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=SU](90)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG2|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object SellerParty_SG2.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=SE](90)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG2|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty_SG2.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=SF](90)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG2|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty_SG2.<br/> <strong>EDIpath:</strong> CUSCAR.SG2.[NAD.3035=ST](90)"
 NIL)


(DEF-MM-CLASS
 |ASNNumber_SG1|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ASNNumber_SG1.<br/> <strong>EDIpath:</strong> CUSCAR.SG1.[RFF.1153=SI](60)"
 NIL)


(DEF-MM-CLASS
 |BookingReference_SG1|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BookingReference_SG1.<br/> <strong>EDIpath:</strong> CUSCAR.SG1.[RFF.1153=BN](60)"
 NIL)


(DEF-MM-CLASS
 |ExportReference_SG1|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ExportReference_SG1.<br/> <strong>EDIpath:</strong> CUSCAR.SG1.[RFF.1153=EX](60)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeReference_SG1|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object UltimateConsigneeReference_SG1.<br/> <strong>EDIpath:</strong> CUSCAR.SG1.[RFF.1153=UC](60)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_SG1|
 :CUSCAR
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object TransportReference_SG1.<br/> <strong>EDIpath:</strong> CUSCAR.SG1.[RFF.1153=CU](60)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |null_CNI|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object null_CNI.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.CNI(350)"
 NIL)


(DEF-MM-CONSTRAINT
 "null_CNI_tag"
 |null_CNI|
 "The segment tag must be CNI"
 :OPERATION-BODY
 "self.tag = #CNI")


(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM.<br/> <strong>EDIpath:</strong> CUSCAR.DTM[DTM.2005=132](30)"
 NIL)


(DEF-MM-CONSTRAINT
 "EstimatedArrivalPortOfDischargeDate_DTM_tag"
 |EstimatedArrivalPortOfDischargeDate_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.tag = #DTM")


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDOSDate_DTM.<br/> <strong>EDIpath:</strong> CUSCAR.DTM[DTM.2005=133](30)"
 NIL)


(DEF-MM-CONSTRAINT
 "EstimatedDOSDate_DTM_tag"
 |EstimatedDOSDate_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.tag = #DTM")


(DEF-MM-CLASS
 |MessageDate_DTM|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MessageDate_DTM.<br/> <strong>EDIpath:</strong> CUSCAR.DTM[DTM.2005=137](30)"
 NIL)


(DEF-MM-CONSTRAINT
 "MessageDate_DTM_tag"
 |MessageDate_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.tag = #DTM")


(DEF-MM-CLASS
 |ShippingMarks_PCI|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShippingMarks_PCI.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.PCI(720)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShippingMarks_PCI_tag"
 |ShippingMarks_PCI|
 "The segment tag must be PCI"
 :OPERATION-BODY
 "self.tag = #PCI")


(DEF-MM-CLASS
 |TotalCustomsValue_MOA|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCustomsValue_MOA.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MOA[MOA.5025=40](690)"
 NIL)


(DEF-MM-CONSTRAINT
 "TotalCustomsValue_MOA_tag"
 |TotalCustomsValue_MOA|
 "The segment tag must be MOA"
 :OPERATION-BODY
 "self.tag = #MOA")


(DEF-MM-CLASS
 |ItemHandlingQuantity_GID|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemHandlingQuantity_GID.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.GID(640)"
 NIL)


(DEF-MM-CONSTRAINT
 "ItemHandlingQuantity_GID_tag"
 |ItemHandlingQuantity_GID|
 "The segment tag must be GID"
 :OPERATION-BODY
 "self.tag = #GID")


(DEF-MM-CLASS
 |TransportReference_RFF|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportReference_RFF.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=CU].RFF(70)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportReference_RFF_tag"
 |TransportReference_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.tag = #RFF")


(DEF-MM-CLASS
 |UltimateConsigneeReference_RFF|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeReference_RFF.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=UC].RFF(70)"
 NIL)


(DEF-MM-CONSTRAINT
 "UltimateConsigneeReference_RFF_tag"
 |UltimateConsigneeReference_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.tag = #RFF")


(DEF-MM-CLASS
 |ExportReference_RFF|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportReference_RFF.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=EX].RFF(70)"
 NIL)


(DEF-MM-CONSTRAINT
 "ExportReference_RFF_tag"
 |ExportReference_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.tag = #RFF")


(DEF-MM-CLASS
 |BookingReference_RFF|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingReference_RFF.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=BN].RFF(70)"
 NIL)


(DEF-MM-CONSTRAINT
 "BookingReference_RFF_tag"
 |BookingReference_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.tag = #RFF")


(DEF-MM-CLASS
 |ASNNumber_RFF|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ASNNumber_RFF.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=SI].RFF(70)"
 NIL)


(DEF-MM-CONSTRAINT
 "ASNNumber_RFF_tag"
 |ASNNumber_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.tag = #RFF")


(DEF-MM-CLASS
 |BillOfLading_RFF|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_RFF.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.RFF(380)"
 NIL)


(DEF-MM-CONSTRAINT
 "BillOfLading_RFF_tag"
 |BillOfLading_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.tag = #RFF")


(DEF-MM-CLASS
 |ShipToParty_NAD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=ST].NAD(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipToParty_NAD_tag"
 |ShipToParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.tag = #NAD")


(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SF].NAD(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipFromParty_NAD_tag"
 |ShipFromParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.tag = #NAD")


(DEF-MM-CLASS
 |SellerParty_NAD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_NAD.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SE].NAD(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "SellerParty_NAD_tag"
 |SellerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.tag = #NAD")


(DEF-MM-CLASS
 |SupplierParty_NAD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SupplierParty_NAD.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SU].NAD(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "SupplierParty_NAD_tag"
 |SupplierParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.tag = #NAD")


(DEF-MM-CLASS
 |FreightForwarderParty_NAD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object FreightForwarderParty_NAD.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=FW].NAD(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "FreightForwarderParty_NAD_tag"
 |FreightForwarderParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.tag = #NAD")


(DEF-MM-CLASS
 |NotifyParty_NAD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NotifyParty_NAD.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=NI].NAD(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "NotifyParty_NAD_tag"
 |NotifyParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.tag = #NAD")


(DEF-MM-CLASS
 |MainCarriageTransport_TDT|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MainCarriageTransport_TDT.<br/> <strong>EDIpath:</strong> CUSCAR.SG4.TDT(170)"
 NIL)


(DEF-MM-CONSTRAINT
 "MainCarriageTransport_TDT_tag"
 |MainCarriageTransport_TDT|
 "The segment tag must be TDT"
 :OPERATION-BODY
 "self.tag = #TDT")


(DEF-MM-CLASS
 |TransportEquipment_EQD|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_EQD.<br/> <strong>EDIpath:</strong> CUSCAR.SG5.EQD(220)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportEquipment_EQD_tag"
 |TransportEquipment_EQD|
 "The segment tag must be EQD"
 :OPERATION-BODY
 "self.tag = #EQD")


(DEF-MM-CLASS
 |TransportEquipment_SEL|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_SEL.<br/> <strong>EDIpath:</strong> CUSCAR.SG5.SEL(260)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportEquipment_SEL_tag"
 |TransportEquipment_SEL|
 "The segment tag must be SEL"
 :OPERATION-BODY
 "self.tag = #SEL")


(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=12](40)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_LOC_tag"
 |PortOfDischarge_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.tag = #LOC")


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=7](40)"
 NIL)


(DEF-MM-CONSTRAINT
 "PlaceOfDelivery_LOC_tag"
 |PlaceOfDelivery_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.tag = #LOC")


(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=9](40)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfLoading_LOC_tag"
 |PortOfLoading_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.tag = #LOC")


(DEF-MM-CLASS
 |PlaceOfReceipt_LOC|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfReceipt_LOC.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=88](40)"
 NIL)


(DEF-MM-CONSTRAINT
 "PlaceOfReceipt_LOC_tag"
 |PlaceOfReceipt_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.tag = #LOC")


(DEF-MM-CLASS
 |GrossWeight_MEA|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MEA[MEA.6313=AAD](680)"
 NIL)


(DEF-MM-CONSTRAINT
 "GrossWeight_MEA_tag"
 |GrossWeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.tag = #MEA")


(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MEA[MEA.6313=ABJ](680)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsVolume_MEA_tag"
 |GoodsVolume_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.tag = #MEA")


(DEF-MM-CLASS
 |GoodsDescription_FTX|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsDescription_FTX.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.FTX[FTX.4451=AAA](670)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsDescription_FTX_tag"
 |GoodsDescription_FTX|
 "The segment tag must be FTX"
 :OPERATION-BODY
 "self.tag = #FTX")


(DEF-MM-CLASS
 |Message_BGM|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> CUSCAR.BGM(20)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_BGM_tag"
 |Message_BGM|
 "The segment tag must be BGM"
 :OPERATION-BODY
 "self.tag = #BGM")


(DEF-MM-CLASS
 |ContactInformation_CTA|
 :CUSCAR
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContactInformation_CTA.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=FW].SG3.CTA(130)"
 NIL)


(DEF-MM-CONSTRAINT
 "ContactInformation_CTA_tag"
 |ContactInformation_CTA|
 "The segment tag must be CTA"
 :OPERATION-BODY
 "self.tag = #CTA")
;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=ST].NAD.C082(100:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=ST].NAD.C080(100:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=ST].NAD.C059(100:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=ST].NAD.C819(100:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SF].NAD.C082(100:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SF].NAD.C080(100:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SF].NAD.C059(100:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SF].NAD.C819(100:70)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C082|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C082.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SE].NAD.C082(100:20)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C080|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C080.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SE].NAD.C080(100:40)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C059|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C059.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SE].NAD.C059(100:50)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_NAD_C819|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SellerParty_NAD_C819.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SE].NAD.C819(100:70)"
 NIL)


(DEF-MM-CLASS
 |SupplierParty_NAD_C082|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SupplierParty_NAD_C082.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SU].NAD.C082(100:20)"
 NIL)


(DEF-MM-CLASS
 |SupplierParty_NAD_C080|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SupplierParty_NAD_C080.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SU].NAD.C080(100:40)"
 NIL)


(DEF-MM-CLASS
 |SupplierParty_NAD_C059|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SupplierParty_NAD_C059.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SU].NAD.C059(100:50)"
 NIL)


(DEF-MM-CLASS
 |SupplierParty_NAD_C819|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object SupplierParty_NAD_C819.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=SU].NAD.C819(100:70)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C082|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C082.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=FW].NAD.C082(100:20)"
 NIL)


(DEF-MM-CLASS
 |FreightForwarderParty_NAD_C080|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object FreightForwarderParty_NAD_C080.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=FW].NAD.C080(100:40)"
 NIL)


(DEF-MM-CLASS
 |NotifyParty_NAD_C082|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NotifyParty_NAD_C082.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=NI].NAD.C082(100:20)"
 NIL)


(DEF-MM-CLASS
 |NotifyParty_NAD_C080|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NotifyParty_NAD_C080.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=NI].NAD.C080(100:40)"
 NIL)


(DEF-MM-CLASS
 |NotifyParty_NAD_C059|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NotifyParty_NAD_C059.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=NI].NAD.C059(100:50)"
 NIL)


(DEF-MM-CLASS
 |NotifyParty_NAD_C819|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object NotifyParty_NAD_C819.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=NI].NAD.C819(100:70)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_RFF_C506|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_RFF_C506.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.RFF.C506(380:10)"
 NIL)


(DEF-MM-CLASS
 |ASNNumber_RFF_C506|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ASNNumber_RFF_C506.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=SI].RFF.C506(70:10)"
 NIL)


(DEF-MM-CLASS
 |BookingReference_RFF_C506|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingReference_RFF_C506.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=BN].RFF.C506(70:10)"
 NIL)


(DEF-MM-CLASS
 |ExportReference_RFF_C506|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportReference_RFF_C506.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=EX].RFF.C506(70:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeReference_RFF_C506|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeReference_RFF_C506.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=UC].RFF.C506(70:10)"
 NIL)


(DEF-MM-CLASS
 |TransportReference_RFF_C506|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportReference_RFF_C506.<br/> <strong>EDIpath:</strong> CUSCAR.SG1[RFF.1153=CU].RFF.C506(70:10)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_TDT_C220|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MainCarriageTransport_TDT_C220.<br/> <strong>EDIpath:</strong> CUSCAR.SG4.TDT.C220(170:30)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_TDT_C040|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MainCarriageTransport_TDT_C040.<br/> <strong>EDIpath:</strong> CUSCAR.SG4.TDT.C040(170:50)"
 NIL)


(DEF-MM-CLASS
 |MainCarriageTransport_TDT_C222|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MainCarriageTransport_TDT_C222.<br/> <strong>EDIpath:</strong> CUSCAR.SG4.TDT.C222(170:80)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C237|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C237.<br/> <strong>EDIpath:</strong> CUSCAR.SG5.EQD.C237(220:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_EQD_C224|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipment_EQD_C224.<br/> <strong>EDIpath:</strong> CUSCAR.SG5.EQD.C224(220:30)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=12](40:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=7](40:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=9](40:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfReceipt_LOC_C517|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfReceipt_LOC_C517.<br/> <strong>EDIpath:</strong> CUSCAR.LOC[LOC.3227=88](40:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MEA[MEA.6313=AAD].C502(680:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MEA[MEA.6313=AAD].C174(680:30)"
 NIL)


(DEF-MM-CLASS
 |ItemHandlingQuantity_GID_C213|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemHandlingQuantity_GID_C213.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.GID.C213(640:20)"
 NIL)


(DEF-MM-CLASS
 |TotalCustomsValue_MOA_C516|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCustomsValue_MOA_C516.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MOA[MOA.5025=40].C516(690:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MEA[MEA.6313=ABJ].C502(680:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.MEA[MEA.6313=ABJ].C174(680:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsDescription_FTX_C108|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsDescription_FTX_C108.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.FTX[FTX.4451=AAA].C108(670:40)"
 NIL)


(DEF-MM-CLASS
 |ShippingMarks_PCI_C210|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShippingMarks_PCI_C210.<br/> <strong>EDIpath:</strong> CUSCAR.SG7.SG8.SG14.PCI.C210(720:20)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> CUSCAR.BGM(20:10)"
 NIL)


(DEF-MM-CLASS
 |MessageDate_DTM_C507|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object MessageDate_DTM_C507.<br/> <strong>EDIpath:</strong> CUSCAR.DTM[DTM.2005=137](30:10)"
 NIL)


(DEF-MM-CLASS
 |ContactInformation_CTA_C056|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContactInformation_CTA_C056.<br/> <strong>EDIpath:</strong> CUSCAR.SG2[NAD.3035=FW].SG3.CTA.C056(130:20)"
 NIL)


(DEF-MM-CLASS
 |EstimatedDOSDate_DTM_C507|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedDOSDate_DTM_C507.<br/> <strong>EDIpath:</strong> CUSCAR.DTM[DTM.2005=133](30:10)"
 NIL)


(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM_C507|
 :CUSCAR
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM_C507.<br/> <strong>EDIpath:</strong> CUSCAR.DTM[DTM.2005=132](30:10)"
 NIL)