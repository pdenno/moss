(make-domain 'translog
   '(
      (:operator (!do-nothing)
		 ()
		 ()
		 0)

      (:operator (!assert ?g)
                 ()
                 ?g
	 	 0)

      (:operator (!remove ?g)
                 (?g)
                 ()
		 0)
      ;; !add-protection and !delete-protection are two special operators
      ;; that deal with the protection list instead of current state.
      (:operator (!add-protection ?g)
		 () 
		 ((:protection ?g))
		 0)
      (:operator (!delete-protection ?g)
		 ((:protection ?g))
		 ()
		 0)
;;;-----------------------------------------------------------------------

      (:method (transfer ?p ?l) 
	       ()
	      '((at-package ?p ?l)))
 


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
		  (at-package ?package ?location)
		  (:protection (at-vehicle ?vehicle ?location)))
	   (  
                  (at-package ?package ?vehicle))
)

(:operator (!unload-package ?package ?vehicle ?location)
	   (
		 (at-package ?package ?vehicle)
		 (:protection (at-vehicle ?vehicle ?location)))
	   (  
		 (at-package ?package ?location))
)

;---------------------------------------------------

(:operator (!pick-up-package-ground ?package ?cart ?vehicle ?location)
	   (
		  (empty ?cart)
		  (at-package ?package ?location))
	   (  
                  (at-package ?package ?cart))
)

(:operator (!put-down-package-ground ?package ?cart ?vehicle ?location)
	   (
		  (at-package ?package ?cart)
		  (:protection (at-vehicle ?vehicle ?location)))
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
		     (at-package ?package ?cart)
		     (:protection (at-vehicle ?vehicle ?location)))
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
		     (at-package ?package ?location)
		     (:protection (at-vehicle ?vehicle ?location)))
	   (  
		     (at-package ?package ?vehicle))
)

(:operator (!empty-hopper ?package ?vehicle ?location)
	   (
			(at-package ?package ?vehicle)
			(:protection (at-vehicle ?vehicle ?location)))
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
                     (clean-interior ?vehicle)
		     (:protection (at-vehicel ?vehicle ?location)))  
	   (
		     (at-package ?package ?vehicle))
)

(:operator (!unload-livestock ?package ?vehicle ?location)
	   (
			(at-package ?package ?vehicle)
                        (trough-full ?vehicle)
			(:protection (at-vehicle ?vehicle ?location)))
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
                     (at-package ?package ?location)
			(:protection (at-vehicle ?vehicle ?location)))
	   (  
	          (at-package ?package ?vehicle))
)

(:operator (!unload-cars ?package ?vehicle ?location)
	   (
		     (at-package ?package ?vehicle)
			(:protection (at-vehicle ?vehicle ?location)))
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
           ((at-package ?package ?location)
			(:protection (at-vehicle ?vehicle ?location)))
	   (  
		     (at-package ?package ?vehicle))
)

(:operator (!empty-tank ?vehicle ?package ?location)
	   (
		     (at-package ?package ?vehicle)
		      (:protection (at-vehicle ?vehicle ?location)))
	   (  
		     (at-package ?package ?location))
)

;---------------------------------------------------
;; question here
(:operator (!move-vehicle ?vehicle ?ol ?dl ?r)
	   ((at-vehicle ?vehicle ?ol))
	   ((at-vehicle ?vehicle ?dl)
	    (:protection (at-vehicle ?vehicle ?dl)))
)

;---------------------------------------------------

(:operator (!attach-train-car ?train ?car ?location)
	   ((at-vehicle ?car ?location)
	    (:protection (at-vehicle ?car ?location)))  
	   (  
                     (at-vehicle ?car ?train))
)

