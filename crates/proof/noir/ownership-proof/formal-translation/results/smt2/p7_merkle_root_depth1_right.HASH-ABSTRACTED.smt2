; Command:
; > cvc5 -q --no-interactive --lang smt2 --produce-models --incremental

(set-logic QF_FF)

(set-option :ff-solver split)

( define-sort FF
   ( 
 
)
   (_ FiniteField 21888242871839275222246405745257275088548364400416034343698204186575808495617)
)
(declare-const wf0 FF)
(declare-const wf1 FF)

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

(declare-const w151 FF)

(declare-const w152 FF)

(declare-const w153 FF)

(declare-const w154 FF)

(declare-const w155 FF)

(declare-const w156 FF)

(declare-const w157 FF)

(declare-const w158 FF)

(declare-const w159 FF)

(declare-const w160 FF)

(declare-const w161 FF)

(declare-const w162 FF)

(declare-const w163 FF)

(declare-const w164 FF)

(declare-const w165 FF)

(declare-const w166 FF)

(declare-const w167 FF)

(declare-const w168 FF)

(declare-const w169 FF)

(declare-const w170 FF)

(declare-const w171 FF)

(declare-const w172 FF)

(declare-const w173 FF)

(declare-const w174 FF)

(declare-const w175 FF)

(declare-const w176 FF)

(declare-const w177 FF)

(declare-const w178 FF)

(declare-const w179 FF)

(declare-const w180 FF)

(declare-const w181 FF)

(declare-const w182 FF)

(declare-const w183 FF)

(declare-const w184 FF)

(declare-const w185 FF)

(declare-const w186 FF)

(declare-const w187 FF)

(declare-const w188 FF)

(declare-const w189 FF)

(declare-const w190 FF)

(declare-const w191 FF)

(declare-const w192 FF)

(declare-const w193 FF)

(declare-const w194 FF)

(declare-const w195 FF)

(declare-const w196 FF)

(declare-const w197 FF)

(declare-const w198 FF)

(declare-const w199 FF)

(declare-const w200 FF)

(declare-const w201 FF)

(declare-const w202 FF)

(declare-const w203 FF)

(declare-const w204 FF)

(declare-const w205 FF)

(declare-const w206 FF)

(declare-const w207 FF)

(declare-const w208 FF)

(declare-const w209 FF)

(declare-const w210 FF)

(declare-const w211 FF)

(declare-const w212 FF)

(declare-const w213 FF)

(declare-const w214 FF)

(declare-const w215 FF)

(declare-const w216 FF)

(declare-const w217 FF)

(declare-const w218 FF)

(declare-const w219 FF)

(declare-const w220 FF)

(declare-const w221 FF)

(declare-const w222 FF)

(declare-const w223 FF)

(declare-const w224 FF)

(declare-const w225 FF)

(declare-const w226 FF)

(declare-const w227 FF)

(declare-const w228 FF)

(declare-const w229 FF)

(declare-const w230 FF)

(declare-const w231 FF)

(declare-const w232 FF)

(declare-const w233 FF)

(declare-const w234 FF)

(declare-const w235 FF)

(declare-const w236 FF)

(declare-const w237 FF)

(declare-const w238 FF)

(declare-const w239 FF)

(declare-const w240 FF)

(declare-const w241 FF)

(declare-const w242 FF)

(declare-const w243 FF)

(declare-const w244 FF)

(declare-const w245 FF)

(declare-const w246 FF)

(declare-const w247 FF)

(declare-const w248 FF)

(declare-const w249 FF)

(declare-const w250 FF)

(declare-const w251 FF)

(declare-const w252 FF)

(declare-const w253 FF)

(declare-const w254 FF)

(declare-const w255 FF)

(declare-const w256 FF)

(declare-const w257 FF)

(declare-const w258 FF)

(declare-const w259 FF)

(declare-const w260 FF)

(declare-const w261 FF)

(declare-const w262 FF)

(declare-const w263 FF)

(declare-const w264 FF)

(declare-const w265 FF)

(declare-const w266 FF)

(declare-const w267 FF)

(declare-const w268 FF)

