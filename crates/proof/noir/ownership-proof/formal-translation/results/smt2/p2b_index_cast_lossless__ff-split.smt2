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

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w0) (ff.mul (as ff1 FF) w1) (as ff0 FF)) (as ff0 FF))
)

(declare-const w29 FF)

(assert
    (or (= w29 (as ff0 FF)) (= w29 (as ff1 FF)))
)

(declare-const w30 FF)

(assert
    (or (= w30 (as ff0 FF)) (= w30 (as ff1 FF)))
)

(declare-const w31 FF)

(assert
    (or (= w31 (as ff0 FF)) (= w31 (as ff1 FF)))
)

(declare-const w32 FF)

(assert
    (or (= w32 (as ff0 FF)) (= w32 (as ff1 FF)))
)

(declare-const w33 FF)

(assert
    (or (= w33 (as ff0 FF)) (= w33 (as ff1 FF)))
)

(declare-const w34 FF)

(assert
    (or (= w34 (as ff0 FF)) (= w34 (as ff1 FF)))
)

(declare-const w35 FF)

(assert
    (or (= w35 (as ff0 FF)) (= w35 (as ff1 FF)))
)

(declare-const w36 FF)

(assert
    (or (= w36 (as ff0 FF)) (= w36 (as ff1 FF)))
)

(declare-const w37 FF)

(assert
    (or (= w37 (as ff0 FF)) (= w37 (as ff1 FF)))
)

(declare-const w38 FF)

(assert
    (or (= w38 (as ff0 FF)) (= w38 (as ff1 FF)))
)

(declare-const w39 FF)

(assert
    (or (= w39 (as ff0 FF)) (= w39 (as ff1 FF)))
)

(declare-const w40 FF)

(assert
    (or (= w40 (as ff0 FF)) (= w40 (as ff1 FF)))
)

(declare-const w41 FF)

(assert
    (or (= w41 (as ff0 FF)) (= w41 (as ff1 FF)))
)

(declare-const w42 FF)

(assert
    (or (= w42 (as ff0 FF)) (= w42 (as ff1 FF)))
)

(declare-const w43 FF)

(assert
    (or (= w43 (as ff0 FF)) (= w43 (as ff1 FF)))
)

(declare-const w44 FF)

(assert
    (or (= w44 (as ff0 FF)) (= w44 (as ff1 FF)))
)

(declare-const w45 FF)

(assert
    (or (= w45 (as ff0 FF)) (= w45 (as ff1 FF)))
)

(declare-const w46 FF)

(assert
    (or (= w46 (as ff0 FF)) (= w46 (as ff1 FF)))
)

(declare-const w47 FF)

(assert
    (or (= w47 (as ff0 FF)) (= w47 (as ff1 FF)))
)

(declare-const w48 FF)

(assert
    (or (= w48 (as ff0 FF)) (= w48 (as ff1 FF)))
)

(declare-const w49 FF)

(assert
    (or (= w49 (as ff0 FF)) (= w49 (as ff1 FF)))
)

(declare-const w50 FF)

(assert
    (or (= w50 (as ff0 FF)) (= w50 (as ff1 FF)))
)

(declare-const w51 FF)

(assert
    (or (= w51 (as ff0 FF)) (= w51 (as ff1 FF)))
)

(declare-const w52 FF)

(assert
    (or (= w52 (as ff0 FF)) (= w52 (as ff1 FF)))
)

(declare-const w53 FF)

(assert
    (or (= w53 (as ff0 FF)) (= w53 (as ff1 FF)))
)

(declare-const w54 FF)

(assert
    (or (= w54 (as ff0 FF)) (= w54 (as ff1 FF)))
)

(declare-const w55 FF)

(assert
    (or (= w55 (as ff0 FF)) (= w55 (as ff1 FF)))
)

(declare-const w56 FF)

(assert
    (or (= w56 (as ff0 FF)) (= w56 (as ff1 FF)))
)

(declare-const w57 FF)

(assert
    (or (= w57 (as ff0 FF)) (= w57 (as ff1 FF)))
)

(declare-const w58 FF)

(assert
    (or (= w58 (as ff0 FF)) (= w58 (as ff1 FF)))
)

(declare-const w59 FF)

(assert
    (or (= w59 (as ff0 FF)) (= w59 (as ff1 FF)))
)

(declare-const w60 FF)

(assert
    (or (= w60 (as ff0 FF)) (= w60 (as ff1 FF)))
)

