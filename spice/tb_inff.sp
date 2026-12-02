* input ffs for a,b (the one dff cell, kf=1 ko=3) + L1 gates
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
* ab = 00 01 11 10 00
VA a 0 PWL(0 0 2.5n 0 2.52n 1.8 4.5n 1.8 4.52n 1.8 5.5n 1.8 5.52n 0)
VB b 0 PWL(0 0 1.5n 0 1.52n 1.8 3.5n 1.8 3.52n 0)
XFA a clk aq ab vdd 0 dff kf=1 ko=3
XFB b clk bq bb vdd 0 dff kf=1 ko=3
XG  ab bb g  vdd 0 nor2  k=4
XGB aq bq gb vdd 0 nand2 k=4
XT  ab bb t  vdd 0 nand2 k=4
XTB aq bq tb vdd 0 nor2  k=4
* load ~ two k=3 gates
XL1 g  l1 vdd 0 inv k=6
XL2 gb l2 vdd 0 inv k=6
XL3 t  l3 vdd 0 inv k=6
XL4 tb l4 vdd 0 inv k=6
.control
  tran 1p 6.4n
  set curplottitle="Sayan-2025102070-I.3-input-ff-and-level1"
  plot v(clk)+12 v(a)+10 v(b)+8 v(ab)+6 v(g)+4 v(t)+2 v(tb)
  meas tran tcq_ab trig v(clk) val=0.9 rise=3 targ v(ab) val=0.9 fall=1 td=2.9n
  meas tran clk_g trig v(clk) val=0.9 rise=3 targ v(g) val=0.9 rise=1 td=2.9n
  meas tran clk_t trig v(clk) val=0.9 rise=2 targ v(t) val=0.9 rise=1 td=1.9n
.endc
.end
