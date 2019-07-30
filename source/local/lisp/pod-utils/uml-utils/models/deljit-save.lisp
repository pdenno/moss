;;; Created by MOSS tools at 2008-01-28 17:53:14.


(IN-PACKAGE :DELJIT)


(DEF-MM-CLASS
 |DELJITcontainer|
 :DELJIT
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |Item6|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object Item6.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=52](450)"
 NIL)


(DEF-MM-CLASS
 |Item5|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object Item5.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=1](450)"
 NIL)


(DEF-MM-CLASS
 |Item4|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object Item4.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=12](450)"
 NIL)


(DEF-MM-CLASS
 |Item3|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object Item3.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21](450)"
 NIL)


(DEF-MM-CLASS
 |Item2|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 12 content of the conceptual object Item2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113,DTM.2005=17](450)"
 NIL)


(DEF-MM-CLASS
 |OrderRef|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 8 content of the conceptual object OrderRef.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG8[RFF.1153=ON](340)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object GoodsVolume.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.(220)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 7 content of the conceptual object DeliveryTerms.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.(250)"
 NIL)


(DEF-MM-CLASS
 |Packaging|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object Packaging.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.(200)"
 NIL)


(DEF-MM-CLASS
 |Item|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 4 content of the conceptual object Item.<br/> <strong>EDIpath:</strong> DELJIT.SG4.(150)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PlaceOfDelivery.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=7](80)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object PortOfDischarge.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=11](80)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ManufacturerParty.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF](80)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BuyerParty.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY](80)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object UltimateConsigneeParty.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD](80)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipFromParty.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF](80)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object ShipToParty.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST](80)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterNumber|
 :DELJIT
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object BuyerPartyImporterNumber.<br/> <strong>EDIpath:</strong> DELJIT.SG1.(50)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |Message_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_DTM.<br/> <strong>EDIpath:</strong> DELJIT.DTM(30)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_DTM_tag"
 |Message_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Message_BGM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_BGM.<br/> <strong>EDIpath:</strong> DELJIT.BGM(20)"
 NIL)


(DEF-MM-CONSTRAINT
 "Message_BGM_tag"
 |Message_BGM|
 "The segment tag must be BGM"
 :OPERATION-BODY
 "self.segmentName = #BGM")


(DEF-MM-CLASS
 |Item_DTM2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_DTM2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113,DTM.2005=17].DTM(480)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_DTM2_tag"
 |Item_DTM2|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Item_QTY5|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY5.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113,DTM.2005=17].QTY(460)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY5_tag"
 |Item_QTY5|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |Item_QTY4|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY4.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21].QTY(460)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY4_tag"
 |Item_QTY4|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |Item_DTM|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_DTM.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=12].DTM(480)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_DTM_tag"
 |Item_DTM|
 "The segment tag must be DTM"
 :OPERATION-BODY
 "self.segmentName = #DTM")


(DEF-MM-CLASS
 |Item_QTY3|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY3.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=12].QTY(460)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY3_tag"
 |Item_QTY3|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |Item_QTY2|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY2.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=1].QTY(460)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY2_tag"
 |Item_QTY2|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |Item_QTY|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_QTY.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=52].QTY(460)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_QTY_tag"
 |Item_QTY|
 "The segment tag must be QTY"
 :OPERATION-BODY
 "self.segmentName = #QTY")


(DEF-MM-CLASS
 |GoodsVolume_PCI|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object GoodsVolume_PCI.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.PCI(230)"
 NIL)


(DEF-MM-CONSTRAINT
 "GoodsVolume_PCI_tag"
 |GoodsVolume_PCI|
 "The segment tag must be PCI"
 :OPERATION-BODY
 "self.segmentName = #PCI")


(DEF-MM-CLASS
 |OrderRef_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderRef_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG8[RFF.1153=ON].RFF(350)"
 NIL)


(DEF-MM-CONSTRAINT
 "OrderRef_RFF_tag"
 |OrderRef_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |BuyerPartyImporterNumber_RFF|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerPartyImporterNumber_RFF.<br/> <strong>EDIpath:</strong> DELJIT.SG1.RFF(60)"
 NIL)


(DEF-MM-CONSTRAINT
 "BuyerPartyImporterNumber_RFF_tag"
 |BuyerPartyImporterNumber_RFF|
 "The segment tag must be RFF"
 :OPERATION-BODY
 "self.segmentName = #RFF")


(DEF-MM-CLASS
 |ShipToParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipToParty_NAD_tag"
 |ShipToParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |ShipFromParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "ShipFromParty_NAD_tag"
 |ShipFromParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UltimateConsigneeParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "UltimateConsigneeParty_NAD_tag"
 |UltimateConsigneeParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |BuyerParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BuyerParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "BuyerParty_NAD_tag"
 |BuyerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |ManufacturerParty_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ManufacturerParty_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "ManufacturerParty_NAD_tag"
 |ManufacturerParty_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |DeliveryTerms_FTX|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_FTX.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.FTX[FTX.4451=AAR](310)"
 NIL)


(DEF-MM-CONSTRAINT
 "DeliveryTerms_FTX_tag"
 |DeliveryTerms_FTX|
 "The segment tag must be FTX"
 :OPERATION-BODY
 "self.segmentName = #FTX")


