;;; Here's a simple planning domain that illustrates how the planner can do
;;; numeric computations.  The task is to travel from one location to another.
;;; The available modes of transportation are taxi and walking.  Walking is
;;; feasible only if we're within walking distance (2 miles or less).  Taxi
;;; travel is feasible only if we have enough money to pay the fare, and the
;;; the fare depends on the distance traveled.  Thus, depending on how much
;;; money we have and where we want to go, the planner find plans for walking,
;;; taking a taxi, both, or neither.
;;;
;;; To run the examples, type (DO-PROBLEMS 'TRAVEL :WHICH :ALL).  The 
;;; DO-PROBLEMS command has several other possible keyword arguments; see the
;;; documentation for details.
;;; 
;;; - Dana Nau, 12/23/98


;;; ------------------------------------------------------------------------
;;; Declare all the data
;;; ------------------------------------------------------------------------

(make-domain 'travel
             '(
               (:- (have-taxi-fare ?distance)
                   ((have-cash ?m)
                    (eval (>= ?m (+ 1.5 ?distance)))))
               (:- (walking-distance ?u ?v)
                   ((weather-is 'good) (distance ?u ?v ?w) (eval (<= ?w 3)))
                   ((distance ?u ?v ?w) (eval (<= ?w 0.5))))
               (:method (pay-driver ?fare)
                        ((have-cash ?m) (eval (>= ?m ?fare)))
                        `((!set-cash ?m ,(- ?m ?fare))))
               (:method (travel-to ?q)
                        ((at ?p) (walking-distance ?p ?q))
                        '((!walk ?p ?q)))
               (:method (travel-to ?y)
                        (:first (at ?x) (at-taxi-stand ?t ?x)
                         (distance ?x ?y ?d) (have-taxi-fare ?d))
                        `((!hail ?t ?x) (!ride ?t ?x ?y)
                          (pay-driver ,(+ 1.50 ?d)))
                        ((at ?x) (bus-route ?bus ?x ?y))
                        `((!wait-for ?bus ?x) (pay-driver 1.00) (!ride ?bus ?x ?y)))
               (:operator (!hail ?vehicle ?location)
                          ()
                          ((at ?vehicle ?location)))
               (:operator (!wait-for ?bus ?location)
                          ()
                          ((at ?bus ?location)))
               (:operator (!ride ?vehicle ?a ?b)
                          ((at ?a) (at ?vehicle ?a))
                          ((at ?b) (at ?vehicle ?b)))
               (:operator (!set-cash ?old ?new)
                          ((have-cash ?old))
                          ((have-cash ?new)))
               (:operator (!walk ?here ?there)
                          ((at ?here))
                          ((at ?there)))
               ))


;;; three examples of initial states:  downtown with $80, downtown with $12,
;;; and downtown without any money.

(defparameter *downtown-rich*
  `((distance downtown park 2)
    (distance downtown uptown 8) 
    (distance downtown suburb 12)
    (at-taxi-stand taxi1 downtown)
    (at-taxi-stand taxi2 downtown)
    (bus-route bus1 downtown park)
    (bus-route bus2 downtown uptown)
    (bus-route bus3 downtown suburb)
    (at downtown)
    (weather-is 'good)
    (have-cash 80)))

(defparameter *downtown-poor*
  `((distance downtown park 2)
    (distance downtown uptown 8) 
    (distance downtown suburb 12)
    (at-taxi-stand taxi1 downtown)
    (at-taxi-stand taxi2 downtown)
    (bus-route bus1 downtown park)
    (bus-route bus2 downtown uptown)
    (bus-route bus3 downtown suburb)
    (at downtown)
    (weather-is 'good)
    (have-cash 12)))

(defparameter *downtown-broke*
  `((distance downtown park 2)
    (distance downtown uptown 8) 
    (distance downtown suburb 12)
    (at-taxi-stand taxi1 downtown)
    (at-taxi-stand taxi2 downtown)
    (bus-route bus1 downtown park)
    (bus-route bus2 downtown uptown)
    (bus-route bus3 downtown suburb)
    (at downtown)
    (weather-is 'good)
    (have-cash 0)))

(defparameter *downtown-rich-bad*
  `((distance downtown park 2)
    (distance downtown uptown 8) 
    (distance downtown suburb 12)
    (at-taxi-stand taxi1 downtown)
    (at-taxi-stand taxi2 downtown)
    (bus-route bus1 downtown park)
    (bus-route bus2 downtown uptown)
    (bus-route bus3 downtown suburb)
    (at downtown)
    (weather-is 'bad)
    (have-cash 80)))

(defparameter *downtown-poor-bad*
  `((distance downtown park 2)
    (distance downtown uptown 8) 
    (distance downtown suburb 12)
    (at-taxi-stand taxi1 downtown)
    (at-taxi-stand taxi2 downtown)
    (bus-route bus1 downtown park)
    (bus-route bus2 downtown uptown)
    (bus-route bus3 downtown suburb)
    (at downtown)
    (weather-is 'bad)
    (have-cash 12)))

(defparameter *downtown-broke-bad*
  `((distance downtown park 2)
    (distance downtown uptown 8) 
    (distance downtown suburb 12)
    (at-taxi-stand taxi1 downtown)
    (at-taxi-stand taxi2 downtown)
    (bus-route bus1 downtown park)
    (bus-route bus2 downtown uptown)
    (bus-route bus3 downtown suburb)
    (at downtown)
    (weather-is 'bad)
    (have-cash 0)))

(make-problem 'go-park-rich 'travel
              *downtown-rich* '((travel-to park)))
(make-problem 'go-park-poor 'travel
              *downtown-poor* '((travel-to park)))
(make-problem 'go-park-broke 'travel
              *downtown-broke* '((travel-to park)))

(make-problem 'go-uptown-rich 'travel
              *downtown-rich* '((travel-to uptown)))
(make-problem 'go-uptown-poor 'travel
              *downtown-poor* '((travel-to uptown)))
(make-problem 'go-uptown-broke 'travel
              *downtown-broke* '((travel-to uptown)))

(make-problem 'go-suburb-rich 'travel
              *downtown-rich* '((travel-to suburb)))
(make-problem 'go-suburb-poor 'travel
              *downtown-poor* '((travel-to suburb)))
(make-problem 'go-suburb-broke 'travel
              *downtown-broke* '((travel-to suburb)))

(make-problem 'go-park-rich-bad 'travel
              *downtown-rich-bad* '((travel-to park)))
(make-problem 'go-park-poor-bad 'travel
              *downtown-poor-bad* '((travel-to park)))
(make-problem 'go-park-broke-bad 'travel
              *downtown-broke-bad* '((travel-to park)))

(make-problem 'go-uptown-rich-bad 'travel
              *downtown-rich-bad* '((travel-to uptown)))
(make-problem 'go-uptown-poor-bad 'travel
              *downtown-poor-bad* '((travel-to uptown)))
(make-problem 'go-uptown-broke-bad 'travel
              *downtown-broke-bad* '((travel-to uptown)))

(make-problem 'go-suburb-rich-bad 'travel
              *downtown-rich-bad* '((travel-to suburb)))
(make-problem 'go-suburb-poor-bad 'travel
              *downtown-poor-bad* '((travel-to suburb)))
(make-problem 'go-suburb-broke-bad 'travel
              *downtown-broke-bad* '((travel-to suburb)))

;;; ------------------------------------------------------------------------
;;; Run the planner on the problems
;;; ------------------------------------------------------------------------

(make-problem-set 'travel
                  '(go-park-broke
                    go-park-broke-bad
                    go-park-poor
;                    go-park-poor-bad
                    go-park-rich
;                    go-park-rich-bad
                    go-uptown-broke
;                    go-uptown-broke-bad
                    go-uptown-poor
;                    go-uptown-poor-bad
                    go-uptown-rich
;                    go-uptown-rich-bad
                    go-suburb-broke
;                    go-suburb-broke-bad
                    go-suburb-poor
;                    go-suburb-poor-bad
                    go-suburb-rich
;                    go-suburb-rich-bad
                    ))