(assert
    (= w0 (ff.bitsum w29 w30 w31 w32 w33 w34 w35 w36 w37 w38 w39 w40 w41 w42 w43 w44 w45 w46 w47 w48 w49 w50 w51 w52 w53 w54 w55 w56 w57 w58 w59 w60))
)

(declare-const w61 FF)

(assert
    (or (= w61 (as ff0 FF)) (= w61 (as ff1 FF)))
)

(declare-const w62 FF)

(assert
    (or (= w62 (as ff0 FF)) (= w62 (as ff1 FF)))
)

(declare-const w63 FF)

(assert
    (or (= w63 (as ff0 FF)) (= w63 (as ff1 FF)))
)

(declare-const w64 FF)

(assert
    (or (= w64 (as ff0 FF)) (= w64 (as ff1 FF)))
)

(declare-const w65 FF)

(assert
    (or (= w65 (as ff0 FF)) (= w65 (as ff1 FF)))
)

(assert
    (= w2 (ff.bitsum w61 w62 w63 w64 w65))
)

(declare-const w66 FF)

(assert
    (or (= w66 (as ff0 FF)) (= w66 (as ff1 FF)))
)

(declare-const w67 FF)

(assert
    (or (= w67 (as ff0 FF)) (= w67 (as ff1 FF)))
)

(declare-const w68 FF)

(assert
    (or (= w68 (as ff0 FF)) (= w68 (as ff1 FF)))
)

(declare-const w69 FF)

(assert
    (or (= w69 (as ff0 FF)) (= w69 (as ff1 FF)))
)

(declare-const w70 FF)

(assert
    (or (= w70 (as ff0 FF)) (= w70 (as ff1 FF)))
)

(declare-const w71 FF)

(assert
    (or (= w71 (as ff0 FF)) (= w71 (as ff1 FF)))
)

(declare-const w72 FF)

(assert
    (or (= w72 (as ff0 FF)) (= w72 (as ff1 FF)))
)

(declare-const w73 FF)

(assert
    (or (= w73 (as ff0 FF)) (= w73 (as ff1 FF)))
)

(declare-const w74 FF)

(assert
    (or (= w74 (as ff0 FF)) (= w74 (as ff1 FF)))
)

(declare-const w75 FF)

(assert
    (or (= w75 (as ff0 FF)) (= w75 (as ff1 FF)))
)

(declare-const w76 FF)

(assert
    (or (= w76 (as ff0 FF)) (= w76 (as ff1 FF)))
)

(declare-const w77 FF)

(assert
    (or (= w77 (as ff0 FF)) (= w77 (as ff1 FF)))
)

(declare-const w78 FF)

(assert
    (or (= w78 (as ff0 FF)) (= w78 (as ff1 FF)))
)

(declare-const w79 FF)

(assert
    (or (= w79 (as ff0 FF)) (= w79 (as ff1 FF)))
)

(declare-const w80 FF)

(assert
    (or (= w80 (as ff0 FF)) (= w80 (as ff1 FF)))
)

(declare-const w81 FF)

(assert
    (or (= w81 (as ff0 FF)) (= w81 (as ff1 FF)))
)

(declare-const w82 FF)

(assert
    (or (= w82 (as ff0 FF)) (= w82 (as ff1 FF)))
)

(declare-const w83 FF)

(assert
    (or (= w83 (as ff0 FF)) (= w83 (as ff1 FF)))
)

(declare-const w84 FF)

(assert
    (or (= w84 (as ff0 FF)) (= w84 (as ff1 FF)))
)

(declare-const w85 FF)

(assert
    (or (= w85 (as ff0 FF)) (= w85 (as ff1 FF)))
)

(declare-const w86 FF)

(assert
    (or (= w86 (as ff0 FF)) (= w86 (as ff1 FF)))
)

(declare-const w87 FF)

(assert
    (or (= w87 (as ff0 FF)) (= w87 (as ff1 FF)))
)

(declare-const w88 FF)

(assert
    (or (= w88 (as ff0 FF)) (= w88 (as ff1 FF)))
)

(declare-const w89 FF)

(assert
    (or (= w89 (as ff0 FF)) (= w89 (as ff1 FF)))
)

(declare-const w90 FF)

(assert
    (or (= w90 (as ff0 FF)) (= w90 (as ff1 FF)))
)

(declare-const w91 FF)

(assert
    (or (= w91 (as ff0 FF)) (= w91 (as ff1 FF)))
)

(declare-const w92 FF)

