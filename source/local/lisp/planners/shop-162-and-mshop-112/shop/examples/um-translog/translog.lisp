(make-domain 'translog
   '(
      (:operator (!assert ?g)
                 ()
                 ?g
	 	 0)

      (:operator (!remove ?g)
                 (?g)
                 ()
		 0)

      (:method (transfer ?p ?l) 
	       ()
	      '((!assert ((tasks (at-package ?p ?l))))))
 
      (:method (do-plan) 
	       ()
	      '((add-waits) (do-plan1)))

      (:method (add-waits) 
	       (:first (at-vehicle ?v ?someplace) 
		       (not (wait-on-vehicle ?v ?x)))
	      '((!assert ((wait-on-vehicle ?v 0)))
		(add-waits))
	       ()
	      '())

      (:method (do-plan1)
	       ((tasks ?sometasks . ?moretasks))
	      '(?sometasks 
		(do-plan1))
	       ()
	      '())

(:operator (!open-door ?vehicle)
	   ((door-closed ?vehicle))
           ((door-open ?vehicle))
)

(:operator (!close-door ?vehicle)
	   ((door-open ?vehicle))
	   ((door-closed ?vehicle))
)

;---------------------------------------------------

(:operator (!load-package ?package ?vehicle ?location)
	   (
		  (at-package ?package ?location))  
	   (  
                  (at-package ?package ?vehicle))
)

(:operator (!unload-package ?package ?vehicle ?location)
	   (
		 (at-package ?package ?vehicle))  
	   (  
		 (at-package ?package ?location))
)

;---------------------------------------------------

(:operator (!pick-up-package-ground ?package ?cart ?location)
	   (
		  (empty ?cart)
		  (at-package ?package ?location))
	   (  
                  (at-package ?package ?cart))
)

(:operator (!put-down-package-ground ?package ?cart ?location)
	   (
		  (at-package ?package ?cart))
	   (  
                  (empty ?cart)
		  (at-package ?package ?location))
)


(:operator (!pick-up-package-vehicle ?package ?cart ?vehicle ?location)
	   (
			(empty ?cart)
			(at-package ?package ?vehicle))
	   (  
		     (at-package ?package ?cart))
)

(:operator (!put-down-package-vehicle ?package ?cart ?vehicle ?location)
	   (
		     (at-package ?package ?cart))
	   (  
		     (empty ?cart)
		     (at-package ?package ?vehicle))
)

;---------------------------------------------------

(:operator (!connect-chute ?vehicle)
	   ((chute-disconnected ?vehicle))
	   (  
	     (chute-connected ?vehicle))
)

(:operator (!disconnect-chute ?vehicle)
	   ((chute-connected ?vehicle))
	   ((chute-disconnected ?vehicle))
)

;---------------------------------------------------

(:operator (!fill-hopper ?package ?vehicle ?location)
	   (
		     (at-package ?package ?location))
	   (  
		     (at-package ?package ?vehicle))
)

(:operator (!empty-hopper ?package ?vehicle ?location)
	   (
			(at-package ?package ?vehicle))
	   (  
		     (at-package ?package ?location))
)

;---------------------------------------------------

(:operator (!raise-ramp ?vehicle)
	   ((ramp-down ?vehicle))
	   ((ramp-up ?vehicle))
)

(:operator (!lower-ramp ?vehicle)
	   ((ramp-up ?vehicle))  
	   ((ramp-down ?vehicle))
)

;---------------------------------------------------

(:operator (!fill-trough ?vehicle)
	   ()  
	   ((trough-full ?vehicle))
)

;---------------------------------------------------

(:operator (!load-livestock ?package ?vehicle ?location)
	   (
		     (at-package ?package ?location)
                     (clean-interior ?vehicle))  
	   (
		     (at-package ?package ?vehicle))
)

(:operator (!unload-livestock ?package ?vehicle ?location)
	   (
			(at-package ?package ?vehicle)
                        (trough-full ?vehicle))
	   (  
		     (at-package ?package ?location))
)

;---------------------------------------------------

(:operator (!do-clean-interior ?vehicle)
           ()
	   ((clean-interior ?vehicle))
)

;---------------------------------------------------

(:operator (!load-cars ?package ?vehicle ?location)
	   (
                     (at-package ?package ?location))
	   (  
	          (at-package ?package ?vehicle))
)

(:operator (!unload-cars ?package ?vehicle ?location)
	   (
		     (at-package ?package ?vehicle))
	   (  
	          (at-package ?package ?location))
)

;---------------------------------------------------

(:operator (!connect-hose ?vehicle)
           ((hose-disconnected ?vehicle))
	   ((hose-connected ?vehicle))
)

(:operator (!disconnect-hose ?vehicle)
	   ((hose-connected ?vehicle))
	   ((hose-disconnected ?vehicle))
)

;---------------------------------------------------

(:operator (!open-valve ?vehicle)
           ((valve-closed ?vehicle))
	   ((valve-open ?vehicle))
)

(:operator (!close-valve ?vehicle)
           ((valve-open ?vehicle))
	   ((valve-closed ?vehicle))
)

;---------------------------------------------------

(:operator (!fill-tank ?vehicle ?package ?location)
           ((at-package ?package ?location))
	   (  
		     (at-package ?package ?vehicle))
)

(:operator (!empty-tank ?vehicle ?package ?location)
	   (
		     (at-package ?package ?vehicle))
	   (  
		     (at-package ?package ?location))
)

;---------------------------------------------------
(:operator (!move-vehicle ?vehicle ?ol ?dl ?r)
	   ((at-vehicle ?vehicle ?ol))
	   ((at-vehicle ?vehicle ?dl))
)

;---------------------------------------------------

(:operator (!attach-train-car ?train ?car ?location)
	   (         (at-vehicle ?car ?location))  
	   (  
                     (at-vehicle ?car ?train))
)

(:operator (!detach-train-car ?train ?car ?location)
	   (
	             (at-vehicle ?car ?train))
	   (  
		     (at-vehicle ?car ?location))
)

;---------------------------------------------------

(:operator (!attach-conveyor-ramp ?vehicle ?ramp ?location)
	   (
			 (ramp-available ?ramp))
	   (  
                     (ramp-connected ?vehicle ?ramp ?location))
)

(:operator (!detach-conveyor-ramp ?vehicle ?ramp ?location)
	   (
                         (ramp-connected ?vehicle ?ramp ?location))
	   (  
		     ( ramp-available ?ramp))
)

;----------------------

(:operator (!affix-warning-signs  ?vehicle)
           ()
	   ((warning-signs-affixed  ?vehicle))
)

(:operator (!remove-warning-signs  ?vehicle)
	   ((warning-signs-affixed  ?vehicle))
           ()
)

;----------------------

(:operator (!post-guard-outside ?vehicle)
           ((guard-inside ?vehicle))
	   ((guard-outside ?vehicle))
)

(:operator (!post-guard-inside ?vehicle)
           ((guard-outside ?vehicle))
	   ((guard-inside ?vehicle))
)

(:operator (!remove-guard ?vehicle)
	   ((guard-outside ?vehicle)
            (guard-inside ?vehicle))
           ()
)

;----------------------

(:operator (!decontaminate-interior ?vehicle)
           ()
	   ((decontaminated-interior ?vehicle))
)


(:operator (!obtain-permit ?package)
	   ()
           ((have-permit ?package))
)

(:operator (!collect-fees ?package)
	   ()
           ((fees-collected ?package))
)

(:operator (!collect-insurance ?package)
           ()
	   ((insured ?package))
)

(:operator (!deliver ?package)
	   ((have-permit ?package)
            (fees-collected ?package)
	    (insured ?package))
           ()
)

;;--------------------------------------------------------

(:method (door-open ?vehicle)
	 ((door-open ?vehicle))
	'()
	 ()
	'((!open-door ?vehicle)))

(:method (door-close ?vehicle)
	 ((door-closed ?vehicle))
	'()
	 ()
	'((!close-door ?vehicle)))

;--------------------------------------------

(:method (chute-connected ?vehicle)
	 ((chute-connected ?vehicle))
	'()
	 ()
	'((!connect-chute ?vehicle)))

(:method (chute-disconnected ?vehicle)
	 ((chute-disconnected ?vehicle))
	'()
	 ()
	'((!disconnect-chute ?vehicle)))

;--------------------------------------------

(:method (hose-connected ?vehicle)
	 ((hose-connected ?vehicle))
	'()
	 ()
	'((!connect-hose ?vehicle)))

(:method (hose-disconnected ?vehicle)
	 ((hose-disconnected ?vehicle))
	'()
	 ()
	'((!disconnect-hose ?vehicle)))

;--------------------------------------------

(:method (valve-open ?vehicle)
	 ((valve-open ?vehicle))
	'()
	 ()
	'((!open-valve ?vehicle)))

(:method (valve-close ?vehicle)
	 ((valve-closed ?vehicle))
	'()
	 ()
	'((!close-valve ?vehicle)))

;--------------------------------------------

(:method (ramp-down ?vehicle)
	 ((ramp-down ?vehicle))
	'()
	 ()
	'((!lower-ramp ?vehicle)))

(:method (ramp-up ?vehicle)
	 ((ramp-up ?vehicle))
	'()
	 ()
	'((raise-ramp ?vehicle)))

;--------------------------------------------

(:method (trough-full ?vehicle)
	 ((trough-full ?vehicle))
	'()
	 ()
	'((!fill-trough ?vehicle)))

;--------------------------------------------

(:method (clean-interior ?vehicle)
	 ((clean-interior ?vehicle))
	'()
	 ()
	'((!do-clean-interior ?vehicle)))

;--------------------------------------------

(:method (ramp-connected ?vehicle ?ramp ?location)
	 ((ramp-connected ?vehicle ?ramp ?location))
	'()
	 ()
	'((!attach-conveyor-ramp ?vehicle ?ramp ?location)))

(:method (ramp-disconnected ?vehicle ?ramp ?location)
	 ((ramp-available ?ramp))
	'()
	 ()
	'((!detach-conveyor-ramp ?vehicle ?ramp ?location)))

;--------------------------------------------

(:method (guard-outside ?vehicle)
	 ((guard-outside ?vehicle))
	'()
	 ()
	'((!post-guard-outside ?vehicle)))

(:method (remove-guard ?vehicle)
	 ((not (guard-inside ?vehicle))
	  (not (guard-outside ?vehicle)))
	'()
	 ()
	'((!remove-guard ?vehicle)))

(:method (guard-inside ?vehicle)
	 ((guard-inside ?vehicle))
	'()
	 ()
	'((!post-guard-inside ?vehicle)))

;--------------------------------------------

(:method (warning-signs-affixed ?vehicle)
	 ((warning-signs-affixed ?vehicle))
	'()
	 ()
	'((!affix-warning-signs ?vehicle)))

(:method (remove-warning-signs ?vehicle)
	 ((not (warning-signs-affixed ?vehicle)))
	'()
	 ()
	'((!remove-warning-signs ?vehicle)))

;--------------------------------------------

(:method (decontaminated-interior  ?vehicle)
	 ((decontaminated-interior ?vehicle))
	'()
	 ()
	 ((!decontaminate-interior ?vehicle)))

;--------------------------------------------

;;; top-level declare-method: used for top-level goal
(:method (AT-PACKAGE ?package ?destination)
	 ((at-package ?package ?destination)
	  (tasks (at-package ?package ?destination) . ?moretasks))
	'((!remove (tasks (at-package ?package ?destination) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((at-package ?package ?origin)
	  (tasks (at-package ?package ?destination) . ?moretasks))
	'((!remove (tasks (at-package ?package ?destination) . ?moretasks))
	  (!assert ((tasks (transport ?package ?origin ?destination) 
			    . ?moretasks)))))

(:method (TRANSPORT ?package ?origin ?destination)
	 ((same ?origin ?destination)
	  (tasks (transport ?package ?origin ?destination) . ?moretasks))
	'((!remove (tasks (transport ?package ?origin ?destination) 
			  . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (transport ?package ?origin ?destination) . ?moretasks))
	'((!remove (tasks (transport ?package ?origin ?destination) 
			  . ?moretasks))
	  (!assert ((tasks (pickup ?package)
			   (carry ?package ?origin ?destination)
			   (deliver ?package)
			   . ?moretasks)))))

(:method (deliver ?p) 
	 ((tasks (deliver ?p) . ?moretasks))
	'((!deliver ?p)
	  (!remove (tasks (deliver ?p) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))
	 
;------------------------------
; PICKUP DECLARE-METHODS
;------------------------------

(:method (PICKUP ?package)  
	 ((tasks (pickup ?package) . ?moretasks))
	'((!collect-fees ?package)
	  (!remove (tasks (pickup ?package) . ?moretasks))
	  (!assert ((tasks (handle-insurance ?package)
			   (handle-hazardous ?package)
			   . ?moretasks)))))

;------------------------------

(:method (HANDLE-INSURANCE ?package)  
	 ((type ?package valuable)
	  (tasks (handle-insurance ?package) . ?moretasks))
	'((!collect-insurance ?package)
	  (!remove (tasks (handle-insurance ?package) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (handle-insurance ?package) . ?moretasks))
	'((!remove (tasks (handle-insurance ?package) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))

;--------------------------

(:method (HANDLE-HAZARDOUS ?package)  
	 ((type ?package hazardous)
	  (tasks (handle-hazardous ?package) . ?moretasks))
	'((!obtain-permit ?package)
	  (!remove (tasks (handle-hazardous ?package) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (handle-hazardous ?package) . ?moretasks))
	'((!remove (tasks (handle-hazardous ?package) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))


;--------------------------
;  CARRY DECLARE-METHODS - TOP LEVEL.  ** THESE BIND TCENTERS **
;--------------------------

(:method (CARRY ?package ?origin ?destination)
	 ((tasks (carry ?package ?origin ?destination) . ?moretasks))
	'((!remove (tasks (carry ?package ?origin ?destination) . ?moretasks))
	  (!assert ((tasks (carry-direct ?package ?origin ?destination) 
			   . ?moretasks)))))


;;; 2 carry: 
;;;?origin (tcenter, not hub) -> ?destination (tcenter, not hub)	
(:method (CARRY ?package  ?origin  ?destination)  
	 ((tasks (carry ?package ?origin ?destination) . ?moretasks)
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?dcity)
	  (different ?ocity ?dcity)
	  (type ?origin tcenter)
	  (type ?destination tcenter)
	  (not (type ?origin hub))
	  (not (type ?destination hub))
	  (available ?origin)
	  (available ?destination))
	'((!remove (tasks (carry ?package ?origin ?destination) . ?moretasks))
	  (!assert ((tasks (carry-via-hub ?package ?origin ?destination) 
			   . ?moretasks)))))


;;; 3 carry: 
;;;?origin (not tcenter) -> ?tcenter -> ?destination (tcenter)
(:method (CARRY ?package ?origin ?destination)  
	 ((tasks (carry ?package ?origin ?destination) . ?moretasks)
	  (not (type ?origin tcenter))
	  (not (type ?destination tcenter))
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?dcity)
	  (different ?ocity ?dcity)
	  (serves ?tcenter ?ocity)
	  (type ?tcenter tcenter)
	  (type ?destination ?tt)
	  (different ?tt tcenter)
	  (available ?tcenter)
	  (available ?destination))
	'((!remove (tasks (carry ?package ?origin ?destination) . ?moretasks))
	  (!assert ((tasks (carry-direct ?package ?origin ?tcenter) 
			  (carry-between-tcenters ?package ?tcenter 
						  ?destination) 
			  . ?moretasks)))))


;;; 4 carry: 
;;; ?origin (tcenter) -> ?tcenter -> ?destination (not tcenter)
(:method (CARRY ?package ?origin ?destination)  
	 ((tasks (carry ?package ?origin ?destination) . ?moretasks)
          (TYPE ?origin      TCENTER)
          (not (TYPE ?destination TCENTER))
          (IN-CITY ?origin ?ocity)
          (IN-CITY ?destination ?dcity)
          (different ?ocity ?dcity)
          (SERVES ?tcenter ?dcity)
	  (TYPE ?tcenter TCENTER)
          (TYPE ?origin ?tt)
          (TYPE ?tcenter ?tt)
          (different ?tt TCENTER)
          (different ?tcenter ?origin)
          (AVAILABLE ?origin)
          (AVAILABLE ?tcenter))
	'((!remove (tasks (carry ?package ?origin ?destination) . ?moretasks))
	  (!assert ((tasks (carry-between-tcenters ?package ?origin ?tcenter) 
			  (carry-direct ?package ?tcenter ?destination) 
			  . ?moretasks)))))


;;; carry: 
;; ?origin (not tcenter) -> 
;;       ?tcenter1 -> ?tcenter2 -> ?destination (not tcenter)
(:method (CARRY ?package  ?origin  ?destination)  
	 ((tasks (carry ?package ?origin ?destination) . ?moretasks)
          (not (TYPE ?origin      TCENTER))
          (not (TYPE ?destination TCENTER))
          (IN-CITY ?origin ?ocity)
          (IN-CITY ?destination ?dcity)
          (different ?ocity ?dcity)
          (SERVES ?tcenter1 ?ocity)
          (SERVES ?tcenter2 ?dcity)
	  (TYPE ?tcenter1 TCENTER)
          (TYPE ?tcenter1 ?tt)
          (different ?tt TCENTER)
          (TYPE ?tcenter2 ?tt)
	  (TYPE ?tcenter2 TCENTER)
          (AVAILABLE ?tcenter1)
          (AVAILABLE ?tcenter2))
	'((!remove (tasks (carry ?package ?origin ?destination) . ?moretasks))
	  (!assert ((tasks (carry-direct ?package ?origin ?tcenter1)
			  (carry-between-tcenters ?package ?tcenter1 ?tcenter2)
			  (carry-direct ?package ?tcenter2 ?destination) 
			  . ?moretasks)))))
					

;--------------------------
;  CARRY DECLARE-METHODS - BETWEEN TCENTERS. 
;--------------------------

;;; carry: ?tcenter1 -> ?tcenter2 where ?tcenter1 = ?tcenter2
(:method (CARRY-BETWEEN-TCENTERS ?package ?tcenter1 ?tcenter2) 
	 ((tasks (carry-between-tcenters ?package ?tcenter1 ?tcenter2) . ?moretasks)
	  (same ?tcenter1 ?tcenter2))
	'((!remove (tasks (carry-between-tcenters ?package ?tcenter1 ?tcenter2) 
			  . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (carry-between-tcenters ?package ?tcenter1 ?tcenter2) . ?moretasks)
	  (type ?tcenter1 ?type1)
	  (different ?type1 tcenter)
	  (different ?type1 hub)
	  (type ?tcenter2 ?type1))
	'((!remove (tasks (carry-between-tcenters ?package ?tcenter1 ?tcenter2) 
			  . ?moretasks))
	  (!assert ((tasks (carry-direct ?package ?tcenter1 ?tcenter2) 
			  . ?moretasks)))))



;;; carry: ?tcenter1 (not hub) -> ?tcenter2 (not hub)
(:method (CARRY-BETWEEN-TCENTERS ?package ?tcenter1 ?tcenter2) 
	 ((tasks (carry-between-tcenters ?package ?tcenter1 ?tcenter2) . ?moretasks)
	  (not (type ?tcenter1 hub))
	  (not (type ?tcenter2 hub))
	  (different ?tcenter1 ?tcenter2))
	'((!remove (tasks (carry-between-tcenters ?package ?tcenter1 ?tcenter2) 
			  . ?moretasks))
	  (!assert ((tasks (carry-via-hub ?package ?tcenter1 ?tcenter2) 
			  . ?moretasks)))))


;;; carry: ?tcenter1 -> ?hub -> ?tcenter2.  
(:method (CARRY-VIA-HUB ?package ?tcenter1 ?tcenter2)
	 ((tasks (carry-via-hub ?package ?tcenter1 ?tcenter2) . ?moretasks)
	  (not (type ?package hazardous))
          (IN-CITY ?tcenter1 ?city1)
          (IN-CITY ?tcenter2 ?city2)
          (IN-REGION ?city1 ?region1)
          (IN-REGION ?city2 ?region2)
          (SERVES ?hub ?region1)
          (SERVES ?hub ?region2)
          (AVAILABLE ?hub))
	 ((!remove (tasks (carry-via-hub ?package ?tcenter1 ?tcenter2)
			  . ?moretasks))
	  (!assert ((tasks (carry-direct ?package ?tcenter1 ?hub)
			  (carry-direct ?package ?hub ?tcenter2)
			  . ?moretasks)))))


;;; carry: ?tcenter1 -> ?hub -> ?tcenter2.  
(:method (CARRY-VIA-HUB ?package ?tcenter1 ?tcenter2)
	 ((tasks (carry-via-hub ?package ?tcenter1 ?tcenter2) . ?moretasks)
	  (type ?package hazardous)
          (PC-COMPATIBLE ?cityh HAZARDOUS)
          (IN-CITY ?tcenter1 ?city1)
          (IN-CITY ?tcenter2 ?city2)
          (IN-REGION ?city1 ?region1)
          (IN-REGION ?city2 ?region2)
          (SERVES ?hub ?region1)
          (SERVES ?hub ?region2)
	  (in-city ?hub ?cityh)
          (AVAILABLE ?hub))
	 ((!remove (tasks (carry-via-hub ?package ?tcenter1 ?tcenter2)
			  . ?moretasks))
	  (!assert ((tasks (carry-direct ?package ?tcenter1 ?hub)
			  (carry-direct ?package ?hub ?tcenter2)
			  . ?moretasks)))))


;--------------------------
;  CARRY DECLARE-METHODS - DIRECT. 
;--------------------------

(:method (CARRY-DIRECT ?package ?origin ?destination)
	 ((tasks (carry-direct ?package ?origin ?destination) . ?moretasks)
	  (type ?package ?ptype)
	  (available ?vehicle)
	  (type ?vehicle ?vtype)
	  (pv-compatible ?ptype ?vtype)
	  (type ?vehicle truck)
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?ocity))
	'((!remove (tasks (carry-direct ?package ?origin ?destination)
			  . ?moretasks))
	  (!assert ((tasks (at-vehicle ?vehicle ?origin)
			   (load-top ?package ?vehicle ?origin)
			   (at-vehicle ?vehicle ?destination)
			   (unload-top ?package ?vehicle ?destination)
			   . ?moretasks))))

	 ((tasks (carry-direct ?package ?origin ?destination) . ?moretasks)
	  (type ?package ?ptype)
	  (available ?vehicle)
	  (type ?vehicle ?vtype)
	  (pv-compatible ?ptype ?vtype)
	  (type ?vehicle truck)
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?dcity)
	  (different ?ocity ?dcity)
	  (connects ?route road-route ?ocity ?dcity)
	  (available ?route))
	'((!remove (tasks (carry-direct ?package ?origin ?destination)
			  . ?moretasks))
	  (!assert ((tasks (at-vehicle ?vehicle ?origin)
			   (load-top ?package ?vehicle ?origin)
			   (at-vehicle ?vehicle ?destination)
			   (unload-top ?package ?vehicle ?destination)
			   . ?moretasks))))

	 ((tasks (carry-direct ?package ?origin ?destination) . ?moretasks)
	  (type ?package ?ptype)
	  (available ?vehicle)
	  (type ?vehicle ?vtype)
	  (pv-compatible ?ptype ?vtype)
	  (not (type ?vehicle truck))
	  (connects ?route ?rtype ?origin ?destination)
	  (pv-compatible ?rtype ?vhtype)
	  (type ?vehicle ?vhtype)
	  (available ?route))
	'((!remove (tasks (carry-direct ?package ?origin ?destination)
			  . ?moretasks))
	  (!assert ((tasks (at-vehicle ?vehicle ?origin)
			   (load-top ?package ?vehicle ?origin)
			   (at-vehicle ?vehicle ?destination)
			   (unload-top ?package ?vehicle ?destination)
			   . ?moretasks)))))


