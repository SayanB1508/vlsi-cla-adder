* carry-gating cell (Part II): cin_hi = c4 . simd_mode'   (both polarities for the dual-rail CLA)
*   cib = nand2(c4, mb) = (c4 . mb)'      ci = inv(cib) = c4 . mb      mb = simd_mode' (q' of the mode flip-flop)
.subckt cgate c mb ci cib vdd gnd k=3
XN c   mb cib vdd gnd nand2 k={k}
XI cib ci  vdd gnd inv k={k}
.ends cgate

* baseline (no gating): ci = c4 directly, cib = inv(c4) (the dual-rail CLA needs c0' as well)
.subckt cbase c cib vdd gnd k=3
XI c cib vdd gnd inv k={k}
.ends cbase
