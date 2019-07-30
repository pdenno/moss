;;; Created by MOSS tools at 2009-03-09 16:33:36.


(IN-PACKAGE :|309|)


(DEF-MM-CLASS
 |309container|
 :|309|
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ItemGrossWeight_SG6|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 6 content of the conceptual object ItemGrossWeight_SG6.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGVID.SGN10(181)"
 NIL)


(DEF-MM-CLASS
 |TransportEquipment_SG5|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 5 content of the conceptual object TransportEquipment_SG5.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGVID(161)"
 NIL)


(DEF-MM-CLASS
 |SellerParty_SG3|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object SellerParty_SG3.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SE](91)"
 NIL)


(DEF-MM-CLASS
 |ShipFromParty_SG3|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipFromParty_SG3.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SF](91)"
 NIL)


(DEF-MM-CLASS
 |ShipToParty_SG3|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 3 content of the conceptual object ShipToParty_SG3.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=ST](91)"
 NIL)


(DEF-MM-CLASS
 |BillOfLading_SG2|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 2 content of the conceptual object BillOfLading_SG2.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX(51)"
 NIL)


(DEF-MM-CLASS
 |EstimatedArrivalPortOfEntry_SG1|
 :|309|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object EstimatedArrivalPortOfEntry_SG1.<br/> <strong>EDIpath:</strong> 309.SGP4(41)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |ShipToParty_N1|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_N1.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=ST].N1(100)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_N3|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_N3.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=ST].N3(110)"
 NIL)




(DEF-MM-CLASS
 |ShipToParty_N4|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipToParty_N4.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=ST].N4(120)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_N1|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_N1.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SF].N1(100)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_N3|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_N3.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SF].N3(110)"
 NIL)




(DEF-MM-CLASS
 |ShipFromParty_N4|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ShipFromParty_N4.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SF].N4(120)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_N1|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_N1.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SE].N1(100)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_N3|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_N3.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SE].N3(110)"
 NIL)




(DEF-MM-CLASS
 |SellerParty_N4|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SellerParty_N4.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGN1[N1.98=SE].N4(120)"
 NIL)




(DEF-MM-CLASS
 |OrderNumber_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=CO](90)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=DO](90)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=BC](90)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_LX|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_LX.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.LX(60)"
 NIL)




(DEF-MM-CLASS
 SID_N9
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object SID_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=SI](90)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=BN](90)"
 NIL)




(DEF-MM-CLASS
 |ExportClearanceInstructions_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportClearanceInstructions_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=KD](90)"
 NIL)




(DEF-MM-CLASS
 |ExportDeclaration_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ExportDeclaration_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=ED](90)"
 NIL)




(DEF-MM-CLASS
 |UniqueConsignmentReference_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object UniqueConsignmentReference_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=CI](90)"
 NIL)




(DEF-MM-CLASS
 |ConsigneeFileNumber_N9|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ConsigneeFileNumber_N9.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.N9[N9.128=CG](90)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_VID|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_VID.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGVID.VID(170)"
 NIL)




(DEF-MM-CLASS
 |Seal_M7|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Seal_M7.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGVID.M7(180)"
 NIL)




(DEF-MM-CLASS
 |Packaging_M11|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Packaging_M11.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.M11(80)"
 NIL)




(DEF-MM-CLASS
 |ItemGrossWeight_N10|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ItemGrossWeight_N10.<br/> <strong>EDIpath:</strong> 309.SGP4.SGLX.SGVID.SGN10.N10(190)"
 NIL)




(DEF-MM-CLASS
 |Message_ST|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_ST.<br/> <strong>EDIpath:</strong> 309.ST(30)"
 NIL)




(DEF-MM-CLASS
 |Message_M10|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_M10.<br/> <strong>EDIpath:</strong> 309.M10(40)"
 NIL)




(DEF-MM-CLASS
 |EstimatedArrivalPortOfEntry_P4|
 :|309|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedArrivalPortOfEntry_P4.<br/> <strong>EDIpath:</strong> 309.SGP4.P4(50)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================