(:operator (!detach-train-car ?train ?car ?location)
	   (
	             (at-vehicle ?car ?train))
	   (  
		     (at-vehicle ?car ?location)
		     (:protection (at-vehicle ?car ?location)))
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
	'((:immediate !do-nothing))
	 ()
	'((:immediate !open-door ?vehicle)))

(:method (door-close ?vehicle)
	 ((door-closed ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !close-door ?vehicle)))

;--------------------------------------------

(:method (chute-connected ?vehicle)
	 ((chute-connected ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !connect-chute ?vehicle)))

(:method (chute-disconnected ?vehicle)
	 ((chute-disconnected ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !disconnect-chute ?vehicle)))

;--------------------------------------------

(:method (hose-connected ?vehicle)
	 ((hose-connected ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !connect-hose ?vehicle)))

(:method (hose-disconnected ?vehicle)
	 ((hose-disconnected ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !disconnect-hose ?vehicle)))

;--------------------------------------------

(:method (valve-open ?vehicle)
	 ((valve-open ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !open-valve ?vehicle)))

(:method (valve-close ?vehicle)
	 ((valve-closed ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !close-valve ?vehicle)))

;--------------------------------------------

(:method (ramp-down ?vehicle)
	 ((ramp-down ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !lower-ramp ?vehicle)))

(:method (ramp-up ?vehicle)
	 ((ramp-up ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((raise-ramp ?vehicle)))

;--------------------------------------------

(:method (trough-full ?vehicle)
	 ((trough-full ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !fill-trough ?vehicle)))

;--------------------------------------------

(:method (clean-interior ?vehicle)
	 ((clean-interior ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !do-clean-interior ?vehicle)))

;--------------------------------------------

(:method (ramp-connected ?vehicle ?ramp ?location)
	 ((ramp-connected ?vehicle ?ramp ?location))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !attach-conveyor-ramp ?vehicle ?ramp ?location)))

(:method (ramp-disconnected ?vehicle ?ramp ?location)
	 ((ramp-available ?ramp))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !detach-conveyor-ramp ?vehicle ?ramp ?location)))

;--------------------------------------------

(:method (guard-outside ?vehicle)
	 ((guard-outside ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !post-guard-outside ?vehicle)))

(:method (remove-guard ?vehicle)
	 ((not (guard-inside ?vehicle))
	  (not (guard-outside ?vehicle)))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !remove-guard ?vehicle)))

(:method (guard-inside ?vehicle)
	 ((guard-inside ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !post-guard-inside ?vehicle)))

;--------------------------------------------

(:method (warning-signs-affixed ?vehicle)
	 ((warning-signs-affixed ?vehicle))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !affix-warning-signs ?vehicle)))

(:method (remove-warning-signs ?vehicle)
	 ((not (warning-signs-affixed ?vehicle)))
	'((:immediate !do-nothing))
	 ()
	'((:immediate !remove-warning-signs ?vehicle)))

;--------------------------------------------

(:method (decontaminated-interior  ?vehicle)
	 ((decontaminated-interior ?vehicle))
	'((:immediate !do-nothing))
	 ()
	 ((:immediate !decontaminate-interior ?vehicle)))

;--------------------------------------------

;;; top-level declare-method: used for top-level goal
(:method (AT-PACKAGE ?package ?destination)
	 ((at-package ?package ?destination))
	'((:immediate !do-nothing))
	 ((at-package ?package ?origin)
	  )
	'((transport ?package ?origin ?destination)))

(:method (TRANSPORT ?package ?origin ?destination)
	 ((same ?origin ?destination))
	'((:immediate !do-nothing))
	 ()
	'((pickup ?package)
	  (carry ?package ?origin ?destination)
	  (:immediate !deliver ?package)))


;------------------------------
; PICKUP DECLARE-METHODS
;------------------------------

(:method (PICKUP ?package)  
	 ()
	'((:immediate !collect-fees ?package)
	  (handle-insurance ?package)
	  (handle-hazardous ?package)))

;------------------------------

