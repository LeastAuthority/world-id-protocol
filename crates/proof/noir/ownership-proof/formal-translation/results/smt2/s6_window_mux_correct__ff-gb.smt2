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

(declare-const w19 FF)

(declare-const w20 FF)

(declare-const w21 FF)

(declare-const w22 FF)

(declare-const w23 FF)

(declare-const w24 FF)

(declare-const w25 FF)

(declare-const w26 FF)

(declare-const w27 FF)

(declare-const w28 FF)

(declare-const w29 FF)

(declare-const w30 FF)

(declare-const w31 FF)

(declare-const w32 FF)

(declare-const w33 FF)

(declare-const w34 FF)

(declare-const w35 FF)

(declare-const w36 FF)

(declare-const w37 FF)

(declare-const w38 FF)

(declare-const w39 FF)

(declare-const w40 FF)

(declare-const w41 FF)

(declare-const w42 FF)

(declare-const w43 FF)

(declare-const w44 FF)

(declare-const w45 FF)

(declare-const w46 FF)

(declare-const w47 FF)

(declare-const w48 FF)

(declare-const w49 FF)

(declare-const w50 FF)

(declare-const w51 FF)

(declare-const w52 FF)

(declare-const w53 FF)

(declare-const w54 FF)

(declare-const w55 FF)

(declare-const w56 FF)

(declare-const w57 FF)

(declare-const w58 FF)

(declare-const w59 FF)

(declare-const w60 FF)

(declare-const w61 FF)

(declare-const w62 FF)

(declare-const w63 FF)

(declare-const w64 FF)

(declare-const w65 FF)

(declare-const w66 FF)

(declare-const w67 FF)

(declare-const w68 FF)

(declare-const w69 FF)

(declare-const w70 FF)

(declare-const w71 FF)

(declare-const w72 FF)

(declare-const w73 FF)

(declare-const w74 FF)

(declare-const w75 FF)

(declare-const w76 FF)

(declare-const w77 FF)

(declare-const w78 FF)

(declare-const w79 FF)

(declare-const w80 FF)

(declare-const w81 FF)

(declare-const w82 FF)

(declare-const w83 FF)

(declare-const w84 FF)

(declare-const w85 FF)

(declare-const w86 FF)

(declare-const w87 FF)

(declare-const w88 FF)

(declare-const w89 FF)

(declare-const w90 FF)

(declare-const w91 FF)

(declare-const w92 FF)

(declare-const w93 FF)

(declare-const w94 FF)

(declare-const w95 FF)

(declare-const w96 FF)

(declare-const w97 FF)

(declare-const w98 FF)

(declare-const w99 FF)

(declare-const w100 FF)

(declare-const w101 FF)

(declare-const w102 FF)

(declare-const w103 FF)

(declare-const w104 FF)

(declare-const w105 FF)

(declare-const w106 FF)

(declare-const w107 FF)

(declare-const w108 FF)

(declare-const w109 FF)

(declare-const w110 FF)

(declare-const w111 FF)

(declare-const w112 FF)

(declare-const w113 FF)

(declare-const w114 FF)

(declare-const w115 FF)

(declare-const w116 FF)

(declare-const w117 FF)

(declare-const w118 FF)

(declare-const w119 FF)

(declare-const w120 FF)

(declare-const w121 FF)

(declare-const w122 FF)

(declare-const w123 FF)

(declare-const w124 FF)

(declare-const w125 FF)

(declare-const w126 FF)

(declare-const w127 FF)

(declare-const w128 FF)

(declare-const w129 FF)

(declare-const w130 FF)

(declare-const w131 FF)

(declare-const w132 FF)

(declare-const w133 FF)

(declare-const w134 FF)

(declare-const w135 FF)

(declare-const w136 FF)

(declare-const w137 FF)

(declare-const w138 FF)

(declare-const w139 FF)

(declare-const w140 FF)

(declare-const w141 FF)

(declare-const w142 FF)

(declare-const w143 FF)

(declare-const w144 FF)

(declare-const w145 FF)

(declare-const w146 FF)

(declare-const w147 FF)

(declare-const w148 FF)

(declare-const w149 FF)

(declare-const w150 FF)

(assert
    (or (= w150 (as ff0 FF)) (= w150 (as ff1 FF)))
)

(assert
    (= w16 w150)
)

(declare-const w151 FF)

(assert
    (or (= w151 (as ff0 FF)) (= w151 (as ff1 FF)))
)

(assert
    (= w17 w151)
)

(declare-const w152 FF)

(assert
    (or (= w152 (as ff0 FF)) (= w152 (as ff1 FF)))
)

