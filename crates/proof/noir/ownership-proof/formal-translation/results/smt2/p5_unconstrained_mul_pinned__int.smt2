; Command:
; > cvc5 -q --no-interactive --lang smt2 --produce-models --incremental

(set-logic QF_NIA)

(declare-const w0 Int)

(assert
    (< -1 w0)
)

(assert
    (< w0 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)

(declare-const w1 Int)

(assert
    (< -1 w1)
)

(assert
    (< w1 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)

(declare-const w2 Int)

(assert
    (< -1 w2)
)

(assert
    (< w2 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)

(assert
    (= (mod (+ (* -1 w0 w0) (* 1 w2) 0) 21888242871839275222246405745257275088548364400416034343698204186575808495617) 0)
)

(declare-const actlit_0 Bool)

(declare-const w3 Int)

(assert
    (< -1 w3)
)

(assert
    (< w3 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)

(assert
    (= 1 w3)
)

(assert
    (=> actlit_0 (= w3 0))
)

(assert
    (=> (not actlit_0) (= w3 1))
)

(assert
    (= (mod (+ (* 1 w1) (* -1 w2) 0) 21888242871839275222246405745257275088548364400416034343698204186575808495617) 0)
)

(check-sat-assuming (
 
  actlit_0

))

(assert
    (not actlit_0)
)