(declare-const w269 FF)

(declare-const w270 FF)

(declare-const w271 FF)

(declare-const w272 FF)

(declare-const w273 FF)

(declare-const w274 FF)

(declare-const w275 FF)

(declare-const w276 FF)

(declare-const w277 FF)

(declare-const w278 FF)

(declare-const w279 FF)

(declare-const w280 FF)

(declare-const w281 FF)

(declare-const w282 FF)

(declare-const w283 FF)

(declare-const w284 FF)

(declare-const w285 FF)

(declare-const w286 FF)

(declare-const w287 FF)

(declare-const w288 FF)

(declare-const w289 FF)

(declare-const w290 FF)

(declare-const w291 FF)

(declare-const w292 FF)

(declare-const w293 FF)

(declare-const w294 FF)

(declare-const w295 FF)

(declare-const w296 FF)

(declare-const w297 FF)

(declare-const w298 FF)

(declare-const w299 FF)

(declare-const w300 FF)

(declare-const w301 FF)

(declare-const w302 FF)

(declare-const w303 FF)

(declare-const w304 FF)

(declare-const w305 FF)

(declare-const w306 FF)

(declare-const w307 FF)

(declare-const w308 FF)

(declare-const w309 FF)

(declare-const w310 FF)

(declare-const w311 FF)

(declare-const w312 FF)

(declare-const w313 FF)

(declare-const w314 FF)

(declare-const w315 FF)

(declare-const w316 FF)

(declare-const w317 FF)

(declare-const w318 FF)

(declare-const w319 FF)

(declare-const w320 FF)

(declare-const w321 FF)

(declare-const w322 FF)

(declare-const w323 FF)

(declare-const w324 FF)

(declare-const w325 FF)

(declare-const w326 FF)

(declare-const w327 FF)

(declare-const w328 FF)

(declare-const w329 FF)

(declare-const w330 FF)

(declare-const w331 FF)

(declare-const w332 FF)

(declare-const w333 FF)

(declare-const w334 FF)

(declare-const w335 FF)

(declare-const w336 FF)

(declare-const w337 FF)

(declare-const w338 FF)

(declare-const w339 FF)

(declare-const w340 FF)

(declare-const w341 FF)

(declare-const w342 FF)

(declare-const w343 FF)

(declare-const w344 FF)

(declare-const w345 FF)

(declare-const w346 FF)

(declare-const w347 FF)

(declare-const w348 FF)

(declare-const w349 FF)

(declare-const w350 FF)

(declare-const w351 FF)

(declare-const w352 FF)

(declare-const w353 FF)

(declare-const w354 FF)

(declare-const w355 FF)

(declare-const w356 FF)

(declare-const w357 FF)

(declare-const w358 FF)

(declare-const w359 FF)

(declare-const w360 FF)

(declare-const w361 FF)

(declare-const w362 FF)

(declare-const w363 FF)

(declare-const w364 FF)

(declare-const w365 FF)

(declare-const w366 FF)

(declare-const w367 FF)

(declare-const w368 FF)

(declare-const w369 FF)

(declare-const w370 FF)

(declare-const w371 FF)

(declare-const w372 FF)

(declare-const w373 FF)

(declare-const w374 FF)

(declare-const w375 FF)

(declare-const w376 FF)

(declare-const w377 FF)

(declare-const w378 FF)

(declare-const w379 FF)

(declare-const w380 FF)

(declare-const w381 FF)

(declare-const w382 FF)

(declare-const w383 FF)

(declare-const w384 FF)

(declare-const w385 FF)

(declare-const w386 FF)

(declare-const w387 FF)

(declare-const w388 FF)

(declare-const w389 FF)

(declare-const w390 FF)

(declare-const w391 FF)

(declare-const w392 FF)

(declare-const w393 FF)

(declare-const w394 FF)

(declare-const w395 FF)

(declare-const w396 FF)

(declare-const w397 FF)

(declare-const w398 FF)

(declare-const w399 FF)

(declare-const w400 FF)

(declare-const w401 FF)

(declare-const w402 FF)

(declare-const w403 FF)

