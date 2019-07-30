;;; Created by MOSS tools at 2008-01-28 17:53:15.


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
 |Item2|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 17 content of the conceptual object Item2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.(650)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object GoodsVolume.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.(430)"
 NIL)


(DEF-MM-CLASS
 |Item|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 10 content of the conceptual object Item.<br/> <strong>EDIpath:</strong> DESADV.SG10.(390)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipmentDetails|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object TransportEquipmentDetails.<br/> <strong>EDIpath:</strong> DESADV.SG8.(310)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object TransportDetails.<br/> <strong>EDIpath:</strong> DESADV.SG6.(240)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object DeliveryTerms.<br/> <strong>EDIpath:</strong> DESADV.SG5.(200)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ContainerStuffingLocation.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=DEJ](110)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PortOfLoading.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=5](110)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PlaceOfDelivery.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=7](110)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PortOfDischarge.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=11](110)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF](110)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY](110)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD](110)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF](110)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST](110)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BillOfLading.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BM](80)"
 NIL)


(DEF-MM-CLASS
 |ConveyanceRef|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ConveyanceRef.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=CRN](80)"
 NIL)


(DEF-MM-CLASS
 |ASNRef|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ASNRef.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SI](80)"
 NIL)


(DEF-MM-CLASS
 |BookingRef|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BookingRef.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN](80)"
 NIL)


(DEF-MM-CLASS
 |ExportRef|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object ExportRef.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ABR](80)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeRef|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object UltimateConsigneeRef.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UC](80)"
 NIL)


(DEF-MM-CLASS
 |TransportRef|
 :DESADV
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object TransportRef.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SRN](80)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |Message_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_DTM.<br/> <strong>EDIpath:</strong> DESADV.DTM(30)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_DTM_tag"
 |Message_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Message_BGM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> DESADV.BGM(20)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_BGM_tag"
 |Message_BGM|
 "The segment tag must be BGM"
 :OPERATION-BODY
 "self.segmentName = #BGM")


(DEF-MM-CLASS
 |Item_IMD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_IMD.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.IMD(680)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_IMD_tag"
 |Item_IMD|
 "The segment tag must be IMD"
 :OPERATION-BODY
 "self.segmentName = #IMD")


(DEF-MM-CLASS
 |Item_DTM2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_DTM2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=17](750)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_DTM2_tag"
 |Item_DTM2|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Item_QTY2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=113](700)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY2_tag"
 |Item_QTY2|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |Item_DTM|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_DTM.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=11](750)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_DTM_tag"
 |Item_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Item_QTY|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=12](700)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY_tag"
 |Item_QTY|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |GoodsVolume_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=ABJ](450)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsVolume_MEA_tag"
 |GoodsVolume_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |TotalCustomsValue_MOA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCustomsValue_MOA.<br/> <strong>EDIpath:</strong> DESADV.MOA(60)"
 NIL)


(DEF-MM-CONSTRAINT
 "TotalCustomsValue_MOA_tag"
 |TotalCustomsValue_MOA|
 "The segment tag must be MOA"
 :OPERATION-BODY
 "self.segmentName = #MOA")


(DEF-MM-CLASS
 |TotalCarriageValue_MOA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCarriageValue_MOA.<br/> <strong>EDIpath:</strong> DESADV.MOA(60)"
 NIL)


(DEF-MM-CONSTRAINT
 "TotalCarriageValue_MOA_tag"
 |TotalCarriageValue_MOA|
 "The segment tag must be MOA"
 :OPERATION-BODY
 "self.segmentName = #MOA")


(DEF-MM-CLASS
 |GoodsMeasures_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsMeasures_MEA.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=SQ](50)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsMeasures_MEA_tag"
 |GoodsMeasures_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |TransportRef_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportRef_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SRN].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportRef_RFF_tag"
 |TransportRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |UltimateConsigneeRef_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeRef_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UC].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "UltimateConsigneeRef_RFF_tag"
 |UltimateConsigneeRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ExportRef_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportRef_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ABR].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "ExportRef_RFF_tag"
 |ExportRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |BookingRef_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingRef_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "BookingRef_RFF_tag"
 |BookingRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ASNRef_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ASNRef_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SI].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "ASNRef_RFF_tag"
 |ASNRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ConveyanceRef_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConveyanceRef_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=CRN].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "ConveyanceRef_RFF_tag"
 |ConveyanceRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |BillOfLading_RFF|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_RFF.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BM].RFF(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "BillOfLading_RFF_tag"
 |BillOfLading_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ShipToParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=ST].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipToParty_NAD_tag"
 |ShipToParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=SF].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipFromParty_NAD_tag"
 |ShipFromParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=UD].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "UltimateConsigneeParty_NAD_tag"
 |UltimateConsigneeParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |BuyerParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=BY].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "BuyerParty_NAD_tag"
 |BuyerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=MF].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "ManufacturerParty_NAD_tag"
 |ManufacturerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> DESADV.SG5.TOD(210)"
 NIL)