;--------------------------------
;  MOVE VEHICLE DECLARE-METHODS
;--------------------------------

(:method (move-vehicle ?vehicle ?origin ?location ?r)
	 ((same ?origin ?location)
	  (wait-on-vehicle ?vehicle ?x))
	`((!remove (wait-on-vehicle ?x))
	  (!assert ((wait-on-vehicle ,(+ ?x 1)))))
	 ((wait-on-vehicle ?vehicle 0))
	'((!move-vehicle ?vehicle ?origin ?location ?r)
	  (!remove (wait-on-vehicle ?vehicle 0))
	  (!assert ((wait-on-vehicle ?vehicle 1)))))


;;; move: ?origin -> ?location, via road
(:method (AT-VEHICLE ?vehicle ?location)
	 ((tasks (at-vehicle ?vehicle ?location) . ?moretasks)
	  (at-vehicle ?vehicle ?location)
	  (wait-on-vehicle ?vehicle ?x))
	`((!remove (tasks (at-vehicle ?vehicle ?location) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))
	  (!remove (wait-on-vehicle ?vehicle ?x))
	  (!assert ((wait-on-vehicle ?vehicle ,(+ ?x 1)))))
		   
	 ((tasks (at-vehicle ?vehicle ?location) . ?moretasks)
	  (type ?vehicle ?truck)
	  (wait-on-vehicle ?vehicle 0)
	  (in-city ?origin ?ocity)
	  (at-vehicle ?vehicle ?origin)
	  (same ?r local-road-route)
	  (in-city ?location ?ocity))
	'((move-vehicle ?vehicle ?origin ?location ?r)
	  (!remove (tasks (at-vehicle ?vehicle ?location) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))

	 ((tasks (at-vehicle ?vehicle ?location) . ?moretasks)
	  (wait-on-vehicle ?vehicle 0)
	  (type ?vehicle ?truck)
	  (in-city ?origin ?ocity)
	  (in-city ?location ?dcity)
	  (at-vehicle ?vehicle ?origin)
	  (different ?ocity ?dcity)
	  (connects ?r road-route ?ocity ?dcity))
	'((move-vehicle ?vehicle ?origin ?location ?r)
	  (!remove (tasks (at-vehicle ?vehicle ?location) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))


;;; move: ?origin -> ?location                 	
(:method (AT-VEHICLE ?vehicle ?location) 
	 ((tasks (at-vehicle ?vehicle ?location) . ?moretasks)
	  (at-vehicle ?vehicle ?location)
	  (wait-on-vehicle ?vehicle ?x))
	`((!remove (tasks (at-vehicle ?vehicle ?location) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))
	  (!remove (wait-on-vehicle ?vehicle ?x))
	  (!assert ((wait-on-vehicle ?vehicle ,(+ ?x 1)))))
		   
	 ((tasks (at-vehicle ?vehicle ?location) . ?moretasks)
	  (wait-on-vehicle ?vehicle 0)
	  (not (type ?vehicle traincar))
	  (type ?vehicle ?vtype)
	  (at-vehicle ?vehicle ?origin)
	  (connects ?r ?rtype ?origin ?location)
	  (rv-compatible ?rtype ?vtype))
	'((move-vehicle ?vehicle ?origin ?location ?r)
	  (!remove (tasks (at-vehicle ?vehicle ?location) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))


;--------------------
;  TRAIN CAR DECLARE-METHODS
;--------------------

;;; send train to pickup car, deliver it to destination, and detach it	    
(:method (AT-VEHICLE ?tc ?destination)
	 ((tasks (at-vehicle ?tc ?destination) . ?moretasks)
	  (at-vehicle ?tc ?destination)
	  (wait-on-vehicle ?tc ?x))
	`((!remove (tasks (at-vehicle ?tc ?location) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))
	  (!remove (wait-on-vehicle ?tc ?x))
	  (!assert ((wait-on-vehicle ?tc ,(+ ?x 1)))))
		   
	 ((tasks (at-vehicle ?tc ?destination) . ?moretasks)
	  (wait-on-vehicle ?tc 0)
	  (type ?tc traincar)
	  (at-vehicle ?tc ?origin)
	  (connects ?r rail-route ?origin ?destination)
	  (type ?train train))
	'((!remove (tasks (at-vehicle ?tc ?destination) . ?moretasks))
	  (!assert ((tasks (at-vehicle ?train ?origin)
			   (attach-train-car ?train ?tc ?origin)
			   (at-vehicle ?train ?destination)
			   (detach-train-car ?train ?tc ?destination))))))