(:method (HANDLE-INSURANCE ?package)  
	 ((type ?package valuable))
	'((:immediate !collect-insurance ?package))
	 ()
	'((:immediate !do-nothing)))

;--------------------------

(:method (HANDLE-HAZARDOUS ?package)  
	 ((type ?package hazardous))
	'((:immediate !obtain-permit ?package))
	 ()
	'((:immediate !do-nothing)))

;--------------------------
;  CARRY DECLARE-METHODS - TOP LEVEL.  ** THESE BIND TCENTERS **
;--------------------------

(:method (CARRY ?package ?origin ?destination)
	 ()
	'((carry-direct ?package ?origin ?destination)))


;;; 2 carry: 
;;;?origin (tcenter, not hub) -> ?destination (tcenter, not hub)	
(:method (CARRY ?package  ?origin  ?destination)  
	 (
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?dcity)
	  (different ?ocity ?dcity)
	  (type ?origin tcenter)
	  (type ?destination tcenter)
	  (not (type ?origin hub))
	  (not (type ?destination hub))
	  (available ?origin)
	  (available ?destination))
	'((carry-via-hub ?package ?origin ?destination)))


;;; 3 carry: 
;;;?origin (not tcenter) -> ?tcenter -> ?destination (tcenter)
(:method (CARRY ?package ?origin ?destination)  
	 (	  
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
	'((carry-direct ?package ?origin ?tcenter) 
	  (carry-between-tcenters ?package ?tcenter ?destination)))


;;; 4 carry: 
;;; ?origin (tcenter) -> ?tcenter -> ?destination (not tcenter)
(:method (CARRY ?package ?origin ?destination)  
	 (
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
	'((carry-between-tcenters ?package ?origin ?tcenter) 
	  (carry-direct ?package ?tcenter ?destination)))


;;; carry: 
;; ?origin (not tcenter) -> 
;;       ?tcenter1 -> ?tcenter2 -> ?destination (not tcenter)
(:method (CARRY ?package  ?origin  ?destination)  
	 (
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
	'((carry-direct ?package ?origin ?tcenter1)
	  (carry-between-tcenters ?package ?tcenter1 ?tcenter2)
	  (carry-direct ?package ?tcenter2 ?destination)))
					

;--------------------------
;  CARRY DECLARE-METHODS - BETWEEN TCENTERS. 
;--------------------------

;;; carry: ?tcenter1 -> ?tcenter2 where ?tcenter1 = ?tcenter2
(:method (CARRY-BETWEEN-TCENTERS ?package ?tcenter1 ?tcenter2) 
	 ((same ?tcenter1 ?tcenter2))
	'((:immediate !do-nothing))
	 (
	  (type ?tcenter1 ?type1)
	  (different ?type1 tcenter)
	  (different ?type1 hub)
	  (type ?tcenter2 ?type1))
	'((carry-direct ?package ?tcenter1 ?tcenter2)))


;;; carry: ?tcenter1 (not hub) -> ?tcenter2 (not hub)
(:method (CARRY-BETWEEN-TCENTERS ?package ?tcenter1 ?tcenter2) 
	 (
	  (not (type ?tcenter1 hub))
	  (not (type ?tcenter2 hub))
	  (different ?tcenter1 ?tcenter2))
	'((carry-via-hub ?package ?tcenter1 ?tcenter2)))


;;; carry: ?tcenter1 -> ?hub -> ?tcenter2.  
(:method (CARRY-VIA-HUB ?package ?tcenter1 ?tcenter2)
	 (
	  (not (type ?package hazardous))
          (IN-CITY ?tcenter1 ?city1)
          (IN-CITY ?tcenter2 ?city2)
          (IN-REGION ?city1 ?region1)
          (IN-REGION ?city2 ?region2)
          (SERVES ?hub ?region1)
          (SERVES ?hub ?region2)
          (AVAILABLE ?hub))
	'((carry-direct ?package ?tcenter1 ?hub)
	  (carry-direct ?package ?hub ?tcenter2)))



;;; carry: ?tcenter1 -> ?hub -> ?tcenter2.  
(:method (CARRY-VIA-HUB ?package ?tcenter1 ?tcenter2)
	 (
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
	 ((carry-direct ?package ?tcenter1 ?hub)
	  (carry-direct ?package ?hub ?tcenter2)))


;--------------------------
;  CARRY DECLARE-METHODS - DIRECT. 
;--------------------------

(:method (CARRY-DIRECT ?package ?origin ?destination)
	 (
	  (type ?package ?ptype)
	  (available ?vehicle)
	  (pv-compatible ?ptype ?vtype)
	  (type ?vehicle ?vtype)
	  (type ?vehicle truck)
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?ocity))
	'((at-vehicle ?vehicle ?origin)
	  (load-top ?package ?vehicle ?origin)
	  (at-vehicle ?vehicle ?destination)
	  (unload-top ?package ?vehicle ?destination))

	 (
	  (type ?package ?ptype)
	  (available ?vehicle)
	  (pv-compatible ?ptype ?vtype)
	  (type ?vehicle ?vtype)
	  (type ?vehicle truck)
	  (in-city ?origin ?ocity)
	  (in-city ?destination ?dcity)
	  (different ?ocity ?dcity)
	  (connects ?route road-route ?ocity ?dcity)
	  (available ?route))
	'((at-vehicle ?vehicle ?origin)
	  (load-top ?package ?vehicle ?origin)
	  (at-vehicle ?vehicle ?destination)
	  (unload-top ?package ?vehicle ?destination))
	 (
	  (type ?package ?ptype)
	  (available ?vehicle)
	  (pv-compatible ?ptype ?vtype)
	  (type ?vehicle ?vtype)
	  (not (type ?vehicle truck))
	  (connects ?route ?rtype ?origin ?destination)
	  (pv-compatible ?rtype ?vtype)
	  ;;(type ?vehicle ?vhtype)
	  (available ?route))
	'((at-vehicle ?vehicle ?origin)
	  (load-top ?package ?vehicle ?origin)
	  (at-vehicle ?vehicle ?destination)
	  (unload-top ?package ?vehicle ?destination)))


;--------------------------------
;  MOVE VEHICLE DECLARE-METHODS
;--------------------------------

(:method (move-vehicle ?vehicle ?origin ?location ?r)
	 ((same ?origin ?location))
	'((:immediate !add-protection (at-vehicle ?vehicle ?location)))
	 ()
	'((:immediate !move-vehicle ?vehicle ?origin ?location ?r)))

;;; move: ?origin -> ?location, via road
(:method (AT-VEHICLE ?vehicle ?location)
	 (
	  (at-vehicle ?vehicle ?location))
	'((:immediate !add-protection (at-vehicle ?vehicle ?location)))
	 (
	  (type ?vehicle ?truck)
	  (in-city ?origin ?ocity)
	  (at-vehicle ?vehicle ?origin)
	  (same ?r local-road-route)
	  (in-city ?location ?ocity))
	'((:immediate !move-vehicle ?vehicle ?origin ?location ?r))
	 (
	  (type ?vehicle ?truck)
	  (in-city ?origin ?ocity)
	  (in-city ?location ?dcity)
	  (at-vehicle ?vehicle ?origin)
	  (different ?ocity ?dcity)
	  (connects ?r road-route ?ocity ?dcity))
	'((:immediate !move-vehicle ?vehicle ?origin ?location ?r)))




;;; move: ?origin -> ?location                 	
(:method (AT-VEHICLE ?vehicle ?location) 
	 (
	  (at-vehicle ?vehicle ?location))
	`((:immediate !add-protection (at-vehicle ?vehicle ?location)))
		   
	 (
	  (not (type ?vehicle traincar))
	  (type ?vehicle ?vtype)
	  (at-vehicle ?vehicle ?origin)
	  (connects ?r ?rtype ?origin ?location)
	  (rv-compatible ?rtype ?vtype))
	'((:immediate !move-vehicle ?vehicle ?origin ?location ?r)))


;--------------------
;  TRAIN CAR DECLARE-METHODS
;--------------------

;;; send train to pickup car, deliver it to destination, and detach it	    
(:method (AT-VEHICLE ?tc ?destination)
	 (
	  (at-vehicle ?tc ?destination))
	`(
	  (:immediate !add-protection (at-vehicle ?tc ?destination)))
	 (
	  (type ?tc traincar)
	  (at-vehicle ?tc ?origin)
	  (connects ?r rail-route ?origin ?destination)
	  (type ?train train))
	'(
	  (at-vehicle ?train ?origin)
	  (attach-train-car ?train ?tc ?origin)
	  (at-vehicle ?train ?destination)
	  (detach-train-car ?train ?tc ?destination)))


(:method (attach-train-car ?train ?tc ?origin)
	 ()
	`((:immediate !attach-train-car ?train ?tc ?origin)))

(:method (detach-train-car ?train ?tc ?origin)
	 ()
	`((:immediate !detach-train-car ?train ?tc ?origin)))


;;;------------------- load methods ------------------------------

(:method (load-top ?p ?v ?l)
	 ()
	'((load-haz ?p ?v ?l)
	  (load-val ?p ?v ?l)))


(:method (unload-top ?p ?v ?l)
	 ()
	'((unload-haz ?p ?v ?l)
	  (unload-val ?p ?v ?l)))

