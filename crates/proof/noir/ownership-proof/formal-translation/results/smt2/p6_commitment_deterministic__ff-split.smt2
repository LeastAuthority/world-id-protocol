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

(declare-const w1010 FF)

(declare-const w1011 FF)

(declare-const w1012 FF)

(declare-const w1013 FF)

(declare-const w1014 FF)

(declare-const w1015 FF)

(declare-const w1016 FF)

(declare-const w1017 FF)

(declare-const w1018 FF)

(declare-const w1019 FF)

(declare-const w1020 FF)

(declare-const w1021 FF)

(declare-const w1022 FF)

(declare-const w1023 FF)

(declare-const w1024 FF)

(declare-const w1025 FF)

(declare-const w1026 FF)

(declare-const w1027 FF)

(declare-const w1028 FF)

(declare-const w1029 FF)

(declare-const w1030 FF)

(declare-const w1031 FF)

(declare-const w1032 FF)

(declare-const w1033 FF)

(declare-const w1034 FF)

(declare-const w1035 FF)

(declare-const w1036 FF)

(declare-const w1037 FF)

(declare-const w1038 FF)

(declare-const w1039 FF)

(declare-const w1040 FF)

(declare-const w1041 FF)

(declare-const w1042 FF)

(declare-const w1043 FF)

(declare-const w1044 FF)

(declare-const w1045 FF)

(declare-const w1046 FF)

(declare-const w1047 FF)

(declare-const w1048 FF)

(declare-const w1049 FF)

(declare-const w1050 FF)

(declare-const w1051 FF)

(declare-const w1052 FF)

(declare-const w1053 FF)

(declare-const w1054 FF)

(declare-const w1055 FF)

(declare-const w1056 FF)

(declare-const w1057 FF)

(declare-const w1058 FF)

(declare-const w1059 FF)

(declare-const w1060 FF)

(declare-const w1061 FF)

(declare-const w1062 FF)

(declare-const w1063 FF)

(declare-const w1064 FF)

(declare-const w1065 FF)

(declare-const w1066 FF)

(declare-const w1067 FF)

(declare-const w1068 FF)

(declare-const w1069 FF)

(declare-const w1070 FF)

(declare-const w1071 FF)

(declare-const w1072 FF)

(declare-const w1073 FF)

(declare-const w1074 FF)

(declare-const w1075 FF)

(declare-const w1076 FF)

(declare-const w1077 FF)

(declare-const w1078 FF)

(declare-const w1079 FF)

(declare-const w1080 FF)

(declare-const w1081 FF)

(declare-const w1082 FF)

(declare-const w1083 FF)

(declare-const w1084 FF)

(declare-const w1085 FF)

(declare-const w1086 FF)

(declare-const w1087 FF)

(declare-const w1088 FF)

(declare-const w1089 FF)

(declare-const w1090 FF)

(declare-const w1091 FF)

(declare-const w1092 FF)

(declare-const w1093 FF)

(declare-const w1094 FF)

(declare-const w1095 FF)

(declare-const w1096 FF)

(declare-const w1097 FF)

(declare-const w1098 FF)

(declare-const w1099 FF)

(declare-const w1100 FF)

(declare-const w1101 FF)

(declare-const w1102 FF)

(declare-const w1103 FF)

(declare-const w1104 FF)

(declare-const w1105 FF)

(declare-const w1106 FF)

(declare-const w1107 FF)

(declare-const w1108 FF)

(declare-const w1109 FF)

(declare-const w1110 FF)

(declare-const w1111 FF)

(declare-const w1112 FF)

(declare-const w1113 FF)

(declare-const w1114 FF)

(declare-const w1115 FF)

(declare-const w1116 FF)

(declare-const w1117 FF)

(declare-const w1118 FF)

(declare-const w1119 FF)

(declare-const w1120 FF)

(declare-const w1121 FF)

(declare-const w1122 FF)

(declare-const w1123 FF)

(declare-const w1124 FF)

(declare-const w1125 FF)

(declare-const w1126 FF)

(declare-const w1127 FF)

(declare-const w1128 FF)

(declare-const w1129 FF)

(declare-const w1130 FF)

(declare-const w1131 FF)

(declare-const w1132 FF)

(declare-const w1133 FF)

(declare-const w1134 FF)

(declare-const w1135 FF)

(declare-const w1136 FF)

(declare-const w1137 FF)

(declare-const w1138 FF)

(declare-const w1139 FF)

(declare-const w1140 FF)

(declare-const w1141 FF)

(declare-const w1142 FF)

(declare-const w1143 FF)

(declare-const w1144 FF)

(declare-const w1145 FF)

(declare-const w1146 FF)

(declare-const w1147 FF)

(declare-const w1148 FF)

(declare-const w1149 FF)

(declare-const w1150 FF)

(declare-const w1151 FF)

(declare-const w1152 FF)

(declare-const w1153 FF)

(declare-const w1154 FF)

(declare-const w1155 FF)

(declare-const w1156 FF)

(declare-const w1157 FF)

(declare-const w1158 FF)

(declare-const w1159 FF)

(declare-const w1160 FF)

(declare-const w1161 FF)

(declare-const w1162 FF)

(declare-const w1163 FF)

(declare-const w1164 FF)

(declare-const w1165 FF)

(declare-const w1166 FF)

(declare-const w1167 FF)

(declare-const w1168 FF)

(declare-const w1169 FF)

(declare-const w1170 FF)

(declare-const w1171 FF)

(declare-const w1172 FF)

(declare-const w1173 FF)

(declare-const w1174 FF)

(declare-const w1175 FF)

(declare-const w1176 FF)

(declare-const w1177 FF)

(declare-const w1178 FF)

(declare-const w1179 FF)

(declare-const w1180 FF)

(declare-const w1181 FF)

(declare-const w1182 FF)

(declare-const w1183 FF)

(declare-const w1184 FF)

(declare-const w1185 FF)

(declare-const w1186 FF)

(declare-const w1187 FF)

(declare-const w1188 FF)

(declare-const w1189 FF)

(declare-const w1190 FF)

(declare-const w1191 FF)

(declare-const w1192 FF)

(declare-const w1193 FF)

(declare-const w1194 FF)

(declare-const w1195 FF)

(declare-const w1196 FF)

(declare-const w1197 FF)

(declare-const w1198 FF)

(declare-const w1199 FF)

(declare-const w1200 FF)

(declare-const w1201 FF)

(declare-const w1202 FF)

(declare-const w1203 FF)

(declare-const w1204 FF)

(declare-const w1205 FF)

(declare-const w1206 FF)

(declare-const w1207 FF)

(declare-const w1208 FF)

(declare-const w1209 FF)

(declare-const w1210 FF)

(declare-const w1211 FF)

(declare-const w1212 FF)

(declare-const w1213 FF)

(declare-const w1214 FF)

(declare-const w1215 FF)

(declare-const w1216 FF)

(declare-const w1217 FF)

(declare-const w1218 FF)

(declare-const w1219 FF)

(declare-const w1220 FF)

(declare-const w1221 FF)

(declare-const w1222 FF)

(declare-const w1223 FF)

(declare-const w1224 FF)

(declare-const w1225 FF)

(declare-const w1226 FF)

(declare-const w1227 FF)

(declare-const w1228 FF)

(declare-const w1229 FF)

(declare-const w1230 FF)

(declare-const w1231 FF)

(declare-const w1232 FF)

(declare-const w1233 FF)

(declare-const w1234 FF)

(declare-const w1235 FF)

(declare-const w1236 FF)

(declare-const w1237 FF)

(declare-const w1238 FF)

(declare-const w1239 FF)

(declare-const w1240 FF)

(declare-const w1241 FF)

(declare-const w1242 FF)

(declare-const w1243 FF)

(declare-const w1244 FF)

(declare-const w1245 FF)

(declare-const w1246 FF)

(declare-const w1247 FF)

(declare-const w1248 FF)

(declare-const w1249 FF)

(declare-const w1250 FF)

(declare-const w1251 FF)

(declare-const w1252 FF)

(declare-const w1253 FF)

(declare-const w1254 FF)

(declare-const w1255 FF)

(declare-const w1256 FF)

(declare-const w1257 FF)

(declare-const w1258 FF)

(declare-const w1259 FF)

(declare-const w1260 FF)

(declare-const w1261 FF)

(declare-const w1262 FF)

(declare-const w1263 FF)

(declare-const w1264 FF)

(declare-const w1265 FF)

(declare-const w1266 FF)

(declare-const w1267 FF)

(declare-const w1268 FF)

(declare-const w1269 FF)

(declare-const w1270 FF)

(declare-const w1271 FF)

(declare-const w1272 FF)

(declare-const w1273 FF)

(declare-const w1274 FF)

(declare-const w1275 FF)

(declare-const w1276 FF)

(declare-const w1277 FF)

(declare-const w1278 FF)

(declare-const w1279 FF)

(declare-const w1280 FF)

(declare-const w1281 FF)

(declare-const w1282 FF)

(declare-const w1283 FF)

(declare-const w1284 FF)

(declare-const w1285 FF)

(declare-const w1286 FF)

(declare-const w1287 FF)

(declare-const w1288 FF)

(declare-const w1289 FF)

(declare-const w1290 FF)

(declare-const w1291 FF)

(declare-const w1292 FF)

(declare-const w1293 FF)

(declare-const w1294 FF)

(declare-const w1295 FF)

(declare-const w1296 FF)

(declare-const w1297 FF)

(declare-const w1298 FF)

(declare-const w1299 FF)

(declare-const w1300 FF)

(declare-const w1301 FF)

(declare-const w1302 FF)

(declare-const w1303 FF)

(declare-const w1304 FF)

(declare-const w1305 FF)

(declare-const w1306 FF)

(declare-const w1307 FF)

(declare-const w1308 FF)

(declare-const w1309 FF)

(declare-const w1310 FF)

(declare-const w1311 FF)

(declare-const w1312 FF)

(declare-const w1313 FF)

(declare-const w1314 FF)

(declare-const w1315 FF)

(declare-const w1316 FF)

(declare-const w1317 FF)

(declare-const w1318 FF)

(declare-const w1319 FF)

(declare-const w1320 FF)

(declare-const w1321 FF)

(declare-const w1322 FF)

(declare-const w1323 FF)

(declare-const w1324 FF)

(declare-const w1325 FF)

(declare-const w1326 FF)

(declare-const w1327 FF)

(declare-const w1328 FF)

(declare-const w1329 FF)

(declare-const w1330 FF)

(declare-const w1331 FF)

(declare-const w1332 FF)

(declare-const w1333 FF)

(declare-const w1334 FF)

(declare-const w1335 FF)

(declare-const w1336 FF)

(declare-const w1337 FF)

(declare-const w1338 FF)

(declare-const w1339 FF)

(declare-const w1340 FF)

(declare-const w1341 FF)

(declare-const w1342 FF)

(declare-const w1343 FF)

(declare-const w1344 FF)

(declare-const w1345 FF)

(declare-const w1346 FF)

(declare-const w1347 FF)

(declare-const w1348 FF)

(declare-const w1349 FF)

(declare-const w1350 FF)

(declare-const w1351 FF)

(declare-const w1352 FF)

(declare-const w1353 FF)

(declare-const w1354 FF)

(declare-const w1355 FF)

(declare-const w1356 FF)

(declare-const w1357 FF)

(declare-const w1358 FF)

(declare-const w1359 FF)

(declare-const w1360 FF)

(declare-const w1361 FF)

(declare-const w1362 FF)

(declare-const w1363 FF)

(declare-const w1364 FF)

(declare-const w1365 FF)

(declare-const w1366 FF)

(declare-const w1367 FF)

(declare-const w1368 FF)

(declare-const w1369 FF)

(declare-const w1370 FF)

(declare-const w1371 FF)

(declare-const w1372 FF)

(declare-const w1373 FF)

(declare-const w1374 FF)

(declare-const w1375 FF)

(declare-const w1376 FF)

(declare-const w1377 FF)

(declare-const w1378 FF)

(declare-const w1379 FF)

