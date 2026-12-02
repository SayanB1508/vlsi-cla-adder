* Part II Q3 / Q4a: worst carry vector A = 0xFF, B = 0x00, Cin0 0->1 (before the 5 ns edge) and 1->0 (before the 9 ns edge)
* three adders in one run, same inputs: SIMD in 8-bit mode (mode=0), SIMD in dual 4-bit mode (mode=1), baseline 8-bit
* delays are measured from Cin0 at the CLA input (c_0, after the input flip-flop) to the outputs (50 % points)
.include "../tech/TSMC_180nm.txt"
.include "../magic/simd8/simd8_ext.sp"
.include "../magic/base8/base8_ext.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 980p 2n)
VA0 a0 0 DC 1.8
VB0 b0 0 DC 0
VA1 a1 0 DC 1.8
VB1 b1 0 DC 0
VA2 a2 0 DC 1.8
VB2 b2 0 DC 0
VA3 a3 0 DC 1.8
VB3 b3 0 DC 0
VA4 a4 0 DC 1.8
VB4 b4 0 DC 0
VA5 a5 0 DC 1.8
VB5 b5 0 DC 0
VA6 a6 0 DC 1.8
VB6 b6 0 DC 0
VA7 a7 0 DC 1.8
VB7 b7 0 DC 0
VC0 c0 0 PWL(0 0 4.5n 0 4.52n 1.8 8.5n 1.8 8.52n 0)
VM0 m0 0 DC 0
VM1 m1 0 DC 1.8
XS0 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 m0 clk p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 vdd 0 simd8
XS1 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 m1 clk r0 r1 r2 r3 r4 r5 r6 r7 r8 r9 vdd 0 simd8
XB  a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 clk t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 vdd 0 base8
.control
  tran 2p 12.5n
  set curplottitle="Sayan-2025102070-II.3-cin-to-s7-POSTLAYOUT"
  plot v(xs0.xm.c_0)+8 v(xs0.xm.s7)+6 v(xb.xm.s7)+4 v(xs1.xm.s7)+2 v(xs0.xm.c8)
  echo "                      c0 0->1 (s7 falls, c8 rises)     c0 1->0 (s7 rises, c8 falls)"
  foreach d xs0 xb
    meas tran u7 trig v({$d}.xm.c_0) val=0.9 rise=1 td=5n targ v({$d}.xm.s7) val=0.9 fall=1 td=5n
    meas tran u8 trig v({$d}.xm.c_0) val=0.9 rise=1 td=5n targ v({$d}.xm.c8) val=0.9 rise=1 td=5n
    meas tran d7 trig v({$d}.xm.c_0) val=0.9 fall=1 td=9n targ v({$d}.xm.s7) val=0.9 rise=1 td=9n
    meas tran d8 trig v({$d}.xm.c_0) val=0.9 fall=1 td=9n targ v({$d}.xm.c8) val=0.9 fall=1 td=9n
    echo "RESULT $d s7 $&u7 c8 $&u8 s7 $&d7 c8 $&d8"
  end
  meas tran m1u3 trig v(xs1.xm.c_0) val=0.9 rise=1 td=5n targ v(xs1.xm.s3) val=0.9 fall=1 td=5n
  meas tran m1d3 trig v(xs1.xm.c_0) val=0.9 fall=1 td=9n targ v(xs1.xm.s3) val=0.9 rise=1 td=9n
  meas tran m1u4 trig v(xs1.xm.c_0) val=0.9 rise=1 td=5n targ v(xs1.xm.c4) val=0.9 rise=1 td=5n
  meas tran m1s7 min v(xs1.xm.s7) from=5n to=12n
  echo "RESULT mode1 s3 $&m1u3 $&m1d3 c4 $&m1u4 s7_min_after_cin_toggles $&m1s7"
.endc
.end