(declare-const w404 FF)

(declare-const w405 FF)

(declare-const w406 FF)

(declare-const w407 FF)

(declare-const w408 FF)

(declare-const w409 FF)

(declare-const w410 FF)

(declare-const w411 FF)

(declare-const w412 FF)

(declare-const w413 FF)

(declare-const w414 FF)

(declare-const w415 FF)

(declare-const w416 FF)

(declare-const w417 FF)

(declare-const w418 FF)

(declare-const w419 FF)

(declare-const w420 FF)

(declare-const w421 FF)

(declare-const w422 FF)

(declare-const w423 FF)

(declare-const w424 FF)

(declare-const w425 FF)

(declare-const w426 FF)

(declare-const w427 FF)

(declare-const w428 FF)

(declare-const w429 FF)

(declare-const w430 FF)

(declare-const w431 FF)

(declare-const w432 FF)

(declare-const w433 FF)

(declare-const w434 FF)

(declare-const w435 FF)

(declare-const w436 FF)

(declare-const w437 FF)

(declare-const w438 FF)

(declare-const w439 FF)

(declare-const w440 FF)

(declare-const w441 FF)

(declare-const w442 FF)

(declare-const w443 FF)

(declare-const w444 FF)

(declare-const w445 FF)

(declare-const w446 FF)

(declare-const w447 FF)

(declare-const w448 FF)

(declare-const w449 FF)

(declare-const w450 FF)

(declare-const w451 FF)

(declare-const w452 FF)

(declare-const w453 FF)

(declare-const w454 FF)

(declare-const w455 FF)

(declare-const w456 FF)

(declare-const w457 FF)

(declare-const w458 FF)

(declare-const w459 FF)

(declare-const w460 FF)

(declare-const w461 FF)

(declare-const w462 FF)

(declare-const w463 FF)

(declare-const w464 FF)

(declare-const w465 FF)

(declare-const w466 FF)

(declare-const w467 FF)

(declare-const w468 FF)

(declare-const w469 FF)

(declare-const w470 FF)

(declare-const w471 FF)

(declare-const w472 FF)

(declare-const w473 FF)

(declare-const w474 FF)

(declare-const w475 FF)

(declare-const w476 FF)

(declare-const w477 FF)

(declare-const w478 FF)

(declare-const w479 FF)

(declare-const w480 FF)

(declare-const w481 FF)

(declare-const w482 FF)

(declare-const w483 FF)

(declare-const w484 FF)

(declare-const w485 FF)

(declare-const w486 FF)

(declare-const w487 FF)

(declare-const w488 FF)

(declare-const w489 FF)

(declare-const w490 FF)

(declare-const w491 FF)

(declare-const w492 FF)

(declare-const w493 FF)

(declare-const w494 FF)

(declare-const w495 FF)

(declare-const w496 FF)

(declare-const w497 FF)

(declare-const w498 FF)

(declare-const w499 FF)

(declare-const w500 FF)

(declare-const w501 FF)

(declare-const w502 FF)

(declare-const w503 FF)

(declare-const w504 FF)

(declare-const w505 FF)

(declare-const w506 FF)

(declare-const w507 FF)

(declare-const w508 FF)

(declare-const w509 FF)

(declare-const w510 FF)

(declare-const w511 FF)

(declare-const w512 FF)

(declare-const w513 FF)

(declare-const w514 FF)

(declare-const w515 FF)

(declare-const w516 FF)

(declare-const w517 FF)

(declare-const w518 FF)

(declare-const w519 FF)

(declare-const w520 FF)

(declare-const w521 FF)

(declare-const w522 FF)

(declare-const w523 FF)

(declare-const w524 FF)

(declare-const w525 FF)

(declare-const w526 FF)

(declare-const w527 FF)

(declare-const w528 FF)

(declare-const w529 FF)

(declare-const w530 FF)

(declare-const w531 FF)

(declare-const w532 FF)

(declare-const w533 FF)

(declare-const w534 FF)

(declare-const w535 FF)

(declare-const w536 FF)

(declare-const w537 FF)

(declare-const w538 FF)

