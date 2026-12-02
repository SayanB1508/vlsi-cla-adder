* cla4: the M20 4-bit carry look-ahead logic (levels 1-4 + the 20/10 lambda load inverters),
* the same gates as top4.sp without the flip-flops. inputs: flip-flop outputs (a, a', b, b', c0, c0')
.subckt cla4 a_0 a_1 a_2 a_3 ab0 ab1 ab2 ab3 b_0 b_1 b_2 b_3 bb0 bb1 bb2 bb3 c_0 cb0 s0 s1 s2 s3 c4 vdd gnd
.param K0=4 K1=3 KP=2 K2=3 K4=3 KS=3
* L1
XG0  ab0 bb0 g0  vdd gnd nor2  k={K0}
XGB0 a_0 b_0 gb0 vdd gnd nand2 k={K0}
XT0  ab0 bb0 t0  vdd gnd nand2 k={K0}
XTB0 a_0 b_0 tb0 vdd gnd nor2  k={K0}
XG1  ab1 bb1 g1  vdd gnd nor2  k={K0}
XGB1 a_1 b_1 gb1 vdd gnd nand2 k={K0}
XT1  ab1 bb1 t1  vdd gnd nand2 k={K0}
XTB1 a_1 b_1 tb1 vdd gnd nor2  k={K0}
XG2  ab2 bb2 g2  vdd gnd nor2  k={K0}
XGB2 a_2 b_2 gb2 vdd gnd nand2 k={K0}
XT2  ab2 bb2 t2  vdd gnd nand2 k={K0}
XTB2 a_2 b_2 tb2 vdd gnd nor2  k={K0}
XG3  ab3 bb3 g3  vdd gnd nor2  k={K0}
XGB3 a_3 b_3 gb3 vdd gnd nand2 k={K0}
XT3  ab3 bb3 t3  vdd gnd nand2 k={K0}
XTB3 a_3 b_3 tb3 vdd gnd nor2  k={K0}
* L2
XC1N g0  c_0 t0  cb1  vdd gnd aoi21 k={K1}
XC1P gb0 cb0 tb0 c1   vdd gnd oai21 k={K1}
XG21N g2  g1  t2  Gb21 vdd gnd aoi21 k={K1}
XG21P gb2 gb1 tb2 G21  vdd gnd oai21 k={K1}
XT21N t2  t1  Tb21 vdd gnd nand2 k={K1}
XT21P tb2 tb1 T21  vdd gnd nor2  k={K1}
XG32N g3  g2  t3  Gb32 vdd gnd aoi21 k={K1}
XT32N t3  t2  Tb32 vdd gnd nand2 k={K1}
XP0 g0 tb0 p0  vdd gnd nor2  k={KP}
XQ0 t0 gb0 pb0 vdd gnd nand2 k={KP}
XP1 g1 tb1 p1  vdd gnd nor2  k={KP}
XQ1 t1 gb1 pb1 vdd gnd nand2 k={KP}
XP2 g2 tb2 p2  vdd gnd nor2  k={KP}
XQ2 t2 gb2 pb2 vdd gnd nand2 k={KP}
XP3 g3 tb3 p3  vdd gnd nor2  k={KP}
XQ3 t3 gb3 pb3 vdd gnd nand2 k={KP}
* L3
XC2N g1   c1  t1   cb2 vdd gnd aoi21 k={K2}
XC2P gb1  cb1 tb1  c2  vdd gnd oai21 k={K2}
XC3N G21  c1  T21  cb3 vdd gnd aoi21 k={K2}
XC3P Gb21 cb1 Tb21 c3  vdd gnd oai21 k={K2}
XS0 c_0 p0 cb0 pb0 s0 vdd gnd aoi22 k={KS}
XS1 c1  p1 cb1 pb1 s1 vdd gnd aoi22 k={KS}
* L4
XC4 Gb32 cb2 Tb32 c4 vdd gnd oai21 k={K4}
XS2 c2 p2 cb2 pb2 s2 vdd gnd aoi22 k={KS}
XS3 c3 p3 cb3 pb3 s3 vdd gnd aoi22 k={KS}
XL0 s0 l0 vdd gnd invload
XL1 s1 l1 vdd gnd invload
XL2 s2 l2 vdd gnd invload
XL3 s3 l3 vdd gnd invload
XL4 c4 l4 vdd gnd invload
.ends cla4