(:method (load-haz ?p ?v ?l)
	 (
	  (type ?p hazardous))
	'((warning-signs-affixed ?p ?v))

	 ()
	'((:immediate !do-nothing)))

(:method (unload-haz ?p ?v ?l)
	 (
	  (type ?p hazardous))
	'((decontaminated-interior ?v)
	  (remove-warning-signs ?v))

	 ()
	'((:immediate !do-nothing)))

(:method (load-val ?p ?v ?l)
	 (
	  (type ?p valuable))
	`(
	  (guard-outside ?v)
	  (load ?p ?v ?l)
	  (guard-inside ?v))
	 ()
	`(
	  (load ?p ?v ?l)))



(:method (unload-val ?p ?v ?l)
	 (
	  (type ?p valuable))
	`(
	  (guard-outside ?v)
	  (unload ?p ?v ?l))
	 ()
	`(
	  (unload ?p ?v ?l)))



;;; 
;;; declare-method for loading REGULAR truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v regular))
	'((door-open ?v)
	  (:immediate !load-package ?p ?v ?l)
	  (door-close ?v)))


;;; declare-method for unloading REGULAR truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v regular))
	'((door-open ?v)
	  (:immediate !unload-package ?p ?v ?l)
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
	'((:immediate !pick-up-package-ground ?p ?c ?v ?l)
	  (:immediate !put-down-package-vehicle ?p ?c ?v ?l)))