(declare-const w539 FF)

(declare-const w540 FF)

(declare-const w541 FF)

(declare-const w542 FF)

(declare-const w543 FF)

(declare-const w544 FF)

(declare-const w545 FF)

(declare-const w546 FF)

(declare-const w547 FF)

(declare-const w548 FF)

(declare-const w549 FF)

(declare-const w550 FF)

(declare-const w551 FF)

(declare-const w552 FF)

(declare-const w553 FF)

(declare-const w554 FF)

(declare-const w555 FF)

(declare-const w556 FF)

(declare-const w557 FF)

(declare-const w558 FF)

(declare-const w559 FF)

(declare-const w560 FF)

(declare-const w561 FF)

(declare-const w562 FF)

(declare-const w563 FF)

(declare-const w564 FF)

(declare-const w565 FF)

(declare-const w566 FF)

(declare-const w567 FF)

(declare-const w568 FF)

(declare-const w569 FF)

(declare-const w570 FF)

(declare-const w571 FF)

(declare-const w572 FF)

(declare-const w573 FF)

(declare-const w574 FF)

(declare-const w575 FF)

(declare-const w576 FF)

(declare-const w577 FF)

(declare-const w578 FF)

(declare-const w579 FF)

(declare-const w580 FF)

(declare-const w581 FF)

(declare-const w582 FF)

(declare-const w583 FF)

(declare-const w584 FF)

(declare-const w585 FF)

(declare-const w586 FF)

(declare-const w587 FF)

(declare-const w588 FF)

(declare-const w589 FF)

(declare-const w590 FF)

(declare-const w591 FF)

(declare-const w592 FF)

(declare-const w593 FF)

(declare-const w594 FF)

(declare-const w595 FF)

(declare-const w596 FF)

(declare-const w597 FF)

(declare-const w598 FF)

(declare-const w599 FF)

(declare-const w600 FF)

(declare-const w601 FF)

(declare-const w602 FF)

(declare-const w603 FF)

(declare-const w604 FF)

(declare-const w605 FF)

(declare-const w606 FF)

(declare-const w607 FF)

(declare-const w608 FF)

(declare-const w609 FF)

(declare-const w610 FF)

(declare-const w611 FF)

(declare-const w612 FF)

(declare-const w613 FF)

(declare-const w614 FF)

(declare-const w615 FF)

(declare-const w616 FF)

(declare-const w617 FF)

(declare-const w618 FF)

(declare-const w619 FF)

(declare-const w620 FF)

(declare-const w621 FF)

(declare-const w622 FF)

(declare-const w623 FF)

(declare-const w624 FF)

(declare-const w625 FF)

(declare-const w626 FF)

(declare-const w627 FF)

(declare-const w628 FF)

(declare-const w629 FF)

(declare-const w630 FF)

(declare-const w631 FF)

(declare-const w632 FF)

(declare-const w633 FF)

(declare-const w634 FF)

(declare-const w635 FF)

(declare-const w636 FF)

(declare-const w637 FF)

(declare-const w638 FF)

(declare-const w639 FF)

(declare-const w640 FF)

(declare-const w641 FF)

(declare-const w642 FF)

(declare-const w643 FF)

(declare-const w644 FF)

(declare-const w645 FF)

(declare-const w646 FF)

(declare-const w647 FF)

(declare-const w648 FF)

(declare-const w649 FF)

(declare-const w650 FF)

(declare-const w651 FF)

(declare-const w652 FF)

(declare-const w653 FF)

(declare-const w654 FF)

(declare-const w655 FF)

(declare-const w656 FF)

(declare-const w657 FF)

(declare-const w658 FF)

(declare-const w659 FF)

(declare-const w660 FF)

(declare-const w661 FF)

(declare-const w662 FF)

(declare-const w663 FF)

(declare-const w664 FF)

(declare-const w665 FF)

(declare-const w666 FF)

(declare-const w667 FF)

(declare-const w668 FF)

(declare-const w669 FF)

(declare-const w670 FF)

(declare-const w671 FF)

(declare-const w672 FF)

(declare-const w673 FF)