(assert
    (= w18 w152)
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w4 w18) (ff.mul (as ff1 FF) w12 w18) (ff.mul (as ff1 FF) w4) (ff.mul (as ff-1 FF) w20) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w17) (ff.mul (as ff-1 FF) w21) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w0 w18) (ff.mul (as ff1 FF) w8 w18) (ff.mul (as ff1 FF) w0) (ff.mul (as ff-1 FF) w22) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w5 w18) (ff.mul (as ff1 FF) w13 w18) (ff.mul (as ff1 FF) w5) (ff.mul (as ff-1 FF) w23) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w1 w18) (ff.mul (as ff1 FF) w9 w18) (ff.mul (as ff1 FF) w1) (ff.mul (as ff-1 FF) w24) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w6 w18) (ff.mul (as ff1 FF) w14 w18) (ff.mul (as ff1 FF) w6) (ff.mul (as ff-1 FF) w25) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w2 w18) (ff.mul (as ff1 FF) w10 w18) (ff.mul (as ff1 FF) w2) (ff.mul (as ff-1 FF) w26) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w7 w18) (ff.mul (as ff1 FF) w15 w18) (ff.mul (as ff1 FF) w7) (ff.mul (as ff-1 FF) w27) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w3 w18) (ff.mul (as ff1 FF) w11 w18) (ff.mul (as ff1 FF) w3) (ff.mul (as ff-1 FF) w28) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w17 w25) (ff.mul (as ff1 FF) w21 w26) (ff.mul (as ff-1 FF) w29) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w16) (ff.mul (as ff-1 FF) w30) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w17 w20) (ff.mul (as ff1 FF) w21 w22) (ff.mul (as ff-1 FF) w31) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w17 w27) (ff.mul (as ff1 FF) w21 w28) (ff.mul (as ff-1 FF) w32) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w17 w23) (ff.mul (as ff1 FF) w21 w24) (ff.mul (as ff-1 FF) w33) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w34) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w34 w35) (ff.mul (as ff1 FF) w36) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w34 w36) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16 w29) (ff.mul (as ff-1 FF) w146) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w30 w31) (ff.mul (as ff-1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w0) (ff.mul (as ff-1 FF) w37) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w37 w38) (ff.mul (as ff1 FF) w39) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w37 w39) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16 w32) (ff.mul (as ff-1 FF) w148) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w30 w33) (ff.mul (as ff-1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w1) (ff.mul (as ff-1 FF) w40) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w40 w41) (ff.mul (as ff1 FF) w42) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w40 w42) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w36) (ff.mul (as ff-1 FF) w43) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w39 w42) (ff.mul (as ff-1 FF) w44) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_0 Bool)

(declare-const w153 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w43 w44) (ff.mul (as ff1 FF) w43) (ff.mul (as ff1 FF) w44) (as ff0 FF)) w153)
)

(assert
    (=> actlit_0 (= w153 (as ff0 FF)))
)

(assert
    (=> (not actlit_0) (= w153 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w45) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w45 w46) (ff.mul (as ff1 FF) w47) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w45 w47) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w2) (ff.mul (as ff-1 FF) w48) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w48 w49) (ff.mul (as ff1 FF) w50) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w48 w50) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w3) (ff.mul (as ff-1 FF) w51) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w51 w52) (ff.mul (as ff1 FF) w53) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w51 w53) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w47) (ff.mul (as ff-1 FF) w54) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w50 w53) (ff.mul (as ff-1 FF) w55) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_1 Bool)

(declare-const w154 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w54 w55) (ff.mul (as ff1 FF) w54) (ff.mul (as ff1 FF) w55) (as ff0 FF)) w154)
)

(assert
    (=> actlit_1 (= w154 (as ff0 FF)))
)

(assert
    (=> (not actlit_1) (= w154 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w56) (as ff-2 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w56 w57) (ff.mul (as ff1 FF) w58) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w56 w58) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w4) (ff.mul (as ff-1 FF) w59) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w59 w60) (ff.mul (as ff1 FF) w61) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w59 w61) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w5) (ff.mul (as ff-1 FF) w62) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w62 w63) (ff.mul (as ff1 FF) w64) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w62 w64) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w58) (ff.mul (as ff-1 FF) w65) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w61 w64) (ff.mul (as ff-1 FF) w66) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_2 Bool)

(declare-const w155 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w65 w66) (ff.mul (as ff1 FF) w65) (ff.mul (as ff1 FF) w66) (as ff0 FF)) w155)
)

(assert
    (=> actlit_2 (= w155 (as ff0 FF)))
)

(assert
    (=> (not actlit_2) (= w155 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w67) (as ff-3 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w67 w68) (ff.mul (as ff1 FF) w69) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w67 w69) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w6) (ff.mul (as ff-1 FF) w70) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w70 w71) (ff.mul (as ff1 FF) w72) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w70 w72) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w7) (ff.mul (as ff-1 FF) w73) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w73 w74) (ff.mul (as ff1 FF) w75) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w73 w75) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w69) (ff.mul (as ff-1 FF) w76) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w72 w75) (ff.mul (as ff-1 FF) w77) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_3 Bool)

