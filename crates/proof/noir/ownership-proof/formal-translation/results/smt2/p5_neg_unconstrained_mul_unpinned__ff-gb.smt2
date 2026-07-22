; Command:
; > cvc5 -q --no-interactive --lang smt2 --produce-models --incremental

(set-logic QF_FF)

(set-option :ff-solver gb)

( define-sort FF
   ( 
 
)
   (_ FiniteField 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)

(declare-const w0 FF)

(declare-const w1 FF)

(declare-const w2 FF)

(declare-const w3 FF)

(declare-const w4 FF)

(declare-const w5 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w0 w0) (ff.mul (as ff1 FF) w2) (ff.mul (as ff-1 FF) w3) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w3 w4) (ff.mul (as ff1 FF) w5) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w3 w5) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_0 Bool)

(declare-const w6 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w5) (as ff0 FF)) w6)
)

(assert
    (=> actlit_0 (= w6 (as ff0 FF)))
)

(assert
    (=> (not actlit_0) (= w6 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w1) (ff.mul (as ff-1 FF) w2) (as ff0 FF)) (as ff0 FF))
)

(check-sat-assuming (
 
  actlit_0

))

(get-model)

