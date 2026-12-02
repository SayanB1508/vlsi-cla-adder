* M20 - 4 bit registered cla
* one dff cell (kf=1, ko=3) on all 9 inputs and 5 outputs (q, qb): drawn once in magic, placed 14 times
* L1 g,t  L2 c1,G21,T21,G32,T32,p  L3 c2,c3,s0,s1  L4 c4,s2,s3
* both polarities (aoi/oai pairs), no inverters
.subckt top4 a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd gnd
.param KF=1 KO=3 K0=4 K1=3 KP=2 K2=3 K4=3 KS=3
* input ffs (same cell as the output ffs)
XA0 a0 clk a_0 ab0 vdd gnd dff kf={KF} ko={KO}
XB0 b0 clk b_0 bb0 vdd gnd dff kf={KF} ko={KO}
XA1 a1 clk a_1 ab1 vdd gnd dff kf={KF} ko={KO}
XB1 b1 clk b_1 bb1 vdd gnd dff kf={KF} ko={KO}
XA2 a2 clk a_2 ab2 vdd gnd dff kf={KF} ko={KO}
XB2 b2 clk b_2 bb2 vdd gnd dff kf={KF} ko={KO}
XA3 a3 clk a_3 ab3 vdd gnd dff kf={KF} ko={KO}
XB3 b3 clk b_3 bb3 vdd gnd dff kf={KF} ko={KO}
XRC c0 clk c_0 cb0 vdd gnd dff kf={KF} ko={KO}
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
* output ffs (same cell)
XQs0 s0 clk qs0 qsb0 vdd gnd dff kf={KF} ko={KO}
XQs1 s1 clk qs1 qsb1 vdd gnd dff kf={KF} ko={KO}
XQs2 s2 clk qs2 qsb2 vdd gnd dff kf={KF} ko={KO}
XQs3 s3 clk qs3 qsb3 vdd gnd dff kf={KF} ko={KO}
XQc4 c4 clk qc4 qcb4 vdd gnd dff kf={KF} ko={KO}
.ends top4