(assert
    (or (= w92 (as ff0 FF)) (= w92 (as ff1 FF)))
)

(declare-const w93 FF)

(assert
    (or (= w93 (as ff0 FF)) (= w93 (as ff1 FF)))
)

(declare-const w94 FF)

(assert
    (or (= w94 (as ff0 FF)) (= w94 (as ff1 FF)))
)

(declare-const w95 FF)

(assert
    (or (= w95 (as ff0 FF)) (= w95 (as ff1 FF)))
)

(declare-const w96 FF)

(assert
    (or (= w96 (as ff0 FF)) (= w96 (as ff1 FF)))
)

(declare-const w97 FF)

(assert
    (or (= w97 (as ff0 FF)) (= w97 (as ff1 FF)))
)

(assert
    (= w5 (ff.bitsum w66 w67 w68 w69 w70 w71 w72 w73 w74 w75 w76 w77 w78 w79 w80 w81 w82 w83 w84 w85 w86 w87 w88 w89 w90 w91 w92 w93 w94 w95 w96 w97))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w2) (ff.mul (as ff-4294967296 FF) w4) (ff.mul (as ff-1 FF) w5) (as ff4294967264 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w4) (as ff0 FF)) (as ff0 FF))
)

(declare-const w98 FF)

(assert
    (or (= w98 (as ff0 FF)) (= w98 (as ff1 FF)))
)

(assert
    (= w6 w98)
)

(declare-const w99 FF)

(assert
    (or (= w99 (as ff0 FF)) (= w99 (as ff1 FF)))
)

(assert
    (= w7 w99)
)

(declare-const w100 FF)

(assert
    (or (= w100 (as ff0 FF)) (= w100 (as ff1 FF)))
)

(assert
    (= w8 w100)
)

(declare-const w101 FF)

(assert
    (or (= w101 (as ff0 FF)) (= w101 (as ff1 FF)))
)

(assert
    (= w9 w101)
)

(declare-const w102 FF)

(assert
    (or (= w102 (as ff0 FF)) (= w102 (as ff1 FF)))
)

(assert
    (= w10 w102)
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w2) (ff.mul (as ff-1 FF) w6) (ff.mul (as ff-2 FF) w7) (ff.mul (as ff-4 FF) w8) (ff.mul (as ff-8 FF) w9) (ff.mul (as ff-16 FF) w10) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w10 w10) (ff.mul (as ff2 FF) w10) (ff.mul (as ff-1 FF) w11) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w9) (ff.mul (as ff-1 FF) w12) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w9 w11) (ff.mul (as ff1 FF) w11 w12) (ff.mul (as ff-1 FF) w13) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w13 w13) (ff.mul (as ff-1 FF) w14) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w8) (ff.mul (as ff-1 FF) w15) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w8 w14) (ff.mul (as ff1 FF) w14 w15) (ff.mul (as ff-1 FF) w16) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16 w16) (ff.mul (as ff-1 FF) w17) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w7) (ff.mul (as ff-1 FF) w18) (as ff1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w7 w17) (ff.mul (as ff1 FF) w17 w18) (ff.mul (as ff-1 FF) w19) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w19 w19) (ff.mul (as ff-1 FF) w20) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w6) (ff.mul (as ff-1 FF) w21) (as ff1 FF)) (as ff0 FF))
)

(declare-const w103 FF)

(assert
    (or (= w103 (as ff0 FF)) (= w103 (as ff1 FF)))
)

(assert
    (= w22 w103)
)

(declare-const w104 FF)

(assert
    (or (= w104 (as ff0 FF)) (= w104 (as ff1 FF)))
)

(declare-const w105 FF)

(assert
    (or (= w105 (as ff0 FF)) (= w105 (as ff1 FF)))
)

(declare-const w106 FF)

(assert
    (or (= w106 (as ff0 FF)) (= w106 (as ff1 FF)))
)

(declare-const w107 FF)

(assert
    (or (= w107 (as ff0 FF)) (= w107 (as ff1 FF)))
)

(declare-const w108 FF)

(assert
    (or (= w108 (as ff0 FF)) (= w108 (as ff1 FF)))
)

(declare-const w109 FF)

(assert
    (or (= w109 (as ff0 FF)) (= w109 (as ff1 FF)))
)

(declare-const w110 FF)

(assert
    (or (= w110 (as ff0 FF)) (= w110 (as ff1 FF)))
)

(declare-const w111 FF)

(assert
    (or (= w111 (as ff0 FF)) (= w111 (as ff1 FF)))
)