(declare-const w1380 FF)

(declare-const w1381 FF)

(declare-const w1382 FF)

(declare-const w1383 FF)

(declare-const w1384 FF)

(declare-const w1385 FF)

(declare-const w1386 FF)

(declare-const w1387 FF)

(declare-const w1388 FF)

(declare-const w1389 FF)

(declare-const w1390 FF)

(declare-const w1391 FF)

(declare-const w1392 FF)

(declare-const w1393 FF)

(declare-const w1394 FF)

(declare-const w1395 FF)

(declare-const w1396 FF)

(declare-const w1397 FF)

(declare-const w1398 FF)

(declare-const w1399 FF)

(declare-const w1400 FF)

(declare-const w1401 FF)

(declare-const w1402 FF)

(declare-const w1403 FF)

(declare-const w1404 FF)

(declare-const w1405 FF)

(declare-const w1406 FF)

(declare-const w1407 FF)

(declare-const w1408 FF)

(declare-const w1409 FF)

(declare-const w1410 FF)

(declare-const w1411 FF)

(declare-const w1412 FF)

(declare-const w1413 FF)

(declare-const w1414 FF)

(declare-const w1415 FF)

(declare-const w1416 FF)

(declare-const w1417 FF)

(declare-const w1418 FF)

(declare-const w1419 FF)

(declare-const w1420 FF)

(declare-const w1421 FF)

(declare-const w1422 FF)

(declare-const w1423 FF)

(declare-const w1424 FF)

(declare-const w1425 FF)

(declare-const w1426 FF)

(declare-const w1427 FF)

(declare-const w1428 FF)

(declare-const w1429 FF)

(declare-const w1430 FF)

(declare-const w1431 FF)

(declare-const w1432 FF)

(declare-const w1433 FF)

(declare-const w1434 FF)

(declare-const w1435 FF)

(declare-const w1436 FF)

(declare-const w1437 FF)

(declare-const w1438 FF)

(declare-const w1439 FF)

(declare-const w1440 FF)

(declare-const w1441 FF)

(declare-const w1442 FF)

(declare-const w1443 FF)

(declare-const w1444 FF)

(declare-const w1445 FF)

(declare-const w1446 FF)

(declare-const w1447 FF)

(declare-const w1448 FF)

(declare-const w1449 FF)

(declare-const w1450 FF)

(declare-const w1451 FF)

(declare-const w1452 FF)

(declare-const w1453 FF)

(declare-const w1454 FF)

(declare-const w1455 FF)

(declare-const w1456 FF)

(declare-const w1457 FF)

(declare-const w1458 FF)

(declare-const w1459 FF)

(declare-const w1460 FF)

(declare-const w1461 FF)

(declare-const w1462 FF)

(declare-const w1463 FF)

(declare-const w1464 FF)

(declare-const w1465 FF)

(declare-const w1466 FF)

(declare-const w1467 FF)

(declare-const w1468 FF)

(declare-const w1469 FF)

(declare-const w1470 FF)

(declare-const w1471 FF)

(declare-const w1472 FF)

(declare-const w1473 FF)

(declare-const w1474 FF)

(declare-const w1475 FF)

(declare-const w1476 FF)

(declare-const w1477 FF)

(declare-const w1478 FF)

(declare-const w1479 FF)

(declare-const w1480 FF)

(declare-const w1481 FF)

(declare-const w1482 FF)

(declare-const w1483 FF)

(declare-const w1484 FF)

(declare-const w1485 FF)

(declare-const w1486 FF)

(declare-const w1487 FF)

(declare-const w1488 FF)

(declare-const w1489 FF)

(declare-const w1490 FF)

(declare-const w1491 FF)

(declare-const w1492 FF)

(declare-const w1493 FF)

(declare-const w1494 FF)

(declare-const w1495 FF)

(declare-const w1496 FF)

(declare-const w1497 FF)

(declare-const w1498 FF)

(declare-const w1499 FF)

(declare-const w1500 FF)

(declare-const w1501 FF)

(declare-const w1502 FF)

(declare-const w1503 FF)

(declare-const w1504 FF)

(declare-const w1505 FF)

(declare-const w1506 FF)

(declare-const w1507 FF)

(declare-const w1508 FF)

(declare-const w1509 FF)

(declare-const w1510 FF)

(declare-const w1511 FF)

(declare-const w1512 FF)

(declare-const w1513 FF)

(declare-const w1514 FF)

(declare-const w1515 FF)

(declare-const w1516 FF)

(declare-const w1517 FF)

(declare-const w1518 FF)

(declare-const w1519 FF)

(declare-const w1520 FF)

(declare-const w1521 FF)

(declare-const w1522 FF)

(declare-const w1523 FF)

(declare-const w1524 FF)

(declare-const w1525 FF)

(declare-const w1526 FF)

(declare-const w1527 FF)

(declare-const w1528 FF)

(declare-const w1529 FF)

(declare-const w1530 FF)

(declare-const w1531 FF)

(declare-const w1532 FF)

(declare-const w1533 FF)

(declare-const w1534 FF)

(declare-const w1535 FF)

(declare-const w1536 FF)

(declare-const w1537 FF)

(declare-const w1538 FF)

(declare-const w1539 FF)

(declare-const w1540 FF)

(declare-const w1541 FF)

(declare-const w1542 FF)

(declare-const w1543 FF)

(declare-const w1544 FF)

(declare-const w1545 FF)

(declare-const w1546 FF)

(declare-const w1547 FF)

(declare-const w1548 FF)

(declare-const w1549 FF)

(declare-const w1550 FF)

(declare-const w1551 FF)

(declare-const w1552 FF)

(declare-const w1553 FF)

(declare-const w1554 FF)

(declare-const w1555 FF)

(declare-const w1556 FF)

(declare-const w1557 FF)

(declare-const w1558 FF)

(declare-const w1559 FF)

(declare-const w1560 FF)

(declare-const w1561 FF)

(declare-const w1562 FF)

(declare-const w1563 FF)

(declare-const w1564 FF)

(declare-const w1565 FF)

(declare-const w1566 FF)

(declare-const w1567 FF)

(declare-const w1568 FF)

(declare-const w1569 FF)

(declare-const w1570 FF)

(declare-const w1571 FF)

(declare-const w1572 FF)

(declare-const w1573 FF)

(declare-const w1574 FF)

(declare-const w1575 FF)

(declare-const w1576 FF)

(declare-const w1577 FF)

(declare-const w1578 FF)

(declare-const w1579 FF)

(declare-const w1580 FF)

(declare-const w1581 FF)

(declare-const w1582 FF)

(declare-const w1583 FF)

(declare-const w1584 FF)

(declare-const w1585 FF)

(declare-const w1586 FF)

(declare-const w1587 FF)

(declare-const w1588 FF)

(declare-const w1589 FF)

(declare-const w1590 FF)

(declare-const w1591 FF)

(declare-const w1592 FF)

(declare-const w1593 FF)

(declare-const w1594 FF)

(declare-const w1595 FF)

(declare-const w1596 FF)

(declare-const w1597 FF)

(declare-const w1598 FF)

(declare-const w1599 FF)

(declare-const w1600 FF)

(declare-const w1601 FF)

(declare-const w1602 FF)

(declare-const w1603 FF)

(declare-const w1604 FF)

(declare-const w1605 FF)

(declare-const w1606 FF)

(declare-const w1607 FF)

(declare-const w1608 FF)

(declare-const w1609 FF)

(declare-const w1610 FF)

(declare-const w1611 FF)

(declare-const w1612 FF)

(declare-const w1613 FF)

(declare-const w1614 FF)

(declare-const w1615 FF)

(declare-const w1616 FF)

(declare-const w1617 FF)

(declare-const w1618 FF)

(declare-const w1619 FF)

(declare-const w1620 FF)

(declare-const w1621 FF)

(declare-const w1622 FF)

(declare-const w1623 FF)

(declare-const w1624 FF)

(declare-const w1625 FF)

(declare-const w1626 FF)

(declare-const w1627 FF)

(declare-const w1628 FF)

(declare-const w1629 FF)

(declare-const w1630 FF)

(declare-const w1631 FF)

(declare-const w1632 FF)

(declare-const w1633 FF)

(declare-const w1634 FF)

(declare-const w1635 FF)

(declare-const w1636 FF)

(declare-const w1637 FF)

(declare-const w1638 FF)

(declare-const w1639 FF)

(declare-const w1640 FF)

(declare-const w1641 FF)

(declare-const w1642 FF)

(declare-const w1643 FF)

(declare-const w1644 FF)

(declare-const w1645 FF)

(declare-const w1646 FF)

(declare-const w1647 FF)

(declare-const w1648 FF)

(declare-const w1649 FF)

(declare-const w1650 FF)

(declare-const w1651 FF)

(declare-const w1652 FF)

(declare-const w1653 FF)

(declare-const w1654 FF)

(declare-const w1655 FF)

(declare-const w1656 FF)

(declare-const w1657 FF)

(declare-const w1658 FF)

(declare-const w1659 FF)

(declare-const w1660 FF)

(declare-const w1661 FF)

(declare-const w1662 FF)

(declare-const w1663 FF)

(declare-const w1664 FF)

(declare-const w1665 FF)

(declare-const w1666 FF)

(declare-const w1667 FF)

(declare-const w1668 FF)

(declare-const w1669 FF)

(declare-const w1670 FF)

(declare-const w1671 FF)

(declare-const w1672 FF)

(declare-const w1673 FF)

(declare-const w1674 FF)

(declare-const w1675 FF)

(declare-const w1676 FF)

(declare-const w1677 FF)

(declare-const w1678 FF)

(declare-const w1679 FF)

(declare-const w1680 FF)

(declare-const w1681 FF)

(declare-const w1682 FF)

(declare-const w1683 FF)

(declare-const w1684 FF)

(declare-const w1685 FF)

(declare-const w1686 FF)

(declare-const w1687 FF)

(declare-const w1688 FF)

(declare-const w1689 FF)

(declare-const w1690 FF)

(declare-const w1691 FF)

(declare-const w1692 FF)

(declare-const w1693 FF)

(declare-const w1694 FF)

(declare-const w1695 FF)

(declare-const w1696 FF)

(declare-const w1697 FF)

(declare-const w1698 FF)

(declare-const w1699 FF)

(declare-const w1700 FF)

(declare-const w1701 FF)

(declare-const w1702 FF)

(declare-const w1703 FF)

(declare-const w1704 FF)

(declare-const w1705 FF)

(declare-const w1706 FF)

(declare-const w1707 FF)

(declare-const w1708 FF)

(declare-const w1709 FF)

(declare-const w1710 FF)

(declare-const w1711 FF)

(declare-const w1712 FF)

(declare-const w1713 FF)

(declare-const w1714 FF)

(declare-const w1715 FF)

(declare-const w1716 FF)

(declare-const w1717 FF)

(declare-const w1718 FF)

(declare-const w1719 FF)

(declare-const w1720 FF)

(declare-const w1721 FF)

(declare-const w1722 FF)

(declare-const w1723 FF)

(declare-const w1724 FF)

(declare-const w1725 FF)

(declare-const w1726 FF)

(declare-const w1727 FF)

(declare-const w1728 FF)

(declare-const w1729 FF)

(declare-const w1730 FF)

(declare-const w1731 FF)

(declare-const w1732 FF)

(declare-const w1733 FF)

(declare-const w1734 FF)

(declare-const w1735 FF)

(declare-const w1736 FF)

(declare-const w1737 FF)

(declare-const w1738 FF)

(declare-const w1739 FF)

(declare-const w1740 FF)

(declare-const w1741 FF)

(declare-const w1742 FF)

(declare-const w1743 FF)

(declare-const w1744 FF)

(declare-const w1745 FF)

(declare-const w1746 FF)

(declare-const w1747 FF)

(declare-const w1748 FF)

(declare-const w1749 FF)

(declare-const w1750 FF)

(declare-const w1751 FF)

(declare-const w1752 FF)

(declare-const w1753 FF)

(declare-const w1754 FF)

