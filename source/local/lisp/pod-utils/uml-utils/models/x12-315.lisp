;;; Created by MOSS tools at 2009-03-09 16:33:38.


(IN-PACKAGE :|315|)


(DEF-MM-CLASS
 |315container|
 :|315|
 (|MessageContainer|)
 "A container for the content of a message, its header, trailer, and 
      immediately visible segments and segment groups."
 NIL)
;;;=========================================
;;;    ---- Segment Group Containers ----
;;;=========================================


(DEF-MM-CLASS
 |PortOfDischarge_SG1|
 :|315|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object PortOfDischarge_SG1.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=1](501)"
 NIL)


(DEF-MM-CLASS
 |PortOfLoading_SG1|
 :|315|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object PortOfLoading_SG1.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=L](501)"
 NIL)


(DEF-MM-CLASS
 |DeliveryTerms_SG1|
 :|315|
 (|SegmentGroupContainer|)
 "A SegmentGroupContainer for the segment group 1 content of the conceptual object DeliveryTerms_SG1.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=M](501)"
 NIL)
;;;=========================================
;;;    ---- Segment Containers ----
;;;=========================================


(DEF-MM-CLASS
 |OrderNumber_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OrderNumber_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=CO](300)"
 NIL)




(DEF-MM-CLASS
 |DeliveryOrderNumber_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryOrderNumber_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=DO](300)"
 NIL)




(DEF-MM-CLASS
 |ContractNumber_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ContractNumber_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=BC](300)"
 NIL)




(DEF-MM-CLASS
 |BillOfLading_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BillOfLading_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=BM](300)"
 NIL)




(DEF-MM-CLASS
 |BookingNumber_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object BookingNumber_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=BN](300)"
 NIL)




(DEF-MM-CLASS
 |OceanCarriageTransport_Q2|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object OceanCarriageTransport_Q2.<br/> <strong>EDIpath:</strong> 315.Q2(400)"
 NIL)




(DEF-MM-CLASS
 |TransportEquipment_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object TransportEquipment_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=OC](300)"
 NIL)




(DEF-MM-CLASS
 |Seal_N9|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Seal_N9.<br/> <strong>EDIpath:</strong> 315.N9[N9.128=SN](300)"
 NIL)




(DEF-MM-CLASS
 |PortOfDischarge_R4|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfDischarge_R4.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=1].R4(600)"
 NIL)




(DEF-MM-CLASS
 |DeliveryTerms_R4|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object DeliveryTerms_R4.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=M].R4(600)"
 NIL)




(DEF-MM-CLASS
 |PortOfLoading_R4|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object PortOfLoading_R4.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=L].R4(600)"
 NIL)




(DEF-MM-CLASS
 |Message_ST|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object Message_ST.<br/> <strong>EDIpath:</strong> 315.ST(100)"
 NIL)




(DEF-MM-CLASS
 |EstimatedDeliveryDate_DTM|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedDeliveryDate_DTM.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=M].DTM(700)"
 NIL)




(DEF-MM-CLASS
 |ActualArrivalPortOfLoadingDate_DTM|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object ActualArrivalPortOfLoadingDate_DTM.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=L].DTM(700)"
 NIL)




(DEF-MM-CLASS
 |EstimatedArrivalPortOfDischargeDate_DTM|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object EstimatedArrivalPortOfDischargeDate_DTM.<br/> <strong>EDIpath:</strong> 315.SGR4[R4.115=1].DTM(700)"
 NIL)




(DEF-MM-CLASS
 |MilestoneReporting_B4|
 :|315|
 (|SegmentContainer|)
 "A SegmentContainer for the content of the conceptual object MilestoneReporting_B4.<br/> <strong>EDIpath:</strong> 315.B4(200)"
 NIL)


;;;=========================================
;;;    ---- Composite Containers ----
;;;=========================================