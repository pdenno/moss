(in-package "UMCP")

(setf *run-to-finish* t)

(clear-domain)

(predicates is-door open-door pushable robot-inroom box-inroom)

(constants box1 box2 box3
	 room1 room2 room3 room4 room5 room6
	 door1-2 door2-6 door2-5 door2-3 door3-5 door5-6 door4-5)

(primitive-tasks push-thru-door go-thru-door open)

(variables d b from to)

(operator push-thru-door (b d from to)
	:pre ((is-door d from to)
	      (pushable b)
	      (box-inroom b from)
	      (robot-inroom from)
	      (open-door d))
	:post ((~robot-inroom from)
	       (robot-inroom to)
	       (~box-inroom b from)
	       (box-inroom b to)
	       )
	)

(operator go-thru-door (d from to)
	:pre ((is-door d from to)
	      (robot-inroom from)
	      (open-door d))
	:post ((~robot-inroom from)
	       (robot-inroom to)
	       ))

(operator open (d)
	:pre ((is-door d from to)
	      (~open-door d)
	      (robot-inroom from))
	:post ((open-door d)))


	      
(declare-method box-inroom (b to)
	      :expansion ((n1 box-inroom b from)
		        (n2 robot-inroom from)
		        (n3 open-door d)
		        (n4 push-thru-door b d from to))
	      :formula (and (ord n1 n4)
			(ord n2 n4)
			(ord n3 n4)
			(initially (is-door d from to))
			(initially (pushable b))
			)
	      )

(load-poss-effects-table)

(defun initial-shakey-world ()
  (initially-true
   (pushable box1)
   (pushable box2)
   (pushable box3)

   (is-door door1-2 room1 room2)
   (is-door door1-2 room2 room1)
   
   (is-door door2-6 room2 room6)
   (is-door door2-6 room6 room2)

   (is-door door2-5 room2 room5)
   (is-door door2-5 room5 room2)

   (is-door door2-3 room2 room3)
   (is-door door2-3 room3 room2)

   (is-door door3-5 room3 room5)
   (is-door door3-5 room5 room3)

   (is-door door5-6 room5 room6)
   (is-door door5-6 room6 room5)

   (is-door door4-5 room4 room5)
   (is-door door4-5 room5 room4)

   ))

(defun test-shakey ()

  (clear-initial-state)

  (initial-shakey-world)

  ;; additional facts for this problem.
  (initially-true

   (open-door door1-2)

   (box-inroom box1 room1)
   (box-inroom box2 room1)
   (box-inroom box3 room1)

   (robot-inroom room1)
   )
  
  (setf goal
        (create-tn (after (box-inroom box1 room2) n1)
	         (n1 box-inroom box1 room2)))
  )