(declare-const w1755 FF)

(declare-const w1756 FF)

(declare-const w1757 FF)

(declare-const w1758 FF)

(declare-const w1759 FF)

(declare-const w1760 FF)

(declare-const w1761 FF)

(declare-const w1762 FF)

(declare-const w1763 FF)

(declare-const w1764 FF)

(declare-const w1765 FF)

(declare-const w1766 FF)

(declare-const w1767 FF)

(declare-const w1768 FF)

(declare-const w1769 FF)

(declare-const w1770 FF)

(declare-const w1771 FF)

(declare-const w1772 FF)

(declare-const w1773 FF)

(declare-const w1774 FF)

(declare-const w1775 FF)

(declare-const w1776 FF)

(declare-const w1777 FF)

(declare-const w1778 FF)

(declare-const w1779 FF)

(declare-const w1780 FF)

(declare-const w1781 FF)

(declare-const w1782 FF)

(declare-const w1783 FF)

(declare-const w1784 FF)

(declare-const w1785 FF)

(declare-const w1786 FF)

(declare-const w1787 FF)

(declare-const w1788 FF)

(declare-const w1789 FF)

(declare-const w1790 FF)

(declare-const w1791 FF)

(declare-const w1792 FF)

(declare-const w1793 FF)

(declare-const w1794 FF)

(declare-const w1795 FF)

(declare-const w1796 FF)

(declare-const w1797 FF)

(declare-const w1798 FF)

(declare-const w1799 FF)

(declare-const w1800 FF)

(declare-const w1801 FF)

(declare-const w1802 FF)

(declare-const w1803 FF)

(declare-const w1804 FF)

(declare-const w1805 FF)

(declare-const w1806 FF)

(declare-const w1807 FF)

(declare-const w1808 FF)

(declare-const w1809 FF)

(declare-const w1810 FF)

(declare-const w1811 FF)

(declare-const w1812 FF)

(declare-const w1813 FF)

(declare-const w1814 FF)

(declare-const w1815 FF)

(declare-const w1816 FF)

(declare-const w1817 FF)

(declare-const w1818 FF)

(declare-const w1819 FF)

(declare-const w1820 FF)

(declare-const w1821 FF)

(declare-const w1822 FF)

(declare-const w1823 FF)

(declare-const w1824 FF)

(declare-const w1825 FF)

(declare-const w1826 FF)

(declare-const w1827 FF)

(declare-const w1828 FF)

(declare-const w1829 FF)

(declare-const w1830 FF)

(declare-const w1831 FF)

(declare-const w1832 FF)

(declare-const w1833 FF)

(declare-const w1834 FF)

(declare-const w1835 FF)

(declare-const w1836 FF)

(declare-const w1837 FF)

(declare-const w1838 FF)

(declare-const w1839 FF)

(declare-const w1840 FF)

(declare-const w1841 FF)

(declare-const w1842 FF)

(declare-const w1843 FF)

(declare-const w1844 FF)

(declare-const w1845 FF)

(declare-const w1846 FF)

(declare-const w1847 FF)

(declare-const w1848 FF)

(declare-const w1849 FF)

(declare-const w1850 FF)

(declare-const w1851 FF)

(declare-const w1852 FF)

(declare-const w1853 FF)

(declare-const w1854 FF)

(declare-const w1855 FF)

(declare-const w1856 FF)

(declare-const w1857 FF)

(declare-const w1858 FF)

(declare-const w1859 FF)

(declare-const w1860 FF)

(declare-const w1861 FF)

(declare-const w1862 FF)

(declare-const w1863 FF)

(declare-const w1864 FF)

(declare-const w1865 FF)

(declare-const w1866 FF)

(declare-const w1867 FF)

(declare-const w1868 FF)

(declare-const w1869 FF)

(declare-const w1870 FF)

(declare-const w1871 FF)

(declare-const w1872 FF)

(declare-const w1873 FF)

(declare-const w1874 FF)

(declare-const w1875 FF)

(declare-const w1876 FF)

(declare-const w1877 FF)

(declare-const w1878 FF)

(declare-const w1879 FF)

(declare-const w1880 FF)

(declare-const w1881 FF)

(declare-const w1882 FF)

(declare-const w1883 FF)

(declare-const w1884 FF)

(declare-const w1885 FF)

(declare-const w1886 FF)

(declare-const w1887 FF)

(declare-const w1888 FF)

(declare-const w1889 FF)

(declare-const w1890 FF)

(declare-const w1891 FF)

(declare-const w1892 FF)

(declare-const w1893 FF)

(declare-const w1894 FF)

(declare-const w1895 FF)

(declare-const w1896 FF)

(declare-const w1897 FF)

(declare-const w1898 FF)

(declare-const w1899 FF)

(declare-const w1900 FF)

(declare-const w1901 FF)

(declare-const w1902 FF)

(declare-const w1903 FF)

(declare-const w1904 FF)

(declare-const w1905 FF)

(declare-const w1906 FF)

(declare-const w1907 FF)

(declare-const w1908 FF)

(declare-const w1909 FF)

(declare-const w1910 FF)

(declare-const w1911 FF)

(declare-const w1912 FF)

(declare-const w1913 FF)

(declare-const w1914 FF)

(declare-const w1915 FF)

(declare-const w1916 FF)

(declare-const w1917 FF)

(declare-const w1918 FF)

(declare-const w1919 FF)

(declare-const w1920 FF)

(declare-const w1921 FF)

(declare-const w1922 FF)

(declare-const w1923 FF)

(declare-const w1924 FF)

(declare-const w1925 FF)

(declare-const w1926 FF)

(declare-const w1927 FF)

(declare-const w1928 FF)

(declare-const w1929 FF)

