; STATEMENT M2 (semantic form, minimal base): the verbatim
; pin constraint (chunk 109287 of the dump) alone
; refutes the negated property. Sound a fortiori for the
; full constraint system. unsat = proven.

; Command:
; > cvc5 -q --no-interactive --lang smt2 --produce-models --incremental

(set-logic QF_FF)

(set-option :ff-solver gb)

( define-sort FF
   ( 
 
)
   (_ FiniteField 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)
(declare-const w2 FF)
(declare-const w18870 FF)


(assert
    (= (ff.add (ff.mul (as ff-1 FF) w2 w2) (ff.mul (as ff1 FF) w18870) (as ff0 FF)) (as ff0 FF))
)

(assert (not (= w18870 (ff.mul w2 w2))))
(check-sat)