(:method (attach-train-car ?train ?tc ?origin)
	 ((wait-on-vehicle ?train ?x))
	`((!attach-train-car ?train ?tc ?origin)
	  (!remove (wait-on-vehicle ?train ?x))
	  (!assert ((wait-on-vehicle ?train ,(- ?x 1))))))

(:method (detach-train-car ?train ?tc ?origin)
	 ((wait-on-vehicle ?train ?x))
	`((!detach-train-car ?train ?tc ?origin)
	  (!remove (wait-on-vehicle ?train ?x))
	  (!assert ((wait-on-vehicle ?train ,(- ?x 1))))))

;;;------------------- load methods ------------------------------

(:method (load-top ?p ?v ?l)
	 ((tasks (load-top ?p ?v ?l) . ?moretasks))
	'((!remove (tasks (load-top ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks (load-haz ?p ?v ?l)
			   (load-val ?p ?v ?l)
			   . ?moretasks)))))

(:method (unload-top ?p ?v ?l)
	 ((tasks (unload-top ?p ?v ?l) . ?moretasks))
	'((!remove (tasks (unload-top ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks (unload-haz ?p ?v ?l)
			   (unload-val ?p ?v ?l)
			   . ?moretasks)))))

(:method (load-haz ?p ?v ?l)
	 ((tasks (load-haz ?p ?v ?l) . ?moretasks)
	  (type ?p hazardous))
	'((warning-signs-affixed ?p ?v)
	  (!remove (tasks (load-haz ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))

	 ((tasks (load-haz ?p ?v ?l) . ?moretasks))
	'((!remove (tasks (load-haz ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))

(:method (unload-haz ?p ?v ?l)
	 ((tasks (unload-haz ?p ?v ?l) . ?moretasks)
	  (type ?p hazardous))
	'((decontaminated-interior ?v)
	  (remove-warning-signs ?v)
	  (!remove (tasks (unload-haz ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (unload-haz ?p ?v ?l) . ?moretasks))
	'((!remove (tasks (unload-haz ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))

(:method (load-val ?p ?v ?l)
	 ((tasks (load-val ?p ?v ?l) . ?moretasks)
	  (wait-on-vehicle ?v ?x)
	  (type ?p valuable))
	`((guard-outside ?v)
	  (load ?p ?v ?l)
	  (guard-inside ?v)
	  (!remove (wait-on-vehicle ?v ?x))
	  (!assert ((wait-on-vehicle ?v ,(- ?x 1))))
	  (!remove (tasks (load-val ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (load-val ?p ?v ?l) . ?moretasks)
	  (wait-on-vehicle ?v ?x))
	`((load ?p ?v ?l)
	  (!remove (wait-on-vehicle ?v ?x))
	  (!assert ((wait-on-vehicle ?v ,(- ?x 1))))
	  (!remove (tasks (load-val ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))


(:method (unload-val ?p ?v ?l)
	 ((tasks (unload-val ?p ?v ?l) . ?moretasks)
	  (wait-on-vehicle ?v ?x)
	  (type ?p valuable))
	`((guard-outside ?v)
	  (unload ?p ?v ?l)
	  (!remove (wait-on-vehicle ?v ?x))
	  (!assert ((wait-on-vehicle ?v ,(- ?x 1))))
	  (!remove (tasks (unload-val ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks))))
	 ((tasks (unload-val ?p ?v ?l) . ?moretasks)
	  (wait-on-vehicle ?v ?x))
	`((unload ?p ?v ?l)
	  (!remove (wait-on-vehicle ?v ?x))
	  (!assert ((wait-on-vehicle ?v ,(- ?x 1))))
	  (!remove (tasks (unload-val ?p ?v ?l) . ?moretasks))
	  (!assert ((tasks . ?moretasks)))))


;;; 
;;; declare-method for loading REGULAR truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v regular))
	'((door-open ?v)
	  (!load-package ?p ?v ?l)
	  (door-close ?v)))


;;; declare-method for unloading REGULAR truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v regular))
	'((door-open ?v)
	  (!unload-package ?p ?v ?l)
	  (door-close ?v)))