(DEF-MM-CONSTRAINT
 "DeliveryTerms_TOD_tag"
 |DeliveryTerms_TOD|
 "The segment tag must be TOD"
 :OPERATION-BODY
 "self.segmentName = #TOD")


(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> DESADV.SG5.FTX[FTX.4451=AAR](230)"
 NIL)


(DEF-MM-CONSTRAINT
 "DeliveryTerms_FTX_tag"
 |DeliveryTerms_FTX|
 "The segment tag must be FTX"
 :OPERATION-BODY
 "self.segmentName = #FTX")


(DEF-MM-CLASS
 |TransportDetails_TDT|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportDetails_TDT.<br/> <strong>EDIpath:</strong> DESADV.SG6.TDT(250)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportDetails_TDT_tag"
 |TransportDetails_TDT|
 "The segment tag must be TDT"
 :OPERATION-BODY
 "self.segmentName = #TDT")


(DEF-MM-CLASS
 |TransportEquipmentDetails_EQD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipmentDetails_EQD.<br/> <strong>EDIpath:</strong> DESADV.SG8.EQD(320)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportEquipmentDetails_EQD_tag"
 |TransportEquipmentDetails_EQD|
 "The segment tag must be EQD"
 :OPERATION-BODY
 "self.segmentName = #EQD")


(DEF-MM-CLASS
 |TransportEquipmentDetails_SEL|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipmentDetails_SEL.<br/> <strong>EDIpath:</strong> DESADV.SG8.SEL(340)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportEquipmentDetails_SEL_tag"
 |TransportEquipmentDetails_SEL|
 "The segment tag must be SEL"
 :OPERATION-BODY
 "self.segmentName = #SEL")


(DEF-MM-CLASS
 |PortOfDischarge_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=11].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_NAD_tag"
 |PortOfDischarge_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=11].LOC(130)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_LOC_tag"
 |PortOfDischarge_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |PlaceOfDelivery_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=7].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "PlaceOfDelivery_NAD_tag"
 |PlaceOfDelivery_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=7].LOC(130)"
 NIL)


(DEF-MM-CONSTRAINT
 "PlaceOfDelivery_LOC_tag"
 |PlaceOfDelivery_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |PortOfLoading_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=5].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfLoading_NAD_tag"
 |PortOfLoading_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=5].LOC(130)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfLoading_LOC_tag"
 |PortOfLoading_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContainerStuffingLocation_NAD.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=DEJ].NAD(120)"
 NIL)


(DEF-MM-CONSTRAINT
 "ContainerStuffingLocation_NAD_tag"
 |ContainerStuffingLocation_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |GrossWeight_MEA2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA2.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAD](50)"
 NIL)


(DEF-MM-CONSTRAINT
 "GrossWeight_MEA2_tag"
 |GrossWeight_MEA2|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GrossWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=SQ](50)"
 NIL)


(DEF-MM-CONSTRAINT
 "GrossWeight_MEA_tag"
 |GrossWeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsLength_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsLength_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=LN](450)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsLength_MEA_tag"
 |GoodsLength_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsWidth_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsWidth_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=WD](450)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsWidth_MEA_tag"
 |GoodsWidth_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsHeight_MEA2|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsHeight_MEA2.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=HT](450)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsHeight_MEA2_tag"
 |GoodsHeight_MEA2|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsHeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsHeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=ABJ](450)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsHeight_MEA_tag"
 |GoodsHeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |Item_CPS|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_CPS.<br/> <strong>EDIpath:</strong> DESADV.SG10.CPS(400)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_CPS_tag"
 |Item_CPS|
 "The segment tag must be CPS"
 :OPERATION-BODY
 "self.segmentName = #CPS")


(DEF-MM-CLASS
 |Packaging_PAC|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.PAC(440)"
 NIL)


(DEF-MM-CONSTRAINT
 "Packaging_PAC_tag"
 |Packaging_PAC|
 "The segment tag must be PAC"
 :OPERATION-BODY
 "self.segmentName = #PAC")


(DEF-MM-CLASS
 |Item_LIN|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_LIN.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.LIN(660)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_LIN_tag"
 |Item_LIN|
 "The segment tag must be LIN"
 :OPERATION-BODY
 "self.segmentName = #LIN")


(DEF-MM-CLASS
 |Item_ALI|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_ALI.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.ALI(710)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_ALI_tag"
 |Item_ALI|
 "The segment tag must be ALI"
 :OPERATION-BODY
 "self.segmentName = #ALI")


