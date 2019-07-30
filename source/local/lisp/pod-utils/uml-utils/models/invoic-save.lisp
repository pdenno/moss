;;; Created by MOSS tools at 2008-01-28 17:53:15.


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
 |Item3|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 49 content of the conceptual object Item3.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.(2070)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 47 content of the conceptual object DeliveryTerms.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.(1990)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 35 content of the conceptual object ContainerStuffingLocation.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ](1590)"
 NIL)


(DEF-MM-CLASS
 |ASNRef|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 30 content of the conceptual object ASNRef.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=SI](1390)"
 NIL)


(DEF-MM-CLASS
 |Item2|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 27 content of the conceptual object Item2.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.(1250)"
 NIL)


(DEF-MM-CLASS
 |ConveyanceRef|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 11 content of the conceptual object ConveyanceRef.<br/> <strong>EDIpath:</strong> INVOIC.SG9.SG11[RFF.1153=CRN](560)"
 NIL)


(DEF-MM-CLASS
 |Item|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 26 content of the conceptual object Item.<br/> <strong>EDIpath:</strong> INVOIC.SG26.(1090)"
 NIL)


(DEF-MM-CLASS
 |GoodsMeasures|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 14 content of the conceptual object GoodsMeasures.<br/> <strong>EDIpath:</strong> INVOIC.SG14.(650)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 9 content of the conceptual object TransportDetails.<br/> <strong>EDIpath:</strong> INVOIC.SG9.(500)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PortOfLoading.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=5](220)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PortOfDischarge.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=11](220)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF](220)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY](220)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD](220)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF](220)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty|
 :INVOIC
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST](220)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |null_GEI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object null_GEI.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.GEI(2080)"
 NIL)


(DEF-MM-CONSTRAINT
 "null_GEI_tag"
 |null_GEI|
 "The segment tag must be GEI"
 :OPERATION-BODY
 "self.segmentName = #GEI")


(DEF-MM-CLASS
 |Item_PIA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_PIA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA(1110)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_PIA_tag"
 |Item_PIA|
 "The segment tag must be PIA"
 :OPERATION-BODY
 "self.segmentName = #PIA")


(DEF-MM-CLASS
 |Message_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_DTM.<br/> <strong>EDIpath:</strong> INVOIC.DTM(30)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_DTM_tag"
 |Message_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Message_BGM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> INVOIC.BGM(20)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_BGM_tag"
 |Message_BGM|
 "The segment tag must be BGM"
 :OPERATION-BODY
 "self.segmentName = #BGM")


(DEF-MM-CLASS
 |Item_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.MOA(1260)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_MOA_tag"
 |Item_MOA|
 "The segment tag must be MOA"
 :OPERATION-BODY
 "self.segmentName = #MOA")


(DEF-MM-CLASS
 |Item_IMD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_IMD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.IMD(1130)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_IMD_tag"
 |Item_IMD|
 "The segment tag must be IMD"
 :OPERATION-BODY
 "self.segmentName = #IMD")


(DEF-MM-CLASS
 |Item_DTM|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_DTM.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.DTM[DTM.2005=17](2110)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_DTM_tag"
 |Item_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Item_QTY|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=12](1150)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY_tag"
 |Item_QTY|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |GoodsHeight_MEA2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsHeight_MEA2.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=HT](1140)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsHeight_MEA2_tag"
 |GoodsHeight_MEA2|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |TotalInvoiceValue_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalInvoiceValue_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.MOA(2170)"
 NIL)


(DEF-MM-CONSTRAINT
 "TotalInvoiceValue_MOA_tag"
 |TotalInvoiceValue_MOA|
 "The segment tag must be MOA"
 :OPERATION-BODY
 "self.segmentName = #MOA")


(DEF-MM-CLASS
 |TotalCustomsValue_MOA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TotalCustomsValue_MOA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.MOA(2170)"
 NIL)


(DEF-MM-CONSTRAINT
 "TotalCustomsValue_MOA_tag"
 |TotalCustomsValue_MOA|
 "The segment tag must be MOA"
 :OPERATION-BODY
 "self.segmentName = #MOA")


(DEF-MM-CLASS
 |GoodsMeasures_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsMeasures_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=SQ](670)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsMeasures_MEA_tag"
 |GoodsMeasures_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |OrderRef_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderRef_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.RFF(2090)"
 NIL)


(DEF-MM-CONSTRAINT
 "OrderRef_RFF_tag"
 |OrderRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ASNRef_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ASNRef_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=SI].RFF(1400)"
 NIL)


(DEF-MM-CONSTRAINT
 "ASNRef_RFF_tag"
 |ASNRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ConveyanceRef_RFF|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConveyanceRef_RFF.<br/> <strong>EDIpath:</strong> INVOIC.SG9.SG11[RFF.1153=CRN].RFF(570)"
 NIL)