(declare-const w112 FF)

(assert
    (or (= w112 (as ff0 FF)) (= w112 (as ff1 FF)))
)

(declare-const w113 FF)

(assert
    (or (= w113 (as ff0 FF)) (= w113 (as ff1 FF)))
)

(declare-const w114 FF)

(assert
    (or (= w114 (as ff0 FF)) (= w114 (as ff1 FF)))
)

(declare-const w115 FF)

(assert
    (or (= w115 (as ff0 FF)) (= w115 (as ff1 FF)))
)

(declare-const w116 FF)

(assert
    (or (= w116 (as ff0 FF)) (= w116 (as ff1 FF)))
)

(declare-const w117 FF)

(assert
    (or (= w117 (as ff0 FF)) (= w117 (as ff1 FF)))
)

(declare-const w118 FF)

(assert
    (or (= w118 (as ff0 FF)) (= w118 (as ff1 FF)))
)

(declare-const w119 FF)

(assert
    (or (= w119 (as ff0 FF)) (= w119 (as ff1 FF)))
)

(declare-const w120 FF)

(assert
    (or (= w120 (as ff0 FF)) (= w120 (as ff1 FF)))
)

(declare-const w121 FF)

(assert
    (or (= w121 (as ff0 FF)) (= w121 (as ff1 FF)))
)

(declare-const w122 FF)

(assert
    (or (= w122 (as ff0 FF)) (= w122 (as ff1 FF)))
)

(declare-const w123 FF)

(assert
    (or (= w123 (as ff0 FF)) (= w123 (as ff1 FF)))
)

(declare-const w124 FF)

(assert
    (or (= w124 (as ff0 FF)) (= w124 (as ff1 FF)))
)

(declare-const w125 FF)

(assert
    (or (= w125 (as ff0 FF)) (= w125 (as ff1 FF)))
)

(declare-const w126 FF)

(assert
    (or (= w126 (as ff0 FF)) (= w126 (as ff1 FF)))
)

(declare-const w127 FF)

(assert
    (or (= w127 (as ff0 FF)) (= w127 (as ff1 FF)))
)

(declare-const w128 FF)

(assert
    (or (= w128 (as ff0 FF)) (= w128 (as ff1 FF)))
)

(declare-const w129 FF)

(assert
    (or (= w129 (as ff0 FF)) (= w129 (as ff1 FF)))
)

(declare-const w130 FF)

(assert
    (or (= w130 (as ff0 FF)) (= w130 (as ff1 FF)))
)

(declare-const w131 FF)

(assert
    (or (= w131 (as ff0 FF)) (= w131 (as ff1 FF)))
)

(declare-const w132 FF)

(assert
    (or (= w132 (as ff0 FF)) (= w132 (as ff1 FF)))
)

(declare-const w133 FF)

(assert
    (or (= w133 (as ff0 FF)) (= w133 (as ff1 FF)))
)

(declare-const w134 FF)

(assert
    (or (= w134 (as ff0 FF)) (= w134 (as ff1 FF)))
)

(declare-const w135 FF)

(assert
    (or (= w135 (as ff0 FF)) (= w135 (as ff1 FF)))
)

(assert
    (= w23 (ff.bitsum w104 w105 w106 w107 w108 w109 w110 w111 w112 w113 w114 w115 w116 w117 w118 w119 w120 w121 w122 w123 w124 w125 w126 w127 w128 w129 w130 w131 w132 w133 w134 w135))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w6 w20) (ff.mul (as ff1 FF) w20 w21) (ff.mul (as ff-4294967296 FF) w22) (ff.mul (as ff-1 FF) w23) (as ff0 FF)) (as ff0 FF))
)

(declare-const w136 FF)

(assert
    (or (= w136 (as ff0 FF)) (= w136 (as ff1 FF)))
)

(declare-const w137 FF)

(assert
    (or (= w137 (as ff0 FF)) (= w137 (as ff1 FF)))
)

(declare-const w138 FF)

(assert
    (or (= w138 (as ff0 FF)) (= w138 (as ff1 FF)))
)

(declare-const w139 FF)

(assert
    (or (= w139 (as ff0 FF)) (= w139 (as ff1 FF)))
)

(declare-const w140 FF)

(assert
    (or (= w140 (as ff0 FF)) (= w140 (as ff1 FF)))
)

(declare-const w141 FF)

(assert
    (or (= w141 (as ff0 FF)) (= w141 (as ff1 FF)))
)

(declare-const w142 FF)