(DEF-MM-CLASS
 |Item_FTX|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_FTX.<br/> <strong>EDIpath:</strong> DESADV.SG5.FTX[FTX.4451=AAA](230)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_FTX_tag"
 |Item_FTX|
 "The segment tag must be FTX"
 :OPERATION-BODY
 "self.segmentName = #FTX")


(DEF-MM-CLASS
 |ItemGrossWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAE](690)"
 NIL)


(DEF-MM-CONSTRAINT
 "ItemGrossWeight_MEA_tag"
 |ItemGrossWeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |ItemNetWeight_MEA|
 :DESADV
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemNetWeight_MEA.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAF](690)"
 NIL)


(DEF-MM-CONSTRAINT
 "ItemNetWeight_MEA_tag"
 |ItemNetWeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")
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
 |BillOfLading_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BillOfLading_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BM].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |ConveyanceRef_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConveyanceRef_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=CRN].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |ASNRef_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ASNRef_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SI].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |BookingRef_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BookingRef_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=BN].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |ExportRef_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ExportRef_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=ABR].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeRef_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeRef_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=UC].RFF.C506(90:10)"
 NIL)


(DEF-MM-CLASS
 |TransportRef_RFF_C506|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportRef_RFF_C506.<br/> <strong>EDIpath:</strong> DESADV.SG1[RFF.1153=SRN].RFF.C506(90:10)"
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
 |TransportDetails_TDT_C220|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C220.<br/> <strong>EDIpath:</strong> DESADV.SG6.TDT.C220(250:30)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails_TDT_C001|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C001.<br/> <strong>EDIpath:</strong> DESADV.SG6.TDT.C001(250:40)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails_TDT_C040|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C040.<br/> <strong>EDIpath:</strong> DESADV.SG6.TDT.C040(250:50)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails_TDT_C222|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C222.<br/> <strong>EDIpath:</strong> DESADV.SG6.TDT.C222(250:80)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipmentDetails_EQD_C237|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipmentDetails_EQD_C237.<br/> <strong>EDIpath:</strong> DESADV.SG8.EQD.C237(320:20)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipmentDetails_EQD_C224|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportEquipmentDetails_EQD_C224.<br/> <strong>EDIpath:</strong> DESADV.SG8.EQD.C224(320:30)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=11].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_NAD_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_NAD_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=11].NAD.C517(120:30)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=11].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=7].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=7].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_NAD_C080|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_NAD_C080.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=5].NAD.C080(120:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=CL,LOC.3327=5].LOC.C517(130:20)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C082|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C082.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=DEJ].NAD.C082(120:20)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C058|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C058.<br/> <strong>EDIpath:</strong> DESADV.SG2[NAD.3035=DEJ].NAD.C058(120:30)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAD](50:20)"
 NIL)


(DEF-MM-CLASS
 |GrossWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=AAD](50:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsMeasures_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsMeasures_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=SQ](50:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsMeasures_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsMeasures_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.MEA[MEA.6313=SQ](50:30)"
 NIL)


(DEF-MM-CLASS
 |TotalCarriageValue_MOA_C516|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCarriageValue_MOA_C516.<br/> <strong>EDIpath:</strong> DESADV.MOA(60:10)"
 NIL)


(DEF-MM-CLASS
 |TotalCustomsValue_MOA_C516|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCustomsValue_MOA_C516.<br/> <strong>EDIpath:</strong> DESADV.MOA(60:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsLength_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsLength_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=LN].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsLength_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsLength_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=LN].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsWidth_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsWidth_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=WD].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsWidth_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsWidth_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=WD].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsHeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsHeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=HT].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsHeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsHeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=HT].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=ABJ].C502(450:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG11.MEA[MEA.6311=ABJ].C174(450:30)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C1862|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C1862.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=12].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |Item_DTM_C5072|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_DTM_C5072.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=11].C507(750:10)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C186|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C186.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.QTY[QTY.6063=113].C186(700:10)"
 NIL)


(DEF-MM-CLASS
 |Item_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.DTM[DTM.2005=17].C507(750:10)"
 NIL)


(DEF-MM-CLASS
 |Item_LIN_C212|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_LIN_C212.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.LIN.C212(660:30)"
 NIL)


(DEF-MM-CLASS
 |Item_IMD_C273|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_IMD_C273.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.IMD.C273(680:30)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> DESADV.BGM(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C006|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C006.<br/> <strong>EDIpath:</strong> DESADV.BGM(20:20)"
 NIL)


(DEF-MM-CLASS
 |Message_DTM_C507|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_DTM_C507.<br/> <strong>EDIpath:</strong> DESADV.DTM(30:10)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAE].C502(690:20)"
 NIL)


(DEF-MM-CLASS
 |ItemGrossWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemGrossWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAE].C174(690:30)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C502|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAF].C502(690:20)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C174|
 :DESADV
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> DESADV.SG10.SG17.MEA[MEA.6313=AAF].C174(690:30)"
 NIL)