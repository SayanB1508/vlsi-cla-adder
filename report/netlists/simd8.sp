* simd8: SIMD-reconfigurable 8-bit adder = two M20 cla4 blocks + carry-gating cell
* flip-flops (the one dff cell, kf=1 ko=3) on all inputs and outputs, as in Part I
.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 mode clk qs0 qs1 qs2 qs3 qs4 qs5 qs6 qs7 qc4 qc8 vdd gnd
.param KF=1 KO=3 KC=3
* input flip-flops
XA0 a0 clk a_0 ab0 vdd gnd dff kf={KF} ko={KO}
XB0 b0 clk b_0 bb0 vdd gnd dff kf={KF} ko={KO}
XA1 a1 clk a_1 ab1 vdd gnd dff kf={KF} ko={KO}
XB1 b1 clk b_1 bb1 vdd gnd dff kf={KF} ko={KO}
XA2 a2 clk a_2 ab2 vdd gnd dff kf={KF} ko={KO}
XB2 b2 clk b_2 bb2 vdd gnd dff kf={KF} ko={KO}
XA3 a3 clk a_3 ab3 vdd gnd dff kf={KF} ko={KO}
XB3 b3 clk b_3 bb3 vdd gnd dff kf={KF} ko={KO}
XA4 a4 clk a_4 ab4 vdd gnd dff kf={KF} ko={KO}
XB4 b4 clk b_4 bb4 vdd gnd dff kf={KF} ko={KO}
XA5 a5 clk a_5 ab5 vdd gnd dff kf={KF} ko={KO}
XB5 b5 clk b_5 bb5 vdd gnd dff kf={KF} ko={KO}
XA6 a6 clk a_6 ab6 vdd gnd dff kf={KF} ko={KO}
XB6 b6 clk b_6 bb6 vdd gnd dff kf={KF} ko={KO}
XA7 a7 clk a_7 ab7 vdd gnd dff kf={KF} ko={KO}
XB7 b7 clk b_7 bb7 vdd gnd dff kf={KF} ko={KO}
XRC c0 clk c_0 cb0 vdd gnd dff kf={KF} ko={KO}
XRM mode clk m_q mb vdd gnd dff kf={KF} ko={KO}   $ mb = simd_mode'
* CLA0 (bits 3..0) and CLA1 (bits 7..4)
XCLA0 a_0 a_1 a_2 a_3 ab0 ab1 ab2 ab3 b_0 b_1 b_2 b_3 bb0 bb1 bb2 bb3 c_0 cb0 s0 s1 s2 s3 c4 vdd gnd cla4
* carry-gating cell: CLA1 carry in = c4 . simd_mode'
XCG c4 mb ci4 cib4 vdd gnd cgate k={KC}
XCLA1 a_4 a_5 a_6 a_7 ab4 ab5 ab6 ab7 b_4 b_5 b_6 b_7 bb4 bb5 bb6 bb7 ci4 cib4 s4 s5 s6 s7 c8 vdd gnd cla4
* output flip-flops
XQs0 s0 clk qs0 qsb0 vdd gnd dff kf={KF} ko={KO}
XQs1 s1 clk qs1 qsb1 vdd gnd dff kf={KF} ko={KO}
XQs2 s2 clk qs2 qsb2 vdd gnd dff kf={KF} ko={KO}
XQs3 s3 clk qs3 qsb3 vdd gnd dff kf={KF} ko={KO}
XQs4 s4 clk qs4 qsb4 vdd gnd dff kf={KF} ko={KO}
XQs5 s5 clk qs5 qsb5 vdd gnd dff kf={KF} ko={KO}
XQs6 s6 clk qs6 qsb6 vdd gnd dff kf={KF} ko={KO}
XQs7 s7 clk qs7 qsb7 vdd gnd dff kf={KF} ko={KO}
XQc4 c4 clk qc4 qcb4 vdd gnd dff kf={KF} ko={KO}
XQc8 c8 clk qc8 qcb8 vdd gnd dff kf={KF} ko={KO}
.ends simd8