(declare-const w674 FF)

(declare-const w675 FF)

(declare-const w676 FF)

(declare-const w677 FF)

(declare-const w678 FF)

(declare-const w679 FF)

(declare-const w680 FF)

(declare-const w681 FF)

(declare-const w682 FF)

(declare-const w683 FF)

(declare-const w684 FF)

(declare-const w685 FF)

(declare-const w686 FF)

(declare-const w687 FF)

(declare-const w688 FF)

(declare-const w689 FF)

(declare-const w690 FF)

(declare-const w691 FF)

(declare-const w692 FF)

(declare-const w693 FF)

(declare-const w694 FF)

(declare-const w695 FF)

(declare-const w696 FF)

(declare-const w697 FF)

(declare-const w698 FF)

(declare-const w699 FF)

(declare-const w700 FF)

(declare-const w701 FF)

(declare-const w702 FF)

(declare-const w703 FF)

(declare-const w704 FF)

(declare-const w705 FF)

(declare-const w706 FF)

(declare-const w707 FF)

(declare-const w708 FF)

(declare-const w709 FF)

(declare-const w710 FF)

(declare-const w711 FF)

(declare-const w712 FF)

(declare-const w713 FF)

(declare-const w714 FF)

(declare-const w715 FF)

(declare-const w716 FF)

(declare-const w717 FF)

(declare-const w718 FF)

(declare-const w719 FF)

(declare-const w720 FF)

(declare-const w721 FF)

(declare-const w722 FF)

(declare-const w723 FF)

(declare-const w724 FF)

(declare-const w725 FF)

(declare-const w726 FF)

(declare-const w727 FF)

(declare-const w728 FF)

(declare-const w729 FF)

(declare-const w730 FF)

(declare-const w731 FF)

(declare-const w732 FF)

(declare-const w733 FF)

(declare-const w734 FF)

(declare-const w735 FF)

(declare-const w736 FF)

(declare-const w737 FF)

(declare-const w738 FF)

(declare-const w739 FF)

(declare-const w740 FF)

(declare-const w741 FF)

(declare-const w742 FF)

(declare-const w743 FF)

(declare-const w744 FF)

(declare-const w745 FF)

(declare-const w746 FF)

(declare-const w747 FF)

(declare-const w748 FF)

(declare-const w749 FF)

(declare-const w750 FF)

(declare-const w751 FF)

(declare-const w752 FF)

(declare-const w753 FF)

(declare-const w754 FF)

(declare-const w755 FF)

(declare-const w756 FF)

(declare-const w757 FF)

(declare-const w758 FF)

(declare-const w759 FF)

(declare-const w760 FF)

(declare-const w761 FF)

(declare-const w762 FF)

(declare-const w763 FF)

(declare-const w764 FF)

(declare-const w765 FF)

(declare-const w766 FF)

(declare-const w767 FF)

(declare-const w768 FF)

(declare-const w769 FF)

(declare-const w770 FF)

(declare-const w771 FF)

(declare-const w772 FF)

(declare-const w773 FF)

(declare-const w774 FF)

(declare-const w775 FF)

(declare-const w776 FF)

(declare-const w777 FF)

(declare-const w778 FF)

(declare-const w779 FF)

(declare-const w780 FF)

(declare-const w781 FF)

(declare-const w782 FF)

(declare-const w783 FF)

(declare-const w784 FF)

(declare-const w785 FF)

(declare-const w786 FF)

(declare-const w787 FF)

(declare-const w788 FF)

(declare-const w789 FF)

(declare-const w790 FF)

(declare-const w791 FF)

(declare-const w792 FF)

(declare-const w793 FF)

(declare-const w794 FF)

(declare-const w795 FF)

(declare-const w796 FF)

(declare-const w797 FF)

(declare-const w798 FF)

(declare-const w799 FF)

(declare-const w800 FF)

(declare-const w801 FF)

(declare-const w802 FF)

(declare-const w803 FF)

(declare-const w804 FF)

(declare-const w805 FF)

(declare-const w806 FF)

(declare-const w807 FF)

(declare-const w808 FF)

