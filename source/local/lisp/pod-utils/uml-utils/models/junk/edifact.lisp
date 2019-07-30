
(in-package :edifact)


;;; This file is mostly hand-written.

;;; ===========  Abstract Containers ============
(def-mm-class |ProtoContainer| :EDIFACT  (MOF:|Element|)
 "An abstract container for the content of EDIFACT-structured data."
 ((|ediPath| :range ocl:|String| :multiplicity (1 1)
   :documentation "The EDIPath to this Container.")
  (|ctrRef| :range ocl:|OclAny| :multiplicity (1 1) :xmi-hidden t 
   :documentation "Reference to the container plan reference.")))

(setf (abstract-p (find-class '|ProtoContainer|)) T)

(def-mm-class |Container| :EDIFACT  (|ProtoContainer|)
 "An abstract container for the content of EDIFACT-structured data."
 ((|status| :range |PresenceRequirement| :multiplicity (1 1)
   :documentation  "#Mandatory or #Conditional indicating whether an instance must 
    be present in self.parent.")))

(setf (abstract-p (find-class '|Container|)) T)

(def-mm-class |ElementContainer| :EDIFACT  (|ProtoContainer|)
 "An abstract container for the content of an EDIFACT element."
 ((|value| :range ocl:|OclAny| :multiplicity (0 1)
   :documentation "The value, if any, that the element provides."
   :subsetted-properties ((MOF:|Element| MOF:|ownedElement|)))
  (|elementName| :range |MOSSElementNumber| :multiplicity (1 1)
   :documentation "The element (TDED) number of the element.")))

(setf (abstract-p (find-class '|ElementContainer|)) T)

(def-mm-enum |PresenceRequirement| :edifact nil (|Conditional| |Mandatory|))
;(def-mm-enum |DataTypeSpec| :edifact NIL (|Alphanumeric| |Numeric|))

(def-mm-class |CompositeContainer| :EDIFACT (|Container|)
 "An abstract container for the content of an EDIFACT composite element."
 ((|compositeName| :range |MOSSCompositeNumber| :multiplicity (1 1)
   :documentation "The name of the EDIFACT composite element for which this is an instance.")))

(setf (abstract-p (find-class '|CompositeContainer|)) T)

(def-mm-class |SegmentContainer| :EDIFACT (|Container|)
 "An abstract container for the content of an EDIFACT segment."
 ((|tag| :range |MOSSTag| :multiplicity (1 1)
   :documentation "The EDIFACT segment tag (a 'name') of this segment.")
  (|qualifiers| :range ocl:|String| :multiplicity (0 -1)
   :documentation "Constraints on element values of this segment that are 
    required for membership in its type.")
  (|canBeTrigger| :range ocl:|Boolean| :multiplicity (1 1)
   :documentation "True if the segment represented by this SegmentContainer can 
    be a segment group trigger.")))

(setf (abstract-p (find-class '|SegmentContainer|)) T)

(def-mm-class |SegmentGroupContainer| :EDIFACT (|Container|) 
 "An abstract container for the content of an EDIFACT segment group."
 ((|qualifiers| :range ocl:|String| :multiplicity (0 -1)
   :documentation "Constraints on element values of this segment group that are 
    required for membership in its type.")
  (|triggerSegments| :range |SegmentContainer| :multiplicity (1 -1)
   :documentation  "Segments that can serve as the trigger segment for this SegmentGroupContainer.")
  (|segmentGroupNumber| :range ocl:|Integer| :multiplicity (1 1)
   :documentation "The segment group number of this SegmentGroupContainer.")))

(setf (abstract-p (find-class '|SegmentGroupContainer|)) T)

(def-mm-class |MessageContainer| :EDIFACT (|ProtoContainer|)
 "An abstract container for the content of an EDIFACT message."
 ((|name| :range ocl:|String| :multiplicity (1 1)
   :documentation  "The name given to this instance of the message type.")
  (|EDIFACTversion| :range ocl:|String| :multiplicity (1 1)
   :documentation  "The version of the EDIFACT of which this message type is a MIG."
   :default "D.05B")
  (|headerSegments| :range |SegmentContainer| :multiplicity (3 3)
   :documentation "The UNA, UNB, an UNH segments of the message.")
  (|payloadSegments| :range |Container| :multiplicity (1 -1)
   :documentation  "The Segment and SegmentGroup containers of the payload.")
  (|trailerSegments| :range |SegmentContainer| :multiplicity (2 2)
   :documentation "The UNT, UNZ, segments of the message.")))

(setf (abstract-p (find-class '|MessageContainer|)) T)


(DEF-MM-ENUM |MOSSTag| :EDIFACT NIL 
	     (ALI BGM CPS DTM EQD FTX GEI IMD LIN LOC MEA MOA NAD PAC 
		  PCI PIA QTY RFF SEL SEQ TDT TOD UNS) 
	     "Segment tags used in MOSS messages.")

(DEF-MM-ENUM |MOSSCompositeNumber| :EDIFACT NIL 
	     (C001 C002 C006 C040 C058 C059 C080 C082 C100 C106 C108 C174 
		   C186 C202 C210 C212 C220 C222 C224 C237 C273 C402 C502 
		   C506 C507 C516 C517 C531 C819) 
	     "Composite elements used in MOSS messages.")

;;; This one typically needs a little editing.
(DEF-MM-ENUM |MOSSElementNumber| :EDIFACT NIL 
	     (E1000 E1001 E1004 E1082 E1153 E1154 E1156 E1225 E1229 E2005 
		      E2379 E2380 E3035 E3036 E3039 E3042 E3055 E3124 E3127 
		      E3128 E3164 E3207 E3225 E3227 E3228 E3229 E3239 E3251 
		      E4053 E4183 E4215 E4440 E4451 E5004 E5025 E6060 E6063 
		      E6311 E6313 E6314 E6345 E6411 E7008 E7064 E7065 E7073 
		      E7077 E7102 E7140 E7143 E7164 E7166 E7224 E7233 E8051 
		      E8053 E8067 E8155 E8179 E8212 E8260 E8281 E8453 E9213 
		      E9308 E8178 E4347) ; E8178, E4347 added. Why (in INVOIC).
	     "TDED elements used in MOSS messages.")