(DEF-MM-CONSTRAINT
 "ConveyanceRef_RFF_tag"
 |ConveyanceRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ShipToParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=ST].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipToParty_NAD_tag"
 |ShipToParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=SF].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipFromParty_NAD_tag"
 |ShipFromParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=UD].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "UltimateConsigneeParty_NAD_tag"
 |UltimateConsigneeParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |BuyerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "BuyerParty_NAD_tag"
 |BuyerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=MF].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "ManufacturerParty_NAD_tag"
 |ManufacturerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |DeliveryTerms_TOD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_TOD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.TOD(2000)"
 NIL)


(DEF-MM-CONSTRAINT
 "DeliveryTerms_TOD_tag"
 |DeliveryTerms_TOD|
 "The segment tag must be TOD"
 :OPERATION-BODY
 "self.segmentName = #TOD")


(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> INVOIC.SG26.FTX[FTX.4451=AAR](1230)"
 NIL)


(DEF-MM-CONSTRAINT
 "DeliveryTerms_FTX_tag"
 |DeliveryTerms_FTX|
 "The segment tag must be FTX"
 :OPERATION-BODY
 "self.segmentName = #FTX")


(DEF-MM-CLASS
 |TransportDetails_TDT|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportDetails_TDT.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT(510)"
 NIL)


(DEF-MM-CONSTRAINT
 "TransportDetails_TDT_tag"
 |TransportDetails_TDT|
 "The segment tag must be TDT"
 :OPERATION-BODY
 "self.segmentName = #TDT")


(DEF-MM-CLASS
 |PortOfDischarge_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=11].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_NAD_tag"
 |PortOfDischarge_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=11].LOC(240)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_LOC_tag"
 |PortOfDischarge_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |PortOfLoading_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=5].NAD(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfLoading_NAD_tag"
 |PortOfLoading_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PortOfLoading_LOC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_LOC.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=5].LOC(240)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfLoading_LOC_tag"
 |PortOfLoading_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContainerStuffingLocation_NAD.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ].NAD(1600)"
 NIL)


(DEF-MM-CONSTRAINT
 "ContainerStuffingLocation_NAD_tag"
 |ContainerStuffingLocation_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |GrossWeight_MEA2|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA2.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=AAD](670)"
 NIL)


(DEF-MM-CONSTRAINT
 "GrossWeight_MEA2_tag"
 |GrossWeight_MEA2|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GrossWeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GrossWeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=SQ](670)"
 NIL)


(DEF-MM-CONSTRAINT
 "GrossWeight_MEA_tag"
 |GrossWeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsLength_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsLength_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=LN](1140)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsLength_MEA_tag"
 |GoodsLength_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsWidth_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsWidth_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=WD](1140)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsWidth_MEA_tag"
 |GoodsWidth_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |GoodsHeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsHeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=HT](1140)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsHeight_MEA_tag"
 |GoodsHeight_MEA|
 "The segment tag must be MEA"
 :OPERATION-BODY
 "self.segmentName = #MEA")


(DEF-MM-CLASS
 |Packaging_PAC|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> INVOIC.SG14.PAC(660)"
 NIL)


(DEF-MM-CONSTRAINT
 "Packaging_PAC_tag"
 |Packaging_PAC|
 "The segment tag must be PAC"
 :OPERATION-BODY
 "self.segmentName = #PAC")


(DEF-MM-CLASS
 |Item_LIN|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_LIN.<br/> <strong>EDIpath:</strong> INVOIC.SG26.LIN(1100)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_LIN_tag"
 |Item_LIN|
 "The segment tag must be LIN"
 :OPERATION-BODY
 "self.segmentName = #LIN")


(DEF-MM-CLASS
 |Item_ALI|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_ALI.<br/> <strong>EDIpath:</strong> INVOIC.SG26.ALI(1170)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_ALI_tag"
 |Item_ALI|
 "The segment tag must be ALI"
 :OPERATION-BODY
 "self.segmentName = #ALI")


(DEF-MM-CLASS
 |Item_FTX|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_FTX.<br/> <strong>EDIpath:</strong> INVOIC.SG26.FTX[FTX.4451=AAA](1230)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_FTX_tag"
 |Item_FTX|
 "The segment tag must be FTX"
 :OPERATION-BODY
 "self.segmentName = #FTX")


(DEF-MM-CLASS
 |ItemNetWeight_MEA|
 :INVOIC
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemNetWeight_MEA.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=AAF](1140)"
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
 |BuyerParty_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=BY].NAD.C082(230:20)"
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
 |ConveyanceRef_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ConveyanceRef_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG9.SG11[RFF.1153=CRN].RFF.C506(570:10)"
 NIL)