(declare-const w156 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w76 w77) (ff.mul (as ff1 FF) w76) (ff.mul (as ff1 FF) w77) (as ff0 FF)) w156)
)

(assert
    (=> actlit_3 (= w156 (as ff0 FF)))
)

(assert
    (=> (not actlit_3) (= w156 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w78) (as ff-4 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w78 w79) (ff.mul (as ff1 FF) w80) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w78 w80) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w8) (ff.mul (as ff-1 FF) w81) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w81 w82) (ff.mul (as ff1 FF) w83) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w81 w83) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w9) (ff.mul (as ff-1 FF) w84) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w84 w85) (ff.mul (as ff1 FF) w86) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w84 w86) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w80) (ff.mul (as ff-1 FF) w87) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w83 w86) (ff.mul (as ff-1 FF) w88) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_4 Bool)

(declare-const w157 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w87 w88) (ff.mul (as ff1 FF) w87) (ff.mul (as ff1 FF) w88) (as ff0 FF)) w157)
)

(assert
    (=> actlit_4 (= w157 (as ff0 FF)))
)

(assert
    (=> (not actlit_4) (= w157 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w89) (as ff-5 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w89 w90) (ff.mul (as ff1 FF) w91) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w89 w91) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w10) (ff.mul (as ff-1 FF) w92) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w92 w93) (ff.mul (as ff1 FF) w94) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w92 w94) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w11) (ff.mul (as ff-1 FF) w95) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w95 w96) (ff.mul (as ff1 FF) w97) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w95 w97) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w91) (ff.mul (as ff-1 FF) w98) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w94 w97) (ff.mul (as ff-1 FF) w99) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_5 Bool)

(declare-const w158 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w98 w99) (ff.mul (as ff1 FF) w98) (ff.mul (as ff1 FF) w99) (as ff0 FF)) w158)
)

(assert
    (=> actlit_5 (= w158 (as ff0 FF)))
)

(assert
    (=> (not actlit_5) (= w158 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w100) (as ff-6 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w100 w101) (ff.mul (as ff1 FF) w102) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w100 w102) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w12) (ff.mul (as ff-1 FF) w103) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w103 w104) (ff.mul (as ff1 FF) w105) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w103 w105) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w13) (ff.mul (as ff-1 FF) w106) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w106 w107) (ff.mul (as ff1 FF) w108) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w106 w108) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w102) (ff.mul (as ff-1 FF) w109) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w105 w108) (ff.mul (as ff-1 FF) w110) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_6 Bool)

(declare-const w159 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w109 w110) (ff.mul (as ff1 FF) w109) (ff.mul (as ff1 FF) w110) (as ff0 FF)) w159)
)

(assert
    (=> actlit_6 (= w159 (as ff0 FF)))
)

(assert
    (=> (not actlit_6) (= w159 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16) (ff.mul (as ff2 FF) w17) (ff.mul (as ff4 FF) w18) (ff.mul (as ff-1 FF) w111) (as ff-7 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w111 w112) (ff.mul (as ff1 FF) w113) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w111 w113) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w14) (ff.mul (as ff-1 FF) w114) (ff.mul (as ff1 FF) w146) (ff.mul (as ff1 FF) w147) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w114 w115) (ff.mul (as ff1 FF) w116) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w114 w116) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w15) (ff.mul (as ff-1 FF) w117) (ff.mul (as ff1 FF) w148) (ff.mul (as ff1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w117 w118) (ff.mul (as ff1 FF) w119) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w117 w119) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w113) (ff.mul (as ff-1 FF) w120) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w116 w119) (ff.mul (as ff-1 FF) w121) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_7 Bool)

(declare-const w160 FF)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w120 w121) (ff.mul (as ff1 FF) w120) (ff.mul (as ff1 FF) w121) (as ff0 FF)) w160)
)

(assert
    (=> actlit_7 (= w160 (as ff0 FF)))
)

(assert
    (=> (not actlit_7) (= w160 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w19) (ff.mul (as ff-1 FF) w146) (ff.mul (as ff-1 FF) w147) (ff.mul (as ff-1 FF) w148) (ff.mul (as ff-1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(check-sat-assuming (
 
  actlit_0

))

(assert
    (not actlit_0)
)

(check-sat-assuming (
 
  actlit_1

))

(assert
    (not actlit_1)
)

(check-sat-assuming (
 
  actlit_2

))

(assert
    (not actlit_2)
)

(check-sat-assuming (
 
  actlit_3

))

(assert
    (not actlit_3)
)

(check-sat-assuming (
 
  actlit_4

))

(assert
    (not actlit_4)
)

(check-sat-assuming (
 
  actlit_5

))

(assert
    (not actlit_5)
)

(check-sat-assuming (
 
  actlit_6

))

(assert
    (not actlit_6)
)

(check-sat-assuming (
 
  actlit_7

))

(assert
    (not actlit_7)
)