;;; ---------------------------
;;; declare-method for loading FLATBED truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v flatbed)
	  (type ?c crane)
	  (empty ?c)
	  (at-vehicle ?v ?l)
	  (at-package ?p ?l)
	  (at-equipment ?c ?l))
	'((!pick-up-package-ground ?p ?c ?l)
	  (!put-down-package-vehicle ?p ?c ?v ?l)))


;;; declare-method for unloading FLATBED truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v flatbed)
	  (at-equipment ?c ?l)
	  (type ?c crane)
	  (empty ?c)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l)
	  )
	'((!pick-up-package-vehicle ?p ?c ?v ?l)
	  (!put-down-package-ground ?p ?c ?l)))


;;; declare-method for loading HOPPER truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v hopper)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((chute-connected ?v)
	  (!fill-hopper ?p ?v ?l)
	  (chute-disconnected ?v)))


;;; declare-method for unloading HOPPER truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v hopper)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((chute-connected ?v)
	  (!empty-hopper ?p ?v ?l)
	  (chute-disconnected ?v)))


;;; declare-method for loading TANKER truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v tanker)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((hose-connected ?v)
	  (valve-open ?v)
	  (!fill-tank ?v ?p ?l)
	  (valve-close ?v)
	  (hose-disconnected ?v)))


