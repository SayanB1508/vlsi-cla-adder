* post-layout netlist extracted by Magic from simd8.mag (hierarchical: dff cell x 14, all parasitic C)
.global vdd gnd
.subckt dff D clk Q QB a_12_151# gnd a_75_18# vdd n_n1 n_n2
M1000 gnd clk a_39_54# gnd CMOSN w=3.24u l=0.18u
+ ad=6.561p pd=32.76u as=2.0412p ps=7.74u
M1001 Q QB vdd vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=8.748p ps=42.48u
M1002 a_12_151# D vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1003 gnd n_n2 a_75_18# gnd CMOSN w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1004 Q QB gnd gnd CMOSN w=3.24u l=0.18u
+ ad=1.458p pd=7.38u as=0p ps=0u
M1005 a_39_54# n_n1 n_n2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1006 QB n_n2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=0p ps=0u
M1007 n_n1 D gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0.729p pd=4.14u as=0p ps=0u
M1008 a_75_18# clk QB gnd CMOSN w=6.48u l=0.18u
+ ad=0p pd=0u as=2.916p ps=13.86u
M1009 n_n2 clk vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0.972p pd=5.22u as=0p ps=0u
M1010 n_n1 clk a_12_151# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
C0 Q vdd 0.34fF
C1 gnd QB 0.33fF
C2 clk n_n2 0.84fF
C3 vdd clk 0.26fF
C4 n_n1 clk 0.53fF
C5 QB n_n2 0.47fF
C6 vdd QB 0.47fF
C7 D clk 0.19fF
C8 n_n1 gnd 0.04fF
C9 vdd n_n2 0.31fF
C10 n_n1 vdd 0.45fF
C11 n_n1 n_n2 0.62fF
C12 vdd D 0.13fF
C13 n_n1 D 0.16fF
C14 Q QB 0.39fF
C15 QB clk 0.29fF
C16 Q gnd 0.04fF
C17 Q gnd -0.30fF
C18 clk gnd 0.61fF
C19 D gnd 0.28fF
C20 QB gnd 0.71fF
C21 gnd gnd 2.01fF
C22 n_n1 gnd 0.81fF
C23 n_n2 gnd 1.35fF
C24 vdd gnd 37.52fF
.ends
.subckt cgate C MB CI CIB gnd vdd
M1000 CI CIB gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0.729p pd=4.14u as=2.187p ps=11.52u
M1001 CIB C vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1002 gnd MB a_12_18# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1003 a_12_18# C CIB gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1004 CI CIB vdd vdd CMOSP w=3.24u l=0.18u
+ ad=1.458p pd=7.38u as=0p ps=0u
M1005 CIB MB vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 C MB 0.34fF
C1 CI gnd 0.04fF
C2 vdd CI 0.22fF
C3 C vdd 0.13fF
C4 vdd MB 0.13fF
C5 CIB CI 0.51fF
C6 C CIB 0.64fF
C7 MB CIB 0.52fF
C8 vdd CIB 0.63fF
C9 CI gnd 0.00fF
C10 CIB gnd 0.20fF
C11 MB gnd 0.56fF
C12 C gnd 0.54fF
C13 gnd gnd 0.91fF
C14 vdd gnd 14.22fF
.ends
.subckt simd8_m clk c0 a0 b0 a1 b1 a2 b2 a3 b3 qs0 qs1 qs2 qs3 qc4 mode a4 b4 a5 b5
+ a6 b6 a7 b7 qs4 qs5 qs6 qs7 qc8 gnd vdd
Xxqc8 c8 clk qc8 xqc8/QB xqc8/a_12_151# gnd xqc8/a_75_18# vdd xqc8/n_n1 xqc8/n_n2
+ dff
Xxrc c0 clk c_0 cb0 xrc/a_12_151# gnd xrc/a_75_18# vdd xrc/n_n1 xrc/n_n2 dff
Xxb1 b1 clk b_1 bb1 xb1/a_12_151# gnd xb1/a_75_18# vdd xb1/n_n1 xb1/n_n2 dff
Xxb0 b0 clk b_0 bb0 xb0/a_12_151# gnd xb0/a_75_18# vdd xb0/n_n1 xb0/n_n2 dff
Xxa0 a0 clk a_0 ab0 xa0/a_12_151# gnd xa0/a_75_18# vdd xa0/n_n1 xa0/n_n2 dff
Xxb2 b2 clk b_2 bb2 xb2/a_12_151# gnd xb2/a_75_18# vdd xb2/n_n1 xb2/n_n2 dff
Xxa1 a1 clk a_1 ab1 xa1/a_12_151# gnd xa1/a_75_18# vdd xa1/n_n1 xa1/n_n2 dff
Xxqs0 s0 clk qs0 xqs0/QB xqs0/a_12_151# gnd xqs0/a_75_18# vdd xqs0/n_n1 xqs0/n_n2
+ dff
Xxb3 b3 clk b_3 bb3 xb3/a_12_151# gnd xb3/a_75_18# vdd xb3/n_n1 xb3/n_n2 dff
Xxa2 a2 clk a_2 ab2 xa2/a_12_151# gnd xa2/a_75_18# vdd xa2/n_n1 xa2/n_n2 dff
Xxqs1 s1 clk qs1 xqs1/QB xqs1/a_12_151# gnd xqs1/a_75_18# vdd xqs1/n_n1 xqs1/n_n2
+ dff
Xxb4 b4 clk b_4 bb4 xb4/a_12_151# gnd xb4/a_75_18# vdd xb4/n_n1 xb4/n_n2 dff
Xxa3 a3 clk a_3 ab3 xa3/a_12_151# gnd xa3/a_75_18# vdd xa3/n_n1 xa3/n_n2 dff
Xxb5 b5 clk b_5 bb5 xb5/a_12_151# gnd xb5/a_75_18# vdd xb5/n_n1 xb5/n_n2 dff
Xxqs2 s2 clk qs2 xqs2/QB xqs2/a_12_151# gnd xqs2/a_75_18# vdd xqs2/n_n1 xqs2/n_n2
+ dff
Xxa4 a4 clk a_4 ab4 xa4/a_12_151# gnd xa4/a_75_18# vdd xa4/n_n1 xa4/n_n2 dff
Xxb6 b6 clk b_6 bb6 xb6/a_12_151# gnd xb6/a_75_18# vdd xb6/n_n1 xb6/n_n2 dff
Xxa5 a5 clk a_5 ab5 xa5/a_12_151# gnd xa5/a_75_18# vdd xa5/n_n1 xa5/n_n2 dff
Xxqs3 s3 clk qs3 xqs3/QB xqs3/a_12_151# gnd xqs3/a_75_18# vdd xqs3/n_n1 xqs3/n_n2
+ dff
Xxb7 b7 clk b_7 bb7 xb7/a_12_151# gnd xb7/a_75_18# vdd xb7/n_n1 xb7/n_n2 dff
Xxqs4 s4 clk qs4 xqs4/QB xqs4/a_12_151# gnd xqs4/a_75_18# vdd xqs4/n_n1 xqs4/n_n2
+ dff
Xxa6 a6 clk a_6 ab6 xa6/a_12_151# gnd xa6/a_75_18# vdd xa6/n_n1 xa6/n_n2 dff
Xxqs5 s5 clk qs5 xqs5/QB xqs5/a_12_151# gnd xqs5/a_75_18# vdd xqs5/n_n1 xqs5/n_n2
+ dff
Xxa7 a7 clk a_7 ab7 xa7/a_12_151# gnd xa7/a_75_18# vdd xa7/n_n1 xa7/n_n2 dff
Xxrm mode clk m_q mb xrm/a_12_151# gnd xrm/a_75_18# vdd xrm/n_n1 xrm/n_n2 dff
Xxqs6 s6 clk qs6 xqs6/QB xqs6/a_12_151# gnd xqs6/a_75_18# vdd xqs6/n_n1 xqs6/n_n2
+ dff
Xxqs7 s7 clk qs7 xqs7/QB xqs7/a_12_151# gnd xqs7/a_75_18# vdd xqs7/n_n1 xqs7/n_n2
+ dff
Xxcg c4 mb ci4 cib4 gnd vdd cgate
Xxqc4 c4 clk qc4 xqc4/QB xqc4/a_12_151# gnd xqc4/a_75_18# vdd xqc4/n_n1 xqc4/n_n2
+ dff
M1000 xcla1_xs3_p1 xcla1_pb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=300.672p ps=1460.52u
M1001 gnd xcla1_p0 a_12_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=150.336p pd=790.56u as=2.0412p ps=7.74u
M1002 xcla1_c1 cib4 a_363_2032# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1003 xcla0_tb0 b_0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1004 xcla0_xs2_p1 xcla0_cb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1005 xcla1_p1 xcla1_g1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1006 xcla1_pb1 xcla1_t1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1007 xcla0_l1 s1 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1008 xcla0_gb21 xcla0_g1 xcla0_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1009 a_12_833# bb0 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1010 xcla0_t1 ab1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1011 gnd xcla1_t3 a_624_1872# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1012 a_507_2032# bb4 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1013 xcla1_p0 xcla1_tb0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1014 xcla1_l3 s7 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1015 a_1047_1872# xcla1_c3 s7 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1016 xcla1_xc3n_x xcla1_g21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1017 xcla1_gb3 b_7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1018 gnd xcla0_t21 a_1614_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1019 c4 xcla0_cb2 a_624_833# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1020 a_1794_2198# xcla1_cb2 s6 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1021 xcla1_xs1_p1 xcla1_cb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1022 xcla0_c1 xcla0_tb0 xcla0_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1023 xcla1_t2 ab6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1024 a_1074_2210# xcla1_t1 xcla1_pb1 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1025 xcla1_gb3 a_7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1026 a_831_2032# bb5 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1027 xcla0_cb1 c_0 xcla0_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1028 xcla1_pb0 xcla1_gb0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1029 a_1371_1872# xcla1_c1 xcla1_cb3 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.187p ps=11.52u
M1030 xcla1_g21 xcla1_gb2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1031 xcla1_g0 ab4 a_507_2032# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1032 xcla1_c2 xcla1_tb1 xcla1_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1033 xcla1_gb2 a_6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1034 xcla1_cb2 xcla1_c1 xcla1_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1035 xcla0_t0 ab0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1036 gnd xcla0_t3 a_507_338# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1037 xcla0_tb2 b_2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1038 gnd xcla1_p3 a_1047_1872# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1039 a_1614_673# xcla0_c1 xcla0_cb3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1040 a_624_833# xcla0_tb32 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1041 xcla0_tb3 a_3 a_309_833# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1042 a_966_2198# xcla1_cb1 s5 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1043 xcla1_t0 ab4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1044 xcla1_xc1n_x xcla1_g0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1045 xcla1_tb0 b_4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1046 a_1200_326# ab1 xcla0_t1 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1047 xcla0_c2 xcla0_cb1 a_1479_507# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1048 a_237_1860# a_4 xcla1_gb0 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1049 gnd xcla1_gb1 a_1074_2210# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1050 gnd bb0 a_219_661# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1051 xcla0_p3 xcla0_g3 a_507_833# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1052 xcla1_gb2 b_6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1053 xcla1_xs0_p1 cib4 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1054 a_309_2186# a_7 xcla1_gb3 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1055 a_183_2210# xcla1_t0 xcla1_pb0 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1056 xcla1_g1 ab5 a_831_2032# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1057 gnd xcla0_gb3 a_453_685# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1058 a_507_338# xcla0_g2 xcla0_gb32 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1059 gnd xcla1_t21 a_1371_1872# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1060 gnd xcla0_t2 a_903_338# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1061 a_309_833# b_3 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1062 a_39_1872# ci4 xcla1_cb1 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.187p ps=11.52u
M1063 xcla1_pb3 xcla1_t3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1064 xcla0_gb2 b_2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1065 xcla1_l4 c8 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1066 a_1479_507# xcla0_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1067 gnd xcla1_pb1 a_966_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1068 a_1479_2358# xcla1_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1069 xcla1_g2 ab6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1070 gnd xcla0_pb1 a_1794_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1071 xcla0_c3 xcla0_cb1 a_804_833# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1072 a_1956_2186# a_6 xcla1_gb2 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1073 a_219_661# ab0 xcla0_t0 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1074 a_507_833# xcla0_tb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1075 a_48_2198# cib4 s4 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1076 gnd b_4 a_237_1860# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1077 a_453_685# xcla0_t3 xcla0_pb3 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1078 xcla0_tb2 a_2 a_1668_507# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1079 gnd xcla1_gb0 a_183_2210# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1080 xcla0_xs0_p1 xcla0_pb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1081 gnd b_7 a_309_2186# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1082 a_903_338# xcla0_g1 xcla0_gb21 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1083 gnd xcla1_t0 a_39_1872# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1084 xcla0_l0 s0 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1085 xcla0_l4 c4 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1086 a_804_833# xcla0_tb21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1087 xcla1_gb1 b_5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1088 xcla1_t21 xcla1_tb2 a_1479_2358# vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=0p ps=0u
M1089 xcla0_p2 xcla0_tb2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1090 xcla0_tb2 a_2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1091 xcla0_tb21 xcla0_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1092 a_1668_507# b_2 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1093 xcla0_xs3_p1 xcla0_pb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1094 gnd b_6 a_1956_2186# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1095 xcla1_tb21 xcla1_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1096 xcla1_gb21 xcla1_g1 xcla1_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1097 gnd xcla1_pb0 a_48_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1098 a_1758_2032# xcla1_tb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1099 a_804_2198# xcla1_c1 xcla1_cb2 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.187p ps=11.52u
M1100 xcla0_tb3 b_3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1101 c4 xcla0_tb32 xcla0_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1102 a_1083_1872# xcla1_cb3 s7 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1103 xcla0_g0 ab0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1104 a_345_2358# b_7 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1105 xcla1_p2 xcla1_g2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1106 c8 xcla1_gb32 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1107 xcla0_gb2 a_2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1108 xcla0_c1 xcla0_gb0 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1109 xcla1_t1 ab5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1110 xcla1_g21 xcla1_gb1 a_1758_2032# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1111 xcla1_l2 s6 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1112 xcla1_xs0_p1 xcla1_pb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1113 xcla1_l1 s5 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1114 xcla0_t3 bb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1115 xcla1_cb3 xcla1_t21 xcla1_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1116 gnd xcla1_t1 a_804_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1117 a_1317_2358# xcla1_tb21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1118 xcla0_pb1 xcla0_t1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1119 xcla0_c2 xcla0_tb1 xcla0_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1120 xcla0_xs0_p1 cb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1121 gnd b_2 a_1758_326# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1122 gnd xcla1_pb3 a_1083_1872# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1123 xcla1_tb3 a_7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1124 xcla1_c3 xcla1_gb21 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1125 xcla1_tb3 a_7 a_345_2358# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1126 gnd xcla0_t1 a_903_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1127 a_1173_1860# a_5 xcla1_gb1 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1128 xcla1_gb21 xcla1_g2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1129 s1 xcla0_p1 xcla0_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1130 xcla1_xs2_p1 xcla1_cb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1131 xcla1_tb0 a_4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1132 xcla0_tb0 a_0 a_777_507# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1133 xcla1_gb32 xcla1_g2 xcla1_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1134 xcla0_p3 xcla0_tb3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1135 a_741_2358# bb7 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1136 xcla0_xg32n_x xcla0_g3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1137 xcla1_c3 xcla1_cb1 a_1317_2358# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1138 a_1758_326# a_2 xcla0_gb2 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1139 xcla1_t21 xcla1_tb2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=1.458p pd=8.28u as=0p ps=0u
M1140 xcla1_xc4_x xcla1_gb32 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=0p ps=0u
M1141 xcla0_c3 xcla0_tb21 xcla0_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1142 xcla0_g2 bb2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1143 xcla0_t21 xcla0_tb2 a_1668_833# vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=4.0824p ps=14.22u
M1144 xcla0_pb2 xcla0_gb2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1145 a_903_673# xcla0_t2 xcla0_tb21 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1146 xcla0_tb3 a_3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1147 xcla0_xc1n_x xcla0_g0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1148 xcla0_gb0 a_0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1149 a_1173_2198# xcla1_t2 xcla1_tb21 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=1.458p ps=7.38u
M1150 xcla0_tb0 a_0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1151 gnd b_5 a_1173_1860# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1152 a_777_507# b_0 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1153 xcla1_gb21 xcla1_t2 xcla1_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1154 xcla1_g3 bb7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1155 s2 xcla0_p2 xcla0_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1156 xcla1_c1 cib4 xcla1_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1157 xcla1_l0 s4 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1158 xcla1_g3 ab7 a_741_2358# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1159 s7 xcla1_p3 xcla1_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1160 xcla0_xs2_p1 xcla0_pb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1161 a_1668_833# xcla0_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1162 xcla1_tb1 a_5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1163 xcla1_g3 ab7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1164 xcla0_l2 s2 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1165 xcla1_pb1 xcla1_gb1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1166 xcla0_t2 bb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1167 xcla0_tb1 a_1 a_1452_833# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1168 c8 xcla1_cb2 xcla1_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1169 gnd xcla1_t1 a_1173_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1170 xcla0_c1 cb0 xcla0_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1171 xcla0_t21 xcla0_tb1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=1.458p pd=8.28u as=0p ps=0u
M1172 s0 xcla0_p0 xcla0_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1173 gnd xcla1_pb2 a_1794_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1174 xcla1_t1 bb5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1175 xcla1_cb3 xcla1_c1 xcla1_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1176 gnd xcla0_gb2 a_957_350# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1177 a_1794_673# xcla0_cb1 s1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1178 a_1794_2032# bb6 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1179 xcla1_gb32 xcla1_g3 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1180 xcla1_c3 xcla1_tb21 xcla1_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1181 xcla1_t3 ab7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1182 xcla0_g2 ab2 a_1812_507# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1183 s1 xcla0_c1 xcla0_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1184 c4 xcla0_gb32 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1185 gnd xcla0_pb2 a_1083_338# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1186 xcla1_c3 xcla1_cb1 xcla1_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1187 xcla0_p3 xcla0_g3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1188 xcla1_t2 bb6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1189 xcla0_p2 xcla0_g2 a_1353_507# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1190 xcla1_tb3 b_7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1191 xcla0_gb3 b_3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1192 a_1614_2032# xcla1_tb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1193 gnd xcla0_gb1 a_1488_685# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1194 a_1902_2358# b_6 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1195 a_957_350# xcla0_t2 xcla0_pb2 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1196 xcla0_pb2 xcla0_t2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1197 xcla1_xc2p_x xcla1_gb1 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1198 xcla1_cb2 xcla1_t1 xcla1_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1199 xcla0_l4 c4 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1200 xcla0_gb32 xcla0_g3 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1201 xcla0_xg21p_x xcla0_gb2 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=0p ps=0u
M1202 xcla0_g1 ab1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1203 gnd xcla0_pb0 a_48_338# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1204 xcla1_pb2 xcla1_t2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1205 a_1083_338# xcla0_cb2 s2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1206 xcla1_t0 bb4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1207 xcla1_cb1 ci4 xcla1_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1208 a_1353_507# xcla0_tb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1209 xcla0_p0 xcla0_g0 a_183_507# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1210 xcla0_cb1 xcla0_g0 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1211 s2 xcla0_c2 xcla0_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1212 s4 ci4 xcla1_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1213 xcla1_tb32 xcla1_t3 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1214 a_1488_685# xcla0_t1 xcla0_pb1 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1215 xcla0_c2 xcla0_gb1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1216 xcla0_l3 s3 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1217 xcla1_tb2 a_6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1218 a_507_2186# ab7 xcla1_t3 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1219 xcla0_cb3 xcla0_t21 xcla0_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1220 xcla0_pb3 xcla0_gb3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1221 xcla1_p2 xcla1_g2 a_1614_2032# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1222 s3 xcla0_c3 xcla0_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1223 a_48_338# cb0 s0 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1224 xcla1_g1 bb5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1225 a_1668_2210# xcla1_t2 xcla1_pb2 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1226 xcla0_gb0 b_0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1227 xcla0_cb2 xcla0_c1 xcla0_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1228 xcla0_t21 xcla0_tb2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1229 xcla0_tb1 a_1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1230 xcla1_c1 xcla1_tb0 xcla1_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1231 xcla1_gb0 a_4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1232 xcla0_xs1_p1 xcla0_pb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1233 a_183_507# xcla0_tb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1234 xcla0_tb32 xcla0_t3 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1235 xcla1_xc2n_x xcla1_g1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1236 xcla1_xs3_p1 xcla1_cb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1237 xcla0_p1 xcla0_g1 a_1929_833# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1238 gnd xcla0_p1 a_1758_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1239 xcla0_c3 xcla0_gb21 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1240 xcla1_tb1 b_5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1241 gnd bb7 a_507_2186# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1242 gnd bb2 a_1902_326# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1243 gnd b_0 a_741_326# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1244 xcla0_p2 xcla0_g2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1245 a_1902_1860# ab6 xcla1_t2 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1246 xcla0_xs3_p1 xcla0_cb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1247 xcla1_gb0 b_4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1248 s7 xcla1_c3 xcla1_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1249 gnd xcla1_gb2 a_1668_2210# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1250 xcla0_xg21n_x xcla0_g2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1251 a_1929_833# xcla0_tb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1252 a_1758_673# xcla0_c1 s1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1253 xcla1_xc3p_x xcla1_gb21 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1254 xcla1_t3 bb7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1255 c4 xcla0_cb2 xcla0_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1256 xcla0_gb21 xcla0_t2 xcla0_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1257 xcla1_p0 xcla1_g0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1258 xcla0_g21 xcla0_gb2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1259 xcla1_tb21 xcla1_t1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1260 a_453_1860# ab4 xcla1_t0 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1261 a_183_2032# b_4 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1262 xcla0_t1 bb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1263 a_741_326# a_0 xcla0_gb0 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1264 xcla0_p0 xcla0_tb0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1265 gnd xcla0_p2 a_1047_338# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1266 xcla1_pb3 xcla1_gb3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1267 xcla1_cb3 xcla1_g21 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1268 xcla0_g1 ab1 a_1317_507# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1269 xcla1_l4 c8 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1270 xcla0_xc1p_x xcla0_gb0 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1271 s6 xcla1_c2 xcla1_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1272 gnd xcla0_p3 a_1083_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1273 xcla1_pb2 xcla1_gb2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1274 xcla1_pb0 xcla1_t0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1275 xcla0_t3 ab3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1276 gnd xcla0_p0 a_12_338# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1277 xcla1_cb1 xcla1_t0 xcla1_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1278 xcla1_p2 xcla1_tb2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1279 a_1047_338# xcla0_c2 s2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1280 a_453_2198# xcla1_t3 xcla1_tb32 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=1.458p ps=7.38u
M1281 a_12_2198# ci4 s4 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1282 xcla0_g21 xcla0_gb1 a_1614_507# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1283 xcla0_g1 bb1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1284 xcla0_xc2n_x xcla0_g1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1285 xcla1_p3 xcla1_tb3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1286 xcla1_tb0 a_4 a_183_2032# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1287 a_1317_507# bb1 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1288 xcla0_c2 xcla0_cb1 xcla0_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1289 gnd bb4 a_453_1860# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1290 xcla1_g21 xcla1_gb1 xcla1_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1291 xcla0_gb1 a_1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1292 a_1083_673# xcla0_c3 s3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1293 s5 xcla1_c1 xcla1_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1294 xcla1_p3 xcla1_g3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1295 a_1227_2032# b_5 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1296 xcla0_l1 s1 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1297 xcla1_cb1 xcla1_g0 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1298 xcla1_xg21n_x xcla1_g2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1299 xcla0_l2 s2 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1300 xcla0_g0 ab0 a_12_833# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1301 gnd bb3 a_363_326# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1302 gnd xcla0_pb3 a_1173_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1303 xcla0_cb2 xcla0_t1 xcla0_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1304 xcla1_g0 ab4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1305 a_1452_833# b_1 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1306 a_1614_507# xcla0_tb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1307 xcla0_l0 s0 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1308 xcla0_c3 xcla0_cb1 xcla0_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1309 gnd xcla1_t2 a_453_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1310 xcla0_g3 bb3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1311 xcla0_tb32 xcla0_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1312 xcla0_g2 ab2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1313 xcla1_xs2_p1 xcla1_pb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1314 a_1812_507# bb2 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1315 a_363_326# ab3 xcla0_t3 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1316 xcla1_gb32 xcla1_t3 xcla1_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1317 a_1173_673# xcla0_cb3 s3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1318 xcla0_cb1 xcla0_t0 xcla0_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1319 xcla1_tb1 a_5 a_1227_2032# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1320 xcla1_g1 ab5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1321 xcla0_gb21 xcla0_g2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1322 xcla1_c1 xcla1_gb0 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1323 a_624_2358# xcla1_tb32 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1324 xcla1_cb2 xcla1_g1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1325 xcla1_gb1 a_5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1326 xcla0_xc3n_x xcla0_g21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1327 xcla0_g21 xcla0_gb1 xcla0_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1328 xcla1_l2 s6 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1329 xcla1_tb2 a_6 a_1902_2358# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1330 xcla1_l1 s5 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1331 xcla0_p1 xcla0_tb1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1332 gnd bb1 a_1200_326# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1333 xcla0_pb0 xcla0_gb0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1334 xcla0_t2 ab2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1335 a_1758_2198# xcla1_c2 s6 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1336 a_930_1860# ab5 xcla1_t1 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1337 xcla0_tb21 xcla0_t1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1338 s0 c_0 xcla0_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1339 xcla1_c2 xcla1_gb1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1340 s6 xcla1_p2 xcla1_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1341 c8 xcla1_cb2 a_624_2358# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1342 xcla0_l3 s3 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1343 xcla1_xg32n_x xcla1_g3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1344 xcla0_gb32 xcla0_t3 xcla0_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1345 gnd xcla0_t1 a_1047_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1346 xcla1_xs1_p1 xcla1_pb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1347 a_777_1884# xcla1_t3 xcla1_pb3 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1348 xcla0_g3 ab3 a_219_507# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1349 a_1506_1872# xcla1_g1 xcla1_gb21 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1350 xcla1_g2 ab6 a_1794_2032# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1351 xcla0_cb2 xcla0_g1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1352 xcla0_c1 cb0 a_624_507# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1353 xcla1_xg21p_x xcla1_gb2 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1354 a_93_2032# xcla1_tb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1355 xcla1_p1 xcla1_tb1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1356 xcla0_xc4_x xcla0_gb32 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1357 xcla1_l3 s7 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1358 xcla1_t21 xcla1_tb1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1359 xcla0_g0 bb0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1360 xcla1_g21 xcla1_tb2 xcla1_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1361 a_930_2198# xcla1_c1 s5 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1362 gnd xcla0_t2 a_741_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1363 xcla0_gb3 a_3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1364 gnd bb5 a_930_1860# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1365 gnd xcla1_p2 a_1758_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1366 s5 xcla1_p1 xcla1_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1367 gnd xcla0_t0 a_183_673# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1368 xcla0_g3 ab3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1369 a_1047_673# xcla0_c1 xcla0_cb2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1370 xcla1_p0 xcla1_g0 a_93_2032# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1371 a_219_507# bb3 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1372 a_1371_2358# xcla1_tb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1373 xcla1_l0 s4 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1374 xcla0_gb1 b_1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1375 xcla1_g0 bb4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1376 a_624_507# xcla0_tb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1377 gnd xcla0_gb0 a_309_350# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1378 xcla0_g21 xcla0_tb2 xcla0_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1379 gnd xcla1_gb3 a_777_1884# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1380 a_1902_326# ab2 xcla0_t2 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1381 gnd xcla1_t2 a_1506_1872# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1382 s3 xcla0_p3 xcla0_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1383 gnd bb6 a_1902_1860# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1384 xcla1_g2 bb6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1385 a_741_673# xcla0_t3 xcla0_tb32 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1386 gnd b_3 a_363_661# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1387 a_741_2032# xcla1_tb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1388 xcla0_pb1 xcla0_gb1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1389 a_183_673# c_0 xcla0_cb1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1390 gnd xcla1_p1 a_930_2198# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1391 a_1614_2358# xcla1_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1392 xcla0_xc2p_x xcla0_gb1 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1393 gnd b_1 a_1317_661# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1394 xcla0_cb3 xcla0_c1 xcla0_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1395 xcla0_pb3 xcla0_t3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1396 xcla0_p1 xcla0_g1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1397 c8 xcla1_tb32 xcla1_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1398 a_309_350# xcla0_t0 xcla0_pb0 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1399 xcla0_pb0 xcla0_t0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1400 xcla0_cb3 xcla0_g21 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1401 a_363_2032# xcla1_tb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1402 xcla1_p1 xcla1_g1 a_1371_2358# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1403 xcla0_p0 xcla0_g0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1404 s4 xcla1_p0 xcla1_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1405 xcla1_tb32 xcla1_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1406 xcla0_t0 bb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1407 a_363_661# a_3 xcla0_gb3 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1408 xcla0_xs1_p1 xcla0_cb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1409 xcla1_tb2 b_6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1410 a_624_1872# xcla1_g2 xcla1_gb32 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1411 xcla0_gb32 xcla0_g2 xcla0_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1412 xcla0_tb1 b_1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1413 xcla0_xc3p_x xcla0_gb21 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1414 xcla1_p3 xcla1_g3 a_741_2032# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1415 a_1317_661# a_1 xcla0_gb1 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1416 xcla1_c2 xcla1_cb1 a_1614_2358# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1417 xcla1_c2 xcla1_cb1 xcla1_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1418 a_12_338# c_0 s0 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1419 xcla1_xc1p_x xcla1_gb0 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 xcla0_xg32n_x vdd 0.93fF
C1 xcla0_gb32 xcla0_g2 1.19fF
C2 xcla0_t3 xcla0_l0 0.10fF
C3 xcla0_g2 b_2 0.75fF
C4 xcla0_tb0 xcla0_xg32n_x 0.29fF
C5 gnd xcla1_gb0 0.01fF
C6 a_6 vdd 0.51fF
C7 ci4 s4 1.54fF
C8 xcla0_g0 bb0 0.86fF
C9 xcla0_cb1 xcla0_xg21n_x 0.19fF
C10 mb clk 0.14fF
C11 xcla1_tb21 xcla1_c3 0.47fF
C12 xcla1_tb3 b_7 0.41fF
C13 xcla0_p3 xcla0_xs3_p1 0.65fF
C14 xcla1_gb32 vdd 0.86fF
C15 bb7 vdd 0.40fF
C16 xcla0_t2 ab2 0.89fF
C17 xcla0_c1 xcla0_xg21n_x 0.29fF
C18 xcla0_t1 xcla0_pb2 0.10fF
C19 c4 xcla0_tb32 0.39fF
C20 xcla1_c2 xcla1_t2 0.26fF
C21 xcla0_pb2 clk 0.06fF
C22 xcla1_pb3 vdd 0.52fF
C23 xcla1_t3 xcla1_gb32 0.76fF
C24 bb1 ab1 1.24fF
C25 xcla1_t3 bb7 0.74fF
C26 xcla1_g1 xcla1_l4 0.09fF
C27 gnd bb6 0.03fF
C28 xcla0_cb1 xcla0_l3 0.10fF
C29 bb4 xcla1_g0 0.44fF
C30 c4 xcla0_p3 0.42fF
C31 s7 xcla1_l3 0.31fF
C32 cib4 clk 0.06fF
C33 xcla0_cb2 s2 0.55fF
C34 xcla0_xg21n_x vdd 0.93fF
C35 xcla1_t3 xcla1_pb3 0.56fF
C36 xcla0_t0 b_3 0.56fF
C37 ab6 clk 0.32fF
C38 xcla0_g2 xcla0_c2 0.35fF
C39 xcla0_cb1 xcla0_t21 0.19fF
C40 xcla1_c1 xcla1_xc1p_x 0.79fF
C41 xcla0_g1 xcla0_gb1 1.38fF
C42 xcla0_c1 xcla0_l3 0.10fF
C43 xb6/n_n2 b_6 0.15fF
C44 cb0 ab0 0.97fF
C45 c4 xcla0_gb32 0.86fF
C46 xcla0_cb1 bb0 0.26fF
C47 ci4 vdd 0.59fF
C48 xcla0_cb3 s2 0.19fF
C49 xcla1_xc2n_x vdd 0.93fF
C50 xcla1_t2 xcla1_xg21n_x 0.60fF
C51 xcla1_cb2 xcla1_l4 0.10fF
C52 xcla1_g2 bb6 0.44fF
C53 xcla0_cb3 xcla0_l2 0.09fF
C54 xcla0_g1 xcla0_tb2 0.42fF
C55 xcla0_c1 xcla0_t21 0.40fF
C56 xcla0_l3 vdd 0.17fF
C57 xcla0_l0 s0 0.98fF
C58 c8 vdd 0.78fF
C59 xcla0_cb3 xcla0_pb1 0.29fF
C60 xcla1_xs3_p1 s7 0.65fF
C61 b_3 a_3 2.72fF
C62 xcla1_t2 xcla1_c3 0.23fF
C63 xcla0_t21 vdd 0.43fF
C64 xcla1_xs3_p1 bb5 0.16fF
C65 xcla0_gb32 a_0 0.21fF
C66 xcla1_c2 xcla1_gb1 0.32fF
C67 xcla0_t2 xcla0_xs2_p1 0.06fF
C68 bb0 vdd 0.52fF
C69 xcla1_xc1p_x gnd 0.04fF
C70 xcla1_t3 c8 0.17fF
C71 xcla0_g2 a_0 0.19fF
C72 xcla0_tb0 bb0 0.06fF
C73 xcla0_tb3 b_3 0.52fF
C74 xcla1_c1 ab4 0.19fF
C75 xcla0_g1 s3 0.25fF
C76 ci4 xcla1_xs0_p1 1.05fF
C77 xcla0_cb1 xcla0_xs1_p1 0.73fF
C78 xcla1_g0 a_4 0.25fF
C79 xcla1_p2 xcla1_xg21p_x 0.78fF
C80 xcla0_gb0 b_0 0.39fF
C81 ab7 clk 1.27fF
C82 xcla1_l1 vdd 0.17fF
C83 xcla0_c1 xcla0_xs1_p1 0.33fF
C84 xcla1_gb21 vdd 0.86fF
C85 xcla1_t2 xcla1_xc2p_x 0.25fF
C86 xcla1_gb32 xcla1_xc4_x 0.31fF
C87 xcla1_xc4_x bb7 0.20fF
C88 xcla0_gb2 b_2 0.99fF
C89 xcla1_xg21n_x xcla1_gb1 0.11fF
C90 xcla1_c2 xcla1_gb2 0.18fF
C91 ab5 a_5 0.06fF
C92 xcla1_t0 s4 0.63fF
C93 xcla0_g2 xcla0_gb2 2.64fF
C94 xcla0_p2 s2 0.51fF
C95 xcla0_xs1_p1 vdd 1.29fF
C96 xcla0_g1 ab1 1.77fF
C97 gnd ab4 0.04fF
C98 xcla0_pb2 xcla0_xs2_p1 0.39fF
C99 xcla0_xs1_p1 s1 1.92fF
C100 xcla1_tb3 xcla1_xg32n_x 0.11fF
C101 xcla1_p1 vdd 0.35fF
C102 xcla1_gb1 xcla1_c3 0.42fF
C103 xcla0_p3 gnd 0.12fF
C104 xcla1_p0 gnd 0.13fF
C105 xcla0_g0 xcla0_l4 0.08fF
C106 s7 xcla1_g1 0.74fF
C107 xcla1_g1 bb5 0.47fF
C108 xcla1_cb1 vdd 1.35fF
C109 xcla0_gb32 gnd 0.05fF
C110 clk bb6 0.07fF
C111 gnd b_2 0.01fF
C112 xcla1_tb32 xcla1_gb3 0.25fF
C113 xcla0_g2 a_1 0.06fF
C114 xcla0_g2 gnd 0.12fF
C115 xcla1_t3 xcla1_cb1 0.17fF
C116 xcla0_c2 xcla0_gb2 0.25fF
C117 xcla1_gb1 xcla1_xc2p_x 0.51fF
C118 xcla1_xc4_x c8 0.80fF
C119 xcla1_c2 xcla1_pb2 0.28fF
C120 xcla1_t0 vdd 0.95fF
C121 xcla1_g3 xcla1_gb3 0.60fF
C122 s7 xcla1_cb2 0.06fF
C123 xcla0_cb3 b_1 0.25fF
C124 ab0 bb0 2.34fF
C125 xcla0_tb1 xcla0_pb1 0.43fF
C126 xcla0_t21 xcla0_tb2 0.66fF
C127 xcla0_t2 bb1 0.49fF
C128 xcla0_t0 a_3 0.25fF
C129 b_4 xa4/a_75_18# 0.05fF
C130 xcla0_t0 xcla0_tb3 0.17fF
C131 ci4 xcla1_g0 0.25fF
C132 xcla1_tb2 gnd 0.13fF
C133 xcla0_l3 s3 0.52fF
C134 ab5 vdd 0.38fF
C135 xcla1_tb21 vdd 0.77fF
C136 xcla0_t0 c_0 0.42fF
C137 xcla0_c2 a_1 0.06fF
C138 xcla0_c2 gnd 0.03fF
C139 clk xqs1/n_n2 0.08fF
C140 s5 vdd 0.89fF
C141 xcla0_p0 xcla0_pb0 0.18fF
C142 xcla0_l4 vdd 0.17fF
C143 c4 gnd 0.15fF
C144 xcla1_cb3 xcla1_t2 0.10fF
C145 xcla1_tb2 xcla1_g2 0.77fF
C146 xcla1_tb2 xcla1_t21 0.93fF
C147 xcla0_tb3 a_3 1.20fF
C148 xcla1_tb3 s4 0.44fF
C149 xcla0_cb1 xcla0_cb2 1.73fF
C150 xcla1_l2 gnd 0.04fF
C151 a_5 xcla1_gb1 1.38fF
C152 xcla1_pb0 s4 0.17fF
C153 gnd a_0 0.01fF
C154 xcla0_cb1 xcla0_cb3 0.29fF
C155 xcla0_cb2 xcla0_c1 1.18fF
C156 clk ab4 0.24fF
C157 xcla1_g21 xcla1_gb21 0.19fF
C158 xcla1_pb2 xcla1_xc2p_x 0.40fF
C159 xcla0_xs0_p1 vdd 1.29fF
C160 xcla0_tb1 xcla0_l1 0.10fF
C161 xcla0_g1 xcla0_pb3 0.83fF
C162 ab7 a_7 0.25fF
C163 xcla0_tb32 xcla0_t3 1.17fF
C164 xcla0_c1 xcla0_cb3 0.70fF
C165 xcla0_t1 xcla0_p3 0.28fF
C166 xcla0_p3 clk 0.06fF
C167 xcla1_t2 vdd 1.21fF
C168 xcla0_cb2 vdd 0.99fF
C169 xcla1_xs3_p1 xcla1_pb3 1.48fF
C170 s6 xcla1_cb2 0.55fF
C171 xcla0_tb1 xcla0_xc2p_x 0.26fF
C172 xcla0_p3 xcla0_t3 0.24fF
C173 xcla0_tb21 xcla0_gb21 0.08fF
C174 xcla0_pb3 xcla0_g3 0.28fF
C175 xcla0_tb1 b_1 0.58fF
C176 xcla1_t2 xcla1_t3 1.14fF
C177 xcla0_g1 xcla0_t2 0.63fF
C178 clk xqs1/n_n1 0.01fF
C179 xcla0_gb2 a_1 0.06fF
C180 xcla1_tb3 vdd 0.64fF
C181 xcla0_cb3 vdd 0.75fF
C182 xcla1_cb3 xcla1_gb1 1.21fF
C183 xcla1_c3 b_5 0.19fF
C184 xcla0_l0 cb0 0.10fF
C185 xcla0_c1 xcla0_gb0 0.67fF
C186 xcla0_t1 xcla0_g2 0.08fF
C187 xcla0_g2 clk 0.06fF
C188 a_7 xcla1_gb0 0.09fF
C189 xcla1_c1 gnd 0.05fF
C190 xcla1_tb0 b_4 0.53fF
C191 xcla1_cb1 xcla1_g0 0.54fF
C192 xcla0_t3 xcla0_gb32 1.11fF
C193 xcla0_pb3 xcla0_gb21 0.42fF
C194 xcla1_tb3 xcla1_t3 0.18fF
C195 xcla1_pb0 vdd 0.49fF
C196 xcla1_xs1_p1 vdd 1.69fF
C197 xcla1_c1 xcla1_p3 0.19fF
C198 xcla0_g3 xcla0_l0 0.10fF
C199 xcla0_t3 xcla0_g2 0.43fF
C200 clk xa2/n_n2 0.03fF
C201 xcla1_cb2 xcla1_xs2_p1 0.58fF
C202 xcla1_c1 xcla1_t1 1.00fF
C203 xcla1_tb2 xcla1_tb1 0.86fF
C204 xcla0_gb0 vdd 0.78fF
C205 xcla1_tb2 xcla1_p2 1.33fF
C206 ab7 xcla1_gb3 0.43fF
C207 xcla0_tb0 xcla0_gb0 0.35fF
C208 xcla0_t2 xcla0_gb21 0.90fF
C209 xcla1_t0 xcla1_g0 0.29fF
C210 xcla0_l4 ab0 0.09fF
C211 xcla1_c1 xcla1_g2 0.18fF
C212 xcla0_cb1 xcla0_p2 0.25fF
C213 xcla1_c1 xcla1_t21 0.28fF
C214 gnd a_1 0.03fF
C215 xcla1_tb32 bb7 0.19fF
C216 xcla1_tb32 xcla1_gb32 0.10fF
C217 xcla1_gb32 xcla1_g1 0.30fF
C218 xcla1_gb1 vdd 1.08fF
C219 xcla0_pb0 s0 0.23fF
C220 xcla0_t1 xcla0_c2 0.25fF
C221 xcla0_g1 xcla0_pb2 0.89fF
C222 b_2 ab2 0.32fF
C223 gnd xcla1_p3 0.08fF
C224 a_2 vdd 0.38fF
C225 xcla0_g2 ab2 1.18fF
C226 xcla1_g3 xcla1_gb32 0.59fF
C227 xcla1_pb0 xcla1_xs0_p1 0.74fF
C228 xcla1_pb3 xcla1_g1 0.26fF
C229 xcla1_g3 bb7 0.25fF
C230 s4 xcla1_l0 0.85fF
C231 gnd xcla1_t1 0.01fF
C232 c4 clk 0.39fF
C233 cib4 a_4 0.19fF
C234 xcla0_p2 vdd 0.35fF
C235 xcla1_p3 xcla1_t1 0.25fF
C236 clk xqs2/n_n2 0.08fF
C237 xcla0_xc3p_x gnd 0.07fF
C238 xcla1_cb2 xcla1_gb32 1.08fF
C239 gnd xcla1_g2 0.12fF
C240 xcla1_cb2 bb7 0.18fF
C241 gnd xcla1_t21 0.13fF
C242 xcla0_cb1 xcla0_tb1 2.13fF
C243 c4 xcla0_t3 0.34fF
C244 xcla1_gb2 vdd 1.18fF
C245 xcla1_g2 xcla1_p3 0.19fF
C246 xcla0_t2 xcla0_xg21n_x 0.64fF
C247 xcla1_t2 xcla1_xc4_x 0.25fF
C248 xcla1_g1 xcla1_xc2n_x 0.85fF
C249 xcla1_g2 xcla1_t1 0.25fF
C250 xcla0_g1 xcla0_g21 0.10fF
C251 xcla0_c1 xcla0_tb1 0.36fF
C252 xcla0_cb3 xcla0_gb1 0.25fF
C253 bb6 b_6 0.06fF
C254 clk a_0 0.07fF
C255 xcla1_tb32 c8 0.35fF
C256 c8 xcla1_g1 0.19fF
C257 xcla0_cb3 xcla0_tb2 0.25fF
C258 xcla1_g2 xcla1_t21 0.78fF
C259 xcla0_tb1 vdd 1.53fF
C260 xcla0_pb0 bb3 0.18fF
C261 xcla0_t3 a_0 0.10fF
C262 xcla1_l0 vdd 0.17fF
C263 a_5 b_5 1.03fF
C264 xcla1_cb2 xcla1_xc2n_x 1.54fF
C265 xcla1_g3 c8 0.10fF
C266 ab6 a_6 0.16fF
C267 xcla0_cb1 b_3 0.25fF
C268 clk xb3/n_n2 0.08fF
C269 xcla1_c1 xcla1_tb1 0.18fF
C270 clk xa3/n_n2 0.08fF
C271 xcla0_tb1 s1 0.35fF
C272 xcla0_gb2 clk 0.06fF
C273 xcla1_cb2 c8 2.70fF
C274 xcla0_t1 xcla0_gb2 0.08fF
C275 xcla1_g1 xcla1_l1 0.09fF
C276 xcla1_g21 xcla1_t2 0.29fF
C277 xcla1_c1 clk 0.06fF
C278 mb ci4 0.53fF
C279 xcla0_cb3 s3 0.34fF
C280 xcla1_pb2 vdd 0.52fF
C281 xcla1_g1 xcla1_gb21 0.79fF
C282 xcla1_tb3 xcla1_g0 0.10fF
C283 xcla0_xc2p_x xcla0_xg21p_x 0.50fF
C284 xcla0_gb3 b_3 0.64fF
C285 xcla0_p0 gnd 0.08fF
C286 b_3 vdd 0.40fF
C287 clk xa6/n_n2 0.08fF
C288 xcla1_cb3 b_5 0.50fF
C289 xcla1_gb0 a_4 0.68fF
C290 c4 s0 0.50fF
C291 xcla0_tb2 a_2 1.28fF
C292 gnd xcla1_tb1 0.13fF
C293 xcla1_p2 gnd 0.13fF
C294 xcla1_cb2 xcla1_l1 0.11fF
C295 cib4 ci4 1.72fF
C296 clk xb5/n_n2 0.08fF
C297 xcla1_cb2 xcla1_gb21 0.10fF
C298 xcla0_c2 xcla0_xs2_p1 0.96fF
C299 xcla1_g1 xcla1_p1 0.89fF
C300 xcla0_t1 a_1 0.78fF
C301 clk a_1 0.07fF
C302 gnd clk 1.26fF
C303 xcla0_tb2 xcla0_p2 0.44fF
C304 xcla0_gb32 xcla0_xc1p_x 0.20fF
C305 xcla0_t1 gnd 0.01fF
C306 clk xcla1_p3 0.06fF
C307 xcla1_g1 xcla1_cb1 1.84fF
C308 xcla0_tb32 xcla0_xc4_x 0.25fF
C309 clk xcla1_t1 0.12fF
C310 xcla0_t3 gnd 0.01fF
C311 xcla1_g2 xcla1_tb1 0.16fF
C312 clk xb1/n_n2 0.03fF
C313 xcla1_p2 xcla1_g2 0.74fF
C314 xcla1_t21 xcla1_tb1 0.71fF
C315 xcla1_g1 xcla1_xc3p_x 0.28fF
C316 xcla0_l2 s2 0.48fF
C317 ab7 xcla1_gb32 0.18fF
C318 xcla1_g3 xcla1_cb1 0.67fF
C319 ab7 bb7 1.34fF
C320 xcla1_g21 xcla1_gb1 2.31fF
C321 xcla1_cb2 xcla1_p1 1.57fF
C322 b_5 vdd 0.38fF
C323 xcla0_gb1 xcla0_tb1 0.35fF
C324 clk xcla1_g2 0.06fF
C325 xcla1_cb2 xcla1_cb1 0.29fF
C326 xcla0_gb32 xcla0_xc4_x 0.43fF
C327 xcla0_tb1 xcla0_tb2 1.46fF
C328 c4 bb3 0.06fF
C329 clk xa5/n_n1 0.01fF
C330 xcla1_cb2 xcla1_xc3p_x 0.55fF
C331 clk xb4/n_n2 0.08fF
C332 bb4 ab4 0.89fF
C333 xcla0_g2 bb1 0.23fF
C334 xcla0_t0 xcla0_cb1 0.74fF
C335 gnd ab2 0.01fF
C336 a_6 bb6 0.64fF
C337 xcla1_g21 xcla1_gb2 0.65fF
C338 xcla1_g1 ab5 0.89fF
C339 xcla1_pb1 vdd 0.52fF
C340 xcla1_c2 xcla1_xc2p_x 0.55fF
C341 xcla1_g1 xcla1_tb21 0.20fF
C342 xcla0_p2 ab1 0.19fF
C343 xcla0_g0 c_0 0.65fF
C344 m_q gnd 0.02fF
C345 s5 xcla1_g1 0.28fF
C346 gnd xcla1_l4 0.04fF
C347 clk xqs4/n_n2 0.08fF
C348 xcla1_gb1 xcla1_l3 0.11fF
C349 ab7 c8 0.26fF
C350 b_4 vdd 0.30fF
C351 xcla0_pb0 ab3 0.25fF
C352 xcla0_t0 xcla0_gb3 0.08fF
C353 xcla0_t0 vdd 0.95fF
C354 xcla1_tb2 b_6 0.34fF
C355 xcla0_cb1 a_3 0.25fF
C356 xcla0_t0 xcla0_tb0 0.08fF
C357 cib4 xcla1_cb1 0.14fF
C358 xcla1_cb2 xcla1_tb21 0.29fF
C359 gnd s0 0.10fF
C360 xcla0_c2 bb1 0.19fF
C361 xcla0_cb1 xcla0_tb3 0.77fF
C362 xcla0_pb0 cb0 1.29fF
C363 s5 xcla1_cb2 0.35fF
C364 c4 xcla0_xc4_x 0.75fF
C365 cib4 xcla1_t0 0.36fF
C366 xcla0_cb1 c_0 1.04fF
C367 ab4 a_4 0.13fF
C368 xcla0_cb1 xcla0_c3 0.92fF
C369 xcla0_cb2 xcla0_tb21 0.17fF
C370 xcla0_g3 xcla0_pb0 0.68fF
C371 xcla0_gb3 a_3 0.81fF
C372 a_3 vdd 0.40fF
C373 xcla0_p1 gnd 0.12fF
C374 xcla0_t1 clk 0.06fF
C375 xcla0_g1 xcla0_p3 0.18fF
C376 xcla0_c1 xcla0_c3 0.24fF
C377 xcla1_t2 xcla1_tb32 1.11fF
C378 xcla1_t2 xcla1_g1 0.92fF
C379 xcla0_cb2 xcla0_pb3 0.31fF
C380 xcla0_tb3 vdd 0.50fF
C381 xcla0_tb3 xcla0_gb3 0.62fF
C382 s2 b_1 0.29fF
C383 xcla0_cb2 xcla0_t2 0.74fF
C384 xcla0_cb3 xcla0_pb3 0.39fF
C385 xcla0_p3 xcla0_g3 0.58fF
C386 xcla0_gb32 cb0 0.34fF
C387 xcla0_c3 vdd 0.64fF
C388 xcla1_t2 xcla1_g3 0.10fF
C389 xcla0_l2 b_1 0.10fF
C390 clk xa0/n_n2 0.03fF
C391 c_0 vdd 0.52fF
C392 xcla0_g2 cb0 0.58fF
C393 gnd bb3 0.03fF
C394 xcla0_g1 xcla0_g2 0.34fF
C395 b_7 s4 1.33fF
C396 xcla0_xc2n_x clk 0.06fF
C397 xcla1_tb2 s6 0.29fF
C398 xcla1_c1 s7 1.11fF
C399 xcla1_xc3n_x xcla1_t2 0.10fF
C400 xcla0_g3 xcla0_gb32 0.17fF
C401 xcla0_p3 xcla0_gb21 0.10fF
C402 xcla0_t1 xcla0_xc2n_x 0.23fF
C403 xcla1_t2 xcla1_cb2 0.45fF
C404 xcla1_tb3 xcla1_g3 0.89fF
C405 xcla1_c1 bb5 0.19fF
C406 a_7 gnd 0.02fF
C407 clk xb7/n_n2 0.08fF
C408 xcla1_c1 xcla1_gb3 0.16fF
C409 xcla0_gb1 xcla0_xg21p_x 0.58fF
C410 xcla0_gb2 bb1 0.23fF
C411 xcla0_xc1p_x gnd 0.04fF
C412 xcla0_t0 ab0 1.11fF
C413 xcla1_gb0 xcla1_cb1 0.17fF
C414 clk ab2 0.07fF
C415 xcla0_gb32 xcla0_xg32n_x 2.21fF
C416 xcla0_gb21 xcla0_g2 0.71fF
C417 xcla0_g2 xcla0_xg32n_x 0.86fF
C418 xcla0_gb0 xcla0_l0 0.10fF
C419 c4 ab3 0.06fF
C420 xcla0_tb2 xcla0_xg21p_x 0.59fF
C421 xcla1_g1 xcla1_gb1 0.53fF
C422 xcla0_g1 xcla0_xs3_p1 0.37fF
C423 xcla0_p0 s0 1.13fF
C424 s7 gnd 0.12fF
C425 xcla0_g1 xcla0_c2 0.24fF
C426 m_q clk 0.01fF
C427 xcla0_cb2 xcla0_pb2 0.29fF
C428 gnd bb5 0.04fF
C429 a_5 xcla1_c3 0.19fF
C430 s7 xcla1_p3 0.33fF
C431 xcla1_t0 xcla1_gb0 0.98fF
C432 s6 xcla1_l2 0.61fF
C433 b_7 vdd 0.40fF
C434 bb5 xcla1_p3 0.69fF
C435 gnd xcla1_gb3 0.01fF
C436 s7 xcla1_t1 0.12fF
C437 xcla0_t2 a_2 0.19fF
C438 xcla1_c1 bb4 0.19fF
C439 xcla0_cb1 s2 1.16fF
C440 bb5 xcla1_t1 1.25fF
C441 xcla1_xc3n_x xcla1_gb1 0.06fF
C442 xcla1_gb3 xcla1_p3 0.29fF
C443 xcla0_xc4_x gnd 0.04fF
C444 bb1 a_1 0.29fF
C445 clk s0 0.13fF
C446 gnd bb1 0.01fF
C447 xcla1_cb2 xcla1_gb1 0.19fF
C448 ab6 xcla1_t2 0.66fF
C449 xcla0_cb1 xcla0_l2 0.08fF
C450 gnd b_6 0.06fF
C451 b_4 xcla1_g0 0.25fF
C452 s7 xcla1_g2 0.25fF
C453 a_6 xcla1_tb2 1.37fF
C454 xcla0_t2 xcla0_p2 0.31fF
C455 ci4 xcla1_p0 0.87fF
C456 c4 xcla0_g3 0.14fF
C457 xcla1_g2 bb5 0.19fF
C458 xcla0_c1 s2 0.16fF
C459 xcla1_c2 vdd 0.64fF
C460 xcla0_t3 s0 0.18fF
C461 xcla0_pb0 bb0 0.06fF
C462 xcla1_tb0 vdd 0.64fF
C463 xcla0_g2 xcla0_xg21n_x 0.97fF
C464 xcla0_cb1 xcla0_pb1 0.51fF
C465 xcla0_c1 xcla0_l2 0.11fF
C466 xcla1_g2 xcla1_gb3 0.19fF
C467 cb0 a_0 0.22fF
C468 c_0 ab0 1.08fF
C469 xcla1_cb3 xcla1_c3 0.10fF
C470 cib4 xcla1_pb0 0.70fF
C471 clk xb0/n_n2 0.03fF
C472 xcla0_t1 xcla0_xs2_p1 0.17fF
C473 xa5/n_n1 bb5 0.18fF
C474 s2 vdd 1.02fF
C475 xcla0_cb3 xcla0_g21 0.44fF
C476 xcla0_g1 xcla0_xc3n_x 0.22fF
C477 xcla0_c1 xcla0_pb1 0.36fF
C478 xcla0_l2 vdd 0.17fF
C479 gnd bb4 0.04fF
C480 xcla1_gb2 xcla1_cb2 0.18fF
C481 xcla0_c1 b_0 0.19fF
C482 s1 s2 0.56fF
C483 xcla1_xg21n_x vdd 0.93fF
C484 xcla0_t2 xcla0_tb1 0.34fF
C485 clk xqs3/n_n2 0.08fF
C486 xcla1_xc1p_x xcla1_cb1 0.45fF
C487 xcla0_pb1 vdd 0.52fF
C488 b_0 vdd 0.38fF
C489 xcla0_g1 xcla0_gb2 1.43fF
C490 clk bb3 0.21fF
C491 xcla0_tb0 b_0 0.74fF
C492 xcla0_c3 s3 0.71fF
C493 xcla0_p2 xcla0_pb2 0.19fF
C494 ab7 xcla1_t2 0.82fF
C495 xcla0_pb1 s1 0.35fF
C496 xcla1_c3 vdd 0.78fF
C497 xcla1_xc1p_x xcla1_t0 0.20fF
C498 xcla0_pb3 b_3 0.50fF
C499 xcla0_t3 bb3 0.46fF
C500 s6 gnd 0.11fF
C501 a_7 clk 0.06fF
C502 gnd ab3 0.03fF
C503 s7 xcla1_tb1 0.18fF
C504 xcla1_cb1 ab4 0.48fF
C505 xcla1_cb2 xcla1_pb2 0.49fF
C506 gnd cb0 0.01fF
C507 xcla0_g1 a_1 0.87fF
C508 xcla0_g1 gnd 0.10fF
C509 gnd a_4 0.04fF
C510 s7 clk 0.19fF
C511 clk bb5 0.94fF
C512 xcla1_p0 xcla1_cb1 0.17fF
C513 xcla1_pb0 xcla1_gb0 0.54fF
C514 xcla1_xg32n_x vdd 0.93fF
C515 xcla1_t2 bb6 0.50fF
C516 xcla0_g3 gnd 0.13fF
C517 xcla1_t0 ab4 0.87fF
C518 xcla0_cb1 xcla0_xc2p_x 0.26fF
C519 xcla0_t0 xcla0_xc1n_x 0.53fF
C520 xcla0_gb1 s2 0.28fF
C521 c4 bb0 0.18fF
C522 xcla0_cb1 b_1 0.29fF
C523 xcla1_tb2 xcla1_gb21 0.16fF
C524 xcla1_c1 bb7 0.16fF
C525 xcla1_c1 xcla1_gb32 0.41fF
C526 xcla1_g1 b_5 0.19fF
C527 xcla1_t3 xcla1_xg32n_x 0.48fF
C528 xcla0_gb1 xcla0_l2 0.08fF
C529 xcla0_l1 vdd 0.17fF
C530 xcla0_t1 bb1 0.47fF
C531 clk bb1 0.07fF
C532 xcla0_gb21 gnd 0.05fF
C533 clk b_6 0.24fF
C534 xcla1_p0 xcla1_t0 0.48fF
C535 xcla1_xg21p_x xcla1_gb1 0.55fF
C536 xcla1_cb3 a_5 0.19fF
C537 xcla0_c1 b_1 0.19fF
C538 xcla1_c1 xcla1_pb3 0.29fF
C539 xcla0_tb1 xcla0_g21 0.25fF
C540 xcla0_l1 s1 0.90fF
C541 xcla0_gb1 xcla0_pb1 0.74fF
C542 a_6 gnd 0.06fF
C543 clk xa5/n_n2 0.08fF
C544 b_4 xa4/n_n2 0.10fF
C545 s0 bb3 0.30fF
C546 xcla0_g0 xcla0_cb1 0.27fF
C547 a_0 bb0 0.53fF
C548 b_1 vdd 0.52fF
C549 xcla0_gb21 xcla0_xc3p_x 0.25fF
C550 xcla0_t21 xcla0_xc3n_x 0.53fF
C551 xcla0_tb2 xcla0_pb1 0.14fF
C552 xcla1_tb0 xcla1_g0 1.99fF
C553 xcla1_gb32 gnd 0.05fF
C554 xcla1_g1 xcla1_pb1 0.19fF
C555 xcla1_c1 xcla1_xc2n_x 0.89fF
C556 clk bb4 0.67fF
C557 xcla1_tb2 xcla1_cb1 0.58fF
C558 gnd bb7 0.02fF
C559 s3 s2 0.46fF
C560 xcla1_gb32 xcla1_p3 0.61fF
C561 xcla1_gb2 xcla1_xg21p_x 0.55fF
C562 xcla1_gb32 xcla1_t1 0.16fF
C563 a_5 vdd 0.38fF
C564 xcla1_c1 c8 0.19fF
C565 xcla0_xc1n_x c_0 0.53fF
C566 xcla1_pb3 xcla1_p3 0.28fF
C567 xcla0_g0 vdd 0.77fF
C568 s6 xcla1_p2 0.74fF
C569 xcla1_pb3 xcla1_t1 0.37fF
C570 xcla0_g0 xcla0_tb0 0.98fF
C571 xcla1_cb2 xcla1_pb1 0.29fF
C572 xcla1_gb32 xcla1_g2 1.64fF
C573 xcla0_pb0 xcla0_xs0_p1 0.82fF
C574 ci4 gnd 0.07fF
C575 s6 clk 0.20fF
C576 xcla0_p0 cb0 0.59fF
C577 clk ab3 0.45fF
C578 xcla1_pb3 xcla1_g2 0.29fF
C579 xcla0_l3 gnd 0.04fF
C580 s4 vdd 0.89fF
C581 xcla1_gb0 xcla1_l0 0.10fF
C582 xcla1_c1 xcla1_l1 0.08fF
C583 xcla0_cb1 xcla0_c1 0.77fF
C584 xcla0_tb32 xcla0_cb2 0.61fF
C585 xcla1_cb3 vdd 0.75fF
C586 xcla1_xc2n_x xcla1_t1 0.77fF
C587 c8 gnd 0.11fF
C588 xcla0_pb3 a_3 0.15fF
C589 xcla0_t3 ab3 0.57fF
C590 xcla1_p2 xcla1_xs2_p1 0.63fF
C591 xcla0_t21 gnd 0.12fF
C592 xcla0_g1 clk 0.12fF
C593 clk a_4 0.76fF
C594 cb0 clk 1.19fF
C595 xcla0_cb2 xcla0_p3 0.29fF
C596 xcla0_tb21 xcla0_c3 0.90fF
C597 xcla0_g1 xcla0_t1 0.42fF
C598 gnd bb0 0.03fF
C599 xcla0_cb1 xcla0_gb3 0.51fF
C600 xcla0_tb3 xcla0_pb3 0.28fF
C601 xcla1_tb3 ab4 0.19fF
C602 xcla0_cb1 vdd 1.12fF
C603 c8 xcla1_t1 0.29fF
C604 xcla0_pb0 xcla0_gb0 0.59fF
C605 xcla0_t3 cb0 0.26fF
C606 xcla0_gb1 xcla0_xc2p_x 0.25fF
C607 xcla0_cb1 s1 0.58fF
C608 xcla0_gb1 b_1 0.66fF
C609 xcla0_cb2 xcla0_gb32 0.17fF
C610 xcla0_c3 xcla0_pb3 0.25fF
C611 xcla0_c1 vdd 1.04fF
C612 xcla1_c1 xcla1_p1 0.27fF
C613 gnd xcla1_l1 0.04fF
C614 xcla0_cb2 xcla0_g2 0.08fF
C615 xcla0_c1 xcla0_tb0 0.55fF
C616 xcla1_xs0_p1 s4 2.33fF
C617 gnd xcla1_gb21 0.05fF
C618 xcla0_c3 xcla0_t2 0.38fF
C619 xcla0_g1 xcla0_xc2n_x 0.22fF
C620 xcla0_tb2 xcla0_xc2p_x 0.48fF
C621 xcla0_g3 xcla0_t3 0.60fF
C622 xcla1_c1 xcla1_cb1 0.31fF
C623 xcla0_tb2 b_1 0.06fF
C624 xcla0_gb3 vdd 0.68fF
C625 cib4 b_4 0.78fF
C626 xcla0_c1 s1 0.47fF
C627 xcla1_p0 xcla1_pb0 0.08fF
C628 bb2 vdd 0.38fF
C629 c4 xcla0_l4 0.82fF
C630 xcla1_l1 xcla1_t1 0.08fF
C631 xcla0_tb0 vdd 0.64fF
C632 xcla1_t3 vdd 1.08fF
C633 s1 vdd 0.89fF
C634 xcla0_t3 xcla0_xg32n_x 0.61fF
C635 xcla0_g0 ab0 1.37fF
C636 xcla0_gb32 xcla0_gb0 0.34fF
C637 xcla1_c1 xcla1_t0 0.36fF
C638 xcla1_tb2 xcla1_t2 0.45fF
C639 gnd xcla1_p1 0.08fF
C640 xcla1_g2 xcla1_gb21 0.46fF
C641 a_7 xcla1_gb3 1.24fF
C642 xcla1_t21 xcla1_gb21 0.89fF
C643 clk bb7 0.06fF
C644 xcla0_g2 xcla0_gb0 0.26fF
C645 xcla0_g21 xcla0_xg21p_x 0.42fF
C646 s0 ab3 1.50fF
C647 xcla0_cb2 xcla0_c2 0.18fF
C648 gnd xcla1_cb1 0.05fF
C649 xcla1_p1 xcla1_t1 0.28fF
C650 xcla1_pb3 clk 0.06fF
C651 xcla0_cb3 xcla0_xs3_p1 0.62fF
C652 xcla1_xs0_p1 vdd 1.72fF
C653 xcla1_cb1 xcla1_p3 0.23fF
C654 gnd xcla1_xc3p_x 0.27fF
C655 c4 xcla0_cb2 1.14fF
C656 b_2 a_2 1.14fF
C657 xcla1_c1 ab5 0.19fF
C658 xcla1_xs3_p1 xcla1_c3 0.83fF
C659 xcla1_cb1 xcla1_t1 0.33fF
C660 cb0 s0 0.52fF
C661 xcla0_g2 a_2 0.19fF
C662 gnd xcla1_t0 0.01fF
C663 xcla0_cb1 xcla0_gb1 1.23fF
C664 xcla0_cb1 ab0 0.29fF
C665 s5 xcla1_c1 1.02fF
C666 ci4 clk 0.06fF
C667 xcla1_g2 xcla1_cb1 0.14fF
C668 xcla1_t21 xcla1_cb1 0.23fF
C669 xcla0_g2 xcla0_p2 0.75fF
C670 xcla0_g3 s0 0.33fF
C671 xcla0_c1 xcla0_gb1 0.29fF
C672 xcla0_t1 xcla0_l3 0.10fF
C673 xcla0_cb1 xcla0_tb2 0.34fF
C674 c8 clk 3.25fF
C675 xcla1_tb2 xcla1_gb1 1.47fF
C676 xcla0_pb3 s2 0.16fF
C677 xcla1_gb0 b_4 0.56fF
C678 gnd ab5 0.04fF
C679 xcla0_g1 xcla0_p1 1.48fF
C680 xcla0_c1 xcla0_tb2 0.18fF
C681 xcla0_gb1 vdd 1.04fF
C682 bb3 ab3 1.26fF
C683 clk bb0 0.07fF
C684 ci4 xcla1_xc1n_x 0.77fF
C685 xcla1_c2 xcla1_cb2 0.25fF
C686 ab5 xcla1_p3 0.19fF
C687 xcla0_t2 s2 0.58fF
C688 ab0 vdd 0.52fF
C689 xcla1_xg21n_x xcla1_g1 0.57fF
C690 s5 gnd 0.11fF
C691 xcla0_tb2 vdd 0.90fF
C692 xcla0_cb3 xcla0_xc3n_x 1.33fF
C693 xcla1_g21 xcla1_cb3 0.44fF
C694 xcla0_cb1 s3 0.25fF
C695 ab5 xcla1_t1 1.01fF
C696 xcla1_tb21 xcla1_t1 0.81fF
C697 xcla1_gb21 xcla1_tb1 0.76fF
C698 xcla0_l4 gnd 0.04fF
C699 xcla1_t3 xcla1_xc4_x 0.25fF
C700 xcla0_tb1 xcla0_g2 0.08fF
C701 xcla0_cb2 xcla0_gb2 0.08fF
C702 cb0 bb3 0.77fF
C703 xcla0_gb0 a_0 0.64fF
C704 xcla0_c2 xcla0_p2 1.48fF
C705 s5 xcla1_t1 0.25fF
C706 xcla1_g2 ab5 0.19fF
C707 xcla0_c1 s3 0.93fF
C708 xcla1_tb2 xcla1_gb2 1.34fF
C709 xcla1_c1 xcla1_t2 0.23fF
C710 xcla1_g1 xcla1_c3 0.41fF
C711 xcla0_p3 b_3 0.23fF
C712 xcla0_g3 bb3 0.53fF
C713 s6 s7 0.93fF
C714 xcla1_c1 xcla1_tb3 0.16fF
C715 s3 vdd 0.86fF
C716 xcla1_p1 xcla1_tb1 0.49fF
C717 xcla0_cb1 ab1 0.19fF
C718 xcla0_xc1p_x cb0 0.25fF
C719 xcla1_g0 vdd 0.64fF
C720 xcla1_cb1 xcla1_tb1 0.88fF
C721 xcla1_g21 vdd 0.64fF
C722 xcla1_c1 xcla1_xs1_p1 0.26fF
C723 clk xcla1_p1 0.06fF
C724 xcla1_cb2 xcla1_c3 0.23fF
C725 xcla0_pb2 s2 0.19fF
C726 s3 s1 0.06fF
C727 cib4 xcla1_tb0 0.75fF
C728 xcla0_cb2 gnd 0.05fF
C729 c8 xcla1_l4 0.44fF
C730 xcla1_t2 gnd 0.01fF
C731 xcla0_tb1 xcla0_c2 0.46fF
C732 s6 b_6 0.19fF
C733 xcla1_cb3 xcla1_l3 0.10fF
C734 clk xcla1_cb1 0.06fF
C735 xcla0_cb3 a_1 0.25fF
C736 xcla1_tb3 gnd 0.13fF
C737 xcla0_cb3 gnd 0.04fF
C738 ab1 vdd 0.38fF
C739 xcla1_t2 xcla1_t1 1.66fF
C740 xcla1_tb2 xcla1_pb2 0.67fF
C741 xcla0_g0 xcla0_xc1n_x 0.52fF
C742 xcla1_c1 xcla1_gb1 0.28fF
C743 xcla0_gb2 a_2 1.44fF
C744 xcla1_tb3 xcla1_p3 0.54fF
C745 xcla1_cb2 xcla1_xc2p_x 0.59fF
C746 xcla1_g3 xcla1_xg32n_x 0.52fF
C747 s0 bb0 0.06fF
C748 xcla0_g1 bb1 0.40fF
C749 xcla1_t2 xcla1_g2 0.37fF
C750 xcla1_t2 xcla1_t21 0.47fF
C751 ab7 b_7 0.37fF
C752 xcla1_xc1n_x xcla1_cb1 1.96fF
C753 xcla0_p2 xcla0_gb2 0.25fF
C754 xcla0_gb1 xcla0_tb2 0.91fF
C755 xcla1_xs3_p1 xcla1_cb3 1.04fF
C756 xcla1_tb3 xcla1_g2 0.18fF
C757 xcla1_l3 vdd 0.17fF
C758 xcla0_t0 xcla0_pb0 0.90fF
C759 c4 b_3 0.31fF
C760 xcla0_tb1 xcla0_xc3n_x 0.35fF
C761 xcla0_g21 xcla0_pb1 0.23fF
C762 clk ab5 0.79fF
C763 gnd xcla1_gb1 0.01fF
C764 xcla1_t0 xcla1_xc1n_x 0.70fF
C765 b_4 ab4 0.91fF
C766 xcla0_xc1n_x xcla0_cb1 0.75fF
C767 xcla0_t2 b_1 0.06fF
C768 gnd a_2 0.01fF
C769 xcla1_gb32 bb5 0.10fF
C770 xcla1_l4 xcla1_p1 0.10fF
C771 a_6 b_6 1.36fF
C772 xcla0_gb1 s3 0.10fF
C773 s5 clk 0.42fF
C774 xcla1_gb1 xcla1_t1 0.43fF
C775 xcla1_g1 a_5 0.19fF
C776 s7 xcla1_pb3 0.26fF
C777 xcla1_gb3 bb7 0.25fF
C778 xcla1_gb32 xcla1_gb3 0.29fF
C779 xcla0_p2 a_1 0.06fF
C780 xcla1_pb3 bb5 0.23fF
C781 xcla0_tb1 xcla0_gb2 0.18fF
C782 xcla0_p2 gnd 0.12fF
C783 xcla1_l4 xcla1_cb1 0.08fF
C784 clk xqs1/a_12_151# 0.02fF
C785 bb3 bb0 0.06fF
C786 xcla1_gb0 xcla1_tb0 0.58fF
C787 xcla1_xs3_p1 vdd 1.29fF
C788 xcla1_g2 xcla1_gb1 0.52fF
C789 xcla1_pb3 xcla1_gb3 1.04fF
C790 xcla1_l4 xcla1_xc3p_x 0.32fF
C791 xcla0_p0 xcla0_xs0_p1 1.05fF
C792 xcla1_t21 xcla1_gb1 0.72fF
C793 xcla1_gb2 gnd 0.01fF
C794 xcla0_xc1n_x vdd 0.93fF
C795 xcla0_p1 xcla0_xs1_p1 0.89fF
C796 cb0 ab3 0.25fF
C797 xcla0_g2 xcla0_xg21p_x 0.59fF
C798 s6 xcla1_xs2_p1 1.97fF
C799 xcla1_p2 xcla1_t2 0.16fF
C800 xcla0_cb1 xcla0_tb21 0.54fF
C801 xcla1_t2 xcla1_tb1 0.72fF
C802 xcla1_cb3 xcla1_g1 0.29fF
C803 xcla0_pb0 c_0 0.14fF
C804 xcla0_p3 a_3 0.25fF
C805 xcla0_g3 ab3 1.10fF
C806 xcla0_tb1 a_1 0.86fF
C807 s7 c8 1.45fF
C808 xcla0_tb1 gnd 0.10fF
C809 xcla0_cb2 xcla0_t1 0.94fF
C810 xcla0_cb2 clk 0.06fF
C811 xcla1_gb2 xcla1_g2 0.41fF
C812 xcla0_tb3 xcla0_p3 0.31fF
C813 xcla1_t2 clk 0.06fF
C814 xcla0_cb1 xcla0_pb3 0.43fF
C815 gnd xcla1_l0 0.04fF
C816 xcla1_l4 xcla1_tb21 0.11fF
C817 xcla0_g3 cb0 0.25fF
C818 xcla0_t1 xcla0_cb3 1.03fF
C819 xcla0_c3 xcla0_p3 1.34fF
C820 xcla0_c1 xcla0_pb3 0.24fF
C821 xcla0_cb2 xcla0_t3 0.24fF
C822 xcla1_xc3n_x xcla1_cb3 0.43fF
C823 a_6 s6 0.19fF
C824 xcla0_cb1 xcla0_t2 0.61fF
C825 xcla0_tb21 vdd 0.60fF
C826 clk xcla1_xs1_p1 0.06fF
C827 xcla0_c1 xcla0_t2 0.67fF
C828 xcla0_g1 xcla0_gb21 1.12fF
C829 xcla0_cb2 xcla0_xc2n_x 0.18fF
C830 xcla0_pb3 xcla0_gb3 0.60fF
C831 xcla0_pb3 vdd 0.52fF
C832 xcla1_tb32 vdd 0.60fF
C833 xcla1_g1 vdd 0.90fF
C834 c4 xcla0_t0 0.92fF
C835 xcla0_xg32n_x cb0 0.29fF
C836 gnd b_3 0.02fF
C837 xcla0_t2 bb2 0.72fF
C838 xcla1_tb32 xcla1_t3 1.85fF
C839 xcla0_t2 vdd 1.21fF
C840 xcla1_c1 b_5 0.19fF
C841 xcla1_gb1 xcla1_tb1 1.71fF
C842 xcla1_xc1p_x xcla1_tb0 0.44fF
C843 xcla1_g3 vdd 1.00fF
C844 xcla1_p2 xcla1_gb1 0.17fF
C845 xcla0_t3 xcla0_gb0 1.30fF
C846 xcla0_g3 xcla0_xg32n_x 0.46fF
C847 xcla0_l0 vdd 0.17fF
C848 xcla0_tb0 xcla0_l0 0.10fF
C849 xcla1_xc3n_x vdd 0.93fF
C850 xcla1_g3 xcla1_t3 0.76fF
C851 xcla1_cb2 vdd 0.85fF
C852 cib4 s4 0.42fF
C853 s7 xcla1_p1 0.06fF
C854 clk a_2 0.38fF
C855 xcla0_cb1 xcla0_pb2 0.29fF
C856 s7 xcla1_cb1 0.06fF
C857 c4 a_3 0.66fF
C858 xcla1_t3 xcla1_cb2 0.08fF
C859 xcla1_t2 xcla1_l4 0.10fF
C860 xcla0_c3 xcla0_xs3_p1 0.48fF
C861 xcla1_cb1 bb5 0.17fF
C862 xcla0_xs0_p1 s0 2.41fF
C863 xcla0_c1 xcla0_pb2 0.19fF
C864 xcla0_g1 xcla0_xg21n_x 1.07fF
C865 c4 xcla0_tb3 0.83fF
C866 xcla1_gb2 xcla1_p2 0.30fF
C867 xcla0_t1 xcla0_p2 0.25fF
C868 gnd b_5 0.04fF
C869 xcla1_gb3 xcla1_cb1 0.16fF
C870 mb vdd 0.08fF
C871 s6 c8 0.06fF
C872 c4 c_0 0.14fF
C873 xcla0_pb2 vdd 0.52fF
C874 xcla0_gb2 xcla0_xg21p_x 0.54fF
C875 xcla1_c1 b_4 0.17fF
C876 ab3 bb0 0.58fF
C877 xcla1_p0 xcla1_tb0 0.34fF
C878 xcla0_g1 xcla0_l3 0.11fF
C879 xcla0_cb1 xcla0_g21 0.10fF
C880 xcla1_g2 b_5 0.19fF
C881 xcla0_gb21 xcla0_xg21n_x 2.04fF
C882 cib4 vdd 0.59fF
C883 xcla0_cb2 xcla0_xs2_p1 0.57fF
C884 xcla1_gb32 bb7 0.57fF
C885 ab2 a_2 0.26fF
C886 xcla0_c1 xcla0_g21 0.10fF
C887 xcla0_t1 xcla0_tb1 0.26fF
C888 xcla0_g1 xcla0_t21 0.19fF
C889 ab6 vdd 0.38fF
C890 xcla0_gb0 s0 0.18fF
C891 cb0 bb0 0.12fF
C892 xcla1_tb32 xcla1_xc4_x 0.44fF
C893 ab5 bb5 1.46fF
C894 ab7 s4 0.06fF
C895 bb4 xcla1_cb1 0.23fF
C896 xcla1_gb32 xcla1_pb3 0.19fF
C897 xcla1_l4 xcla1_gb1 0.10fF
C898 xcla1_pb1 xcla1_t1 1.35fF
C899 xcla0_t2 xcla0_gb1 0.78fF
C900 xcla0_g2 s2 0.17fF
C901 xcla1_p2 xcla1_pb2 0.29fF
C902 xcla0_g21 vdd 0.78fF
C903 gnd b_4 0.04fF
C904 xcla0_t0 gnd 0.15fF
C905 xcla0_g3 bb0 0.06fF
C906 xcla0_xg21p_x gnd 0.17fF
C907 xcla1_tb2 xcla1_c2 0.28fF
C908 xcla1_gb0 s4 0.49fF
C909 xcla0_t2 xcla0_tb2 0.35fF
C910 xcla1_t0 bb4 0.82fF
C911 cib4 xcla1_xs0_p1 0.82fF
C912 xcla1_cb2 xcla1_xc4_x 0.31fF
C913 xcla1_gb32 xcla1_xc2n_x 0.29fF
C914 clk b_3 0.20fF
C915 xcla0_g2 b_0 0.28fF
C916 xcla0_pb3 s3 0.26fF
C917 xcla0_g1 xcla0_xs1_p1 0.39fF
C918 c8 bb7 0.26fF
C919 xcla0_xs3_p1 s2 0.25fF
C920 xcla1_gb32 c8 0.39fF
C921 xcla0_t3 b_3 0.14fF
C922 a_7 xcla1_tb3 0.80fF
C923 xcla1_g21 xcla1_g1 0.19fF
C924 xcla0_t2 s3 0.10fF
C925 gnd a_3 0.02fF
C926 xcla0_c2 s2 0.81fF
C927 ab7 vdd 0.40fF
C928 xcla0_gb0 bb3 0.24fF
C929 xcla0_tb3 gnd 0.12fF
C930 s7 xcla1_t2 0.06fF
C931 c4 s2 0.07fF
C932 xcla1_cb1 a_4 0.46fF
C933 b_5 xcla1_tb1 0.51fF
C934 ab7 xcla1_t3 1.14fF
C935 xcla0_p2 xcla0_xs2_p1 0.52fF
C936 xcla0_c3 gnd 0.03fF
C937 xcla1_gb0 vdd 1.04fF
C938 gnd c_0 0.03fF
C939 xcla1_t2 xcla1_gb3 0.16fF
C940 xcla1_xc3n_x xcla1_g21 0.59fF
C941 clk b_5 0.66fF
C942 xcla0_gb0 xcla0_xc1p_x 0.25fF
C943 c8 xcla1_xc2n_x 0.29fF
C944 xcla0_cb2 xcla0_xc4_x 0.25fF
C945 xcla0_t2 ab1 0.19fF
C946 xcla1_t0 a_4 0.42fF
C947 xcla1_tb3 xcla1_gb3 0.25fF
C948 xcla0_c3 xcla0_xc3p_x 0.75fF
C949 xcla0_gb1 xcla0_g21 0.86fF
C950 clk xa1/n_n2 0.03fF
C951 xcla1_g1 xcla1_l3 0.10fF
C952 bb6 vdd 0.37fF
C953 xcla1_tb2 xcla1_xc2p_x 0.28fF
C954 xcla0_g0 xcla0_pb0 0.16fF
C955 xcla0_g21 xcla0_tb2 1.31fF
C956 xcla0_tb1 xcla0_p1 0.50fF
C957 clk xcla1_pb1 0.06fF
C958 s0 b_3 0.07fF
C959 s7 xcla1_gb1 0.34fF
C960 cib4 xcla1_g0 0.15fF
C961 a_0 b_0 1.39fF
C962 xcla1_c1 xcla1_tb0 0.35fF
C963 xcla1_gb32 xcla1_cb1 0.73fF
C964 xcla0_g2 b_1 0.06fF
C965 xcla0_gb2 s2 0.17fF
C966 c8 xcla1_l1 0.10fF
C967 clk b_4 0.57fF
C968 gnd b_7 0.02fF
C969 xcla1_tb3 bb4 0.23fF
C970 xcla1_pb3 xcla1_cb1 0.47fF
C971 xcla1_xs3_p1 xcla1_g1 0.39fF
C972 ab7 xcla1_xc4_x 0.45fF
C973 xcla0_t0 xcla0_t3 0.14fF
C974 xcla1_c2 gnd 0.03fF
C975 gnd xcla1_tb0 0.12fF
C976 ci4 xcla1_cb1 1.41fF
C977 xcla1_p0 s4 0.95fF
C978 a_1 s2 0.18fF
C979 xcla0_cb1 xcla0_tb32 0.17fF
C980 c8 xcla1_p1 0.18fF
C981 xcla0_p2 bb1 0.19fF
C982 gnd s2 0.12fF
C983 clk a_3 0.13fF
C984 xcla0_c2 xcla0_xc2p_x 0.75fF
C985 xcla0_xs0_p1 cb0 0.89fF
C986 xcla1_c1 xcla1_c3 0.16fF
C987 xcla0_p0 c_0 0.81fF
C988 xcla0_l2 a_1 0.08fF
C989 xcla1_gb32 ab5 0.10fF
C990 xcla0_c2 b_1 0.06fF
C991 c8 xcla1_cb1 0.18fF
C992 bb3 b_3 0.06fF
C993 xcla0_l2 gnd 0.04fF
C994 ci4 xcla1_t0 0.80fF
C995 xcla1_gb2 b_6 1.26fF
C996 xcla0_cb2 xcla0_g1 0.89fF
C997 xcla1_c2 xcla1_t21 0.08fF
C998 xcla0_cb1 xcla0_p3 1.91fF
C999 xcla1_pb3 ab5 0.46fF
C1000 xcla0_t3 a_3 0.15fF
C1001 xcla0_pb0 vdd 0.52fF
C1002 xcla0_pb0 xcla0_tb0 0.18fF
C1003 clk c_0 0.07fF
C1004 xcla0_tb3 xcla0_t3 0.18fF
C1005 xcla0_g1 xcla0_cb3 0.35fF
C1006 xcla0_c1 xcla0_p3 0.24fF
C1007 xcla0_t1 xcla0_c3 0.28fF
C1008 xcla0_c3 clk 0.06fF
C1009 xcla0_tb21 xcla0_pb3 0.17fF
C1010 xcla0_gb0 ab3 0.19fF
C1011 xcla0_cb1 xcla0_gb32 0.10fF
C1012 clk xb2/n_n2 0.03fF
C1013 gnd b_0 0.01fF
C1014 xcla0_tb32 vdd 0.57fF
C1015 ab4 vdd 0.39fF
C1016 xcla1_p1 xcla1_gb21 0.26fF
C1017 xcla0_cb1 xcla0_g2 1.81fF
C1018 xcla1_g21 xcla1_xg21p_x 0.95fF
C1019 gnd xcla1_c3 0.05fF
C1020 xcla1_l1 xcla1_cb1 0.08fF
C1021 xcla0_c1 xcla0_gb32 0.23fF
C1022 xcla0_tb21 xcla0_t2 0.66fF
C1023 xcla0_cb2 xcla0_gb21 0.37fF
C1024 xcla1_gb0 xcla1_g0 0.19fF
C1025 xcla0_p3 vdd 0.35fF
C1026 xcla1_p0 vdd 0.48fF
C1027 xcla1_xg21n_x xcla1_g2 0.67fF
C1028 xcla0_c1 xcla0_g2 0.26fF
C1029 xcla1_xg21n_x xcla1_t21 0.29fF
C1030 c4 xcla0_g0 0.43fF
C1031 xcla0_gb0 cb0 0.18fF
C1032 xcla1_gb21 xcla1_cb1 0.24fF
C1033 xcla1_c3 xcla1_p3 0.67fF
C1034 xcla1_c1 xcla1_xg32n_x 0.29fF
C1035 xcla1_c3 xcla1_t1 0.06fF
C1036 a_6 xcla1_t2 0.06fF
C1037 xcla0_t0 s0 0.14fF
C1038 xcla1_gb21 xcla1_xc3p_x 0.47fF
C1039 xcla0_pb3 xcla0_t2 0.19fF
C1040 xcla0_c3 xcla0_xc2n_x 0.20fF
C1041 bb2 b_2 0.16fF
C1042 xcla0_gb32 vdd 0.86fF
C1043 b_2 vdd 0.38fF
C1044 xcla0_gb32 xcla0_tb0 0.94fF
C1045 c8 xcla1_tb21 0.28fF
C1046 xcla0_g3 xcla0_gb0 0.24fF
C1047 xcla0_g2 vdd 0.77fF
C1048 xcla0_g2 bb2 0.44fF
C1049 gnd xcla1_xc2p_x 0.04fF
C1050 xcla1_xc3n_x xcla1_g1 0.29fF
C1051 xcla1_g2 xcla1_c3 0.97fF
C1052 xcla0_tb0 xcla0_g2 1.09fF
C1053 xcla1_cb2 xcla1_g1 0.54fF
C1054 xcla1_tb32 xcla1_cb2 0.53fF
C1055 xcla1_t2 xcla1_gb32 0.14fF
C1056 s5 c8 0.47fF
C1057 xcla1_t2 bb7 0.17fF
C1058 xcla0_cb1 xcla0_xs3_p1 0.75fF
C1059 xcla1_p1 xcla1_cb1 0.45fF
C1060 xcla0_cb1 xcla0_c2 0.83fF
C1061 xcla0_gb2 b_1 0.06fF
C1062 xcla0_gb2 xcla0_xc2p_x 0.20fF
C1063 s6 xcla1_gb2 0.36fF
C1064 xcla1_p1 xcla1_xc3p_x 0.25fF
C1065 xcla0_gb0 xcla0_xg32n_x 0.29fF
C1066 xcla1_tb3 xcla1_gb32 0.26fF
C1067 xcla0_c1 xcla0_xs3_p1 0.39fF
C1068 clk b_7 0.08fF
C1069 xcla1_g3 xcla1_cb2 0.10fF
C1070 xcla1_p0 xcla1_xs0_p1 0.98fF
C1071 s0 a_3 0.81fF
C1072 c4 xcla0_cb1 0.42fF
C1073 xcla1_c2 xcla1_p2 0.31fF
C1074 xcla0_l4 bb0 0.08fF
C1075 xcla1_c2 xcla1_tb1 0.41fF
C1076 xcla0_g1 xcla0_p2 0.35fF
C1077 xcla1_tb2 vdd 0.90fF
C1078 xcla1_cb1 xcla1_xc3p_x 0.52fF
C1079 xcla1_tb21 xcla1_gb21 0.36fF
C1080 s7 b_5 0.19fF
C1081 xcla0_l1 gnd 0.06fF
C1082 clk xqs0/n_n2 0.08fF
C1083 xcla1_t21 xcla1_xc2p_x 0.52fF
C1084 bb5 b_5 0.48fF
C1085 xcla0_xs3_p1 vdd 1.76fF
C1086 s5 xcla1_l1 1.06fF
C1087 xcla1_c1 a_5 0.19fF
C1088 xcla1_t0 xcla1_cb1 0.90fF
C1089 xcla0_c2 vdd 0.64fF
C1090 xcla1_t2 xcla1_xc2n_x 0.40fF
C1091 xcla0_t0 bb3 0.74fF
C1092 xcla0_pb0 ab0 0.06fF
C1093 c_0 s0 1.63fF
C1094 xcla1_g2 xcla1_xg32n_x 0.55fF
C1095 xcla1_gb2 xcla1_xs2_p1 0.27fF
C1096 a_1 b_1 0.81fF
C1097 xcla0_xc2p_x gnd 0.04fF
C1098 gnd b_1 0.03fF
C1099 c4 xcla0_gb3 0.17fF
C1100 xcla0_t2 xcla0_pb2 1.00fF
C1101 c4 vdd 0.89fF
C1102 xcla0_t1 s2 0.57fF
C1103 clk s2 0.06fF
C1104 xcla1_xc1p_x xcla1_g0 0.28fF
C1105 xcla1_t2 c8 0.35fF
C1106 xcla1_p1 xcla1_tb21 0.29fF
C1107 xcla0_g1 xcla0_tb1 0.83fF
C1108 xcla0_t1 xcla0_l2 0.08fF
C1109 xcla0_cb3 xcla0_l3 0.09fF
C1110 xcla0_cb1 xcla0_xc3n_x 0.51fF
C1111 s6 xcla1_pb2 0.26fF
C1112 xcla0_c1 a_0 0.19fF
C1113 ci4 xcla1_pb0 0.08fF
C1114 c4 s1 0.07fF
C1115 s5 xcla1_p1 0.93fF
C1116 ab5 xcla1_cb1 0.10fF
C1117 xcla1_l2 vdd 0.17fF
C1118 xcla1_tb21 xcla1_cb1 0.74fF
C1119 xcla0_c1 xcla0_xc3n_x 0.52fF
C1120 xcla0_cb3 xcla0_t21 1.17fF
C1121 xcla0_t1 xcla0_pb1 1.06fF
C1122 gnd a_5 0.04fF
C1123 xcla1_tb21 xcla1_xc3p_x 0.49fF
C1124 xcla1_c1 xcla1_cb3 0.60fF
C1125 a_6 xcla1_gb2 1.04fF
C1126 xcla1_c3 xcla1_tb1 0.25fF
C1127 clk b_0 0.10fF
C1128 bb3 a_3 0.26fF
C1129 xcla0_g0 gnd 0.28fF
C1130 s5 xcla1_cb1 0.52fF
C1131 a_0 vdd 0.38fF
C1132 xcla0_gb1 xcla0_g2 0.17fF
C1133 xcla0_tb3 bb3 0.06fF
C1134 c8 xcla1_xs1_p1 0.37fF
C1135 xcla0_cb1 xcla0_gb2 0.18fF
C1136 xcla0_tb0 a_0 1.26fF
C1137 xcla1_t2 xcla1_l1 0.08fF
C1138 xcla0_t2 xcla0_g21 0.25fF
C1139 xcla1_t2 xcla1_gb21 1.60fF
C1140 xcla0_xc3n_x vdd 0.93fF
C1141 xcla0_tb2 b_2 0.34fF
C1142 clk xcla1_c3 0.06fF
C1143 xcla1_g0 ab4 1.44fF
C1144 xcla0_tb2 xcla0_g2 1.20fF
C1145 xcla0_c1 xcla0_gb2 0.10fF
C1146 xcla1_xs2_p1 xcla1_pb2 0.62fF
C1147 xcla1_g2 a_5 0.19fF
C1148 xcla0_p3 s3 0.40fF
C1149 mb cib4 0.53fF
C1150 xcla1_xc2p_x xcla1_tb1 0.49fF
C1151 gnd s4 0.09fF
C1152 xcla1_p0 xcla1_g0 0.94fF
C1153 xcla1_cb3 gnd 0.04fF
C1154 xcla0_g3 b_3 0.14fF
C1155 xcla0_gb2 vdd 0.81fF
C1156 c8 xcla1_gb1 0.18fF
C1157 ab7 xcla1_tb32 0.19fF
C1158 xcla1_l1 xcla1_xs1_p1 0.35fF
C1159 xcla1_c1 vdd 1.04fF
C1160 xcla1_t2 xcla1_p1 0.35fF
C1161 xcla0_cb1 a_1 0.25fF
C1162 xcla0_cb1 gnd 0.05fF
C1163 xcla0_gb1 xcla0_c2 0.55fF
C1164 xqs7/n_n2 clk 0.08fF
C1165 ab7 xcla1_g3 0.76fF
C1166 xcla1_c1 xcla1_t3 1.04fF
C1167 xcla1_t2 xcla1_cb1 2.42fF
C1168 bb4 b_4 0.13fF
C1169 xcla0_c1 a_1 0.19fF
C1170 xcla1_t2 xcla1_xc3p_x 0.25fF
C1171 xcla0_c1 gnd 0.05fF
C1172 xcla1_cb3 xcla1_g2 0.29fF
C1173 xcla0_tb2 xcla0_c2 0.29fF
C1174 c4 ab0 0.19fF
C1175 xcla1_cb3 xcla1_t21 0.74fF
C1176 xcla1_tb3 xcla1_cb1 0.91fF
C1177 ab7 xcla1_cb2 0.18fF
C1178 xcla0_cb1 xcla0_xc3p_x 0.26fF
C1179 xcla1_gb1 xcla1_gb21 0.33fF
C1180 xcla1_p1 xcla1_xs1_p1 0.26fF
C1181 a_1 vdd 0.52fF
C1182 gnd bb2 0.01fF
C1183 xcla0_g2 ab1 0.19fF
C1184 xcla0_tb0 gnd 0.20fF
C1185 xcla1_xs1_p1 xcla1_cb1 0.25fF
C1186 xcla0_xs3_p1 s3 1.48fF
C1187 xcla1_p3 vdd 0.58fF
C1188 xcla0_xs2_p1 s2 1.26fF
C1189 xcla1_t3 gnd 0.01fF
C1190 xcla1_tb3 xcla1_t0 0.31fF
C1191 xcla1_g21 xcla1_tb2 0.44fF
C1192 gnd s1 0.11fF
C1193 xcla1_t1 vdd 1.08fF
C1194 clk b_1 0.33fF
C1195 xcla0_t1 b_1 0.23fF
C1196 xcla1_t3 xcla1_p3 0.18fF
C1197 a_7 b_7 1.34fF
C1198 xcla0_tb1 xcla0_t21 0.45fF
C1199 xcla0_g0 xcla0_p0 1.24fF
C1200 xcla1_gb1 xcla1_p1 1.26fF
C1201 xcla0_t0 ab3 0.25fF
C1202 a_5 xcla1_tb1 0.92fF
C1203 xcla1_pb0 xcla1_t0 0.79fF
C1204 c4 s3 1.02fF
C1205 clk xa5/a_12_151# 0.02fF
C1206 xcla1_g2 vdd 0.77fF
C1207 xcla1_t2 xcla1_tb21 0.97fF
C1208 xcla1_t21 vdd 0.56fF
C1209 xcla1_gb1 xcla1_cb1 0.34fF
C1210 xcla0_tb2 xcla0_xc3n_x 0.25fF
C1211 xcla0_p1 xcla0_pb1 0.18fF
C1212 clk a_5 0.12fF
C1213 s5 xcla1_t2 0.25fF
C1214 xcla1_t3 xcla1_g2 0.86fF
C1215 b_4 a_4 1.17fF
C1216 xcla1_gb1 xcla1_xc3p_x 0.25fF
C1217 xcla0_t0 cb0 0.08fF
C1218 xcla0_gb1 xcla0_gb2 0.30fF
C1219 xcla0_c2 ab1 0.19fF
C1220 xcla0_t0 xcla0_g3 0.83fF
C1221 xcla0_tb2 xcla0_gb2 0.45fF
C1222 xcla1_gb3 b_7 0.77fF
C1223 cib4 xcla1_gb0 0.57fF
C1224 ab3 a_3 0.21fF
C1225 xqs6/n_n2 clk 0.08fF
C1226 xcla1_cb3 xcla1_tb1 0.26fF
C1227 s5 xcla1_xs1_p1 1.11fF
C1228 xcla0_tb1 xcla0_xs1_p1 0.39fF
C1229 clk s4 0.06fF
C1230 xa4/n_n2 ab4 0.04fF
C1231 xcla0_gb1 a_1 0.95fF
C1232 xcla1_gb1 xcla1_tb21 0.70fF
C1233 xcla0_gb1 gnd 0.01fF
C1234 xcla0_cb1 clk 0.12fF
C1235 xcla0_cb1 xcla0_t1 0.37fF
C1236 gnd ab0 0.03fF
C1237 xcla1_xc4_x gnd 0.17fF
C1238 xcla0_g3 a_3 0.15fF
C1239 xcla0_p0 vdd 0.35fF
C1240 xcla1_c1 xcla1_g0 0.29fF
C1241 ab6 bb6 2.26fF
C1242 xcla0_tb2 gnd 0.13fF
C1243 cb0 c_0 0.21fF
C1244 xcla0_p0 xcla0_tb0 0.43fF
C1245 xcla0_c1 clk 0.68fF
C1246 xcla0_tb32 xcla0_pb3 0.17fF
C1247 xcla0_cb1 xcla0_t3 0.23fF
C1248 xcla0_tb3 xcla0_g3 0.61fF
C1249 xcla0_tb21 xcla0_p3 0.17fF
C1250 xcla0_c1 xcla0_t1 0.59fF
C1251 xcla0_g1 xcla0_c3 0.18fF
C1252 xcla1_c1 xcla1_g21 0.19fF
C1253 xcla1_p2 vdd 0.48fF
C1254 xcla1_tb1 vdd 0.90fF
C1255 xcla0_p1 xcla0_l1 0.10fF
C1256 xrc/n_n2 clk 0.03fF
C1257 xcla0_tb32 xcla0_t2 0.39fF
C1258 clk bb2 0.45fF
C1259 xcla0_c1 xcla0_t3 0.19fF
C1260 xcla0_p3 xcla0_pb3 0.25fF
C1261 xcla0_gb2 ab1 0.19fF
C1262 xcla0_t1 vdd 1.08fF
C1263 xcla1_t0 xcla1_l0 0.09fF
C1264 s7 xcla1_c3 0.62fF
C1265 clk vdd 1.56fF
C1266 a_1 s3 0.10fF
C1267 gnd s3 0.11fF
C1268 xcla0_g0 s0 0.36fF
C1269 xcla0_gb3 xcla0_t3 0.48fF
C1270 xcla0_p3 xcla0_t2 0.29fF
C1271 xcla0_pb3 xcla0_gb32 0.42fF
C1272 xcla0_c1 xcla0_xc2n_x 0.46fF
C1273 xcla0_c3 xcla0_gb21 0.46fF
C1274 clk s1 2.73fF
C1275 xcla0_t3 vdd 1.08fF
C1276 c8 xcla1_pb1 0.29fF
C1277 gnd xcla1_g0 0.12fF
C1278 xcla0_t3 xcla0_tb0 0.26fF
C1279 c4 xcla0_xc1n_x 0.20fF
C1280 cib4 xcla1_xc1p_x 0.29fF
C1281 xcla0_t2 b_2 0.19fF
C1282 xcla1_xc1n_x vdd 0.93fF
C1283 xcla1_t2 xcla1_gb1 0.51fF
C1284 xcla0_xc2n_x vdd 0.93fF
C1285 xcla0_t2 xcla0_g2 0.36fF
C1286 xrm/n_n2 clk 0.08fF
C1287 s6 xcla1_c2 0.48fF
C1288 xcla1_c1 xcla1_l3 0.10fF
C1289 ab1 a_1 0.41fF
C1290 gnd ab1 0.01fF
C1291 xcla0_t0 bb0 1.16fF
C1292 xcla1_g21 xcla1_g2 0.48fF
C1293 bb2 ab2 1.93fF
C1294 xcla0_cb2 xcla0_p2 0.18fF
C1295 ab2 vdd 0.38fF
C1296 xcla1_g21 xcla1_t21 0.09fF
C1297 xcla0_pb3 xcla0_xs3_p1 0.62fF
C1298 xcla0_cb1 s0 0.06fF
C1299 xcla1_gb2 xcla1_t2 0.39fF
C1300 xcla0_p0 ab0 0.06fF
C1301 xcla1_tb0 a_4 1.10fF
C1302 xcla1_c2 xcla1_xs2_p1 0.33fF
C1303 gnd xcla1_l3 0.04fF
C1304 xcla1_l4 vdd 0.17fF
C1305 xcla0_t2 xcla0_c2 0.31fF
C1306 c4 xcla0_pb3 0.89fF
C1307 cib4 xcla1_p0 1.04fF
C1308 xcla1_xs3_p1 xcla1_c1 0.39fF
C1309 xcla1_tb2 xcla1_cb2 0.19fF
C1310 xcla0_g1 s2 0.31fF
C1311 xcla1_pb1 xcla1_p1 0.29fF
C1312 xcla0_g2 xcla0_pb2 0.29fF
C1313 s0 vdd 1.02fF
C1314 xcla0_g1 xcla0_l2 0.08fF
C1315 xcla0_t1 xcla0_gb1 0.45fF
C1316 xcla0_cb1 xcla0_p1 0.31fF
C1317 xb6/n_n1 b_6 0.09fF
C1318 clk ab0 0.07fF
C1319 xcla0_tb0 s0 0.96fF
C1320 xcla1_pb1 xcla1_cb1 0.48fF
C1321 xa5/a_12_151# bb5 0.02fF
C1322 xqc8/n_n2 clk 0.08fF
C1323 bb7 b_7 0.07fF
C1324 xcla1_g2 xcla1_l3 0.10fF
C1325 xcla0_cb3 xcla0_tb1 0.44fF
C1326 xcla0_g1 xcla0_pb1 1.24fF
C1327 xcla0_c1 xcla0_p1 0.26fF
C1328 s7 a_5 0.19fF
C1329 xcla1_xc1p_x xcla1_gb0 0.29fF
C1330 c_0 bb0 0.14fF
C1331 bb1 b_1 0.13fF
C1332 a_7 s4 0.17fF
C1333 a_5 bb5 0.25fF
C1334 xcla0_xs2_p1 vdd 1.49fF
C1335 b_4 xcla1_cb1 0.23fF
C1336 xcla0_cb1 bb3 0.06fF
C1337 xcla0_p1 vdd 0.35fF
C1338 xcla1_t2 xcla1_pb2 0.97fF
C1339 xcla1_gb2 xcla1_gb1 0.08fF
C1340 xcla1_xs3_p1 xcla1_p3 0.81fF
C1341 xcla0_g21 xcla0_g2 0.25fF
C1342 xa7/n_n2 clk 0.08fF
C1343 xcla1_xs3_p1 xcla1_t1 1.20fF
C1344 xcla1_g21 xcla1_p2 0.29fF
C1345 xcla0_t1 s3 0.25fF
C1346 clk s3 0.13fF
C1347 xcla0_c2 xcla0_pb2 0.19fF
C1348 mb c4 0.26fF
C1349 xcla1_g21 xcla1_tb1 0.10fF
C1350 xcla1_t0 b_4 0.92fF
C1351 xcla0_p1 s1 0.96fF
C1352 xcla0_gb21 b_0 0.15fF
C1353 xcla0_gb3 bb3 0.06fF
C1354 bb3 vdd 0.53fF
C1355 xcla1_xs3_p1 xcla1_g2 0.39fF
C1356 xcla1_c1 xcla1_g1 1.93fF
C1357 xcla1_cb3 s7 0.47fF
C1358 xcla1_gb3 s4 0.14fF
C1359 xcla0_tb0 bb3 0.68fF
C1360 xcla0_t2 xcla0_gb2 0.62fF
C1361 xcla0_c1 xcla0_xc1p_x 0.75fF
C1362 c4 cib4 0.07fF
C1363 s5 xcla1_pb1 0.12fF
C1364 xcla1_c1 xcla1_g3 0.41fF
C1365 a_7 vdd 0.40fF
C1366 ab5 b_4 0.25fF
C1367 clk ab1 0.58fF
C1368 ci4 xcla1_tb0 0.16fF
C1369 xcla0_t1 ab1 0.62fF
C1370 xcla1_xc1n_x xcla1_g0 0.85fF
C1371 xcla1_xc3n_x xcla1_c1 0.50fF
C1372 xcla1_c1 xcla1_cb2 0.88fF
C1373 xcla0_tb0 xcla0_xc1p_x 0.25fF
C1374 xcla0_g1 xcla0_l1 0.10fF
C1375 ab0 s0 0.06fF
C1376 xcla0_cb1 bb1 0.52fF
C1377 xcla1_tb1 xcla1_l3 0.10fF
C1378 gnd xcla1_g1 0.10fF
C1379 clk xb6/n_n2 0.08fF
C1380 s7 vdd 1.02fF
C1381 xcla0_l3 s2 0.10fF
C1382 xcla0_xg21n_x b_0 0.22fF
C1383 xcla1_pb3 xcla1_c3 0.18fF
C1384 xcla1_g1 xcla1_p3 0.26fF
C1385 bb5 vdd 0.33fF
C1386 xcla0_t2 a_1 0.06fF
C1387 xcla0_tb21 xcla0_xc3p_x 0.26fF
C1388 xcla0_t2 gnd 0.01fF
C1389 xcla1_g3 gnd 0.10fF
C1390 xcla1_g1 xcla1_t1 1.02fF
C1391 xcla0_g1 b_1 0.82fF
C1392 xcla1_gb3 vdd 0.78fF
C1393 xcla0_l0 gnd 0.04fF
C1394 xcla1_g3 xcla1_p3 1.06fF
C1395 xcla0_pb3 xcla0_xc3p_x 0.20fF
C1396 xcla0_pb2 xcla0_gb2 1.18fF
C1397 xcla1_tb2 xcla1_xg21p_x 0.51fF
C1398 xcla1_cb2 gnd 0.04fF
C1399 xcla1_g2 xcla1_g1 2.10fF
C1400 xcla1_t2 xcla1_pb1 0.17fF
C1401 xcla1_gb2 xcla1_pb2 1.05fF
C1402 bb1 vdd 0.38fF
C1403 xcla1_c2 xcla1_gb21 0.08fF
C1404 xcla1_t3 xcla1_gb3 0.73fF
C1405 xcla1_g1 xcla1_t21 0.18fF
C1406 b_6 vdd 0.50fF
C1407 xcla0_t2 xcla0_xc3p_x 0.48fF
C1408 xcla0_g21 xcla0_xc3n_x 0.52fF
C1409 xcla1_gb32 xcla1_xg32n_x 1.74fF
C1410 xcla0_t21 xcla0_pb1 0.42fF
C1411 xqs5/n_n2 clk 0.08fF
C1412 xcla1_c1 cib4 0.78fF
C1413 xcla1_g3 xcla1_g2 0.24fF
C1414 clk a5 0.23fF
C1415 xcla1_cb2 xcla1_t1 0.59fF
C1416 xcla0_g0 cb0 0.16fF
C1417 xcla1_gb1 b_5 1.03fF
C1418 mb gnd 0.04fF
C1419 xcla1_xs3_p1 clk 0.06fF
C1420 xcla1_xc3n_x xcla1_g2 0.29fF
C1421 xcla1_xc3n_x xcla1_t21 0.63fF
C1422 xcla1_cb2 xcla1_t21 0.35fF
C1423 xcla1_pb1 xcla1_xs1_p1 0.25fF
C1424 xcla1_tb3 b_4 0.04fF
C1425 bb4 vdd 0.38fF
C1426 xcla1_xg21n_x xcla1_gb21 1.89fF
C1427 xcla0_g21 xcla0_gb2 1.25fF
C1428 xcla0_cb1 ab3 0.06fF
C1429 xcla1_c2 xcla1_cb1 0.63fF
C1430 cib4 gnd 0.07fF
C1431 xcla1_tb0 xcla1_cb1 1.01fF
C1432 xcla0_pb1 xcla0_xs1_p1 1.30fF
C1433 xcla0_t0 xcla0_gb0 0.74fF
C1434 xcla1_c3 xcla1_gb21 0.38fF
C1435 xcla1_pb1 xcla1_gb1 0.82fF
C1436 ab6 gnd 0.04fF
C1437 xcla0_cb1 xcla0_g1 0.43fF
C1438 xqc4/n_n2 clk 0.08fF
C1439 clk xa4/n_n2 0.08fF
C1440 xcla0_xs0_p1 c_0 1.13fF
C1441 s6 vdd 0.89fF
C1442 xcla1_t0 xcla1_tb0 0.29fF
C1443 ab3 vdd 0.53fF
C1444 xcla0_g21 gnd 0.05fF
C1445 xcla0_tb0 ab3 0.25fF
C1446 xcla0_tb32 xcla0_p3 0.51fF
C1447 xcla0_c1 cb0 1.12fF
C1448 xcla0_cb1 xcla0_g3 0.14fF
C1449 xcla1_c1 ab7 0.26fF
C1450 xcla0_g1 xcla0_c1 0.41fF
C1451 xcla0_tb21 xcla0_t1 0.32fF
C1452 xcla0_cb2 xcla0_c3 0.36fF
C1453 xcla1_g1 xcla1_tb1 0.82fF
C1454 xcla1_xc2p_x xcla1_gb21 0.08fF
C1455 xcla1_p1 xcla1_c3 0.23fF
C1456 ab6 xcla1_g2 0.90fF
C1457 xcla0_pb3 clk 0.06fF
C1458 xcla0_tb32 xcla0_gb32 0.08fF
C1459 clk xcla1_g1 0.12fF
C1460 xcla0_cb1 xcla0_gb21 0.99fF
C1461 xcla0_t1 xcla0_pb3 1.04fF
C1462 cb0 vdd 0.38fF
C1463 xcla0_g1 vdd 1.33fF
C1464 a_4 vdd 0.38fF
C1465 xcla1_c3 xcla1_cb1 0.69fF
C1466 xcla1_c1 xcla1_gb0 0.52fF
C1467 xcla0_tb0 cb0 0.97fF
C1468 xcla1_xs2_p1 vdd 1.29fF
C1469 bb7 s4 0.33fF
C1470 xcla1_xc3n_x xcla1_tb1 0.37fF
C1471 xcla1_c3 xcla1_xc3p_x 0.51fF
C1472 xcla0_t2 clk 0.12fF
C1473 xcla0_c1 xcla0_gb21 0.25fF
C1474 xcla0_pb3 xcla0_t3 0.84fF
C1475 xcla0_g3 xcla0_gb3 0.30fF
C1476 xcla0_g1 s1 0.35fF
C1477 xcla1_p2 xcla1_cb2 0.10fF
C1478 xcla1_cb2 xcla1_tb1 0.29fF
C1479 xcla0_t1 xcla0_t2 1.90fF
C1480 xcla0_p3 xcla0_gb32 0.10fF
C1481 xcla0_g3 vdd 0.77fF
C1482 xcla0_g3 xcla0_tb0 0.25fF
C1483 ab7 gnd 0.02fF
C1484 xcla0_t3 xcla0_t2 0.45fF
C1485 xcla1_cb2 clk 0.06fF
C1486 xcla0_gb21 vdd 1.28fF
C1487 xcla1_cb3 xcla1_pb3 0.48fF
C1488 xcla1_xc2p_x xcla1_cb1 0.44fF
C1489 xcla1_xg21p_x gnd 0.04fF
C1490 xcla0_xg21p_x gnd 2.23fF
C1491 xcla0_xc2p_x gnd 1.76fF
C1492 xcla0_xc1p_x gnd 1.75fF
C1493 xcla0_gb2 gnd 10.56fF
C1494 xcla0_xs2_p1 gnd 1.79fF
C1495 xcla0_xg21n_x gnd 1.91fF
C1496 xcla0_pb2 gnd 3.99fF
C1497 xcla0_p2 gnd 3.86fF
C1498 xcla0_c2 gnd 5.28fF
C1499 xcla0_xg32n_x gnd 1.40fF
C1500 xcla0_l0 gnd 0.60fF
C1501 xcla0_gb0 gnd 5.23fF
C1502 xcla0_g2 gnd 15.68fF
C1503 xcla0_tb0 gnd 8.22fF
C1504 xcla0_xs0_p1 gnd 2.40fF
C1505 xcla0_pb0 gnd 3.93fF
C1506 xcla0_p0 gnd 2.88fF
C1507 xcla0_xc3p_x gnd 1.76fF
C1508 xcla0_xc4_x gnd 1.75fF
C1509 xcla0_l1 gnd 0.55fF
C1510 xcla0_xs1_p1 gnd 2.08fF
C1511 xcla0_xc3n_x gnd 1.42fF
C1512 xcla0_pb1 gnd 4.76fF
C1513 xcla0_p1 gnd 2.92fF
C1514 xcla0_tb2 gnd 7.31fF
C1515 xcla0_t21 gnd 2.09fF
C1516 xcla0_g21 gnd 3.44fF
C1517 xcla0_tb1 gnd 8.12fF
C1518 xcla0_l2 gnd 0.37fF
C1519 xcla0_gb1 gnd 6.91fF
C1520 xcla0_l3 gnd 0.52fF
C1521 xcla0_xs3_p1 gnd 2.13fF
C1522 xcla0_xc2n_x gnd 0.97fF
C1523 xcla0_gb21 gnd 3.86fF
C1524 xcla0_t2 gnd 17.23fF
C1525 xcla0_gb32 gnd 5.60fF
C1526 xcla0_t3 gnd 7.44fF
C1527 xcla0_gb3 gnd 2.24fF
C1528 xcla0_g3 gnd 5.02fF
C1529 xcla0_pb3 gnd 9.42fF
C1530 xcla0_cb3 gnd 6.98fF
C1531 xcla0_p3 gnd 6.97fF
C1532 xcla0_c3 gnd 4.12fF
C1533 xcla0_t1 gnd 9.58fF
C1534 xcla0_c1 gnd 12.79fF
C1535 xcla0_g1 gnd 17.90fF
C1536 xcla0_tb21 gnd 2.11fF
C1537 xcla0_cb2 gnd 7.43fF
C1538 xcla0_tb32 gnd 2.14fF
C1539 xcla0_tb3 gnd 3.35fF
C1540 xcla0_cb1 gnd 25.28fF
C1541 xcla0_xc1n_x gnd 1.36fF
C1542 xcla0_l4 gnd 0.47fF
C1543 xcla0_t0 gnd 5.33fF
C1544 xcla0_g0 gnd 4.36fF
C1545 xcla1_xg21p_x gnd 2.06fF
C1546 xcla1_xc1p_x gnd 1.74fF
C1547 xcla1_xg21n_x gnd 1.14fF
C1548 xcla1_xc3n_x gnd 1.61fF
C1549 xcla1_l3 gnd 0.57fF
C1550 xcla1_g21 gnd 6.54fF
C1551 xcla1_xs3_p1 gnd 2.69fF
C1552 xcla1_cb3 gnd 5.41fF
C1553 xcla1_pb3 gnd 4.76fF
C1554 xcla1_p3 gnd 4.64fF
C1555 xcla1_xg32n_x gnd 0.96fF
C1556 xcla1_g2 gnd 12.96fF
C1557 xcla1_tb0 gnd 4.76fF
C1558 xcla1_xc1n_x gnd 1.23fF
C1559 xcla1_g0 gnd 7.80fF
C1560 xcla1_xc2p_x gnd 2.33fF
C1561 xcla1_xc3p_x gnd 2.11fF
C1562 xcla1_xc4_x gnd 1.75fF
C1563 xcla1_l2 gnd 0.57fF
C1564 xcla1_gb2 gnd 6.59fF
C1565 xcla1_xs2_p1 gnd 1.73fF
C1566 xcla1_t21 gnd 4.12fF
C1567 xcla1_c3 gnd 4.92fF
C1568 xcla1_l4 gnd 0.49fF
C1569 xcla1_gb1 gnd 14.47fF
C1570 xcla1_gb21 gnd 5.88fF
C1571 xcla1_l1 gnd 0.41fF
C1572 xcla1_xs1_p1 gnd 1.36fF
C1573 xcla1_xc2n_x gnd 1.23fF
C1574 xcla1_pb2 gnd 3.32fF
C1575 xcla1_p2 gnd 3.18fF
C1576 xcla1_c2 gnd 3.11fF
C1577 xcla1_tb2 gnd 9.20fF
C1578 xcla1_tb1 gnd 6.61fF
C1579 xcla1_tb21 gnd 2.63fF
C1580 xcla1_pb1 gnd 2.48fF
C1581 xcla1_cb1 gnd 19.85fF
C1582 xcla1_p1 gnd 6.02fF
C1583 xcla1_t1 gnd 7.63fF
C1584 xcla1_c1 gnd 13.46fF
C1585 xcla1_g1 gnd 15.06fF
C1586 xcla1_g3 gnd 4.56fF
C1587 xcla1_gb32 gnd 6.74fF
C1588 xcla1_t2 gnd 19.95fF
C1589 xcla1_t3 gnd 6.30fF
C1590 xcla1_cb2 gnd 12.82fF
C1591 xcla1_tb32 gnd 3.44fF
C1592 xcla1_tb3 gnd 5.66fF
C1593 xcla1_gb3 gnd 7.20fF
C1594 xcla1_l0 gnd 0.49fF
C1595 xcla1_gb0 gnd 4.21fF
C1596 xcla1_t0 gnd 8.20fF
C1597 xcla1_xs0_p1 gnd 2.29fF
C1598 xcla1_pb0 gnd 2.28fF
C1599 xcla1_p0 gnd 3.18fF
C1600 qc4 gnd 0.01fF
C1601 ci4 gnd 4.38fF
C1602 cib4 gnd 5.30fF
C1603 c4 gnd 29.68fF
C1604 qs7 gnd 0.01fF
C1605 s7 gnd 10.11fF
C1606 qs6 gnd 0.01fF
C1607 s6 gnd 10.83fF
C1608 m_q gnd 0.18fF
C1609 mode gnd 0.01fF
C1610 mb gnd 0.13fF
C1611 a_7 gnd 3.16fF
C1612 a7 gnd 0.01fF
C1613 ab7 gnd 8.76fF
C1614 qs5 gnd 0.01fF
C1615 s5 gnd 2.99fF
C1616 a_6 gnd 3.11fF
C1617 a6 gnd 0.01fF
C1618 ab6 gnd 4.17fF
C1619 qs4 gnd 0.01fF
C1620 s4 gnd 9.14fF
C1621 b_7 gnd 3.88fF
C1622 b7 gnd 0.01fF
C1623 bb7 gnd 4.68fF
C1624 qs3 gnd 0.01fF
C1625 s3 gnd 7.33fF
C1626 a_5 gnd 3.21fF
C1627 a5 gnd 0.01fF
C1628 ab5 gnd 5.54fF
C1629 b_6 gnd 4.92fF
C1630 b6 gnd -0.01fF
C1631 bb6 gnd 5.42fF
C1632 a_4 gnd 5.28fF
C1633 a4 gnd 0.01fF
C1634 ab4 gnd 3.27fF
C1635 qs2 gnd 0.01fF
C1636 s2 gnd 7.17fF
C1637 b_5 gnd 4.96fF
C1638 b5 gnd 0.01fF
C1639 bb5 gnd 8.04fF
C1640 a_3 gnd 8.43fF
C1641 a3 gnd 0.01fF
C1642 ab3 gnd 4.92fF
C1643 b_4 gnd 8.67fF
C1644 b4 gnd -0.11fF
C1645 bb4 gnd 4.84fF
C1646 qs1 gnd 0.01fF
C1647 s1 gnd 12.19fF
C1648 a_2 gnd 3.64fF
C1649 a2 gnd 0.01fF
C1650 ab2 gnd 3.66fF
C1651 b_3 gnd 4.82fF
C1652 b3 gnd 0.01fF
C1653 bb3 gnd 4.07fF
C1654 qs0 gnd 0.01fF
C1655 s0 gnd 11.28fF
C1656 a_1 gnd 4.91fF
C1657 a1 gnd 0.01fF
C1658 ab1 gnd 4.97fF
C1659 b_2 gnd 6.38fF
C1660 b2 gnd -0.01fF
C1661 bb2 gnd 5.15fF
C1662 a_0 gnd 4.58fF
C1663 a0 gnd 0.01fF
C1664 ab0 gnd 7.40fF
C1665 vdd gnd 1264.49fF
C1666 b_0 gnd 2.75fF
C1667 b0 gnd -0.06fF
C1668 bb0 gnd 10.04fF
C1669 b_1 gnd 3.68fF
C1670 b1 gnd 0.01fF
C1671 bb1 gnd 4.03fF
C1672 c_0 gnd 3.93fF
C1673 clk gnd -91.96fF
C1674 c0 gnd 0.01fF
C1675 cb0 gnd 11.70fF
C1676 gnd gnd 1.11fF
C1677 qc8 gnd 0.01fF
C1678 c8 gnd 19.55fF
.ends
.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 mode clk qs0 qs1 qs2 qs3 qs4 qs5 qs6 qs7 qc4 qc8 vdd gnd
Xm clk c0 a0 b0 a1 b1 a2 b2 a3 b3 qs0 qs1 qs2 qs3 qc4 mode a4 b4 a5 b5
+ a6 b6 a7 b7 qs4 qs5 qs6 qs7 qc8 gnd vdd simd8_m
.ends simd8