(assert
    (or (= w142 (as ff0 FF)) (= w142 (as ff1 FF)))
)

(declare-const w143 FF)

(assert
    (or (= w143 (as ff0 FF)) (= w143 (as ff1 FF)))
)

(declare-const w144 FF)

(assert
    (or (= w144 (as ff0 FF)) (= w144 (as ff1 FF)))
)

(declare-const w145 FF)

(assert
    (or (= w145 (as ff0 FF)) (= w145 (as ff1 FF)))
)

(declare-const w146 FF)

(assert
    (or (= w146 (as ff0 FF)) (= w146 (as ff1 FF)))
)

(declare-const w147 FF)

(assert
    (or (= w147 (as ff0 FF)) (= w147 (as ff1 FF)))
)

(declare-const w148 FF)

(assert
    (or (= w148 (as ff0 FF)) (= w148 (as ff1 FF)))
)

(declare-const w149 FF)

(assert
    (or (= w149 (as ff0 FF)) (= w149 (as ff1 FF)))
)

(declare-const w150 FF)

(assert
    (or (= w150 (as ff0 FF)) (= w150 (as ff1 FF)))
)

(declare-const w151 FF)

(assert
    (or (= w151 (as ff0 FF)) (= w151 (as ff1 FF)))
)

(declare-const w152 FF)

(assert
    (or (= w152 (as ff0 FF)) (= w152 (as ff1 FF)))
)

(declare-const w153 FF)

(assert
    (or (= w153 (as ff0 FF)) (= w153 (as ff1 FF)))
)

(declare-const w154 FF)

(assert
    (or (= w154 (as ff0 FF)) (= w154 (as ff1 FF)))
)

(declare-const w155 FF)

(assert
    (or (= w155 (as ff0 FF)) (= w155 (as ff1 FF)))
)

(declare-const w156 FF)

(assert
    (or (= w156 (as ff0 FF)) (= w156 (as ff1 FF)))
)

(declare-const w157 FF)

(assert
    (or (= w157 (as ff0 FF)) (= w157 (as ff1 FF)))
)

(declare-const w158 FF)

(assert
    (or (= w158 (as ff0 FF)) (= w158 (as ff1 FF)))
)

(declare-const w159 FF)

(assert
    (or (= w159 (as ff0 FF)) (= w159 (as ff1 FF)))
)

(declare-const w160 FF)

(assert
    (or (= w160 (as ff0 FF)) (= w160 (as ff1 FF)))
)

(declare-const w161 FF)

(assert
    (or (= w161 (as ff0 FF)) (= w161 (as ff1 FF)))
)

(declare-const w162 FF)

(assert
    (or (= w162 (as ff0 FF)) (= w162 (as ff1 FF)))
)

(declare-const w163 FF)

(assert
    (or (= w163 (as ff0 FF)) (= w163 (as ff1 FF)))
)

(declare-const w164 FF)

(assert
    (or (= w164 (as ff0 FF)) (= w164 (as ff1 FF)))
)

(declare-const w165 FF)

(assert
    (or (= w165 (as ff0 FF)) (= w165 (as ff1 FF)))
)

(declare-const w166 FF)

(assert
    (or (= w166 (as ff0 FF)) (= w166 (as ff1 FF)))
)

(declare-const w167 FF)

(assert
    (or (= w167 (as ff0 FF)) (= w167 (as ff1 FF)))
)

(assert
    (= w25 (ff.bitsum w136 w137 w138 w139 w140 w141 w142 w143 w144 w145 w146 w147 w148 w149 w150 w151 w152 w153 w154 w155 w156 w157 w158 w159 w160 w161 w162 w163 w164 w165 w166 w167))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0) (ff.mul (as ff-1 FF) w23) (ff.mul (as ff-4294967296 FF) w24) (ff.mul (as ff-1 FF) w25) (as ff4294967296 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w24) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0) (ff.mul (as ff-1 FF) w1) (ff.mul (as ff-1 FF) w26) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w26 w27) (ff.mul (as ff1 FF) w28) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w26 w28) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_0 Bool)

(declare-const w168 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w28) (as ff0 FF)) w168)
)

(assert
    (=> actlit_0 (= w168 (as ff0 FF)))
)

(assert
    (=> (not actlit_0) (= w168 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w0) (ff.mul (as ff1 FF) w3) (as ff0 FF)) (as ff0 FF))
)

(check-sat-assuming (
 
  actlit_0

))

(assert
    (not actlit_0)
)

