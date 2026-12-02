* Part II Q3: worst-case delay in dual 4-bit mode (SIMD_MODE = 1), post-layout netlist
* lower adder (CLA0): A = 1111, B = 0000, Cin0 toggles  -> carry chain c0 -> c4, s3 (same as Part I Q9)
* upper adder (CLA1): its carry in is forced to 0, so its worst path starts at b4:
*   A[7:4] = 1111, B[7:4] = 0000 -> 0001 (b4 0->1) and back: carry chain b4 -> c5 .. c8, s7
* Cin0 and b4 change before different clock edges so the two halves are measured separately.
* Delays are measured from the flip-flop outputs (c_0, b_4) to the CLA outputs (50 % points).
.include "../tech/TSMC_180nm.txt"
.include "../magic/simd8/simd8_ext.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 980p 2n)
VA0 a0 0 DC 1.8
VA1 a1 0 DC 1.8
VA2 a2 0 DC 1.8
VA3 a3 0 DC 1.8
VA4 a4 0 DC 1.8
VA5 a5 0 DC 1.8
VA6 a6 0 DC 1.8
VA7 a7 0 DC 1.8
VB0 b0 0 DC 0
VB1 b1 0 DC 0
VB2 b2 0 DC 0
VB3 b3 0 DC 0
VB4 b4 0 PWL(0 0 8.5n 0 8.52n 1.8 12.5n 1.8 12.52n 0)
VB5 b5 0 DC 0
VB6 b6 0 DC 0
VB7 b7 0 DC 0
VC0 c0 0 PWL(0 0 2.5n 0 2.52n 1.8 4.5n 1.8 4.52n 0)
VM mode 0 DC 1.8
XS a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 mode clk qs0 qs1 qs2 qs3 qs4 qs5 qs6 qs7 qc4 qc8 vdd 0 simd8
.control
  tran 2p 16.5n
  set curplottitle="Sayan-2025102070-II.3-mode1-POSTLAYOUT"
  plot v(xs.xm.c_0)+10 v(xs.xm.s3)+8 v(xs.xm.c4)+6 v(xs.xm.b_4)+4 v(xs.xm.s7)+2 v(xs.xm.c8)
  meas tran l_s3f trig v(xs.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xs.xm.s3) val=0.9 fall=1 td=3n
  meas tran l_c4r trig v(xs.xm.c_0) val=0.9 rise=1 td=2.9n targ v(xs.xm.c4) val=0.9 rise=1 td=3n
  meas tran l_s3r trig v(xs.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xs.xm.s3) val=0.9 rise=1 td=5n
  meas tran l_c4f trig v(xs.xm.c_0) val=0.9 fall=1 td=4.9n targ v(xs.xm.c4) val=0.9 fall=1 td=5n
  meas tran u_s7f trig v(xs.xm.b_4) val=0.9 rise=1 td=8.9n targ v(xs.xm.s7) val=0.9 fall=1 td=9n
  meas tran u_c8r trig v(xs.xm.b_4) val=0.9 rise=1 td=8.9n targ v(xs.xm.c8) val=0.9 rise=1 td=9n
  meas tran u_s7r trig v(xs.xm.b_4) val=0.9 fall=1 td=12.9n targ v(xs.xm.s7) val=0.9 rise=1 td=13n
  meas tran u_c8f trig v(xs.xm.b_4) val=0.9 fall=1 td=12.9n targ v(xs.xm.c8) val=0.9 fall=1 td=13n
  echo "RESULT lower c0->s3 fall $&l_s3f rise $&l_s3r  c0->c4 rise $&l_c4r fall $&l_c4f"
  echo "RESULT upper b4->s7 fall $&u_s7f rise $&u_s7r  b4->c8 rise $&u_c8r fall $&u_c8f"
.endc
.end
