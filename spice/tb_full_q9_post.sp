* post layout (netlist extracted from the hierarchical layout: dff cell x 14; nodes are xdut.xm.<net>)
* full adder, Q9
* A=1111 B=0000, c0 0->1 before the 3 ns edge, then 1->0 before the 5 ns edge, 1 GHz clock
* tpd,max = slowest of s0..s3, c4 over both directions (here: s3 rising when c0 falls)
.include "../tech/TSMC_180nm.txt"

.include "../magic/full/top4_ext.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
VA0 a0 0 DC 1.8
VA1 a1 0 DC 1.8
VA2 a2 0 DC 1.8
VA3 a3 0 DC 1.8
VB0 b0 0 DC 0
VB1 b1 0 DC 0
VB2 b2 0 DC 0
VB3 b3 0 DC 0
* c0 goes high at 2.5 ns, low at 4.5 ns
VC0 c0 0 PWL(0 0 2.5n 0 2.52n 1.8 4.5n 1.8 4.52n 0)
XDUT a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 top4
.control
  tran 1p 6.5n
  set curplottitle="Sayan-2025102070-I.9-critical-path-POSTLAYOUT"
  plot v(clk)+12 v(xdut.xm.c_0)+10 v(xdut.xm.c4)+8 v(xdut.xm.s3)+6 v(xdut.xm.s0)+4 v(qc4)+2 v(qs3)
  meas tran up_s0 trig v(xdut.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xdut.xm.s0) val=0.9 fall=1 td=2.9n
  meas tran up_s1 trig v(xdut.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xdut.xm.s1) val=0.9 fall=1 td=2.9n
  meas tran up_s2 trig v(xdut.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xdut.xm.s2) val=0.9 fall=1 td=2.9n
  meas tran up_s3 trig v(xdut.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xdut.xm.s3) val=0.9 fall=1 td=2.9n
  meas tran up_c4 trig v(xdut.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xdut.xm.c4) val=0.9 rise=1 td=2.9n
  meas tran dn_s0 trig v(xdut.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xdut.xm.s0) val=0.9 rise=1 td=4.9n
  meas tran dn_s1 trig v(xdut.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xdut.xm.s1) val=0.9 rise=1 td=4.9n
  meas tran dn_s2 trig v(xdut.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xdut.xm.s2) val=0.9 rise=1 td=4.9n
  meas tran dn_s3 trig v(xdut.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xdut.xm.s3) val=0.9 rise=1 td=4.9n
  meas tran dn_c4 trig v(xdut.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xdut.xm.c4) val=0.9 fall=1 td=4.9n
  meas tran clk_c4 trig v(clk) val=0.9 rise=3 targ v(xdut.xm.c4) val=0.9 rise=1
  echo "up_* = c0 0->1 (sums fall, c4 rises), dn_* = c0 1->0 (sums rise, c4 falls)"
.endc
.end