(declare-const w809 FF)

(declare-const w810 FF)

(declare-const w811 FF)

(declare-const w812 FF)

(declare-const w813 FF)

(declare-const w814 FF)

(declare-const w815 FF)

(declare-const w816 FF)

(declare-const w817 FF)

(declare-const w818 FF)

(declare-const w819 FF)

(declare-const w820 FF)

(declare-const w821 FF)

(declare-const w822 FF)

(declare-const w823 FF)

(declare-const w824 FF)

(declare-const w825 FF)

(declare-const w826 FF)

(declare-const w827 FF)

(declare-const w828 FF)

(declare-const w829 FF)

(declare-const w830 FF)

(declare-const w831 FF)

(declare-const w832 FF)

(declare-const w833 FF)

(declare-const w834 FF)

(declare-const w835 FF)

(declare-const w836 FF)

(declare-const w837 FF)

(declare-const w838 FF)

(declare-const w839 FF)

(declare-const w840 FF)

(declare-const w841 FF)

(declare-const w842 FF)

(declare-const w843 FF)

(declare-const w844 FF)

(declare-const w845 FF)

(declare-const w846 FF)

(declare-const w847 FF)

(declare-const w848 FF)

(declare-const w849 FF)

(declare-const w850 FF)

(declare-const w851 FF)

(declare-const w852 FF)

(declare-const w853 FF)

(declare-const w854 FF)

(declare-const w855 FF)

(declare-const w856 FF)

(declare-const w857 FF)

(declare-const w858 FF)

(declare-const w859 FF)

(declare-const w860 FF)

(declare-const w861 FF)

(declare-const w862 FF)

(declare-const w863 FF)

(declare-const w864 FF)

(declare-const w865 FF)

(declare-const w866 FF)

(declare-const w867 FF)

(declare-const w868 FF)

(declare-const w869 FF)

(declare-const w870 FF)

(declare-const w871 FF)

(declare-const w872 FF)

(declare-const w873 FF)

(declare-const w874 FF)

(declare-const w875 FF)

(declare-const w876 FF)

(declare-const w877 FF)

(declare-const w878 FF)

(declare-const w879 FF)

(declare-const w880 FF)

(declare-const w881 FF)

(declare-const w882 FF)

(declare-const w883 FF)

(declare-const w884 FF)

(declare-const w885 FF)

(declare-const w886 FF)

(declare-const w887 FF)

(declare-const w888 FF)

(declare-const w889 FF)

(declare-const w890 FF)

(declare-const w891 FF)

(declare-const w892 FF)

(declare-const w893 FF)

(declare-const w894 FF)

(declare-const w895 FF)

(declare-const w896 FF)

(declare-const w897 FF)

(declare-const w898 FF)

(declare-const w899 FF)

(declare-const w900 FF)

(declare-const w901 FF)

(declare-const w902 FF)

(declare-const w903 FF)

(declare-const w904 FF)

(declare-const w905 FF)

(declare-const w906 FF)

(declare-const w907 FF)

(declare-const w908 FF)

(declare-const w909 FF)

(declare-const w910 FF)

(declare-const w911 FF)

(declare-const w912 FF)

(declare-const w913 FF)

(declare-const w914 FF)

(declare-const w915 FF)

(declare-const w916 FF)

(declare-const w917 FF)

(declare-const w918 FF)

(declare-const w919 FF)

(declare-const w920 FF)

(declare-const w921 FF)

(declare-const w922 FF)

(declare-const w923 FF)

(declare-const w924 FF)

(declare-const w925 FF)

(declare-const w926 FF)

(declare-const w927 FF)

(declare-const w928 FF)

(declare-const w929 FF)

(declare-const w930 FF)

(declare-const w931 FF)

(declare-const w932 FF)

(declare-const w933 FF)

(declare-const w934 FF)

(declare-const w935 FF)

(declare-const w936 FF)

(declare-const w937 FF)

(declare-const w938 FF)

(declare-const w939 FF)

(declare-const w940 FF)

(declare-const w941 FF)

(declare-const w942 FF)

(declare-const w943 FF)

(declare-const w944 FF)

