; Command:
; > cvc5 -q --no-interactive --lang smt2 --produce-models --incremental

(set-logic QF_FF)

(set-option :ff-solver split)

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

(declare-const w6 FF)

(declare-const w7 FF)

(declare-const w8 FF)

(declare-const w9 FF)

(declare-const w10 FF)

(declare-const w11 FF)

(declare-const w12 FF)

(declare-const w13 FF)

(declare-const w14 FF)

(declare-const w15 FF)

(declare-const w16 FF)

(declare-const w17 FF)

(declare-const w18 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w1 w3) (ff.mul (as ff-1 FF) w3) (ff.mul (as ff1 FF) w4) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w1 w4) (ff.mul (as ff-1 FF) w4) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w4) (as ff1 FF)) (as ff1 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w1 w5) (ff.mul (as ff1 FF) w5) (ff.mul (as ff1 FF) w6) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w1 w6) (ff.mul (as ff1 FF) w6) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w6) (as ff1 FF)) (as ff1 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0 w7) (ff.mul (as ff1 FF) w8) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0 w8) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w8) (as ff1 FF)) (as ff1 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w1 w9) (ff.mul (as ff-1 FF) w1) (ff.mul (as ff1 FF) w9) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0 w10) (ff.mul (as ff-1 FF) w9) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w10 w11) (ff.mul (as ff-1 FF) w9) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w9 w12) (ff.mul (as ff-1 FF) w9) (ff.mul (as ff1 FF) w12) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w0) (ff.mul (as ff1 FF) w11) (ff.mul (as ff-1 FF) w13) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w13 w14) (ff.mul (as ff1 FF) w15) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w13 w15) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w1) (ff.mul (as ff1 FF) w12) (ff.mul (as ff-1 FF) w16) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16 w17) (ff.mul (as ff1 FF) w18) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16 w18) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_0 Bool)

(declare-const w19 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w15 w18) (as ff0 FF)) w19)
)

(assert
    (=> actlit_0 (= w19 (as ff0 FF)))
)

(assert
    (=> (not actlit_0) (= w19 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w2) (ff.mul (as ff-1 FF) w11) (ff.mul (as ff-1 FF) w12) (as ff0 FF)) (as ff0 FF))
)

(check-sat-assuming (
 
  actlit_0

))

(assert
    (not actlit_0)
)

