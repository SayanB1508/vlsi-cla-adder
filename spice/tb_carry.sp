* carry/sum gates only, Q9 (A=1111 B=0000, c0 0->1)
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
VDD vdd 0 DC 1.8
* g=0 t=1
Vg  g  0 DC 0
Vgb gb 0 DC 1.8
Vt  t  0 DC 1.8
Vtb tb 0 DC 0
VC0  c_0 0 PULSE(0 1.8 200p 30p 30p 1n 2n)
VC0B cb0 0 PULSE(1.8 0 200p 30p 30p 1n 2n)
* L2
XC1N g  c_0 t  cb1  vdd 0 aoi21 k=3
XC1P gb cb0 tb c1   vdd 0 oai21 k=3
XG21N g  g  t  Gb21 vdd 0 aoi21 k=3
XG21P gb gb tb G21  vdd 0 oai21 k=3
XT21N t  t  Tb21 vdd 0 nand2 k=3
XT21P tb tb T21  vdd 0 nor2  k=3
XG32N g  g  t  Gb32 vdd 0 aoi21 k=3
XT32N t  t  Tb32 vdd 0 nand2 k=3
XP  g tb p  vdd 0 nor2  k=2
XQ  t gb pb vdd 0 nand2 k=2
* L3
XC2N g   c1  t    cb2 vdd 0 aoi21 k=3
XC2P gb  cb1 tb   c2  vdd 0 oai21 k=3
XC3N G21 c1  T21  cb3 vdd 0 aoi21 k=3
XC3P Gb21 cb1 Tb21 c3 vdd 0 oai21 k=3
XS0 c_0 p cb0 pb s0 vdd 0 aoi22 k=3
XS1 c1  p cb1 pb s1 vdd 0 aoi22 k=3
* L4
XC4 Gb32 cb2 Tb32 c4 vdd 0 oai21 k=3
XS2 c2 p cb2 pb s2 vdd 0 aoi22 k=3
XS3 c3 p cb3 pb s3 vdd 0 aoi22 k=3
XL0 s0 l0 vdd 0 invload
XL1 s1 l1 vdd 0 invload
XL2 s2 l2 vdd 0 invload
XL3 s3 l3 vdd 0 invload
XL4 c4 l4 vdd 0 invload
.control
  tran 1p 1.2n
  set curplottitle="Sayan-2025102070-I.3-carry-and-sum-block"
  plot v(c_0)+8 v(c1)+6 v(c3)+4 v(c4)+2 v(s3)
  meas tran d_c1 trig v(c_0) val=0.9 rise=1 targ v(c1) val=0.9 rise=1
  meas tran d_c2 trig v(c_0) val=0.9 rise=1 targ v(c2) val=0.9 rise=1
  meas tran d_c3 trig v(c_0) val=0.9 rise=1 targ v(c3) val=0.9 rise=1
  meas tran d_c4 trig v(c_0) val=0.9 rise=1 targ v(c4) val=0.9 rise=1
  meas tran d_s3 trig v(c_0) val=0.9 rise=1 targ v(s3) val=0.9 fall=1
  meas tran d_s0 trig v(c_0) val=0.9 rise=1 targ v(s0) val=0.9 fall=1
.endc
.end