(declare-const w945 FF)

(declare-const w946 FF)

(declare-const w947 FF)

(declare-const w948 FF)

(declare-const w949 FF)

(declare-const w950 FF)

(declare-const w951 FF)

(declare-const w952 FF)

(declare-const w953 FF)

(declare-const w954 FF)

(declare-const w955 FF)

(declare-const w956 FF)

(declare-const w957 FF)

(declare-const w958 FF)

(declare-const w959 FF)

(declare-const w960 FF)

(declare-const w961 FF)

(declare-const w962 FF)

(declare-const w963 FF)

(declare-const w964 FF)

(declare-const w965 FF)

(declare-const w966 FF)

(declare-const w967 FF)

(declare-const w968 FF)

(declare-const w969 FF)

(declare-const w970 FF)

(declare-const w971 FF)

(declare-const w972 FF)

(declare-const w973 FF)

(declare-const w974 FF)

(declare-const w975 FF)

(declare-const w976 FF)

(declare-const w977 FF)

(declare-const w978 FF)

(declare-const w979 FF)

(declare-const w980 FF)

(declare-const w981 FF)

(declare-const w982 FF)

(declare-const w983 FF)

(declare-const w984 FF)

(declare-const w985 FF)

(declare-const w986 FF)

(declare-const w987 FF)

(declare-const w988 FF)

(declare-const w989 FF)

(declare-const w990 FF)

(declare-const w991 FF)

(declare-const w992 FF)

(declare-const w993 FF)

(declare-const w994 FF)

(declare-const w995 FF)

(declare-const w996 FF)

(declare-const w997 FF)

(declare-const w998 FF)

(declare-const w999 FF)

(declare-const w1000 FF)

(declare-const w1001 FF)

(declare-const w1002 FF)

(declare-const w1003 FF)

(declare-const w1004 FF)

(declare-const w1005 FF)

(declare-const w1006 FF)

(declare-const w1007 FF)

(declare-const w1008 FF)

(declare-const w1009 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0) (ff.mul (as ff2 FF) w1) (ff.mul (as ff-1 FF) w3) (as ff4417881134626180770308697923359573201005643519861877412381846989312604493735 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w0) (ff.mul (as ff1 FF) w1) (ff.mul (as ff-1 FF) w6) (as ff5433650512959517612316327474713065966758808864213826738576266661723522780033 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0) (ff.mul (as ff2 FF) w1) (ff.mul (as ff-1 FF) w219) (as ff4417881134626180770308697923359573201005643519861877412381846989312604493735 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w0) (ff.mul (as ff1 FF) w1) (ff.mul (as ff-1 FF) w222) (as ff5433650512959517612316327474713065966758808864213826738576266661723522780033 FF)) (as ff0 FF))
)
(assert (= (ff.add (ff.mul (as ff21888242871839275222246405745257275088548364400416034343698204186575808495616 FF) w435) w856 w857 (ff.mul (as ff21888242871839275222246405745257275088548364400416034343698204186575808495616 FF) wf0) (ff.mul (as ff21888242871839275222246405745257275088548364400416034343698204186575808495616 FF) wf1)) (as ff0 FF)))

(assert
    (= (ff.add (ff.mul (as ff1 FF) w435 w436) (ff.mul (as ff1 FF) w437) (as ff-1 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w435 w437) (as ff0 FF)) (as ff0 FF))
)

(declare-const actlit_0 Bool)

(declare-const w1010 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w437) (as ff0 FF)) w1010)
)

(assert
    (=> actlit_0 (= w1010 (as ff0 FF)))
)

(assert
    (=> (not actlit_0) (= w1010 (as ff1 FF)))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w1) (ff.mul (as ff1 FF) w2) (ff.mul (as ff-1 FF) w856) (ff.mul (as ff-1 FF) w857) (as ff0 FF)) (as ff0 FF))
)
; Ackermann functionality axiom: block0 ~ block1
(assert (=> (and (= w3 w219) (= w6 w222)) (and (= w856 wf0) (= w857 wf1))))


(check-sat-assuming (
 
  actlit_0

))