(declare-const w1930 FF)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0) (ff.mul (as ff1 FF) w1) (ff.mul (as ff-1 FF) w3) (as ff-8759836588943791064877051706447841452344975348475922876825438006706697794457 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w3 w3) (ff.mul (as ff-1 FF) w4) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w4 w4) (ff.mul (as ff-1 FF) w5) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w0) (ff.mul (as ff1 FF) w1) (ff.mul (as ff-1 FF) w6) (as ff-2956589012626031796799759963668762600710151134094545171577508210404148606920 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w6 w6) (ff.mul (as ff-1 FF) w7) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w7 w7) (ff.mul (as ff-1 FF) w8) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w0) (ff.mul (as ff2 FF) w1) (ff.mul (as ff-1 FF) w9) (as ff-7787579035886755789416091808664540748472069708375802135358232106966312463367 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w9 w9) (ff.mul (as ff-1 FF) w10) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w10 w10) (ff.mul (as ff-1 FF) w11) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w3 w5) (ff.mul (as ff-1 FF) w243) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w6 w8) (ff.mul (as ff-1 FF) w244) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w9 w11) (ff.mul (as ff-1 FF) w245) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w12) (ff.mul (as ff1 FF) w243) (ff.mul (as ff1 FF) w244) (ff.mul (as ff1 FF) w245) (as ff4829113795940962171577509772302063766582957624337039572002553144762883322341 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w12 w12) (ff.mul (as ff-1 FF) w13) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w13 w13) (ff.mul (as ff-1 FF) w14) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w15) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w243) (ff.mul (as ff2 FF) w244) (ff.mul (as ff1 FF) w245) (as ff-6364046045597123905644385362446079653855416612593236806861160691367917895897 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w15 w15) (ff.mul (as ff-1 FF) w16) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w16 w16) (ff.mul (as ff-1 FF) w17) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w18) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w243) (ff.mul (as ff1 FF) w244) (ff.mul (as ff2 FF) w245) (as ff11824742889827005569732308046012743315382715056680481843559537371456931944245 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w18 w18) (ff.mul (as ff-1 FF) w19) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w19 w19) (ff.mul (as ff-1 FF) w20) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w12 w14) (ff.mul (as ff-1 FF) w246) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w15 w17) (ff.mul (as ff-1 FF) w247) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w18 w20) (ff.mul (as ff-1 FF) w248) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w21) (ff.mul (as ff1 FF) w246) (ff.mul (as ff1 FF) w247) (ff.mul (as ff1 FF) w248) (as ff-6063873579708326683675524206793447804820975763193677543913555795908024613767 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w21 w21) (ff.mul (as ff-1 FF) w22) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w22 w22) (ff.mul (as ff-1 FF) w23) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w24) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w246) (ff.mul (as ff2 FF) w247) (ff.mul (as ff1 FF) w248) (as ff7395652367440825515524159918310823124942438011035473842936180620057265532493 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w24 w24) (ff.mul (as ff-1 FF) w25) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w25 w25) (ff.mul (as ff-1 FF) w26) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w27) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w246) (ff.mul (as ff1 FF) w247) (ff.mul (as ff2 FF) w248) (as ff1241351203963627868835881804826107927839874261162687401459390240620885410254 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w27 w27) (ff.mul (as ff-1 FF) w28) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w28 w28) (ff.mul (as ff-1 FF) w29) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w21 w23) (ff.mul (as ff-1 FF) w249) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w24 w26) (ff.mul (as ff-1 FF) w250) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w27 w29) (ff.mul (as ff-1 FF) w251) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w30) (ff.mul (as ff1 FF) w249) (ff.mul (as ff1 FF) w250) (ff.mul (as ff1 FF) w251) (as ff6688265362431458560657026053775250595854204120757399493099812773970419156132 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w30 w30) (ff.mul (as ff-1 FF) w31) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w31 w31) (ff.mul (as ff-1 FF) w32) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w33) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w249) (ff.mul (as ff2 FF) w250) (ff.mul (as ff1 FF) w251) (as ff-3259377450053106025062340838723458461707535373108068906896213654354126834307 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w33 w33) (ff.mul (as ff-1 FF) w34) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w34 w34) (ff.mul (as ff-1 FF) w35) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w36) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w249) (ff.mul (as ff1 FF) w250) (ff.mul (as ff2 FF) w251) (as ff-4118162874180222873421481115479800125131735338645653878976107704905704839811 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w36 w36) (ff.mul (as ff-1 FF) w37) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w37 w37) (ff.mul (as ff-1 FF) w38) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w30 w32) (ff.mul (as ff-1 FF) w252) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w33 w35) (ff.mul (as ff-1 FF) w253) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w36 w38) (ff.mul (as ff-1 FF) w254) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w39) (ff.mul (as ff1 FF) w252) (ff.mul (as ff1 FF) w253) (ff.mul (as ff1 FF) w254) (as ff11811415718957691261673974625780511541635150909919309658375768251762566747317 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w39 w39) (ff.mul (as ff-1 FF) w40) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w40 w40) (ff.mul (as ff-1 FF) w41) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w39 w41) (ff.mul (as ff-1 FF) w255) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w42) (ff.mul (as ff1 FF) w252) (ff.mul (as ff3 FF) w253) (ff.mul (as ff3 FF) w254) (ff.mul (as ff1 FF) w255) (as ff-4396854232540664062912634769265251062127396075871199463761661014859071521738 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w42 w42) (ff.mul (as ff-1 FF) w43) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w43 w43) (ff.mul (as ff-1 FF) w44) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w42 w44) (ff.mul (as ff-1 FF) w257) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w45) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w252) (ff.mul (as ff10 FF) w253) (ff.mul (as ff11 FF) w254) (ff.mul (as ff1 FF) w255) (ff.mul (as ff1 FF) w257) (as ff5647537972700463414111873015737673282707440513292923385601908870282442800104 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w45 w45) (ff.mul (as ff-1 FF) w46) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w46 w46) (ff.mul (as ff-1 FF) w47) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w45 w47) (ff.mul (as ff-1 FF) w259) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w48) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w252) (ff.mul (as ff35 FF) w253) (ff.mul (as ff40 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w255) (ff.mul (as ff1 FF) w257) (ff.mul (as ff1 FF) w259) (as ff-8789545962699209012689982644494238695546761202832900988835111881777085107052 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w48 w48) (ff.mul (as ff-1 FF) w49) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w49 w49) (ff.mul (as ff-1 FF) w50) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w48 w50) (ff.mul (as ff-1 FF) w262) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w51) (ff.mul (as ff45 FF) w252) (ff.mul (as ff125 FF) w253) (ff.mul (as ff145 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w257) (ff.mul (as ff1 FF) w259) (ff.mul (as ff1 FF) w262) (as ff6951180250619279643770888203380891623788978362131976553140006882493632020745 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w51 w51) (ff.mul (as ff-1 FF) w52) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w52 w52) (ff.mul (as ff-1 FF) w53) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w51 w53) (ff.mul (as ff-1 FF) w265) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w54) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w252) (ff.mul (as ff450 FF) w253) (ff.mul (as ff525 FF) w254) (ff.mul (as ff45 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w259) (ff.mul (as ff1 FF) w262) (ff.mul (as ff1 FF) w265) (as ff11250251081997661635793843737498879309304455145146915350538637298238893102958 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w54 w54) (ff.mul (as ff-1 FF) w55) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w55 w55) (ff.mul (as ff-1 FF) w56) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w54 w56) (ff.mul (as ff-1 FF) w269) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w57) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w252) (ff.mul (as ff1625 FF) w253) (ff.mul (as ff1900 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w255) (ff.mul (as ff45 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w262) (ff.mul (as ff1 FF) w265) (ff.mul (as ff1 FF) w269) (as ff2246982048814095620312232487641427155108104073024754628893054837638848127964 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w57 w57) (ff.mul (as ff-1 FF) w58) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w58 w58) (ff.mul (as ff-1 FF) w59) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w57 w59) (ff.mul (as ff-1 FF) w273) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w60) (ff.mul (as ff2125 FF) w252) (ff.mul (as ff5875 FF) w253) (ff.mul (as ff6875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w257) (ff.mul (as ff45 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w265) (ff.mul (as ff1 FF) w269) (ff.mul (as ff1 FF) w273) (as ff-2991062028865417657869447503385575001129461394104527612170976038494211019803 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w60 w60) (ff.mul (as ff-1 FF) w61) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w61 w61) (ff.mul (as ff-1 FF) w62) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w60 w62) (ff.mul (as ff-1 FF) w278) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w63) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w252) (ff.mul (as ff21250 FF) w253) (ff.mul (as ff24875 FF) w254) (ff.mul (as ff2125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w259) (ff.mul (as ff45 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w269) (ff.mul (as ff1 FF) w273) (ff.mul (as ff1 FF) w278) (as ff11557404599711559103972421944754928847181400366333080241838467983028485750549 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w63 w63) (ff.mul (as ff-1 FF) w64) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w64 w64) (ff.mul (as ff-1 FF) w65) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w63 w65) (ff.mul (as ff-1 FF) w283) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w66) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w252) (ff.mul (as ff76875 FF) w253) (ff.mul (as ff90000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w255) (ff.mul (as ff2125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w262) (ff.mul (as ff45 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w273) (ff.mul (as ff1 FF) w278) (ff.mul (as ff1 FF) w283) (as ff-4731884084200117447858222710407342383844567181811243682376861199500023177357 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w66 w66) (ff.mul (as ff-1 FF) w67) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w67 w67) (ff.mul (as ff-1 FF) w68) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w66 w68) (ff.mul (as ff-1 FF) w289) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w69) (ff.mul (as ff100625 FF) w252) (ff.mul (as ff278125 FF) w253) (ff.mul (as ff325625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w257) (ff.mul (as ff2125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w265) (ff.mul (as ff45 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w278) (ff.mul (as ff1 FF) w283) (ff.mul (as ff1 FF) w289) (as ff8846001957151556825394442611430138293780354129800063716225175548340091032449 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w69 w69) (ff.mul (as ff-1 FF) w70) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w70 w70) (ff.mul (as ff-1 FF) w71) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w69 w71) (ff.mul (as ff-1 FF) w295) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w72) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w252) (ff.mul (as ff1006250 FF) w253) (ff.mul (as ff1178125 FF) w254) (ff.mul (as ff100625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w259) (ff.mul (as ff2125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w269) (ff.mul (as ff45 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w283) (ff.mul (as ff1 FF) w289) (ff.mul (as ff1 FF) w295) (as ff-4793037208821066484479296278749459941348392302467944051232718414621878650 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w72 w72) (ff.mul (as ff-1 FF) w73) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w73 w73) (ff.mul (as ff-1 FF) w74) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w72 w74) (ff.mul (as ff-1 FF) w302) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w75) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w252) (ff.mul (as ff3640625 FF) w253) (ff.mul (as ff4262500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w255) (ff.mul (as ff100625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w262) (ff.mul (as ff2125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w273) (ff.mul (as ff45 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w289) (ff.mul (as ff1 FF) w295) (ff.mul (as ff1 FF) w302) (as ff11782201180140779170005707786217005381305915516114251118577530420880166417952 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w75 w75) (ff.mul (as ff-1 FF) w76) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w76 w76) (ff.mul (as ff-1 FF) w77) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w75 w77) (ff.mul (as ff-1 FF) w309) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w78) (ff.mul (as ff4765625 FF) w252) (ff.mul (as ff13171875 FF) w253) (ff.mul (as ff15421875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w257) (ff.mul (as ff100625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w265) (ff.mul (as ff2125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w278) (ff.mul (as ff45 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w295) (ff.mul (as ff1 FF) w302) (ff.mul (as ff1 FF) w309) (as ff-2313868103410972805861937194906017699469862480377021546200261129419620005218 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w78 w78) (ff.mul (as ff-1 FF) w79) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w79 w79) (ff.mul (as ff-1 FF) w80) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w78 w80) (ff.mul (as ff-1 FF) w317) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w81) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w252) (ff.mul (as ff47656250 FF) w253) (ff.mul (as ff55796875 FF) w254) (ff.mul (as ff4765625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w259) (ff.mul (as ff100625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w269) (ff.mul (as ff2125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w283) (ff.mul (as ff45 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w302) (ff.mul (as ff1 FF) w309) (ff.mul (as ff1 FF) w317) (as ff8515987927591912252146893631936027853249294776314628553087138119917968203620 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w81 w81) (ff.mul (as ff-1 FF) w82) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w82 w82) (ff.mul (as ff-1 FF) w83) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w81 w83) (ff.mul (as ff-1 FF) w325) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w84) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w252) (ff.mul (as ff172421875 FF) w253) (ff.mul (as ff201875000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w255) (ff.mul (as ff4765625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w262) (ff.mul (as ff100625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w273) (ff.mul (as ff2125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w289) (ff.mul (as ff45 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w309) (ff.mul (as ff1 FF) w317) (ff.mul (as ff1 FF) w325) (as ff-4609245980881734278816109945644611576363438904588976579478777906012065416674 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w84 w84) (ff.mul (as ff-1 FF) w85) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w85 w85) (ff.mul (as ff-1 FF) w86) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w84 w86) (ff.mul (as ff-1 FF) w334) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w87) (ff.mul (as ff225703125 FF) w252) (ff.mul (as ff623828125 FF) w253) (ff.mul (as ff730390625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w257) (ff.mul (as ff4765625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w265) (ff.mul (as ff100625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w278) (ff.mul (as ff2125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w295) (ff.mul (as ff45 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w317) (ff.mul (as ff1 FF) w325) (ff.mul (as ff1 FF) w334) (as ff4560144125266860756441160513270281593457202308593722614013851111005532208589 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w87 w87) (ff.mul (as ff-1 FF) w88) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w88 w88) (ff.mul (as ff-1 FF) w89) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w87 w89) (ff.mul (as ff-1 FF) w343) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w90) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w252) (ff.mul (as ff2257031250 FF) w253) (ff.mul (as ff2642578125 FF) w254) (ff.mul (as ff225703125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w259) (ff.mul (as ff4765625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w269) (ff.mul (as ff100625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w283) (ff.mul (as ff2125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w302) (ff.mul (as ff45 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w325) (ff.mul (as ff1 FF) w334) (ff.mul (as ff1 FF) w343) (as ff-3380783711138461518110904773183970986625396057670243605465099875753154673736 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w90 w90) (ff.mul (as ff-1 FF) w91) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w91 w91) (ff.mul (as ff-1 FF) w92) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w90 w92) (ff.mul (as ff-1 FF) w353) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w93) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w252) (ff.mul (as ff8166015625 FF) w253) (ff.mul (as ff9560937500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w255) (ff.mul (as ff225703125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w262) (ff.mul (as ff4765625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w273) (ff.mul (as ff100625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w289) (ff.mul (as ff2125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w309) (ff.mul (as ff45 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w334) (ff.mul (as ff1 FF) w343) (ff.mul (as ff1 FF) w353) (as ff-9034970452055296976250488443031580439181676893505141696462140485009237655189 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w93 w93) (ff.mul (as ff-1 FF) w94) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w94 w94) (ff.mul (as ff-1 FF) w95) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w93 w95) (ff.mul (as ff-1 FF) w363) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w96) (ff.mul (as ff10689453125 FF) w252) (ff.mul (as ff29544921875 FF) w253) (ff.mul (as ff34591796875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w257) (ff.mul (as ff225703125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w265) (ff.mul (as ff4765625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w278) (ff.mul (as ff100625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w295) (ff.mul (as ff2125 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w317) (ff.mul (as ff45 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w343) (ff.mul (as ff1 FF) w353) (ff.mul (as ff1 FF) w363) (as ff-7513346948246755923746036031498273453557599852391131022403372937549932385133 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w96 w96) (ff.mul (as ff-1 FF) w97) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w97 w97) (ff.mul (as ff-1 FF) w98) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w96 w98) (ff.mul (as ff-1 FF) w374) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w99) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w252) (ff.mul (as ff106894531250 FF) w253) (ff.mul (as ff125154296875 FF) w254) (ff.mul (as ff10689453125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w259) (ff.mul (as ff225703125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w269) (ff.mul (as ff4765625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w283) (ff.mul (as ff100625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w302) (ff.mul (as ff2125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w325) (ff.mul (as ff45 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w353) (ff.mul (as ff1 FF) w363) (ff.mul (as ff1 FF) w374) (as ff1754533789272381217541450481312878927560073411620344950409407505576538004136 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w99 w99) (ff.mul (as ff-1 FF) w100) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w100 w100) (ff.mul (as ff-1 FF) w101) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w99 w101) (ff.mul (as ff-1 FF) w385) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w102) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w252) (ff.mul (as ff386748046875 FF) w253) (ff.mul (as ff452812500000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w255) (ff.mul (as ff10689453125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w262) (ff.mul (as ff225703125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w273) (ff.mul (as ff4765625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w289) (ff.mul (as ff100625 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w309) (ff.mul (as ff2125 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w334) (ff.mul (as ff45 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w363) (ff.mul (as ff1 FF) w374) (ff.mul (as ff1 FF) w385) (as ff-1440010061123583861777857099335791769777594571950686448084724933140561430324 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w102 w102) (ff.mul (as ff-1 FF) w103) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w103 w103) (ff.mul (as ff-1 FF) w104) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w102 w104) (ff.mul (as ff-1 FF) w397) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w105) (ff.mul (as ff506259765625 FF) w252) (ff.mul (as ff1399267578125 FF) w253) (ff.mul (as ff1638291015625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w257) (ff.mul (as ff10689453125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w265) (ff.mul (as ff225703125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w278) (ff.mul (as ff4765625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w295) (ff.mul (as ff100625 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w317) (ff.mul (as ff2125 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w343) (ff.mul (as ff45 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w374) (ff.mul (as ff1 FF) w385) (ff.mul (as ff1 FF) w397) (as ff4203277692183102377396835282861288449527228200284576966986741905195109677387 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w105 w105) (ff.mul (as ff-1 FF) w106) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w106 w106) (ff.mul (as ff-1 FF) w107) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w105 w107) (ff.mul (as ff-1 FF) w409) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w108) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w252) (ff.mul (as ff5062597656250 FF) w253) (ff.mul (as ff5927392578125 FF) w254) (ff.mul (as ff506259765625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w259) (ff.mul (as ff10689453125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w269) (ff.mul (as ff225703125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w283) (ff.mul (as ff4765625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w302) (ff.mul (as ff100625 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w325) (ff.mul (as ff2125 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w353) (ff.mul (as ff45 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w385) (ff.mul (as ff1 FF) w397) (ff.mul (as ff1 FF) w409) (as ff11506339386261725202512749094297334054772084639665212079028551409689271965431 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w108 w108) (ff.mul (as ff-1 FF) w109) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w109 w109) (ff.mul (as ff-1 FF) w110) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w108 w110) (ff.mul (as ff-1 FF) w422) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w111) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w252) (ff.mul (as ff18316650390625 FF) w253) (ff.mul (as ff21445507812500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w255) (ff.mul (as ff506259765625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w262) (ff.mul (as ff10689453125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w273) (ff.mul (as ff225703125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w289) (ff.mul (as ff4765625 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w309) (ff.mul (as ff100625 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w334) (ff.mul (as ff2125 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w363) (ff.mul (as ff45 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w397) (ff.mul (as ff1 FF) w409) (ff.mul (as ff1 FF) w422) (as ff4408799661846477128378547528471700197737434561274043409442231147309460168718 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w111 w111) (ff.mul (as ff-1 FF) w112) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w112 w112) (ff.mul (as ff-1 FF) w113) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w111 w113) (ff.mul (as ff-1 FF) w435) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w114) (ff.mul (as ff23976806640625 FF) w252) (ff.mul (as ff66270263671875 FF) w253) (ff.mul (as ff77590576171875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w257) (ff.mul (as ff506259765625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w265) (ff.mul (as ff10689453125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w278) (ff.mul (as ff225703125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w295) (ff.mul (as ff4765625 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w317) (ff.mul (as ff100625 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w343) (ff.mul (as ff2125 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w374) (ff.mul (as ff45 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w409) (ff.mul (as ff1 FF) w422) (ff.mul (as ff1 FF) w435) (as ff10862521404448958117187164110262290189825635328197001646848012017699995213390 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w114 w114) (ff.mul (as ff-1 FF) w115) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w115 w115) (ff.mul (as ff-1 FF) w116) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w114 w116) (ff.mul (as ff-1 FF) w449) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w117) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w252) (ff.mul (as ff239768066406250 FF) w253) (ff.mul (as ff280725341796875 FF) w254) (ff.mul (as ff23976806640625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w259) (ff.mul (as ff506259765625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w269) (ff.mul (as ff10689453125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w283) (ff.mul (as ff225703125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w302) (ff.mul (as ff4765625 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w325) (ff.mul (as ff100625 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w353) (ff.mul (as ff2125 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w385) (ff.mul (as ff45 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w422) (ff.mul (as ff1 FF) w435) (ff.mul (as ff1 FF) w449) (as ff7012061838863338817532836723152059636816924388921632356281537445328382279260 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w117 w117) (ff.mul (as ff-1 FF) w118) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w118 w118) (ff.mul (as ff-1 FF) w119) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w117 w119) (ff.mul (as ff-1 FF) w463) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w120) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w252) (ff.mul (as ff867489013671875 FF) w253) (ff.mul (as ff1015673828125000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w255) (ff.mul (as ff23976806640625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w262) (ff.mul (as ff506259765625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w273) (ff.mul (as ff10689453125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w289) (ff.mul (as ff225703125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w309) (ff.mul (as ff4765625 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w334) (ff.mul (as ff100625 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w363) (ff.mul (as ff2125 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w397) (ff.mul (as ff45 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w435) (ff.mul (as ff1 FF) w449) (ff.mul (as ff1 FF) w463) (as ff8337544039076735620694225144163354013921209405711398618659178986151546625400 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w120 w120) (ff.mul (as ff-1 FF) w121) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w121 w121) (ff.mul (as ff-1 FF) w122) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w120 w122) (ff.mul (as ff-1 FF) w478) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w123) (ff.mul (as ff1135557861328125 FF) w252) (ff.mul (as ff3138604736328125 FF) w253) (ff.mul (as ff3674742431640625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w257) (ff.mul (as ff23976806640625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w265) (ff.mul (as ff506259765625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w278) (ff.mul (as ff10689453125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w295) (ff.mul (as ff225703125 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w317) (ff.mul (as ff4765625 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w343) (ff.mul (as ff100625 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w374) (ff.mul (as ff2125 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w409) (ff.mul (as ff45 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w449) (ff.mul (as ff1 FF) w463) (ff.mul (as ff1 FF) w478) (as ff-5714498499622318705449655538562022416998436258364255199069053724320729094768 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w123 w123) (ff.mul (as ff-1 FF) w124) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w124 w124) (ff.mul (as ff-1 FF) w125) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w123 w125) (ff.mul (as ff-1 FF) w493) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w126) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w252) (ff.mul (as ff11355578613281250 FF) w253) (ff.mul (as ff13295343017578125 FF) w254) (ff.mul (as ff1135557861328125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w259) (ff.mul (as ff23976806640625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w269) (ff.mul (as ff506259765625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w283) (ff.mul (as ff10689453125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w302) (ff.mul (as ff225703125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w325) (ff.mul (as ff4765625 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w353) (ff.mul (as ff100625 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w385) (ff.mul (as ff2125 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w422) (ff.mul (as ff45 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w463) (ff.mul (as ff1 FF) w478) (ff.mul (as ff1 FF) w493) (as ff-2815340239771602338272262107499625551702951293330377554025732790547939787885 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w126 w126) (ff.mul (as ff-1 FF) w127) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w127 w127) (ff.mul (as ff-1 FF) w128) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w126 w128) (ff.mul (as ff-1 FF) w509) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w129) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w252) (ff.mul (as ff41084869384765625 FF) w253) (ff.mul (as ff48103002929687500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w255) (ff.mul (as ff1135557861328125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w262) (ff.mul (as ff23976806640625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w273) (ff.mul (as ff506259765625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w289) (ff.mul (as ff10689453125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w309) (ff.mul (as ff225703125 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w334) (ff.mul (as ff4765625 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w363) (ff.mul (as ff100625 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w397) (ff.mul (as ff2125 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w435) (ff.mul (as ff45 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w478) (ff.mul (as ff1 FF) w493) (ff.mul (as ff1 FF) w509) (as ff3487852254355424154670010750480228751987308757772575371606146474985412561707 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w129 w129) (ff.mul (as ff-1 FF) w130) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w130 w130) (ff.mul (as ff-1 FF) w131) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w129 w131) (ff.mul (as ff-1 FF) w525) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w132) (ff.mul (as ff53780792236328125 FF) w252) (ff.mul (as ff148646453857421875 FF) w253) (ff.mul (as ff174038299560546875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w257) (ff.mul (as ff1135557861328125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w265) (ff.mul (as ff23976806640625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w278) (ff.mul (as ff506259765625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w295) (ff.mul (as ff10689453125 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w317) (ff.mul (as ff225703125 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w343) (ff.mul (as ff4765625 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w374) (ff.mul (as ff100625 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w409) (ff.mul (as ff2125 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w449) (ff.mul (as ff45 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w493) (ff.mul (as ff1 FF) w509) (ff.mul (as ff1 FF) w525) (as ff-4160725476046001917386299078057419835330241235652235965882317969487246978628 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w132 w132) (ff.mul (as ff-1 FF) w133) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w133 w133) (ff.mul (as ff-1 FF) w134) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w132 w134) (ff.mul (as ff-1 FF) w542) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w135) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w252) (ff.mul (as ff537807922363281250 FF) w253) (ff.mul (as ff629676483154296875 FF) w254) (ff.mul (as ff53780792236328125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w259) (ff.mul (as ff1135557861328125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w269) (ff.mul (as ff23976806640625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w283) (ff.mul (as ff506259765625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w302) (ff.mul (as ff10689453125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w325) (ff.mul (as ff225703125 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w353) (ff.mul (as ff4765625 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w385) (ff.mul (as ff100625 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w422) (ff.mul (as ff2125 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w463) (ff.mul (as ff45 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w509) (ff.mul (as ff1 FF) w525) (ff.mul (as ff1 FF) w542) (as ff-8608111488668892526406835568525009239638473155661404865945403826350844531083 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w135 w135) (ff.mul (as ff-1 FF) w136) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w136 w136) (ff.mul (as ff-1 FF) w137) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w135 w137) (ff.mul (as ff-1 FF) w559) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w138) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w252) (ff.mul (as ff1945807342529296875 FF) w253) (ff.mul (as ff2278190917968750000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w255) (ff.mul (as ff53780792236328125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w262) (ff.mul (as ff1135557861328125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w273) (ff.mul (as ff23976806640625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w289) (ff.mul (as ff506259765625 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w309) (ff.mul (as ff10689453125 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w334) (ff.mul (as ff225703125 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w363) (ff.mul (as ff4765625 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w397) (ff.mul (as ff100625 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w435) (ff.mul (as ff2125 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w478) (ff.mul (as ff45 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w525) (ff.mul (as ff1 FF) w542) (ff.mul (as ff1 FF) w559) (as ff-383820899464856898075196625091578467613858898824549648250771714501832702841 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w138 w138) (ff.mul (as ff-1 FF) w139) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w139 w139) (ff.mul (as ff-1 FF) w140) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w138 w140) (ff.mul (as ff-1 FF) w577) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w141) (ff.mul (as ff2547094879150390625 FF) w252) (ff.mul (as ff7039997100830078125 FF) w253) (ff.mul (as ff8242572174072265625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w257) (ff.mul (as ff53780792236328125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w265) (ff.mul (as ff1135557861328125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w278) (ff.mul (as ff23976806640625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w295) (ff.mul (as ff506259765625 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w317) (ff.mul (as ff10689453125 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w343) (ff.mul (as ff225703125 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w374) (ff.mul (as ff4765625 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w409) (ff.mul (as ff100625 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w449) (ff.mul (as ff2125 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w493) (ff.mul (as ff45 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w542) (ff.mul (as ff1 FF) w559) (ff.mul (as ff1 FF) w577) (as ff-8134638446893592295375297102654650677086989408706592753035943814760135150636 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w141 w141) (ff.mul (as ff-1 FF) w142) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w142 w142) (ff.mul (as ff-1 FF) w143) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w141 w143) (ff.mul (as ff-1 FF) w595) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w144) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w252) (ff.mul (as ff25470948791503906250 FF) w253) (ff.mul (as ff29821906280517578125 FF) w254) (ff.mul (as ff2547094879150390625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w259) (ff.mul (as ff53780792236328125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w269) (ff.mul (as ff1135557861328125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w283) (ff.mul (as ff23976806640625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w302) (ff.mul (as ff506259765625 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w325) (ff.mul (as ff10689453125 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w353) (ff.mul (as ff225703125 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w385) (ff.mul (as ff4765625 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w422) (ff.mul (as ff100625 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w463) (ff.mul (as ff2125 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w509) (ff.mul (as ff45 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w559) (ff.mul (as ff1 FF) w577) (ff.mul (as ff1 FF) w595) (as ff8053178768600673579416591772204841415225213226540397062676127402210384682315 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w144 w144) (ff.mul (as ff-1 FF) w145) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w145 w145) (ff.mul (as ff-1 FF) w146) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w144 w146) (ff.mul (as ff-1 FF) w614) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w147) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w252) (ff.mul (as ff92154758453369140625 FF) w253) (ff.mul (as ff107896670532226562500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w255) (ff.mul (as ff2547094879150390625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w262) (ff.mul (as ff53780792236328125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w273) (ff.mul (as ff1135557861328125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w289) (ff.mul (as ff23976806640625 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w309) (ff.mul (as ff506259765625 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w334) (ff.mul (as ff10689453125 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w363) (ff.mul (as ff225703125 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w397) (ff.mul (as ff4765625 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w435) (ff.mul (as ff100625 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w478) (ff.mul (as ff2125 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w525) (ff.mul (as ff45 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w577) (ff.mul (as ff1 FF) w595) (ff.mul (as ff1 FF) w614) (as ff-6786684288386786459486813808661491543093319430087654191417830489384888737605 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w147 w147) (ff.mul (as ff-1 FF) w148) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w148 w148) (ff.mul (as ff-1 FF) w149) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w147 w149) (ff.mul (as ff-1 FF) w633) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w150) (ff.mul (as ff120632144927978515625 FF) w252) (ff.mul (as ff333419048309326171875 FF) w253) (ff.mul (as ff390373821258544921875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w257) (ff.mul (as ff2547094879150390625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w265) (ff.mul (as ff53780792236328125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w278) (ff.mul (as ff1135557861328125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w295) (ff.mul (as ff23976806640625 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w317) (ff.mul (as ff506259765625 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w343) (ff.mul (as ff10689453125 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w374) (ff.mul (as ff225703125 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w409) (ff.mul (as ff4765625 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w449) (ff.mul (as ff100625 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w493) (ff.mul (as ff2125 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w542) (ff.mul (as ff45 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w595) (ff.mul (as ff1 FF) w614) (ff.mul (as ff1 FF) w633) (as ff6286700389345423344101403023711121482167900236544298155098199100234816571786 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w150 w150) (ff.mul (as ff-1 FF) w151) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w151 w151) (ff.mul (as ff-1 FF) w152) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w150 w152) (ff.mul (as ff-1 FF) w653) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w153) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w252) (ff.mul (as ff1206321449279785156250 FF) w253) (ff.mul (as ff1412385753631591796875 FF) w254) (ff.mul (as ff120632144927978515625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w259) (ff.mul (as ff2547094879150390625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w269) (ff.mul (as ff53780792236328125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w283) (ff.mul (as ff1135557861328125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w302) (ff.mul (as ff23976806640625 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w325) (ff.mul (as ff506259765625 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w353) (ff.mul (as ff10689453125 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w385) (ff.mul (as ff225703125 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w422) (ff.mul (as ff4765625 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w463) (ff.mul (as ff100625 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w509) (ff.mul (as ff2125 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w559) (ff.mul (as ff45 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w614) (ff.mul (as ff1 FF) w633) (ff.mul (as ff1 FF) w653) (as ff-2519487317646002501211088511752555495182817879294960002027432955243336073065 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w153 w153) (ff.mul (as ff-1 FF) w154) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w154 w154) (ff.mul (as ff-1 FF) w155) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w153 w155) (ff.mul (as ff-1 FF) w673) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w156) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w252) (ff.mul (as ff4364512004852294921875 FF) w253) (ff.mul (as ff5110059661865234375000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w255) (ff.mul (as ff120632144927978515625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w262) (ff.mul (as ff2547094879150390625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w273) (ff.mul (as ff53780792236328125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w289) (ff.mul (as ff1135557861328125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w309) (ff.mul (as ff23976806640625 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w334) (ff.mul (as ff506259765625 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w363) (ff.mul (as ff10689453125 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w397) (ff.mul (as ff225703125 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w435) (ff.mul (as ff4765625 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w478) (ff.mul (as ff100625 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w525) (ff.mul (as ff2125 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w577) (ff.mul (as ff45 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w633) (ff.mul (as ff1 FF) w653) (ff.mul (as ff1 FF) w673) (as ff-8581961506342007978460727476044354245694333605998727654462927726377714012042 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w156 w156) (ff.mul (as ff-1 FF) w157) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w157 w157) (ff.mul (as ff-1 FF) w158) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w156 w158) (ff.mul (as ff-1 FF) w694) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w159) (ff.mul (as ff5713220386505126953125 FF) w252) (ff.mul (as ff15790952777862548828125 FF) w253) (ff.mul (as ff18488369541168212890625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w257) (ff.mul (as ff120632144927978515625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w265) (ff.mul (as ff2547094879150390625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w278) (ff.mul (as ff53780792236328125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w295) (ff.mul (as ff1135557861328125 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w317) (ff.mul (as ff23976806640625 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w343) (ff.mul (as ff506259765625 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w374) (ff.mul (as ff10689453125 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w409) (ff.mul (as ff225703125 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w449) (ff.mul (as ff4765625 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w493) (ff.mul (as ff100625 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w542) (ff.mul (as ff2125 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w595) (ff.mul (as ff45 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w653) (ff.mul (as ff1 FF) w673) (ff.mul (as ff1 FF) w694) (as ff10121764749051640353641114693266514664967620368543293902008953934189850195966 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w159 w159) (ff.mul (as ff-1 FF) w160) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w160 w160) (ff.mul (as ff-1 FF) w161) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w159 w161) (ff.mul (as ff-1 FF) w715) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w162) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w252) (ff.mul (as ff57132203865051269531250 FF) w253) (ff.mul (as ff66891549396514892578125 FF) w254) (ff.mul (as ff5713220386505126953125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w259) (ff.mul (as ff120632144927978515625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w269) (ff.mul (as ff2547094879150390625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w283) (ff.mul (as ff53780792236328125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w302) (ff.mul (as ff1135557861328125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w325) (ff.mul (as ff23976806640625 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w353) (ff.mul (as ff506259765625 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w385) (ff.mul (as ff10689453125 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w422) (ff.mul (as ff225703125 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w463) (ff.mul (as ff4765625 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w509) (ff.mul (as ff100625 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w559) (ff.mul (as ff2125 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w614) (ff.mul (as ff45 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w673) (ff.mul (as ff1 FF) w694) (ff.mul (as ff1 FF) w715) (as ff179619165022370308972665071682395477322215797039585945216341070107573537790 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w162 w162) (ff.mul (as ff-1 FF) w163) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w163 w163) (ff.mul (as ff-1 FF) w164) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w162 w164) (ff.mul (as ff-1 FF) w737) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w165) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w252) (ff.mul (as ff206706255435943603515625 FF) w253) (ff.mul (as ff242015899276733398437500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w255) (ff.mul (as ff5713220386505126953125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w262) (ff.mul (as ff120632144927978515625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w273) (ff.mul (as ff2547094879150390625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w289) (ff.mul (as ff53780792236328125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w309) (ff.mul (as ff1135557861328125 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w334) (ff.mul (as ff23976806640625 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w363) (ff.mul (as ff506259765625 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w397) (ff.mul (as ff10689453125 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w435) (ff.mul (as ff225703125 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w478) (ff.mul (as ff4765625 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w525) (ff.mul (as ff100625 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w577) (ff.mul (as ff2125 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w633) (ff.mul (as ff45 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w694) (ff.mul (as ff1 FF) w715) (ff.mul (as ff1 FF) w737) (as ff-7834849020193641156332226408136559280584926164493918354878631448001094024180 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w165 w165) (ff.mul (as ff-1 FF) w166) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w166 w166) (ff.mul (as ff-1 FF) w167) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w165 w167) (ff.mul (as ff-1 FF) w759) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w168) (ff.mul (as ff270582001209259033203125 FF) w252) (ff.mul (as ff747870257854461669921875 FF) w253) (ff.mul (as ff875621749401092529296875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w257) (ff.mul (as ff5713220386505126953125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w265) (ff.mul (as ff120632144927978515625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w278) (ff.mul (as ff2547094879150390625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w295) (ff.mul (as ff53780792236328125 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w317) (ff.mul (as ff1135557861328125 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w343) (ff.mul (as ff23976806640625 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w374) (ff.mul (as ff506259765625 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w409) (ff.mul (as ff10689453125 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w449) (ff.mul (as ff225703125 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w493) (ff.mul (as ff4765625 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w542) (ff.mul (as ff100625 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w595) (ff.mul (as ff2125 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w653) (ff.mul (as ff45 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w715) (ff.mul (as ff1 FF) w737) (ff.mul (as ff1 FF) w759) (as ff-4542336652868356424324237434586726836524644062130596603464112705729415059139 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w168 w168) (ff.mul (as ff-1 FF) w169) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w169 w169) (ff.mul (as ff-1 FF) w170) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w168 w170) (ff.mul (as ff-1 FF) w782) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w171) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w252) (ff.mul (as ff2705820012092590332031250 FF) w253) (ff.mul (as ff3168029250621795654296875 FF) w254) (ff.mul (as ff270582001209259033203125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w259) (ff.mul (as ff5713220386505126953125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w269) (ff.mul (as ff120632144927978515625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w283) (ff.mul (as ff2547094879150390625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w302) (ff.mul (as ff53780792236328125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w325) (ff.mul (as ff1135557861328125 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w353) (ff.mul (as ff23976806640625 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w385) (ff.mul (as ff506259765625 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w422) (ff.mul (as ff10689453125 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w463) (ff.mul (as ff225703125 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w509) (ff.mul (as ff4765625 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w559) (ff.mul (as ff100625 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w614) (ff.mul (as ff2125 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w673) (ff.mul (as ff45 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w737) (ff.mul (as ff1 FF) w759) (ff.mul (as ff1 FF) w782) (as ff10383068492552043678323859571562933490503408853170063884414176092784243607055 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w171 w171) (ff.mul (as ff-1 FF) w172) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w172 w172) (ff.mul (as ff-1 FF) w173) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w171 w173) (ff.mul (as ff-1 FF) w805) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w174) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w252) (ff.mul (as ff9789748771190643310546875 FF) w253) (ff.mul (as ff11462037506103515625000000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w255) (ff.mul (as ff270582001209259033203125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w262) (ff.mul (as ff5713220386505126953125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w273) (ff.mul (as ff120632144927978515625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w289) (ff.mul (as ff2547094879150390625 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w309) (ff.mul (as ff53780792236328125 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w334) (ff.mul (as ff1135557861328125 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w363) (ff.mul (as ff23976806640625 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w397) (ff.mul (as ff506259765625 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w435) (ff.mul (as ff10689453125 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w478) (ff.mul (as ff225703125 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w525) (ff.mul (as ff4765625 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w577) (ff.mul (as ff100625 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w633) (ff.mul (as ff2125 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w694) (ff.mul (as ff45 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w759) (ff.mul (as ff1 FF) w782) (ff.mul (as ff1 FF) w805) (as ff-9792201372794383055692014125827670842259538472761962333686325986937919005090 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w174 w174) (ff.mul (as ff-1 FF) w175) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w175 w175) (ff.mul (as ff-1 FF) w176) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w174 w176) (ff.mul (as ff-1 FF) w829) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w177) (ff.mul (as ff12814947512149810791015625 FF) w252) (ff.mul (as ff35419643795490264892578125 FF) w253) (ff.mul (as ff41470041277408599853515625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w257) (ff.mul (as ff270582001209259033203125 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w265) (ff.mul (as ff5713220386505126953125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w278) (ff.mul (as ff120632144927978515625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w295) (ff.mul (as ff2547094879150390625 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w317) (ff.mul (as ff53780792236328125 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w343) (ff.mul (as ff1135557861328125 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w374) (ff.mul (as ff23976806640625 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w409) (ff.mul (as ff506259765625 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w449) (ff.mul (as ff10689453125 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w493) (ff.mul (as ff225703125 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w542) (ff.mul (as ff4765625 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w595) (ff.mul (as ff100625 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w653) (ff.mul (as ff2125 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w715) (ff.mul (as ff45 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w782) (ff.mul (as ff1 FF) w805) (ff.mul (as ff1 FF) w829) (as ff6449742640166027959651492823149770763572943879017164812917305794918053034585 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w177 w177) (ff.mul (as ff-1 FF) w178) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w178 w178) (ff.mul (as ff-1 FF) w179) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w177 w179) (ff.mul (as ff-1 FF) w853) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w180) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w252) (ff.mul (as ff128149475121498107910156250 FF) w253) (ff.mul (as ff150040018856525421142578125 FF) w254) (ff.mul (as ff12814947512149810791015625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w259) (ff.mul (as ff270582001209259033203125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w269) (ff.mul (as ff5713220386505126953125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w283) (ff.mul (as ff120632144927978515625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w302) (ff.mul (as ff2547094879150390625 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w325) (ff.mul (as ff53780792236328125 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w353) (ff.mul (as ff1135557861328125 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w385) (ff.mul (as ff23976806640625 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w422) (ff.mul (as ff506259765625 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w463) (ff.mul (as ff10689453125 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w509) (ff.mul (as ff225703125 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w559) (ff.mul (as ff4765625 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w614) (ff.mul (as ff100625 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w673) (ff.mul (as ff2125 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w737) (ff.mul (as ff45 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w805) (ff.mul (as ff1 FF) w829) (ff.mul (as ff1 FF) w853) (as ff6551805454148805882554763665748573416514894105513920161214733482541847062214 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w180 w180) (ff.mul (as ff-1 FF) w181) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w181 w181) (ff.mul (as ff-1 FF) w182) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w180 w182) (ff.mul (as ff-1 FF) w878) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w183) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w252) (ff.mul (as ff463649156630039215087890625 FF) w253) (ff.mul (as ff542849887895584106445312500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w255) (ff.mul (as ff12814947512149810791015625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w262) (ff.mul (as ff270582001209259033203125 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w273) (ff.mul (as ff5713220386505126953125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w289) (ff.mul (as ff120632144927978515625 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w309) (ff.mul (as ff2547094879150390625 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w334) (ff.mul (as ff53780792236328125 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w363) (ff.mul (as ff1135557861328125 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w397) (ff.mul (as ff23976806640625 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w435) (ff.mul (as ff506259765625 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w478) (ff.mul (as ff10689453125 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w525) (ff.mul (as ff225703125 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w577) (ff.mul (as ff4765625 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w633) (ff.mul (as ff100625 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w694) (ff.mul (as ff2125 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w759) (ff.mul (as ff45 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w805) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w829) (ff.mul (as ff1 FF) w853) (ff.mul (as ff1 FF) w878) (as ff3651410956659878392469489270906333016569562868954890104332567650040497030813 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w183 w183) (ff.mul (as ff-1 FF) w184) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w184 w184) (ff.mul (as ff-1 FF) w185) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w183 w185) (ff.mul (as ff-1 FF) w903) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w186) (ff.mul (as ff606924625456333160400390625 FF) w252) (ff.mul (as ff1677498407542705535888671875 FF) w253) (ff.mul (as ff1964049345195293426513671875 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w257) (ff.mul (as ff12814947512149810791015625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w265) (ff.mul (as ff270582001209259033203125 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w278) (ff.mul (as ff5713220386505126953125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w295) (ff.mul (as ff120632144927978515625 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w317) (ff.mul (as ff2547094879150390625 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w343) (ff.mul (as ff53780792236328125 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w374) (ff.mul (as ff1135557861328125 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w409) (ff.mul (as ff23976806640625 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w449) (ff.mul (as ff506259765625 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w493) (ff.mul (as ff10689453125 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w542) (ff.mul (as ff225703125 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w595) (ff.mul (as ff4765625 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w653) (ff.mul (as ff100625 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w715) (ff.mul (as ff2125 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w782) (ff.mul (as ff45 FF) w805) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w853) (ff.mul (as ff1 FF) w878) (ff.mul (as ff1 FF) w903) (as ff-6669188957374521284936151818809444791208576443694279058442693448602786656941 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w186 w186) (ff.mul (as ff-1 FF) w187) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w187 w187) (ff.mul (as ff-1 FF) w188) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w186 w188) (ff.mul (as ff-1 FF) w929) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w189) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w252) (ff.mul (as ff6069246254563331604003906250 FF) w253) (ff.mul (as ff7105997286498546600341796875 FF) w254) (ff.mul (as ff606924625456333160400390625 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w259) (ff.mul (as ff12814947512149810791015625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w269) (ff.mul (as ff270582001209259033203125 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w283) (ff.mul (as ff5713220386505126953125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w302) (ff.mul (as ff120632144927978515625 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w325) (ff.mul (as ff2547094879150390625 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w353) (ff.mul (as ff53780792236328125 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w385) (ff.mul (as ff1135557861328125 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w422) (ff.mul (as ff23976806640625 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w463) (ff.mul (as ff506259765625 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w509) (ff.mul (as ff10689453125 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w559) (ff.mul (as ff225703125 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w614) (ff.mul (as ff4765625 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w673) (ff.mul (as ff100625 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w737) (ff.mul (as ff2125 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w805) (ff.mul (as ff45 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w853) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w878) (ff.mul (as ff1 FF) w903) (ff.mul (as ff1 FF) w929) (as ff881679665678132972106931291023348167890022611850562267871389203532691753422 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w189 w189) (ff.mul (as ff-1 FF) w190) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w190 w190) (ff.mul (as ff-1 FF) w191) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w189 w191) (ff.mul (as ff-1 FF) w955) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w192) (ff.mul (as ff10944121435919637611123202872628637544274182200215961918339371992656190380621 FF) w252) (ff.mul (as ff21958739235103130340576171875 FF) w253) (ff.mul (as ff25709739706516265869140625000 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w255) (ff.mul (as ff606924625456333160400390625 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w262) (ff.mul (as ff12814947512149810791015625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w273) (ff.mul (as ff270582001209259033203125 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w289) (ff.mul (as ff5713220386505126953125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w309) (ff.mul (as ff120632144927978515625 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w334) (ff.mul (as ff2547094879150390625 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w363) (ff.mul (as ff53780792236328125 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w397) (ff.mul (as ff1135557861328125 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w435) (ff.mul (as ff23976806640625 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w478) (ff.mul (as ff506259765625 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w525) (ff.mul (as ff10689453125 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w577) (ff.mul (as ff225703125 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w633) (ff.mul (as ff4765625 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w694) (ff.mul (as ff100625 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w759) (ff.mul (as ff2125 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w805) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w829) (ff.mul (as ff45 FF) w853) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w878) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w903) (ff.mul (as ff1 FF) w929) (ff.mul (as ff1 FF) w955) (as ff5006067481688857073852527145736822635357747460125905556158034280392250104971 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w192 w192) (ff.mul (as ff-1 FF) w193) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w193 w193) (ff.mul (as ff-1 FF) w194) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w192 w194) (ff.mul (as ff-1 FF) w982) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w195) (ff.mul (as ff28744362833797931671142578125 FF) w252) (ff.mul (as ff79447464902698993682861328125 FF) w253) (ff.mul (as ff93018712100088596343994140625 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200215961918339371992656190380621 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w257) (ff.mul (as ff606924625456333160400390625 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w265) (ff.mul (as ff12814947512149810791015625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w278) (ff.mul (as ff270582001209259033203125 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w295) (ff.mul (as ff5713220386505126953125 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w317) (ff.mul (as ff120632144927978515625 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w343) (ff.mul (as ff2547094879150390625 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w374) (ff.mul (as ff53780792236328125 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w409) (ff.mul (as ff1135557861328125 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w449) (ff.mul (as ff23976806640625 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w493) (ff.mul (as ff506259765625 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w542) (ff.mul (as ff10689453125 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w595) (ff.mul (as ff225703125 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w653) (ff.mul (as ff4765625 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w715) (ff.mul (as ff100625 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w782) (ff.mul (as ff2125 FF) w805) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w853) (ff.mul (as ff45 FF) w878) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w903) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w929) (ff.mul (as ff1 FF) w955) (ff.mul (as ff1 FF) w982) (as ff-9122910550995242968237091244925174041432609504412085610062389140210397635026 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w195 w195) (ff.mul (as ff-1 FF) w196) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w196 w196) (ff.mul (as ff-1 FF) w197) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w195 w197) (ff.mul (as ff-1 FF) w1009) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w198) (ff.mul (as ff10944121435919637611123202872628637544274182200312015253566742254802186474371 FF) w252) (ff.mul (as ff287443628337979316711425781250 FF) w253) (ff.mul (as ff336544861967861652374267578125 FF) w254) (ff.mul (as ff28744362833797931671142578125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200215961918339371992656190380621 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w259) (ff.mul (as ff606924625456333160400390625 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w269) (ff.mul (as ff12814947512149810791015625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w283) (ff.mul (as ff270582001209259033203125 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w302) (ff.mul (as ff5713220386505126953125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w325) (ff.mul (as ff120632144927978515625 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w353) (ff.mul (as ff2547094879150390625 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w385) (ff.mul (as ff53780792236328125 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w422) (ff.mul (as ff1135557861328125 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w463) (ff.mul (as ff23976806640625 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w509) (ff.mul (as ff506259765625 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w559) (ff.mul (as ff10689453125 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w614) (ff.mul (as ff225703125 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w673) (ff.mul (as ff4765625 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w737) (ff.mul (as ff100625 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w805) (ff.mul (as ff2125 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w853) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w878) (ff.mul (as ff45 FF) w903) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w929) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w955) (ff.mul (as ff1 FF) w982) (ff.mul (as ff1 FF) w1009) (as ff-8980052656765733130622668186873967532842862748501411261344012703377997642435 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w198 w198) (ff.mul (as ff-1 FF) w199) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w199 w199) (ff.mul (as ff-1 FF) w200) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w198 w200) (ff.mul (as ff-1 FF) w1037) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w201) (ff.mul (as ff10944121435919637611123202872628637544274182200584285766268313242503602489996 FF) w252) (ff.mul (as ff1039980817176401615142822265625 FF) w253) (ff.mul (as ff1217630749338865280151367187500 FF) w254) (ff.mul (as ff10944121435919637611123202872628637544274182200312015253566742254802186474371 FF) w255) (ff.mul (as ff28744362833797931671142578125 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200215961918339371992656190380621 FF) w259) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w262) (ff.mul (as ff606924625456333160400390625 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w273) (ff.mul (as ff12814947512149810791015625 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w289) (ff.mul (as ff270582001209259033203125 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w302) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w309) (ff.mul (as ff5713220386505126953125 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w334) (ff.mul (as ff120632144927978515625 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w363) (ff.mul (as ff2547094879150390625 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w385) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w397) (ff.mul (as ff53780792236328125 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w435) (ff.mul (as ff1135557861328125 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w478) (ff.mul (as ff23976806640625 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w509) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w525) (ff.mul (as ff506259765625 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w577) (ff.mul (as ff10689453125 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w633) (ff.mul (as ff225703125 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w673) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w694) (ff.mul (as ff4765625 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w759) (ff.mul (as ff100625 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w805) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w829) (ff.mul (as ff2125 FF) w853) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w878) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w903) (ff.mul (as ff45 FF) w929) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w955) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w982) (ff.mul (as ff1 FF) w1009) (ff.mul (as ff1 FF) w1037) (as ff1446042792715825508366007519346636771782990303010685652946852324744810237839 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w201 w201) (ff.mul (as ff-1 FF) w202) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w202 w202) (ff.mul (as ff-1 FF) w203) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w201 w203) (ff.mul (as ff-1 FF) w1065) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1361352563507854938507080078125 FF) w252) (ff.mul (as ff3762685944192111492156982421875 FF) w253) (ff.mul (as ff4405429436855018138885498046875 FF) w254) (ff.mul (as ff-1 FF) w1066) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200584285766268313242503602489996 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200312015253566742254802186474371 FF) w257) (ff.mul (as ff28744362833797931671142578125 FF) w259) (ff.mul (as ff-1 FF) w1067) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w903) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w929) (ff.mul (as ff45 FF) w955) (ff.mul (as ff-1 FF) w1083) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w982) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w1009) (ff.mul (as ff1 FF) w1037) (ff.mul (as ff-1 FF) w1084) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200215961918339371992656190380621 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w265) (ff.mul (as ff606924625456333160400390625 FF) w269) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w278) (ff.mul (as ff12814947512149810791015625 FF) w283) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w295) (ff.mul (as ff270582001209259033203125 FF) w302) (ff.mul (as ff-1 FF) w1926) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w317) (ff.mul (as ff5713220386505126953125 FF) w325) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w343) (ff.mul (as ff120632144927978515625 FF) w353) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w374) (ff.mul (as ff2547094879150390625 FF) w385) (ff.mul (as ff-1 FF) w1927) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w409) (ff.mul (as ff53780792236328125 FF) w422) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w449) (ff.mul (as ff1135557861328125 FF) w463) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w493) (ff.mul (as ff23976806640625 FF) w509) (ff.mul (as ff-1 FF) w1928) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w542) (ff.mul (as ff506259765625 FF) w559) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w595) (ff.mul (as ff10689453125 FF) w614) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w653) (ff.mul (as ff225703125 FF) w673) (ff.mul (as ff-1 FF) w1929) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w715) (ff.mul (as ff4765625 FF) w737) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w782) (ff.mul (as ff100625 FF) w805) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w853) (ff.mul (as ff2125 FF) w878) (ff.mul (as ff-1 FF) w1930) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w204) (ff.mul (as ff1 FF) w1065) (ff.mul (as ff1 FF) w1066) (ff.mul (as ff1 FF) w1067) (ff.mul (as ff1 FF) w1083) (ff.mul (as ff1 FF) w1084) (ff.mul (as ff1 FF) w1926) (ff.mul (as ff1 FF) w1927) (ff.mul (as ff1 FF) w1928) (ff.mul (as ff1 FF) w1929) (ff.mul (as ff1 FF) w1930) (as ff-4473379049804629923819144888786771240230367922525515605296391420360612862776 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w204 w204) (ff.mul (as ff-1 FF) w205) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w205 w205) (ff.mul (as ff-1 FF) w206) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w204 w206) (ff.mul (as ff-1 FF) w1094) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w207) (ff.mul (as ff10944121435919637611123202872628637544274182205133437017292321039744813427496 FF) w252) (ff.mul (as ff13613525635078549385070800781250 FF) w253) (ff.mul (as ff15938993437580764293670654296875 FF) w254) (ff.mul (as ff1361352563507854938507080078125 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182200584285766268313242503602489996 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200312015253566742254802186474371 FF) w259) (ff.mul (as ff28744362833797931671142578125 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200215961918339371992656190380621 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200210213045772612406321961864996 FF) w269) (ff.mul (as ff606924625456333160400390625 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208184921689856363841493114996 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208063536764765097209413036871 FF) w283) (ff.mul (as ff12814947512149810791015625 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208020713813481642314393505621 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208018150823979212352235302496 FF) w302) (ff.mul (as ff270582001209259033203125 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017246636127878734071239996 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017192519727636882264599371 FF) w325) (ff.mul (as ff5713220386505126953125 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017173428197371074159130621 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172285553293773133739996 FF) w353) (ff.mul (as ff120632144927978515625 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171882443998118836864996 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171858317569133241161871 FF) w385) (ff.mul (as ff2547094879150390625 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849806092997987255621 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849296674022157177496 FF) w422) (ff.mul (as ff53780792236328125 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849116957933289989996 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849106201774842724371 FF) w463) (ff.mul (as ff1135557861328125 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102407148377880621 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102180036805614996 FF) w509) (ff.mul (as ff23976806640625 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102099914930614996 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102095119569286871 FF) w559) (ff.mul (as ff506259765625 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093427831005621 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093326579052496 FF) w614) (ff.mul (as ff10689453125 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093290858739996 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288720849371 FF) w673) (ff.mul (as ff225703125 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287966630621 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287921489996 FF) w737) (ff.mul (as ff4765625 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905564996 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904611871 FF) w805) (ff.mul (as ff100625 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904275621 FF) w853) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904255496 FF) w878) (ff.mul (as ff2125 FF) w903) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248396 FF) w929) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247971 FF) w955) (ff.mul (as ff45 FF) w982) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247821 FF) w1009) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247812 FF) w1037) (ff.mul (as ff1 FF) w1065) (ff.mul (as ff1 FF) w1094) (as ff-9765216535984759637313513584108715186521045115871182003791526743905646904625 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w207 w207) (ff.mul (as ff-1 FF) w208) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w208 w208) (ff.mul (as ff-1 FF) w209) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w210) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247810 FF) w1065) (ff.mul (as ff5 FF) w1066) (ff.mul (as ff5 FF) w1067) (ff.mul (as ff5 FF) w1083) (ff.mul (as ff5 FF) w1084) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1094) (ff.mul (as ff5 FF) w1926) (ff.mul (as ff5 FF) w1927) (ff.mul (as ff5 FF) w1928) (ff.mul (as ff5 FF) w1929) (ff.mul (as ff5 FF) w1930) (as ff11747143856113197599032240626240804787576886917202313931914972592787570603429 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w210 w210) (ff.mul (as ff-1 FF) w211) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w211 w211) (ff.mul (as ff-1 FF) w212) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w213) (ff.mul (as ff10944121435919637611123202872628637544274182211221590763986647440501649364996 FF) w252) (ff.mul (as ff30440768733471632003784179687500 FF) w253) (ff.mul (as ff35640672819353640079498291015625 FF) w254) (ff.mul (as ff3044076873347163200378417968750 FF) w255) (ff.mul (as ff10944121435919637611123202872628637544274182201049379326768756224223573193121 FF) w257) (ff.mul (as ff10944121435919637611123202872628637544274182200440563952099323584147889599371 FF) w259) (ff.mul (as ff64274349266290664672851562500 FF) w262) (ff.mul (as ff10944121435919637611123202872628637544274182200225782165065348459788758739996 FF) w265) (ff.mul (as ff10944121435919637611123202872628637544274182200212927295212090326854188427496 FF) w269) (ff.mul (as ff1357124719738960266113281250 FF) w273) (ff.mul (as ff10944121435919637611123202872628637544274182200208392271896243406840760693121 FF) w278) (ff.mul (as ff10944121435919637611123202872628637544274182200208120846952295614787538036871 FF) w283) (ff.mul (as ff28655093765258789062500000 FF) w289) (ff.mul (as ff10944121435919637611123202872628637544274182200208025091922228647777039989996 FF) w295) (ff.mul (as ff10944121435919637611123202872628637544274182200208019360903475596019227489996 FF) w302) (ff.mul (as ff605039748191833496093750 FF) w309) (ff.mul (as ff10944121435919637611123202872628637544274182200208017339077975584575135693121 FF) w317) (ff.mul (as ff10944121435919637611123202872628637544274182200208017218070025946208436474371 FF) w325) (ff.mul (as ff12775149154663085937500 FF) w334) (ff.mul (as ff10944121435919637611123202872628637544274182200208017175380066477366883739996 FF) w343) (ff.mul (as ff10944121435919637611123202872628637544274182200208017172825036646434266552496 FF) w353) (ff.mul (as ff269741676330566406250 FF) w363) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171923656858989198193121 FF) w374) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171869708523723084911871 FF) w385) (ff.mul (as ff5695477294921875000 FF) w397) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171850676284495789989996 FF) w409) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849537189036805614996 FF) w422) (ff.mul (as ff120257507324218750 FF) w435) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849135331645448193121 FF) w449) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849111280143983349371 FF) w463) (ff.mul (as ff2539184570312500 FF) w478) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102795101258739996 FF) w493) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102287264344677496 FF) w509) (ff.mul (as ff53613769531250 FF) w525) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102108106385693121 FF) w542) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102097383631786871 FF) w559) (ff.mul (as ff1132031250000 FF) w577) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093600789989996 FF) w595) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093374383739996 FF) w614) (ff.mul (as ff23902343750 FF) w633) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093294510693121 FF) w653) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093289730224371 FF) w673) (ff.mul (as ff504687500 FF) w694) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093288043739996 FF) w715) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287942802496 FF) w737) (ff.mul (as ff10656250 FF) w759) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287907193121 FF) w782) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287905061871 FF) w805) (ff.mul (as ff225000 FF) w829) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904309996 FF) w853) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904264996 FF) w878) (ff.mul (as ff4750 FF) w903) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904249121 FF) w929) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904248171 FF) w955) (ff.mul (as ff100 FF) w982) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247836 FF) w1009) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247816 FF) w1037) (ff.mul (as ff2 FF) w1065) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1094) (as ff-9199159542471305602349775506375784226217372715237170944558218087513840719726 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w213 w213) (ff.mul (as ff-1 FF) w214) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w214 w214) (ff.mul (as ff-1 FF) w215) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w207 w209) (ff.mul (as ff-1 FF) w1160) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w210 w212) (ff.mul (as ff-1 FF) w1161) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w213 w215) (ff.mul (as ff-1 FF) w1162) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w216) (ff.mul (as ff1 FF) w1160) (ff.mul (as ff1 FF) w1161) (ff.mul (as ff1 FF) w1162) (as ff9363616378570856727297258914956380343356030981401312041884116403700849212733 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w216 w216) (ff.mul (as ff-1 FF) w217) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w217 w217) (ff.mul (as ff-1 FF) w218) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w219) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1160) (ff.mul (as ff2 FF) w1161) (ff.mul (as ff1 FF) w1162) (as ff-8649951825404213872844578634263500773116041156548116720196683301400590911139 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w219 w219) (ff.mul (as ff-1 FF) w220) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w220 w220) (ff.mul (as ff-1 FF) w221) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w222) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1160) (ff.mul (as ff1 FF) w1161) (ff.mul (as ff2 FF) w1162) (as ff-8031236393166744863209190644136893120178128288640229124278496388159353812997 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w222 w222) (ff.mul (as ff-1 FF) w223) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w223 w223) (ff.mul (as ff-1 FF) w224) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w216 w218) (ff.mul (as ff-1 FF) w1163) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w219 w221) (ff.mul (as ff-1 FF) w1164) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w222 w224) (ff.mul (as ff-1 FF) w1165) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w225) (ff.mul (as ff1 FF) w1163) (ff.mul (as ff1 FF) w1164) (ff.mul (as ff1 FF) w1165) (as ff2022752961549084842139747691238383165524359342011064407942599644003308437489 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w225 w225) (ff.mul (as ff-1 FF) w226) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w226 w226) (ff.mul (as ff-1 FF) w227) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w228) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1163) (ff.mul (as ff2 FF) w1164) (ff.mul (as ff1 FF) w1165) (as ff11377043765620686524844863869245961003946340433252666374730228559486855986878 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w228 w228) (ff.mul (as ff-1 FF) w229) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w229 w229) (ff.mul (as ff-1 FF) w230) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w231) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1163) (ff.mul (as ff1 FF) w1164) (ff.mul (as ff2 FF) w1165) (as ff9107028336454933966239128359918274121166034584181733998485105905495346200934 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w231 w231) (ff.mul (as ff-1 FF) w232) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w232 w232) (ff.mul (as ff-1 FF) w233) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff2 FF) w225 w227) (ff.mul (as ff-1 FF) w1166) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w228 w230) (ff.mul (as ff-1 FF) w1167) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w231 w233) (ff.mul (as ff-1 FF) w1168) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w234) (ff.mul (as ff1 FF) w1166) (ff.mul (as ff1 FF) w1167) (ff.mul (as ff1 FF) w1168) (as ff900063247840342897532382686223939136593244983486268682637380837456165317070 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w234 w234) (ff.mul (as ff-1 FF) w235) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w235 w235) (ff.mul (as ff-1 FF) w236) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w237) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1166) (ff.mul (as ff2 FF) w1167) (ff.mul (as ff1 FF) w1168) (as ff11261302954518146885624063833699323298803404236535464228351677636819579513431 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w237 w237) (ff.mul (as ff-1 FF) w238) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w238 w238) (ff.mul (as ff-1 FF) w239) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w240) (ff.mul (as ff10944121435919637611123202872628637544274182200208017171849102093287904247809 FF) w1166) (ff.mul (as ff1 FF) w1167) (ff.mul (as ff2 FF) w1168) (as ff7126990412157463341897179572979760225771626877677162088926546182321369054630 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w240 w240) (ff.mul (as ff-1 FF) w241) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff1 FF) w241 w241) (ff.mul (as ff-1 FF) w242) (as ff0 FF)) (as ff0 FF))
)

(assert
    (= (ff.add (ff.mul (as ff-1 FF) w234 w236) (ff.mul (as ff-2 FF) w237 w239) (ff.mul (as ff-1 FF) w240 w242) (ff.mul (as ff1 FF) w2) (as ff0 FF)) (as ff0 FF))
)

