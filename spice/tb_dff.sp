* dff with 20/10 lambda load
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
VD  d   0 PULSE(0 1.8 1.3n 20p 20p 980p 2n)
XFF d clk q qb vdd 0 dff kf=1 ko=3
XL  q l vdd 0 invload
.control
  tran 1p 6n
  set curplottitle="Sayan-2025102070-I.3-dff-function"
  plot v(clk)+4 v(d)+2 v(q)
  meas tran tcq_rise trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 rise=1
  meas tran tcq_fall trig v(clk) val=0.9 rise=3 targ v(q) val=0.9 fall=1 td=2.9n
.endc
.end
