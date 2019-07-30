(make-problem 'sussman 'blocks-normal
              `((clear c) (on c a) (on-table a)
                (clear b) (on-table b))
              '(((achieve-goals ((on b c) (on a b))))))

(make-problem 'interchange 'blocks-normal
  `((clear a1) (on a1 a2) (on-table a2)
    (clear b1) (on b1 b2) (on-table b2))
  '(((achieve-goals ((on a1 b2) (on b1 a2))))))

(make-problem 'five-blocks 'blocks-normal
  `((clear a) (on a b) (on b c) (on-table c)
    (clear d) (on d e) (on-table e))
  '(((achieve-goals ((on d c) (on a e) (on e b))))))

(make-problem 'nine-blocks 'blocks-normal
  `((clear a) (on a b) (on b c) (on-table c)
    (clear d) (on d e) (on e f) (on-table f)
    (clear g) (on g h) (on h i) (on-table i))
  '(((achieve-goals
     ((on a h) (on h c)
      (on d b) (on b f)
      (on g e) (on e i))))))

(make-problem 'thirteen-blocks 'blocks-normal
  `((clear a)  (on a b) (on b c) (on-table c)
    (clear d) (on d e) (on e f) (on-table f)
    (clear g) (on g h) (on h i) (on-table i)
    (clear j) (on j k) (on k l) (on l m) (on-table m))
  '(((achieve-goals
     ((on a k) (on k b)
      (on d l) (on l e)
      (on g m) (on m h)
      (on j c) (on c f) (on f i))))))

;;(make-problem-set 'setX '(sussman interchange five-blocks nine-blocks thirteen-blocks))
;;(do-problems '(sussman) :verbose 4)


(make-problem 'blocks-12step 'blocks-normal
              '((on-table A) (clear A)
                (on-table B) (clear B)
                (on-table G)
                (on F G)
                (on E F)
                (on D E)
                (on C D) (clear C)
                (arm-empty))
              '(((achieve-goals ((on B C) (on-table A) (on F A) (on C D))))))

(make-problem 'blocks-large-a 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 5)
                (clear 9))
              '(((achieve-goals
                 ((on 1 5) (on-table 5)
                  (on 8 9) (on 9 4) (on-table 4)
                  (on 2 3) (on 3 7) (on 7 6) (on-table 6)
                  (clear 1)
                  (clear 8)
                  (clear 2))))))

(make-problem 'blocks-large-b 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 11 10) (on 10 5) (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 11)
                (clear 9))
              '(((achieve-goals 
                 ((on 1 5) (on 5 10) (on-table 10)
                  (on 8 9) (on 9 4) (on-table 4)
                  (on 2 3) (on 3 11) (on 11 7) (on 7 6) (on-table 6)
                  (clear 1)
                  (clear 8)
                  (clear 2))))))

(make-problem 'blocks-large-c 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on 1 12) (on 12 13) (on-table 13)
                (on 11 10) (on 10 5) (on 5 4) (on 4 14) (on 14 15) (on-table 15)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 11)
                (clear 9))
              '(((achieve-goals 
                 ((on 14 1) (on 1 5) (on 5 10) (on-table 10)
                  (on 15 13) (on 13 8) (on 8 9) (on 9 4) (on-table 4)
                  (on 12 2) (on 2 3) (on 3 11) (on 11 7) (on 7 6) (on-table 6)
                  (clear 14)
                  (clear 15)
                  (clear 12))))))

(make-problem 'blocks-large-d 'blocks-normal
              '((arm-empty)
                (on 1 12) (on 12 13) (on-table 13)
                (on 11 10) (on 10 5) (on 5 4) (on 4 14) (on 14 15) (on-table 15)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (on 19 18) (on 18 17) (on 17 16) (on 16 3) (on 3 2) (on-table 2)
                (clear 1)
                (clear 11)
                (clear 9)
                (clear 19))
              '(((achieve-goals 
                 ((on 17 18) (on 18 19) (on 19 14) (on 14 1) (on 1 5) (on 5 10) (on-table 10)
                  (on 15 13) (on 13 8) (on 8 9) (on 9 4) (on-table 4)
                  (on 12 2) (on 2 3) (on 3 16) (on 16 11) (on 11 7) (on 7 6) (on-table 6)
                  (clear 17)
                  (clear 15)
                  (clear 12))))))

(make-problem 'blocks-reversal4a 'blocks-normal
              '((arm-empty)
                (on a b) (on b c) (on c d) (on-table d)
                (clear a))
              '(((achieve-goals 
                 ((on d c) (on c b) (on b a) (on-table a)
                  (clear d))))))

(make-problem 'blocks-reversal4b 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 5)
                (clear 9))
              '(((achieve-goals 
                 ((on 1 5) (on-table 5)
                  (on 8 9) (on 9 4) (on-table 4) (on 2 3) (on 3 7) (on 7 6) (on-table 6)
                  (clear 1)
                  (clear 8)
                  (clear 2)
                  )))))

(make-problem 'blocks-simple 'blocks-normal
              '((clear a) (arm-empty) (on a b) (on-table b))
              '(((achieve-goals ((on-table a) (clear b))))))

(make-problem 'blocks-sussman 'blocks-normal
              '((on-table a) (on-table b) (on c a)
                (clear b) (clear c) (arm-empty))
              '(((achieve-goals ((on a b) (on b c))))))

(make-problem-set 'kautz
                  '(blocks-12step
                    blocks-large-a
                    blocks-large-b
                    blocks-large-c
                    blocks-large-d
                    blocks-reversal4a
                    blocks-simple
                    blocks-sussman))

;;(do-problems 'setX :verbose 0)
(do-problems 'kautz :verbose 0)
