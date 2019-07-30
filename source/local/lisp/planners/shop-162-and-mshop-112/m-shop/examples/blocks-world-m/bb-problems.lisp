(make-problem 'bw-12step 'blocks-normal
              '((on-table A) (clear A)
                (on-table B) (clear B)
                (on-table G)
                (on F G)
                (on E F)
                (on D E)
                (on C D) (clear C)
                (arm-empty))
              '(((on B C)) ((on-table A)) ((on F A)) ((on C D))))

(make-problem 'bw-large-a 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 5)
                (clear 9))
              '(((on 1 5)) ((on-table 5))
                  ((on 8 9)) ((on 9 4)) ((on-table 4))
                  ((on 2 3)) ((on 3 7)) ((on 7 6)) ((on-table 6))
                  ((clear 1))
                  ((clear 8))
                  ((clear 2))))

(make-problem 'bw-large-b 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 11 10) (on 10 5) (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 11)
                (clear 9))
              '(((on 1 5)) ((on 5 10)) ((on-table 10))
                  ((on 8 9)) ((on 9 4)) ((on-table 4))
                  ((on 2 3)) ((on 3 11)) ((on 11 7)) ((on 7 6)) ((on-table 6))
                  ((clear 1))
                  ((clear 8))
                  ((clear 2))))

(make-problem 'bw-large-c 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on 1 12) (on 12 13) (on-table 13)
                (on 11 10) (on 10 5) (on 5 4) (on 4 14) (on 14 15) (on-table 15)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 11)
                (clear 9))
              '(((on 14 1)) ((on 1 5)) ((on 5 10)) ((on-table 10))
                  ((on 15 13)) ((on 13 8)) ((on 8 9)) ((on 9 4)) 
		  ((on-table 4))
                  ((on 12 2)) ((on 2 3)) ((on 3 11)) ((on 11 7)) 
		  ((on 7 6)) ((on-table 6))
                  ((clear 14))
                  ((clear 15))
                  ((clear 12))))

(make-problem 'bw-large-d 'blocks-normal
              '((arm-empty)
                (on 1 12) (on 12 13) (on-table 13)
                (on 11 10) (on 10 5) (on 5 4) (on 4 14) 
		(on 14 15) (on-table 15)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (on 19 18) (on 18 17) (on 17 16) (on 16 3) (on 3 2) 
		(on-table 2)
                (clear 1)
                (clear 11)
                (clear 9)
                (clear 19))
              '(((on 17 18)) ((on 18 19)) ((on 19 14)) ((on 14 1)) ((on 1 5)) ((on 5 10)) ((on-table 10))
                  ((on 15 13)) ((on 13 8)) ((on 8 9)) ((on 9 4)) ((on-table 4))
                  ((on 12 2)) ((on 2 3)) ((on 3 16)) ((on 16 11)) ((on 11 7)) ((on 7 6)) ((on-table 6))
                  ((clear 17))
                  ((clear 15))
                  ((clear 12))))

(make-problem 'bw-reversal4a 'blocks-normal
              '((arm-empty)
                (on a b) (on b c) (on c d) (on-table d)
                (clear a))
              '(((on d c)) ((on c b)) ((on b a)) ((on-table a))
                  ((clear d))))

(make-problem 'bw-reversal4b 'blocks-normal
              '((arm-empty)
                (on 3 2) (on 2 1) (on-table 1)
                (on 5 4) (on-table 4)
                (on 9 8) (on 8 7) (on 7 6) (on-table 6)
                (clear 3)
                (clear 5)
                (clear 9))
              '(((on 1 5)) ((on-table 5))
                  ((on 8 9)) ((on 9 4)) ((on-table 4)) ((on 2 3)) ((on 3 7)) ((on 7 6)) ((on-table 6))
                  ((clear 1))
                  ((clear 8))
                  ((clear 2))
                  ))

(make-problem 'bw-simple 'blocks-normal
              '((clear a) (arm-empty) (on a b) (on-table b))
              '(((on-table a)) ((clear b))))

(make-problem 'bw-sussman 'blocks-normal
              '((on-table a) (on-table b) (on c a)
                (clear b) (clear c) (arm-empty))
              '(((on a b)) ((on b c))))


(make-problem-set 'kautz-normal
                  '(bw-12step
                    bw-large-a
                    bw-large-b
                    bw-large-c
                    bw-large-d
                    bw-reversal4a
                    bw-reversal4b
                    bw-simple
                    bw-sussman))

(do-problems 'kautz-normal :verbose 0)



