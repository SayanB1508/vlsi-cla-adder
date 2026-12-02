* Part I Q5: every cell, schematic (gates.sp / tspc.sp) vs post-layout (extracted from magic/cells/<cell>.mag)
* each output drives the 20/10 lambda load inverter. input edges 30 ps.
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
.include "cgate.sp"
.include "../magic/cells/extracted/dff_ext.sp"
.include "../magic/cells/extracted/nand2_k3_ext.sp"
.include "../magic/cells/extracted/nor2_k3_ext.sp"
.include "../magic/cells/extracted/aoi21_k3_ext.sp"
.include "../magic/cells/extracted/oai21_k3_ext.sp"
.include "../magic/cells/extracted/aoi22_k3_ext.sp"
.include "../magic/cells/extracted/cgate_ext.sp"
VDD vdd 0 DC 1.8
VIN  in  0 PULSE(0 1.8 0.5n 30p 30p 1n 2n)
VINB inb 0 PULSE(1.8 0 0.5n 30p 30p 1n 2n)
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
VD  d   0 PULSE(0 1.8 1.3n 20p 20p 980p 2n)
* nand2 (A=1, B switches)
XN1 vdd in yn1 vdd 0 nand2 k=3
XN2 vdd in yn2 vdd 0 nand2_k3_ext
* nor2 (A=0, B switches)
XR1 0 in yr1 vdd 0 nor2 k=3
XR2 0 in yr2 vdd 0 nor2_k3_ext
* aoi21 (A=0, B=1, C switches)
XA1 0 vdd in ya1 vdd 0 aoi21 k=3
XA2 0 vdd in ya2 vdd 0 aoi21_k3_ext
* oai21 (A=1, B switches, C=0)
XO1 vdd in 0 yo1 vdd 0 oai21 k=3
XO2 vdd in 0 yo2 vdd 0 oai21_k3_ext
* aoi22 as the sum gate: A=c, B=p=1, C=c', D=p'=0
XS1 in vdd inb 0 ys1 vdd 0 aoi22 k=3
XS2 in vdd inb 0 ys2 vdd 0 aoi22_k3_ext
* carry-gating cell (Part II), mb = 1: ci follows c, cib = c'
XG1 in vdd gi1 gb1 vdd 0 cgate k=3
XG2 in vdd gi2 gb2 vdd 0 cgate_ext
* d flip-flop
XF1 d clk q1 qb1 vdd 0 dff kf=1 ko=3
XF2 d clk q2 qb2 vdd 0 dff_ext
XL1 yn1 l1 vdd 0 invload
XL2 yn2 l2 vdd 0 invload
XL3 yr1 l3 vdd 0 invload
XL4 yr2 l4 vdd 0 invload
XL5 ya1 l5 vdd 0 invload
XL6 ya2 l6 vdd 0 invload
XL7 yo1 l7 vdd 0 invload
XL8 yo2 l8 vdd 0 invload
XL9 ys1 l9 vdd 0 invload
XL10 ys2 l10 vdd 0 invload
XL11 gi1 l11 vdd 0 invload
XL12 gi2 l12 vdd 0 invload
XL13 q1 l13 vdd 0 invload
XL14 q2 l14 vdd 0 invload
.control
  tran 1p 4n
  set curplottitle="Sayan-2025102070-I.5-cells-schematic-vs-postlayout"
  plot v(in)+8 v(yn1)+6 v(yn2)+6 v(ya1)+4 v(ya2)+4 v(ys1)+2 v(ys2)+2 v(gi1) v(gi2)
  echo "cell      tpHL_sch tpHL_post tpLH_sch tpLH_post   (ps)"
  foreach c n r a o s
    meas tran hl1 trig v(in) val=0.9 rise=1 targ v(y{$c}1) val=0.9 fall=1
    meas tran hl2 trig v(in) val=0.9 rise=1 targ v(y{$c}2) val=0.9 fall=1
    meas tran lh1 trig v(in) val=0.9 fall=1 targ v(y{$c}1) val=0.9 rise=1
    meas tran lh2 trig v(in) val=0.9 fall=1 targ v(y{$c}2) val=0.9 rise=1
    echo "$c $&hl1 $&hl2 $&lh1 $&lh2"
  end
  meas tran g_r1 trig v(in) val=0.9 rise=1 targ v(gi1) val=0.9 rise=1
  meas tran g_r2 trig v(in) val=0.9 rise=1 targ v(gi2) val=0.9 rise=1
  meas tran g_f1 trig v(in) val=0.9 fall=1 targ v(gi1) val=0.9 fall=1
  meas tran g_f2 trig v(in) val=0.9 fall=1 targ v(gi2) val=0.9 fall=1
  meas tran q_r1 trig v(clk) val=0.9 rise=2 targ v(q1) val=0.9 rise=1
  meas tran q_r2 trig v(clk) val=0.9 rise=2 targ v(q2) val=0.9 rise=1
  meas tran q_f1 trig v(clk) val=0.9 rise=3 targ v(q1) val=0.9 fall=1 td=2.9n
  meas tran q_f2 trig v(clk) val=0.9 rise=3 targ v(q2) val=0.9 fall=1 td=2.9n
.endc
.end