;;; declare-method for unloading FLATBED truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v flatbed)
	  (at-equipment ?c ?l)
	  (type ?c crane)
	  (empty ?c)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l)
	  )
	'((:immediate !pick-up-package-vehicle ?p ?c ?v ?l)
	  (:immediate !put-down-package-ground ?p ?c ?v ?l)))


;;; declare-method for loading HOPPER truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v hopper)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((chute-connected ?v)
	  (:immediate !fill-hopper ?p ?v ?l)
	  (chute-disconnected ?v)))


;;; declare-method for unloading HOPPER truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v hopper)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((chute-connected ?v)
	  (:immediate !empty-hopper ?p ?v ?l)
	  (chute-disconnected ?v)))


;;; declare-method for loading TANKER truck or traincar
(:method (load ?p ?v ?l)
	 ((type ?v tanker)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((hose-connected ?v)
	  (valve-open ?v)
	  (:immediate !fill-tank ?v ?p ?l)
	  (valve-close ?v)
	  (hose-disconnected ?v)))


;;; declare-method for unloading TANKER truck or traincar
(:method (unload ?p ?v ?l)
	 ((type ?v tanker)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((hose-connected ?v)
	  (valve-open ?v)
	  (:immediate !empty-tank ?v ?p ?l)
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
	  (:immediate !load-livestock ?p ?v ?l)
	  (ramp-up ?v)))


;;; declare-method for unloading LIVESTOCK 
(:method (unload ?p ?v ?l)
	 ((type ?v livestock)
	  (type ?p livestock)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (:immediate !unload-livestock ?p ?v ?l)
	  (clean-interior ?v)
	  (ramp-up ?v)))


;;; declare-method for loading AUTO truck or traincar with CARS
(:method (load ?p ?v ?l)
	 ((type ?v auto)
	  (type ?p cars)
	  (at-package ?p ?l)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (:immediate !load-cars ?p ?v ?l)
	  (ramp-up ?v)))


;;; declare-method for unloading AUTO truck or traincar with CARS
(:method (unload ?p ?v ?l)
	 ((type ?v auto)
	  (type ?p cars)
	  (at-package ?p ?v)
	  (at-vehicle ?v ?l))
	'((ramp-down ?v)
	  (:immediate !unload-cars ?p ?v ?l)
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
	  (:immediate !load-package ?p ?v ?l)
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
	  (:immediate !unload-package ?p ?v ?l)
	  (door-close ?v)
	  (ramp-disconnected ?v ?r ?l)))

;;;------------------------------------------

    ;; state axioms

    (:- (different ?x ?y) ((not (same ?x ?y))))
    (:- (same ?x ?x) nil)

  ))


;;;--------------------------------------------------------------




