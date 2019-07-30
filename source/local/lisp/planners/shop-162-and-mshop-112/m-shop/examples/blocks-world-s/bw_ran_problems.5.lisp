;; name: bw_ran_problems.5.lisp
;; #blocks: 5
;; seed:948169917
;;---------------------------------------------
;;problem_name: bw_ran_5_1	towers: 3

(make-problem 'bw_ran_5_1 'blocks-normal
	'((arm-empty)
	(on-table b1) (clear b1)
	(on-table b2) (on b4 b2) (clear b4)
	(on-table b3) (on b5 b3) (clear b5)
	)
	'(((achieve-goals (
	(on-table b1) (on b3 b1) (clear b3)
	(on-table b2) (on b4 b2) (on b5 b4) (clear b5)
	)))))


;;---------------------------------------------
;;problem_name: bw_ran_5_2	towers: 3

(make-problem 'bw_ran_5_2 'blocks-normal
	'((arm-empty)
	(on-table b1) (on b2 b1) (on b3 b2) (clear b3)
	(on-table b4) (clear b4)
	(on-table b5) (clear b5)
	)
	'(((achieve-goals (
	(on-table b1) (on b2 b1) (clear b2)
	(on-table b3) (on b4 b3) (on b5 b4) (clear b5)
	)))))


;;---------------------------------------------
;;problem_name: bw_ran_5_3	towers: 3

(make-problem 'bw_ran_5_3 'blocks-normal
	'((arm-empty)
	(on-table b1) (on b2 b1) (clear b2)
	(on-table b3) (clear b3)
	(on-table b4) (on b5 b4) (clear b5)
	)
	'(((achieve-goals (
	(on-table b1) (on b2 b1) (on b3 b2) (clear b3)
	(on-table b4) (on b5 b4) (clear b5)
	)))))


;;---------------------------------------------
;;problem_name: bw_ran_5_4	towers: 3

(make-problem 'bw_ran_5_4 'blocks-normal
	'((arm-empty)
	(on-table b1) (on b2 b1) (on b3 b2) (clear b3)
	(on-table b4) (clear b4)
	(on-table b5) (clear b5)
	)
	'(((achieve-goals (
	(on-table b1) (on b2 b1) (on b4 b2) (on b5 b4) (clear b5)
	(on-table b3) (clear b3)
	)))))


;;---------------------------------------------
;;problem_name: bw_ran_5_5	towers: 1

(make-problem 'bw_ran_5_5 'blocks-normal
	'((arm-empty)
	(on-table b1) (on b2 b1) (on b3 b2) (on b4 b3) (on b5 b4) (clear b5)
	)
	'(((achieve-goals (
	(on-table b1) (on b2 b1) (on b3 b2) (clear b3)
	(on-table b4) (clear b4)
	(on-table b5) (clear b5)
	)))))


;;-------------------------------
(make-problem-set 'setX '(
		 bw_ran_5_1
		 bw_ran_5_2
		 bw_ran_5_3
		 bw_ran_5_4
		 bw_ran_5_5
))
(do-problems 'setX :verbose 0)
