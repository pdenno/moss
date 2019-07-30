;;;; CNF (Canonical Normal Form) domain. 

(in-package "UMCP")

(clear-domain)

(constants a1 a2 b1 b2 S1 S2 Q1 Q2 dummy)
; Si and Qi are the nonterminal grammar symbols
; ai and bi are the terminal grammar symbols.
; dummy corresponds to the empty string.

(variables v v1 v2)

(predicates Pa Pb R turn)
;proposition Pa and Pb are used to represent the terminal symbol
;contributed by the first grammar, to enforce the second grammar
;to contribute the same symbol.
;proposition turn is used to make sure each grammar contributes a
;terminal symbol alternatingly;
;predicate R is used to encode grammar rules.

(primitive-tasks Fa1 Fa2 Fb1 Fb2)
;
(compound-tasks G)

(operator Fa1()
	  :pre ((~turn))
	  :post ((Pa)(turn))
)
(operator Fa2()
	  :pre ((Pa))
	  :post ((~Pa)(~turn))
)

(operator Fb1()
	  :pre ((~turn))
	  :post ((Pb)(turn))
)
(operator Fb2()
	  :pre ((Pb))
	  :post((~Pb)(~turn))
)

(declare-method G(v)
		:expansion( (n Fa1 ) )
		:formula (veq v a1)
)

(declare-method G(v)
		:expansion( (n Fa2 ) )
		:formula (veq v a2)
)

(declare-method G(v)
		:expansion( (n Fb1 ) )
		:formula (veq v b1)
)
(declare-method G(v)
		:expansion( (n Fb2 ) )
		:formula (veq v b2)
)

(declare-method G(v)
		:expansion( (n do-nothing ) )
		:formula (veq v dummy)
)

(declare-method G(v)
		:expansion( (n1 G v1)(n2 G v2))
		:formula (and
			  (ord n1 n2)
			  (initially (R v v1 v2))))

(initially-true
;grammar 1
 (R S1 dummy dummy)
 (R S1 a1    Q1   )
 (R Q1 S1    b1   )
;grammar 2
 (R S2 a2    b2   )
 (R S2 a2    Q2   )
 (R Q2 b2    S2   )
)


(setq g-tn (create-tn  
	     (after (~turn) (last n1 step1))	    
	   (n1 G S1)(step1 G S2))
      )

(load-poss-effects-table )

;\end{verbatim}