; NEGATIVE CONTROL (M2 minimal base, pin removed): without
; the pin constraint the Brillig output is free. MUST be sat.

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

(assert (not (= w18870 (ff.mul w2 w2))))
(check-sat)
(get-model)