(DEF-MM-CLASS
 |PortOfDischarge_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=11].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_NAD_tag"
 |PortOfDischarge_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PortOfDischarge_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=11].LOC(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "PortOfDischarge_LOC_tag"
 |PortOfDischarge_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |PlaceOfDelivery_NAD|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_NAD.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=7].NAD(90)"
 NIL)


(DEF-MM-CONSTRAINT
 "PlaceOfDelivery_NAD_tag"
 |PlaceOfDelivery_NAD|
 "The segment tag must be NAD"
 :OPERATION-BODY
 "self.segmentName = #NAD")


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PlaceOfDelivery_LOC.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=7].LOC(100)"
 NIL)


(DEF-MM-CONSTRAINT
 "PlaceOfDelivery_LOC_tag"
 |PlaceOfDelivery_LOC|
 "The segment tag must be LOC"
 :OPERATION-BODY
 "self.segmentName = #LOC")


(DEF-MM-CLASS
 |Packaging_PAC|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_PAC.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.PAC(210)"
 NIL)


(DEF-MM-CONSTRAINT
 "Packaging_PAC_tag"
 |Packaging_PAC|
 "The segment tag must be PAC"
 :OPERATION-BODY
 "self.segmentName = #PAC")


(DEF-MM-CLASS
 |Item_SEQ|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_SEQ.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SEQ(160)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_SEQ_tag"
 |Item_SEQ|
 "The segment tag must be SEQ"
 :OPERATION-BODY
 "self.segmentName = #SEQ")


(DEF-MM-CLASS
 |Item_LIN|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_LIN.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.LIN(260)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_LIN_tag"
 |Item_LIN|
 "The segment tag must be LIN"
 :OPERATION-BODY
 "self.segmentName = #LIN")


(DEF-MM-CLASS
 |Item_ALI|
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Item_ALI.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.ALI(290)"
 NIL)


(DEF-MM-CONSTRAINT
 "Item_ALI_tag"
 |Item_ALI|
 "The segment tag must be ALI"
 :OPERATION-BODY
 "self.segmentName = #ALI")


(DEF-MM-CLASS
 NIL_BGM
 :DELJIT
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object NIL_BGM.<br/> <strong>EDIpath:</strong> DELJIT.BGM(20)"
 NIL)


(DEF-MM-CONSTRAINT
 "NIL_BGM_tag"
 NIL_BGM
 "The segment tag must be BGM"
 :OPERATION-BODY
 "self.segmentName = #BGM")
;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipToParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=ST].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ShipFromParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=SF].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |UltimateConsigneeParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object UltimateConsigneeParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=UD].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |BuyerParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=BY].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |BuyerPartyImporterNumber_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object BuyerPartyImporterNumber_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG1.RFF.C506(60:10)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C082|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C082.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C082(90:20)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C059|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C059.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C059(90:50)"
 NIL)


(DEF-MM-CLASS
 |ManufacturerParty_NAD_C819|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object ManufacturerParty_NAD_C819.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=MF].NAD.C819(90:70)"
 NIL)


(DEF-MM-CLASS
 |OrderRef_RFF_C506|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object OrderRef_RFF_C506.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG8[RFF.1153=ON].RFF.C506(350:10)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_FTX_C108|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object DeliveryTerms_FTX_C108.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.FTX[FTX.4451=AAR].C108(310:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=11].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_NAD_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_NAD_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=11].NAD.C517(90:30)"
 NIL)


(DEF-MM-CLASS
 |PortOfDischarge_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PortOfDischarge_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=11].LOC.C517(100:20)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_NAD_C080|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_NAD_C080.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=7].NAD.C080(90:40)"
 NIL)


(DEF-MM-CLASS
 |PlaceOfDelivery_LOC_C517|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object PlaceOfDelivery_LOC_C517.<br/> <strong>EDIpath:</strong> DELJIT.SG2[NAD.3035=CL,LOC.3327=7].LOC.C517(100:20)"
 NIL)


(DEF-MM-CLASS
 |GoodsVolume_PCI_C210|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object GoodsVolume_PCI_C210.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG5.SG6.PCI.C210(230:20)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C1865|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C1865.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=52].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C1864|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C1864.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=1].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C1863|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C1863.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=12].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |Item_DTM_C5072|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_DTM_C5072.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=12].DTM.C507(480:10)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C1862|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C1862.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=21].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |Item_QTY_C186|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_QTY_C186.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113,DTM.2005=17].QTY.C186(460:10)"
 NIL)


(DEF-MM-CLASS
 |Item_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.SG12[QTY.6063=113,DTM.2005=17].DTM.C507(480:10)"
 NIL)


(DEF-MM-CLASS
 |Item_LIN_C212|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Item_LIN_C212.<br/> <strong>EDIpath:</strong> DELJIT.SG4.SG7.LIN.C212(260:30)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C002|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C002.<br/> <strong>EDIpath:</strong> DELJIT.BGM(20:10)"
 NIL)


(DEF-MM-CLASS
 |Message_BGM_C106|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_BGM_C106.<br/> <strong>EDIpath:</strong> DELJIT.BGM(20:20)"
 NIL)


(DEF-MM-CLASS
 |Message_DTM_C507|
 :DELJIT
 (|CompositeContainer|)
 "A CompositeContainer for the content of the conceptual object Message_DTM_C507.<br/> <strong>EDIpath:</strong> DELJIT.DTM(30:10)"
 NIL)