(DEF-MM-CLASS
 |ASNRef_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ASNRef_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG30[RFF.1153=SI].RFF.C506(1400:10)"
 NIL)


(DEF-MM-CLASS
 |OrderRef_RFF_C506|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderRef_RFF_C506.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.RFF.C506(2090:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_TOD_C100|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_TOD_C100.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG47.TOD.C100(2000:30)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> INVOIC.SG26.FTX[FTX.4451=AAR].C108(1230:40)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails_TDT_C220|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C220.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT.C220(510:30)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails_TDT_C001|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C001.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT.C001(510:40)"
 NIL)


(DEF-MM-CLASS
 |TransportDetails_TDT_C040|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TransportDetails_TDT_C040.<br/> <strong>EDIpath:</strong> INVOIC.SG9.TDT.C040(510:50)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=11].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_NAD_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_NAD_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=11].NAD.C517(230:30)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=11].LOC.C517(240:20)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_NAD_C080|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_NAD_C080.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=5].NAD.C080(230:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_LOC_C517|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfLoading_LOC_C517.<br/> <strong>EDIpath:</strong> INVOIC.SG2[NAD.3035=CL,LOC.3327=5].LOC.C517(240:20)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C082|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C082.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ].NAD.C082(1600:20)"
 NIL)


(DEF-MM-CLASS
 |ContainerStuffingLocation_NAD_C058|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ContainerStuffingLocation_NAD_C058.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG35[NAD.3035=DEJ].NAD.C058(1600:30)"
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
 |GoodsMeasures_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsMeasures_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=SQ].C502(670:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsMeasures_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsMeasures_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG14.MEA[MEA.6313=SQ].C174(670:30)"
 NIL)


(DEF-MM-CLASS
 |TotalCustomsValue_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalCustomsValue_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.MOA.C516(2170:10)"
 NIL)


(DEF-MM-CLASS
 |TotalInvoiceValue_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object TotalInvoiceValue_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.MOA.C516(2170:10)"
 NIL)


(DEF-MM-CLASS
 |GoodsLength_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsLength_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=LN].C502(1140:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsLength_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsLength_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=LN].C174(1140:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsWidth_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsWidth_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=WD].C502(1140:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsWidth_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsWidth_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=WD].C174(1140:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsHeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsHeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=HT].C502(1140:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsHeight_MEA_C1742|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsHeight_MEA_C1742.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=HT].C174(1140:30)"
 NIL)


(DEF-MM-CLASS
 |GoodsHeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsHeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6311=HT].C174(1140:30)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C531|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C531.<br/> <strong>EDIpath:</strong> INVOIC.SG14.PAC.C531(660:20)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C402|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C402.<br/> <strong>EDIpath:</strong> INVOIC.SG14.PAC.C402(660:40)"
 NIL)


(DEF-MM-CLASS
 |Packaging_PAC_C202|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Packaging_PAC_C202.<br/> <strong>EDIpath:</strong> INVOIC.SG14.PAC.C202(660:30)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C186|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C186.<br/> <strong>EDIpath:</strong> INVOIC.SG26.QTY[QTY.6063=12].C186(1150:10)"
 NIL)


(DEF-MM-CLASS
 |Item_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG49.DTM[DTM.2005=17].C507(2110:10)"
 NIL)


(DEF-MM-CLASS
 |Item_LIN_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_LIN_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.LIN.C212(1100:30)"
 NIL)


(DEF-MM-CLASS
 |Item_IMD_C273|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_IMD_C273.<br/> <strong>EDIpath:</strong> INVOIC.SG26.IMD.C273(1130:30)"
 NIL)


(DEF-MM-CLASS
 |Item_MOA_C516|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_MOA_C516.<br/> <strong>EDIpath:</strong> INVOIC.SG26.SG27.MOA.C516(1260:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> INVOIC.BGM(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C006|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C006.<br/> <strong>EDIpath:</strong> INVOIC.BGM(20:20)"
 NIL)


(DEF-MM-CLASS
 |Message_DTM_C507|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_DTM_C507.<br/> <strong>EDIpath:</strong> INVOIC.DTM(30:10)"
 NIL)


(DEF-MM-CLASS
 |Item_PIA_C212|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_PIA_C212.<br/> <strong>EDIpath:</strong> INVOIC.SG26.PIA.C212(1110:20)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C502|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C502.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=AAF].C502(1140:20)"
 NIL)


(DEF-MM-CLASS
 |ItemNetWeight_MEA_C174|
 :INVOIC
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ItemNetWeight_MEA_C174.<br/> <strong>EDIpath:</strong> INVOIC.SG26.MEA[MEA.6313=AAF].C174(1140:30)"
 NIL)