;;; declare-method for unloading TANKER truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v tanker)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((hose-connected ?v)
	  (valve-open ?v)
	  (!empty-tank ?v ?p ?l)
	  (valve-close ?v)
	  (hose-disconnected ?v)))


;;; declare-method for loading LIVESTOCK 
(:method (load ?p ?v ?l)
	 ((type ?v livestock)
	  (type ?p livestock)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (trough-full ?v)
	  (!load-livestock ?p ?v ?l)
	  (ramp-up ?v)))


;;; declare-method for unloading LIVESTOCK 
(:method (unload ?p ?v ?l)
	 ((type ?v livestock)
	  (type ?p livestock)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (!unload-livestock ?p ?v ?l)
	  (clean-interior ?v)
	  (ramp-up ?v)))


;;; declare-method for loading AUTO truck or traincar with CARS
(:method (load ?p ?v ?l)
	 ((type ?v auto)
	  (type ?p cars)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (!load-cars ?p ?v ?l)
	  (ramp-up ?v)))


;;; declare-method for unloading AUTO truck or traincar with CARS
(:method (unload ?p ?v ?l)
	 ((type ?v auto)
	  (type ?p cars)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (!unload-cars ?p ?v ?l)
	  (ramp-up ?v)))


;;; declare-method for loading AIRPLANE 
(:method (load ?p ?v ?l)
	 ((type ?v airplane)
	  (type ?p plane-ramp)
	  (ramp-available ?r)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l)
	  (at-equipment ?r ?l))
	'((ramp-connected ?v ?r ?l)
	  (door-open ?v)
	  (!load-package ?p ?v ?l)
	  (door-close ?v)
	  (ramp-disconnected ?v ?r ?l)))


;;; declare-method for unloading AIRPLANE 
(:method (unload ?p ?v ?l)
	 ((type ?v airplane)
	  (type ?p plane-ramp)
	  (ramp-available ?r)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l)
	  (at-equipment ?r ?l))
	'((ramp-connected ?v ?r ?l)
	  (door-open ?v)
	  (!unload-package ?p ?v ?l)
	  (door-close ?v)
	  (ramp-disconnected ?v ?r ?l)))




;;;------------------------------------------

    ;; state axioms

    (:- (different ?x ?y) ((not (same ?x ?y))))
    (:- (same ?x ?x) nil)

  ))


;;;--------------------------------------------------------------




