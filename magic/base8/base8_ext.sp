* post-layout netlist extracted by Magic from base8.mag (hierarchical: dff cell x 14, all parasitic C)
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
C0 QB clk 0.29fF
C1 D clk 0.19fF
C2 vdd QB 0.47fF
C3 n_n1 gnd 0.04fF
C4 vdd Q 0.34fF
C5 n_n1 D 0.16fF
C6 vdd D 0.13fF
C7 QB Q 0.39fF
C8 clk n_n2 0.84fF
C9 gnd QB 0.33fF
C10 gnd Q 0.04fF
C11 n_n1 n_n2 0.62fF
C12 vdd n_n2 0.31fF
C13 n_n1 clk 0.53fF
C14 vdd clk 0.26fF
C15 QB n_n2 0.47fF
C16 vdd n_n1 0.45fF
C17 Q gnd -0.30fF
C18 clk gnd 0.61fF
C19 D gnd 0.28fF
C20 QB gnd 0.71fF
C21 gnd gnd 2.01fF
C22 n_n1 gnd 0.81fF
C23 n_n2 gnd 1.35fF
C24 vdd gnd 37.52fF
.ends
.subckt cbase C CIB gnd vdd
M1000 CIB C vdd vdd CMOSP w=3.24u l=0.18u
+ ad=1.458p pd=7.38u as=1.458p ps=7.38u
M1001 CIB C gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0.729p pd=4.14u as=0.729p ps=4.14u
C0 CIB C 0.30fF
C1 CIB gnd 0.04fF
C2 vdd C 0.13fF
C3 vdd CIB 0.22fF
C4 CIB gnd 0.45fF
C5 C gnd 0.48fF
C6 gnd gnd 0.80fF
C7 vdd gnd 14.22fF
.ends
.subckt base8_m clk c0 a0 b0 a1 b1 a2 b2 a3 b3 qs0 qs1 qs2 qs3 qc4 a4 b4 a5 b5 a6 b6
+ a7 b7 qs4 qs5 qs6 qs7 qc8 gnd vdd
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
Xxqs3 s3 clk qs3 xqs3/QB xqs3/a_12_151# gnd xqs3/a_75_18# vdd xqs3/n_n1 xqs3/n_n2
+ dff
Xxa5 a5 clk a_5 ab5 xa5/a_12_151# gnd xa5/a_75_18# vdd xa5/n_n1 xa5/n_n2 dff
Xxb7 b7 clk b_7 bb7 xb7/a_12_151# gnd xb7/a_75_18# vdd xb7/n_n1 xb7/n_n2 dff
Xxqs4 s4 clk qs4 xqs4/QB xqs4/a_12_151# gnd xqs4/a_75_18# vdd xqs4/n_n1 xqs4/n_n2
+ dff
Xxa6 a6 clk a_6 ab6 xa6/a_12_151# gnd xa6/a_75_18# vdd xa6/n_n1 xa6/n_n2 dff
Xxqs5 s5 clk qs5 xqs5/QB xqs5/a_12_151# gnd xqs5/a_75_18# vdd xqs5/n_n1 xqs5/n_n2
+ dff
Xxa7 a7 clk a_7 ab7 xa7/a_12_151# gnd xa7/a_75_18# vdd xa7/n_n1 xa7/n_n2 dff
Xxqs6 s6 clk qs6 xqs6/QB xqs6/a_12_151# gnd xqs6/a_75_18# vdd xqs6/n_n1 xqs6/n_n2
+ dff
Xxqs7 s7 clk qs7 xqs7/QB xqs7/a_12_151# gnd xqs7/a_75_18# vdd xqs7/n_n1 xqs7/n_n2
+ dff
Xxcb c4 cib4 gnd vdd cbase
Xxqc4 c4 clk qc4 xqc4/QB xqc4/a_12_151# gnd xqc4/a_75_18# vdd xqc4/n_n1 xqc4/n_n2
+ dff
M1000 xcla0_g3 ab3 a_228_833# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1001 gnd xcla1_t21 a_1074_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=150.336p pd=790.56u as=2.0412p ps=7.74u
M1002 a_1227_655# xcla0_c1 s1 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1003 xcla0_l0 s0 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=300.672p ps=1460.52u
M1004 a_174_1987# xcla1_tb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1005 gnd xcla0_pb1 a_1317_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1006 xcla0_l2 s2 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1007 gnd xcla1_pb3 a_1209_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1008 xcla0_gb3 a_3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1009 xcla0_l1 s1 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1010 xcla1_pb0 xcla1_t0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1011 s3 xcla0_p3 xcla0_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1012 gnd xcla1_t0 a_624_1818# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1013 xcla1_l1 s5 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1014 a_228_833# bb3 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1015 xcla1_p2 xcla1_g2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1016 c8 xcla1_tb32 xcla1_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1017 xcla1_tb3 a_7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1018 xcla1_tb1 b_5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1019 xcla0_p1 xcla0_tb1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1020 a_1794_489# b_2 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1021 xcla1_pb1 xcla1_gb1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1022 a_1317_655# xcla0_cb1 s1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1023 xcla0_tb1 a_1 a_1479_489# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1024 xcla1_pb3 xcla1_t3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1025 c8 xcla1_cb2 xcla1_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1026 gnd b_0 a_597_317# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1027 xcla1_p0 xcla1_g0 a_174_1987# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1028 xcla1_xs3_p1 xcla1_pb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1029 xcla1_g21 xcla1_tb2 xcla1_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1030 a_309_1830# xcla1_t0 xcla1_pb0 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1031 xcla1_c3 xcla1_cb1 xcla1_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1032 a_822_329# xcla0_t2 xcla0_tb21 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=1.458p ps=7.38u
M1033 xcla0_g2 ab2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1034 xcla0_xs3_p1 xcla0_pb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1035 gnd xcla0_p0 a_201_329# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1036 xcla0_c2 xcla0_tb1 xcla0_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1037 a_1101_317# ab1 xcla0_t1 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1038 xcla0_tb2 a_2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1039 a_1479_489# b_1 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1040 xcla1_xg32n_x xcla1_g3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1041 a_12_643# a_3 xcla0_gb3 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1042 xcla1_xg21n_x xcla1_g2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1043 a_66_1987# b_4 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1044 s5 xcla1_p1 xcla1_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1045 xcla0_tb3 a_3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1046 xcla1_g1 bb5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1047 s5 xcla1_c1 xcla1_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1048 xcla0_t2 ab2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1049 xcla1_p0 xcla1_g0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1050 gnd xcla1_gb0 a_309_1830# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1051 xcla1_c2 xcla1_gb1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1052 xcla1_l2 s6 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1053 xcla1_xs2_p1 xcla1_pb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1054 xcla1_gb3 a_7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1055 a_1173_2153# xcla1_c3 s7 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1056 xcla0_tb1 a_1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1057 xcla1_tb0 a_4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1058 gnd xcla0_pb2 a_1794_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1059 s3 xcla0_c3 xcla0_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1060 xcla1_tb0 a_4 a_66_1987# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1061 xcla0_gb1 b_1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1062 s0 c_0 xcla0_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1063 xcla0_cb3 xcla0_g21 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1064 xcla0_g2 ab2 a_1758_489# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1065 xcla1_cb1 xcla1_t0 xcla1_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1066 xcla1_cb3 xcla1_t21 xcla1_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1067 xcla1_pb0 xcla1_gb0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1068 a_822_2165# xcla1_t1 xcla1_pb1 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1069 a_201_2340# xcla1_tb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1070 xcla0_gb21 xcla0_g1 xcla0_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1071 gnd xcla1_p3 a_1173_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1072 c4 xcla0_gb32 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1073 xcla0_xg32n_x xcla0_g3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1074 xcla1_xc4_x xcla1_gb32 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1075 xcla1_tb3 b_7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1076 gnd bb2 a_1371_317# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1077 a_507_2340# bb7 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1078 a_1758_489# bb2 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1079 a_363_2141# a_7 xcla1_gb3 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1080 xcla0_gb0 a_0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1081 xcla1_pb3 xcla1_gb3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1082 gnd xcla1_pb2 a_1452_1818# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1083 xcla0_pb0 xcla0_gb0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1084 xcla1_xg21p_x xcla1_gb2 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1085 xcla0_p3 xcla0_g3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1086 xcla1_gb32 xcla1_t3 xcla1_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1087 xcla1_xc1n_x xcla1_g0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1088 a_1371_317# ab2 xcla0_t2 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1089 xcla0_xc1n_x xcla0_g0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1090 xcla1_gb32 xcla1_g3 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1091 xcla1_gb21 xcla1_g2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1092 xcla0_g2 bb2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1093 xcla1_gb21 xcla1_g1 xcla1_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1094 xcla1_g3 ab7 a_507_2340# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1095 xcla0_g3 ab3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1096 a_741_2153# xcla1_c1 s5 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1097 xcla1_gb1 b_5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1098 xcla1_p3 xcla1_tb3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1099 gnd xcla0_p3 a_507_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1100 xcla1_xs1_p1 xcla1_cb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1101 gnd b_7 a_363_2141# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1102 a_1317_1987# xcla1_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1103 s4 c4 xcla1_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1104 xcla1_t3 ab7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1105 xcla0_gb1 a_1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1106 xcla0_t0 bb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1107 a_1317_2165# xcla1_t3 xcla1_pb3 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1108 gnd xcla0_t2 a_804_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1109 xcla0_cb2 xcla0_t1 xcla0_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1110 a_507_655# xcla0_c3 s3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1111 xcla1_gb2 a_6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1112 xcla0_p1 xcla0_g1 a_1371_833# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1113 gnd xcla1_p1 a_741_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1114 gnd xcla0_pb3 a_597_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1115 s2 xcla0_p2 xcla0_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1116 xcla0_g21 xcla0_gb1 a_1929_489# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1117 xcla1_t1 bb5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1118 xcla0_c1 cb0 a_768_489# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1119 xcla0_l4 c4 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1120 xcla1_c2 xcla1_cb1 a_1317_1987# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1121 xcla1_c2 xcla1_cb1 xcla1_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1122 xcla1_t1 ab5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1123 a_597_317# a_0 xcla0_gb0 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1124 gnd xcla1_gb3 a_1317_2165# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1125 a_804_655# xcla0_g1 xcla0_gb21 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1126 xcla0_t1 bb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1127 c4 xcla0_cb2 xcla0_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1128 xcla1_c1 xcla1_tb0 xcla1_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1129 xcla1_t0 ab4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1130 xcla0_p2 xcla0_g2 a_1668_833# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1131 xcla0_tb0 b_0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1132 xcla0_gb32 xcla0_g3 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1133 a_1371_833# xcla0_tb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1134 xcla0_g3 bb3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1135 xcla0_xc4_x xcla0_gb32 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1136 a_453_2141# ab7 xcla1_t3 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1137 a_1929_489# xcla0_tb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1138 a_768_489# xcla0_tb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1139 a_201_329# c_0 s0 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1140 gnd b_1 a_1641_317# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1141 xcla1_l3 s7 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1142 xcla0_g1 bb1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1143 s7 xcla1_p3 xcla1_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1144 a_1668_833# xcla0_tb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1145 xcla1_t21 xcla1_tb1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=1.458p pd=8.28u as=0p ps=0u
M1146 xcla0_tb0 a_0 a_651_489# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1147 xcla0_t3 bb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1148 a_1902_2153# xcla1_g2 xcla1_gb32 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1149 a_1101_1987# xcla1_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1150 a_1506_2340# xcla1_tb21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1151 xcla0_l3 s3 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1152 xcla1_tb32 xcla1_t3 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1153 a_1641_317# a_1 xcla0_gb1 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1154 xcla1_l4 c8 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1155 gnd bb7 a_453_2141# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1156 a_1668_2153# xcla1_g1 xcla1_gb21 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1157 xcla0_g1 ab1 a_1047_489# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1158 xcla1_gb21 xcla1_t2 xcla1_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1159 xcla1_l0 s4 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1160 a_507_1987# xcla1_tb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1161 xcla1_xs1_p1 xcla1_pb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1162 xcla0_cb2 xcla0_c1 xcla0_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1163 a_1794_655# xcla0_cb2 s2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1164 xcla1_p2 xcla1_tb2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1165 a_651_489# b_0 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1166 xcla0_tb2 b_2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1167 a_12_2153# c4 s4 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1168 xcla0_xg21p_x xcla0_gb2 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=0p ps=0u
M1169 a_1812_1806# a_6 xcla1_gb2 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1170 xcla0_xc1p_x xcla0_gb0 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=0p ps=0u
M1171 xcla1_g3 ab7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1172 xcla0_cb3 xcla0_t21 xcla0_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1173 xcla0_cb1 xcla0_g0 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1174 xcla1_cb1 xcla1_g0 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1175 s2 xcla0_c2 xcla0_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1176 xcla0_l0 s0 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1177 xcla0_xs3_p1 xcla0_cb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1178 a_741_1806# ab5 xcla1_t1 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1179 xcla1_xc2n_x xcla1_g1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1180 xcla0_l2 s2 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1181 xcla0_p0 xcla0_g0 a_12_489# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1182 xcla1_c3 xcla1_cb1 a_1506_2340# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1183 a_1902_1987# b_6 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1184 a_1047_489# bb1 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1185 xcla0_t2 bb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1186 xcla1_gb1 a_5 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1187 xcla0_pb2 xcla0_gb2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1188 gnd xcla1_t2 a_1668_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1189 xcla1_tb21 xcla1_t1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1190 xcla1_xc2p_x xcla1_gb1 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1191 a_363_1806# ab4 xcla1_t0 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1192 xcla1_t2 ab6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1193 xcla0_pb3 xcla0_t3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1194 a_777_2153# xcla1_cb1 s5 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1195 xcla0_tb0 a_0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1196 xcla1_p1 xcla1_g1 a_507_1987# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1197 gnd xcla1_gb1 a_822_2165# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1198 s6 xcla1_c2 xcla1_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1199 xcla0_p0 xcla0_tb0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1200 xcla1_c2 xcla1_tb1 xcla1_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1201 xcla0_c1 xcla0_gb0 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1202 xcla0_gb2 b_2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1203 a_453_1987# bb4 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1204 xcla0_pb1 xcla0_gb1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1205 xcla1_gb0 a_4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1206 xcla1_gb32 xcla1_g2 xcla1_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1207 xcla0_g1 ab1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1208 xcla1_tb2 a_6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1209 gnd bb5 a_741_1806# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1210 a_624_2340# xcla1_tb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1211 xcla0_t21 xcla0_tb2 a_1533_489# vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=4.0824p ps=14.22u
M1212 xcla1_p0 xcla1_tb0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1213 gnd bb4 a_363_1806# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1214 gnd xcla1_pb1 a_777_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1215 xcla1_gb3 b_7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1216 c4 xcla0_cb2 a_1173_833# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1217 xcla0_l1 s1 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1218 a_777_1987# bb5 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1219 xcla0_cb1 xcla0_t0 xcla0_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1220 xcla1_g0 ab4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1221 xcla0_xs2_p1 xcla0_pb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1222 xcla1_p1 xcla1_g1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1223 xcla1_g0 ab4 a_453_1987# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1224 xcla0_xg21n_x xcla0_g2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1225 xcla0_xc2n_x xcla0_g1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1226 xcla1_c3 xcla1_tb21 xcla1_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1227 gnd xcla0_p2 a_1758_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1228 a_1533_489# xcla0_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1229 xcla0_g21 xcla0_tb2 xcla0_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1230 a_1758_2153# xcla1_t3 xcla1_tb32 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=1.458p ps=7.38u
M1231 xcla0_c1 xcla0_tb0 xcla0_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1232 xcla0_tb32 xcla0_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1233 xcla1_c1 cib4 a_201_2340# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1234 xcla0_cb3 xcla0_c1 xcla0_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1235 xcla1_tb32 xcla1_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1236 xcla1_p3 xcla1_g3 a_624_2340# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1237 xcla0_p2 xcla0_tb2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1238 xcla1_xc3n_x xcla1_g21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1239 a_1173_833# xcla0_tb32 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1240 xcla1_g1 ab5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1241 xcla1_xs0_p1 xcla1_pb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1242 gnd xcla0_t1 a_957_329# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1243 xcla1_g1 ab5 a_777_1987# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1244 xcla0_pb2 xcla0_t2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1245 a_831_1806# a_5 xcla1_gb1 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1246 xcla1_t21 xcla1_tb2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1247 a_1758_655# xcla0_c2 s2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1248 xcla1_l2 s6 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1249 a_597_655# xcla0_cb3 s3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1250 xcla1_g3 bb7 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1251 xcla0_gb3 b_3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1252 a_1668_1806# ab6 xcla1_t2 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1253 xcla1_cb2 xcla1_g1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1254 xcla0_pb0 xcla0_t0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1255 gnd xcla0_gb0 a_363_341# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1256 xcla1_cb2 xcla1_c1 xcla1_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1257 gnd xcla1_t2 a_1758_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1258 xcla0_gb2 a_2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1259 xcla1_pb2 xcla1_t2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1260 xcla0_pb1 xcla0_t1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1261 xcla1_tb21 xcla1_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1262 a_12_1806# a_4 xcla1_gb0 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1263 a_1758_1987# bb6 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1264 gnd xcla0_gb1 a_1317_341# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1265 a_957_329# xcla0_c1 xcla0_cb2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1266 xcla1_t2 bb6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1267 gnd b_5 a_831_1806# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1268 a_363_341# xcla0_t0 xcla0_pb0 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1269 xcla1_l3 s7 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1270 xcla0_p1 xcla0_g1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1271 gnd bb6 a_1668_1806# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1272 xcla0_t0 ab0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1273 xcla0_gb32 xcla0_t3 xcla0_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1274 a_1506_1830# xcla1_t2 xcla1_pb2 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1275 a_1317_341# xcla0_t1 xcla0_pb1 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1276 xcla0_cb1 c_0 xcla0_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1277 gnd xcla0_gb3 a_66_667# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1278 xcla0_c3 xcla0_gb21 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1279 xcla1_g2 ab6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1280 xcla1_g21 xcla1_gb2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1281 xcla0_xc2p_x xcla0_gb1 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1282 s1 xcla0_p1 xcla0_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1283 xcla1_g2 ab6 a_1758_1987# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1284 xcla1_t3 bb7 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1285 xcla0_c3 xcla0_cb1 a_741_833# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1286 s4 xcla1_p0 xcla1_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1287 xcla1_xs2_p1 xcla1_cb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1288 xcla0_c1 cb0 xcla0_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1289 a_1353_1818# xcla1_c2 s6 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1290 xcla0_tb32 xcla0_t3 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1291 gnd xcla1_t3 a_1902_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1292 xcla0_tb3 b_3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1293 xcla0_p2 xcla0_g2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1294 xcla0_c3 xcla0_tb21 xcla0_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1295 xcla1_l4 c8 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1296 gnd b_2 a_2046_317# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1297 xcla0_gb21 xcla0_g2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1298 xcla1_p1 xcla1_tb1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1299 xcla1_l1 s5 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1300 a_66_667# xcla0_t3 xcla0_pb3 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1301 xcla1_gb2 b_6 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1302 gnd xcla1_gb2 a_1506_1830# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1303 xcla1_xc3p_x xcla1_gb21 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1304 a_741_833# xcla0_tb21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1305 xcla0_tb2 a_2 a_1794_489# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1306 gnd xcla0_t21 a_1227_329# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1307 xcla0_xs1_p1 xcla0_pb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1308 xcla0_tb1 b_1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1309 xcla0_xs0_p1 xcla0_pb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1310 xcla1_cb3 xcla1_g21 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1311 gnd xcla1_p0 a_12_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1312 c4 xcla0_tb32 xcla0_xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1313 gnd b_6 a_1812_1806# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1314 xcla1_cb1 c4 xcla1_xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1315 xcla0_g21 xcla0_gb2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1316 xcla1_cb3 xcla1_c1 xcla1_xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1317 a_2046_317# a_2 xcla0_gb2 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1318 gnd xcla1_p2 a_1353_1818# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1319 gnd bb0 a_453_317# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1320 gnd xcla0_t1 a_822_329# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1321 xcla1_c1 xcla1_gb0 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1322 a_12_489# xcla0_tb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1323 xcla1_tb2 a_6 a_1902_1987# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1324 xcla1_t0 bb4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1325 xcla0_cb2 xcla0_g1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1326 xcla0_t21 xcla0_tb2 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=1.458p pd=8.28u as=0p ps=0u
M1327 s0 xcla0_p0 xcla0_xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1328 gnd bb1 a_1101_317# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1329 a_1227_329# xcla0_c1 xcla0_cb3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1330 gnd b_3 a_12_643# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1331 a_309_2340# b_7 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1332 a_957_2153# xcla1_c1 xcla1_cb2 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1333 xcla0_l4 c4 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1334 xcla0_t3 ab3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1335 xcla1_cb2 xcla1_t1 xcla1_xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1336 xcla0_gb21 xcla0_t2 xcla0_xg21n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1337 a_1371_2153# xcla1_t2 xcla1_tb21 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=1.458p ps=7.38u
M1338 xcla1_t21 xcla1_tb2 a_1101_1987# vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=0p ps=0u
M1339 xcla1_pb2 xcla1_gb2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1340 gnd xcla0_gb2 a_1929_667# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1341 a_453_317# ab0 xcla0_t0 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1342 xcla0_gb32 xcla0_g2 xcla0_xg32n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1343 xcla0_c2 xcla0_gb1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1344 a_1047_1987# b_5 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1345 xcla0_tb3 a_3 a_363_833# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1346 s1 xcla0_c1 xcla0_xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1347 xcla0_g0 bb0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1348 gnd xcla0_t2 a_1047_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1349 xcla0_gb0 b_0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1350 gnd bb3 a_174_643# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1351 xcla1_tb3 a_7 a_309_2340# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1352 gnd xcla0_t0 a_147_329# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1353 xcla0_c3 xcla0_cb1 xcla0_xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1354 xcla0_p3 xcla0_tb3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1355 gnd xcla1_t1 a_957_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1356 xcla1_p3 xcla1_g3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1357 a_1929_667# xcla0_t2 xcla0_pb2 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1358 xcla1_g2 bb6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1359 a_957_1987# xcla1_tb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1360 gnd xcla1_t1 a_1371_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1361 xcla0_tb21 xcla0_t2 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1362 xcla1_xc1p_x xcla1_gb0 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1363 a_363_833# b_3 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1364 xcla0_g0 ab0 a_507_489# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1365 xcla1_tb1 a_5 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1366 xcla1_xs0_p1 cib4 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1367 a_2046_2340# xcla1_tb32 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1368 a_1047_655# xcla0_t3 xcla0_tb32 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1369 xcla1_tb0 b_4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1370 xcla0_c2 xcla0_cb1 a_1614_833# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1371 xcla1_tb1 a_5 a_1047_1987# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1372 xcla0_p3 xcla0_g3 a_453_833# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1373 a_174_643# ab3 xcla0_t3 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1374 xcla0_xs1_p1 xcla0_cb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1375 xcla0_t21 xcla0_tb1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1376 xcla0_xs0_p1 cb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1377 c8 xcla1_gb32 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1378 xcla0_p0 xcla0_g0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1379 a_147_329# c_0 xcla0_cb1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1380 xcla1_xs3_p1 xcla1_cb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1381 xcla1_g21 xcla1_gb1 xcla1_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1382 a_1614_1987# xcla1_tb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1383 xcla1_c3 xcla1_gb21 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1384 gnd xcla0_pb0 a_237_329# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1385 xcla0_xc3p_x xcla0_gb21 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1386 a_507_489# bb0 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1387 xcla1_g21 xcla1_gb1 a_957_1987# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1388 a_1452_1818# xcla1_cb2 s6 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1389 a_1614_833# xcla0_tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1390 s6 xcla1_p2 xcla1_xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1391 a_453_833# xcla0_tb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1392 a_48_2153# cib4 s4 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1393 xcla1_l0 s4 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1394 xcla0_pb3 xcla0_gb3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1395 a_1074_2153# xcla1_c1 xcla1_cb3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1396 c8 xcla1_cb2 a_2046_2340# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1397 xcla1_gb0 b_4 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1398 gnd xcla0_t3 a_930_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1399 xcla1_c1 cib4 xcla1_xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1400 xcla1_tb2 b_6 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1401 gnd xcla0_p1 a_1227_655# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1402 xcla0_xs2_p1 xcla0_cb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1403 xcla1_pb1 xcla1_t1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1404 a_237_329# cb0 s0 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1405 xcla0_l3 s3 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1406 gnd b_4 a_12_1806# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1407 a_1209_2153# xcla1_cb3 s7 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1408 xcla0_t1 ab1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1409 xcla0_g0 ab0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1410 xcla1_p2 xcla1_g2 a_1614_1987# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1411 xcla0_tb21 xcla0_t1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1412 xcla0_xc3n_x xcla0_g21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1413 a_624_1818# c4 xcla1_cb1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1414 xcla0_g21 xcla0_gb1 xcla0_xg21p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1415 s7 xcla1_c3 xcla1_xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1416 a_930_655# xcla0_g2 xcla0_gb32 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1417 xcla1_g0 bb4 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1418 gnd xcla1_pb0 a_48_2153# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1419 xcla0_c2 xcla0_cb1 xcla0_xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 s6 gnd 0.09fF
C1 s6 xcla1_xc2p_x 0.31fF
C2 xcla0_g2 xcla0_xc4_x 0.57fF
C3 xcla1_cb1 bb5 0.23fF
C4 xcla0_xg32n_x vdd 0.93fF
C5 xcla1_c3 xcla1_gb21 0.56fF
C6 xcla1_p0 xcla1_gb0 0.44fF
C7 xcla0_c3 xcla0_cb3 0.26fF
C8 xcla0_g3 xcla0_t2 0.18fF
C9 xcla0_t3 xcla0_c1 0.16fF
C10 cib4 xcla1_xs0_p1 1.10fF
C11 xcla1_p2 vdd 0.35fF
C12 bb4 xcla1_g0 0.50fF
C13 xcla1_g1 bb5 0.50fF
C14 s2 gnd 0.11fF
C15 xcla1_l1 xcla1_gb3 0.10fF
C16 xcla0_pb3 a_3 0.24fF
C17 xcla0_cb3 xcla0_t2 0.27fF
C18 xcla0_tb21 xcla0_g1 0.27fF
C19 xcla0_cb1 xcla0_g2 0.36fF
C20 xcla0_t3 xcla0_xs3_p1 0.39fF
C21 xcla1_g1 xcla1_xg21p_x 0.48fF
C22 s7 clk 0.68fF
C23 xcla0_gb0 cb0 0.56fF
C24 vdd a_4 0.38fF
C25 xcla1_xs3_p1 xcla1_cb2 0.39fF
C26 xcla1_xc2p_x xcla1_gb2 0.55fF
C27 xcla1_gb32 c8 1.10fF
C28 xcla0_gb32 clk 0.06fF
C29 xcla1_tb2 xcla1_g2 0.54fF
C30 xcla1_cb1 xcla1_p3 0.24fF
C31 xcla0_cb1 xcla0_pb1 0.61fF
C32 xcla0_g2 xcla0_p1 0.85fF
C33 xcla0_t2 xcla0_cb2 2.29fF
C34 xcla0_g1 xcla0_c1 1.39fF
C35 xcla1_gb1 xcla1_c2 0.76fF
C36 b_5 xcla1_tb2 0.50fF
C37 xcla0_t1 vdd 0.91fF
C38 xcla1_pb0 xcla1_c1 0.17fF
C39 xcla0_gb1 ab2 0.28fF
C40 xcla0_p1 xcla0_pb1 0.14fF
C41 xcla0_t2 xcla0_pb2 0.59fF
C42 xcla0_cb2 xcla0_c2 0.29fF
C43 xcla1_g1 xcla1_p3 0.18fF
C44 xcla1_t1 gnd 0.01fF
C45 xcla1_cb1 xcla1_c1 1.09fF
C46 c4 xcla0_tb32 0.44fF
C47 xcla0_t0 bb0 0.67fF
C48 xcla1_c3 xcla1_gb3 0.18fF
C49 xcla0_cb3 bb1 0.23fF
C50 xcla1_tb1 vdd 0.77fF
C51 xcla1_cb3 xcla1_p3 0.26fF
C52 xcla0_xc4_x gnd 0.04fF
C53 vdd xcla1_cb2 0.99fF
C54 xcla0_g3 xcla0_gb21 0.29fF
C55 bb0 gnd 0.01fF
C56 clk ab5 0.36fF
C57 xcla0_l0 gnd 0.04fF
C58 xcla1_g1 xcla1_c1 0.26fF
C59 c4 xcla1_xc1n_x 0.91fF
C60 xcla0_tb0 b_0 0.75fF
C61 a_0 cb0 0.19fF
C62 xcla0_cb1 xcla0_t0 0.83fF
C63 xcla1_p0 b_7 0.25fF
C64 xcla0_cb2 bb1 0.58fF
C65 bb5 b_5 0.40fF
C66 b_7 ab7 0.06fF
C67 ab6 a_6 0.65fF
C68 vdd b_2 0.38fF
C69 xcla1_c1 xcla1_cb3 0.69fF
C70 xcla1_pb2 xcla1_gb2 0.87fF
C71 xcla0_cb3 xcla0_gb21 0.80fF
C72 xcla0_xg32n_x s3 0.40fF
C73 xcla0_xc3n_x vdd 0.93fF
C74 clk c_0 0.33fF
C75 xcla0_cb1 gnd 0.05fF
C76 xcla1_t1 xcla1_xc3n_x 0.29fF
C77 xcla0_tb1 b_1 0.44fF
C78 xcla0_gb0 xcla0_xc1p_x 0.25fF
C79 vdd xcla1_t3 0.94fF
C80 xcla1_pb0 xcla1_g0 0.18fF
C81 xcla0_t2 xcla0_xg21n_x 0.40fF
C82 xcla1_gb0 gnd 0.01fF
C83 xcla0_p1 gnd 0.13fF
C84 xcla1_xc3p_x xcla1_tb21 0.45fF
C85 xcla1_cb1 xcla1_g0 0.17fF
C86 xcla1_tb0 a_4 1.03fF
C87 xcla0_g2 a_1 0.23fF
C88 a_7 xcla1_c1 0.25fF
C89 xcla1_t0 xcla1_g0 0.36fF
C90 xqs0/n_n2 clk 0.08fF
C91 xcla1_t2 ab6 1.20fF
C92 s6 clk 0.18fF
C93 s7 xcla1_tb21 0.29fF
C94 s0 b_3 0.52fF
C95 xcla1_g1 xcla1_g0 0.44fF
C96 xcla0_gb1 xcla0_tb2 0.79fF
C97 s6 xcla1_xs2_p1 2.24fF
C98 gnd b_6 0.03fF
C99 c4 bb7 0.51fF
C100 xcla0_g2 xcla0_xg32n_x 1.12fF
C101 xcla0_g0 xcla0_p0 1.35fF
C102 xcla0_tb32 s1 0.23fF
C103 vdd xcla1_gb21 0.72fF
C104 s2 clk 0.20fF
C105 xcla0_t0 xcla0_xc1n_x 0.55fF
C106 xcla1_p3 s5 0.42fF
C107 c4 s1 1.77fF
C108 xcla1_p0 xcla1_tb1 0.14fF
C109 clk xcla1_gb2 0.06fF
C110 xcla1_xs3_p1 xcla1_gb3 0.39fF
C111 xcla0_t3 s0 0.14fF
C112 xcla0_gb21 xcla0_xg21n_x 1.40fF
C113 xcla1_xs2_p1 xcla1_gb2 0.39fF
C114 xcla1_p3 xcla1_tb3 0.45fF
C115 vdd xcla1_gb1 1.18fF
C116 gnd xcla1_l4 0.04fF
C117 xcla0_g2 xcla0_t1 0.25fF
C118 xcla1_c1 s5 1.14fF
C119 gnd b_7 0.02fF
C120 gnd a_1 0.01fF
C121 xcla0_g1 xcla0_xs1_p1 0.39fF
C122 xcla0_c1 xcla0_gb32 0.63fF
C123 xcla1_g21 vdd 0.78fF
C124 xcla1_t1 clk 0.12fF
C125 xcla1_c1 xcla1_tb3 0.19fF
C126 xcla0_pb1 xcla0_t1 0.97fF
C127 xcla0_c1 xcla0_xc2n_x 0.55fF
C128 bb0 ab0 0.76fF
C129 vdd xcla1_xg21n_x 0.93fF
C130 xcla1_gb3 vdd 0.68fF
C131 xcla1_p0 xcla1_t3 0.25fF
C132 xcla0_g3 vdd 0.64fF
C133 xcla1_t3 ab7 0.99fF
C134 xcla0_gb1 xcla0_xg21p_x 0.29fF
C135 bb0 clk 0.07fF
C136 bb2 a_1 0.33fF
C137 c4 xcla0_l1 0.09fF
C138 vdd s4 1.02fF
C139 xcla0_cb1 ab0 0.19fF
C140 xcla1_p2 gnd 0.12fF
C141 ab3 s0 0.24fF
C142 xcla0_cb3 vdd 0.86fF
C143 xcla0_cb1 clk 0.06fF
C144 xcla0_t2 xcla0_g21 1.04fF
C145 s7 xcla1_p3 0.82fF
C146 gnd a_4 0.06fF
C147 bb6 a_6 0.13fF
C148 xcla0_pb0 xcla0_gb0 0.97fF
C149 bb5 ab5 0.91fF
C150 xcla0_cb2 xcla0_l4 0.10fF
C151 xcla1_cb1 xcla1_xc2n_x 0.29fF
C152 xcla0_cb2 vdd 0.99fF
C153 xcla0_tb1 xcla0_t21 0.60fF
C154 xcla1_g1 xcla1_xc2n_x 1.00fF
C155 s6 xcla1_tb2 0.35fF
C156 xcla0_pb2 vdd 0.52fF
C157 a_3 vdd 0.40fF
C158 b5 clk 0.23fF
C159 xcla0_p0 s0 0.99fF
C160 cib4 vdd 0.56fF
C161 xcla1_tb32 xcla1_t2 1.04fF
C162 xcla1_tb1 gnd 0.20fF
C163 xcla1_xc2p_x xcla1_tb1 0.50fF
C164 xcla1_p2 xcla1_pb2 0.51fF
C165 xcla1_cb1 xcla1_t21 0.41fF
C166 xcla1_t2 bb6 1.01fF
C167 ab6 xcla1_g2 1.51fF
C168 xcla1_g3 xcla1_p1 0.20fF
C169 xcla1_l0 s4 0.84fF
C170 gnd xcla1_cb2 0.05fF
C171 xcla0_gb1 b_1 0.73fF
C172 a_1 ab2 0.23fF
C173 xcla0_g0 c_0 0.25fF
C174 xb3/n_n2 clk 0.08fF
C175 xcla0_t2 xcla0_l2 0.10fF
C176 gnd b_2 0.01fF
C177 xcla1_g3 xcla1_pb1 0.29fF
C178 xcla1_t21 xcla1_g1 0.14fF
C179 xcla1_gb2 xcla1_tb2 0.54fF
C180 xcla1_t1 xcla1_tb21 0.96fF
C181 xcla0_l1 s1 0.78fF
C182 xcla0_tb0 vdd 0.64fF
C183 xcla0_g3 s3 0.28fF
C184 xcla1_tb0 s4 0.34fF
C185 xcla1_t21 xcla1_cb3 0.33fF
C186 xcla0_xg21n_x vdd 0.93fF
C187 xcla1_p0 xcla1_gb3 0.08fF
C188 xcla0_xs0_p1 s0 1.26fF
C189 xcla1_gb3 ab7 0.17fF
C190 bb2 b_2 0.21fF
C191 xcla0_cb3 s3 1.01fF
C192 xcla1_g3 xcla1_xg32n_x 0.38fF
C193 xcla1_xc3n_x xcla1_cb2 0.29fF
C194 xcla1_t1 xcla1_tb2 0.23fF
C195 xcla1_p0 s4 1.25fF
C196 s4 ab7 0.06fF
C197 clk b_7 0.32fF
C198 clk a_1 0.68fF
C199 xcla0_cb2 s3 0.43fF
C200 xcla1_g21 xcla1_xs1_p1 0.62fF
C201 c4 xcla1_pb0 0.14fF
C202 xcla0_t3 xcla0_p3 0.19fF
C203 xcla0_pb3 xcla0_c3 0.18fF
C204 xcla1_l1 xcla1_g3 0.10fF
C205 xqs1/n_n1 clk 0.01fF
C206 xcla0_xs0_p1 cb0 0.39fF
C207 xcla1_pb2 xcla1_cb2 0.21fF
C208 xcla1_xg21p_x xcla1_gb2 0.25fF
C209 xcla1_tb32 xcla1_xc4_x 0.44fF
C210 xcla1_cb1 xcla1_xc1n_x 1.96fF
C211 xcla0_tb3 xcla0_p3 0.31fF
C212 c4 xcla1_cb1 1.08fF
C213 cib4 xcla1_tb0 0.74fF
C214 xcla1_xs1_p1 xcla1_gb3 0.39fF
C215 xcla0_t3 xcla0_tb32 0.77fF
C216 xcla0_g3 xcla0_g2 0.18fF
C217 xcla1_xc1n_x xcla1_t0 0.97fF
C218 c4 xcla1_t0 0.39fF
C219 gnd xcla1_gb21 0.04fF
C220 xcla1_t1 bb5 0.81fF
C221 xcla1_p2 xcla1_xs2_p1 1.13fF
C222 bb4 ab4 1.74fF
C223 b_4 vdd 0.38fF
C224 xcla0_cb3 xcla0_g2 0.08fF
C225 c4 xcla1_g1 0.88fF
C226 cib4 xcla1_p0 0.66fF
C227 xcla0_tb21 xcla0_cb1 1.18fF
C228 xcla0_gb3 a_3 1.81fF
C229 c4 xcla0_t3 0.25fF
C230 xcla0_c2 xcla0_xc2p_x 0.25fF
C231 xcla0_tb2 a_1 0.18fF
C232 xcla1_g3 xcla1_c3 1.18fF
C233 xcla0_gb0 a_0 1.03fF
C234 clk a_4 0.24fF
C235 xcla0_cb1 xcla0_c1 0.64fF
C236 xcla0_g1 xcla0_tb32 0.66fF
C237 xcla0_g2 xcla0_cb2 0.24fF
C238 gnd xcla1_gb1 0.01fF
C239 xcla0_t1 clk 0.06fF
C240 xcla1_xc2p_x xcla1_gb1 0.45fF
C241 xcla1_l4 c8 1.14fF
C242 xcla1_pb0 bb7 0.25fF
C243 xcla1_tb2 b_6 0.45fF
C244 xcla1_g21 gnd 0.05fF
C245 xcla0_cb2 xcla0_pb1 0.10fF
C246 xcla0_c1 xcla0_p1 0.26fF
C247 xcla0_t2 xcla0_c2 0.29fF
C248 xa5/n_n1 ab5 0.09fF
C249 c4 xcla0_g1 0.41fF
C250 xcla1_t1 xcla1_p3 1.32fF
C251 xcla0_g0 bb0 0.44fF
C252 xcla1_l2 vdd 0.17fF
C253 xcla1_t21 xcla1_pb3 0.16fF
C254 s0 c_0 0.75fF
C255 a_7 c4 0.25fF
C256 xcla1_tb1 clk 0.06fF
C257 clk xcla1_cb2 0.06fF
C258 c4 xcla0_tb1 0.49fF
C259 xcla1_t1 xcla1_c1 0.62fF
C260 xcla1_tb32 xcla1_g2 0.69fF
C261 xcla0_g3 gnd 0.23fF
C262 xcla1_xs2_p1 xcla1_cb2 0.77fF
C263 xcla0_t2 bb1 0.25fF
C264 xcla1_xc3n_x xcla1_gb1 0.29fF
C265 xcla0_cb1 xcla0_g0 0.44fF
C266 gnd s4 0.10fF
C267 vdd a_5 0.38fF
C268 c4 b_5 0.14fF
C269 xcla0_c3 xcla0_gb21 0.88fF
C270 xcla0_g21 vdd 0.64fF
C271 cb0 c_0 0.26fF
C272 xcla0_cb3 gnd 0.05fF
C273 xcla1_g2 bb6 0.56fF
C274 xcla0_gb1 xcla0_t21 1.53fF
C275 xcla1_g21 xcla1_xc3n_x 0.68fF
C276 xcla1_pb0 ab4 0.19fF
C277 xcla1_t3 clk 0.06fF
C278 xcla0_t2 xcla0_gb21 0.58fF
C279 xcla0_g2 xcla0_xg21n_x 0.59fF
C280 xcla0_cb2 gnd 0.05fF
C281 xcla1_tb0 b_4 0.47fF
C282 xcla1_xc3n_x xcla1_gb3 0.29fF
C283 xcla0_t3 s1 0.18fF
C284 xcla0_gb2 a_2 0.96fF
C285 xcla1_t0 ab4 0.94fF
C286 xcla0_g1 ab1 0.81fF
C287 xcla1_tb32 xcla1_gb32 0.26fF
C288 a_3 gnd 0.02fF
C289 s7 xcla1_t21 0.17fF
C290 cib4 gnd 0.13fF
C291 xcla1_gb0 xcla1_c1 0.71fF
C292 c4 s5 0.81fF
C293 xcla1_g3 xcla1_xs3_p1 0.39fF
C294 xcla0_tb2 b_2 0.54fF
C295 xcla1_p2 xcla1_tb2 0.47fF
C296 c4 xcla1_tb3 0.25fF
C297 xcla0_g1 s1 0.41fF
C298 xcla0_l2 vdd 0.17fF
C299 c8 xcla1_cb2 0.73fF
C300 xcla0_g0 xcla0_xc1n_x 0.59fF
C301 xcla0_t0 xcla0_tb0 0.25fF
C302 xcla0_t3 xcla0_l1 0.08fF
C303 xcla1_pb0 bb4 0.23fF
C304 xcla0_xs2_p1 s2 2.16fF
C305 xcla0_tb0 gnd 0.12fF
C306 clk xb0/n_n2 0.03fF
C307 xcla1_g3 vdd 0.64fF
C308 xb4/a_75_18# ab4 0.05fF
C309 xcla1_cb2 xcla1_tb21 0.35fF
C310 a_1 b_1 0.88fF
C311 clk xcla1_gb1 0.12fF
C312 bb4 xcla1_t0 1.25fF
C313 xcla0_tb21 xcla0_t1 0.95fF
C314 xcla1_gb0 xcla1_g0 0.69fF
C315 xcla0_l0 s0 0.61fF
C316 xcla1_xs0_p1 vdd 1.59fF
C317 xcla0_cb1 xcla0_xs1_p1 0.93fF
C318 xcla1_g21 clk 0.06fF
C319 xcla1_gb2 ab6 0.19fF
C320 xcla0_g1 xcla0_l1 0.10fF
C321 xcla0_tb32 xcla0_gb32 0.26fF
C322 xcla1_tb1 xcla1_tb2 0.69fF
C323 bb7 xcla1_tb3 0.25fF
C324 xcla0_c1 xcla0_t1 1.78fF
C325 xcla1_cb1 xcla1_t2 0.18fF
C326 xcla1_tb2 xcla1_cb2 0.16fF
C327 xcla0_cb1 s0 0.46fF
C328 xcla1_c1 b_7 0.25fF
C329 xcla1_p1 vdd 0.48fF
C330 xcla0_p1 xcla0_xs1_p1 1.02fF
C331 xcla0_pb0 xcla0_xs0_p1 0.39fF
C332 xcla0_xg21p_x b_2 0.45fF
C333 bb0 cb0 0.23fF
C334 xcla1_t3 xcla1_tb21 0.19fF
C335 xcla1_gb3 clk 0.06fF
C336 xcla0_pb3 vdd 0.49fF
C337 c4 xcla0_gb32 1.08fF
C338 xcla1_g1 xcla1_t2 0.45fF
C339 clk s4 0.13fF
C340 xcla1_pb1 vdd 0.49fF
C341 b_0 vdd 0.38fF
C342 xcla0_c3 vdd 0.68fF
C343 xcla0_cb3 clk 0.06fF
C344 xcla0_cb1 cb0 1.44fF
C345 b_4 gnd 0.04fF
C346 xcla0_g2 xcla0_g21 1.47fF
C347 xcla1_tb1 bb5 0.58fF
C348 s6 xcla1_t21 1.02fF
C349 xb4/n_n2 clk 0.08fF
C350 xcla0_t2 vdd 1.18fF
C351 xcla0_t2 xcla0_l4 0.10fF
C352 xcla1_xg32n_x vdd 0.93fF
C353 xcla0_cb2 clk 0.06fF
C354 xcla1_xc1p_x xcla1_tb0 0.34fF
C355 c4 ab5 0.52fF
C356 xcla0_pb1 xcla0_g21 0.08fF
C357 xcla0_c1 xcla0_xc3n_x 0.55fF
C358 xcla1_gb21 xcla1_tb21 0.10fF
C359 xcla1_t1 xcla1_xc2n_x 1.12fF
C360 xcla0_c2 vdd 0.64fF
C361 xcla0_tb1 xcla0_l3 0.11fF
C362 a_3 clk 0.32fF
C363 xcla1_l1 vdd 0.17fF
C364 xcla1_xc1p_x xcla1_p0 0.25fF
C365 xcla1_xs3_p1 xcla1_c3 0.67fF
C366 xcla1_pb0 xcla1_t0 1.94fF
C367 cib4 clk 0.06fF
C368 xcla1_l2 gnd 0.04fF
C369 xcla1_t21 xcla1_gb2 0.16fF
C370 xcla1_l2 xcla1_xc2p_x 0.34fF
C371 xcla0_t3 xcla0_xc3p_x 0.29fF
C372 xcla1_pb0 xcla1_g1 0.10fF
C373 xcla0_g3 bb3 0.59fF
C374 xcla0_t3 b_3 0.33fF
C375 xcla1_t2 xcla1_g2 1.19fF
C376 xcla1_g3 xcla1_p0 0.17fF
C377 xcla1_cb1 xcla1_t0 0.94fF
C378 xcla1_g3 ab7 0.86fF
C379 xcla1_cb2 xcla1_p3 0.26fF
C380 vdd bb1 0.38fF
C381 xcla0_tb0 ab0 0.52fF
C382 xcla0_cb2 xcla0_tb2 0.10fF
C383 xcla1_cb1 xcla1_g1 0.59fF
C384 xcla0_tb3 b_3 0.34fF
C385 xcla1_xs0_p1 xcla1_p0 1.20fF
C386 xcla1_t21 xcla1_t1 0.79fF
C387 xcla1_g1 xcla1_t0 0.19fF
C388 gnd a_5 0.04fF
C389 xcla0_pb3 s3 0.62fF
C390 xcla0_gb32 s1 0.24fF
C391 xcla1_t2 xcla1_l3 0.11fF
C392 xcla1_c1 xcla1_cb2 0.86fF
C393 xcla1_c3 vdd 0.64fF
C394 xcla0_g21 gnd 0.03fF
C395 xcla1_cb1 xcla1_cb3 0.25fF
C396 xcla1_tb2 xcla1_gb1 0.62fF
C397 xcla0_gb21 vdd 0.72fF
C398 xcla1_p0 xcla1_p1 0.23fF
C399 xcla1_t3 xcla1_p3 0.28fF
C400 vdd xcla1_c2 0.64fF
C401 xcla0_c3 s3 1.24fF
C402 xcla1_g3 xcla1_xs1_p1 0.39fF
C403 xcla0_gb3 xcla0_pb3 0.93fF
C404 a_7 xcla1_pb0 0.25fF
C405 xcla1_g1 xcla1_cb3 0.25fF
C406 xcla1_g21 xcla1_tb2 0.45fF
C407 xcla0_p2 s2 1.30fF
C408 xcla0_g21 bb2 0.23fF
C409 c4 s2 1.10fF
C410 a_3 bb3 0.17fF
C411 ab3 b_3 0.25fF
C412 xcla0_t21 a_1 0.82fF
C413 xcla0_t2 s3 0.39fF
C414 xcla1_t3 xcla1_c1 0.48fF
C415 xcla0_t3 xcla0_tb3 0.19fF
C416 xqs1/n_n2 clk 0.08fF
C417 xcla0_gb32 xcla0_l1 0.10fF
C418 bb5 xcla1_gb1 0.16fF
C419 xcla1_gb2 bb6 0.19fF
C420 xcla1_p1 xcla1_xs1_p1 0.69fF
C421 xcla0_g3 xcla0_tb21 0.14fF
C422 xcla1_tb1 xcla1_g0 0.18fF
C423 xcla0_t3 xcla0_g1 0.34fF
C424 xcla1_xg21p_x xcla1_gb1 0.46fF
C425 xcla0_g2 xcla0_xc2p_x 0.34fF
C426 xcla0_tb32 xcla0_xc4_x 0.31fF
C427 xcla0_l2 gnd 0.04fF
C428 xcla1_g21 bb5 0.54fF
C429 xcla1_cb1 b_5 0.23fF
C430 xcla1_pb1 xcla1_xs1_p1 0.84fF
C431 c4 xcla1_t1 0.23fF
C432 xcla0_cb3 xcla0_tb21 0.69fF
C433 xcla1_xc1p_x gnd 0.04fF
C434 xcla0_t3 ab3 1.08fF
C435 xcla1_g21 xcla1_xg21p_x 0.75fF
C436 b_4 clk 0.07fF
C437 xcla1_g1 xcla1_g2 0.26fF
C438 xcla1_g1 b_5 0.34fF
C439 c4 xcla0_xc4_x 0.56fF
C440 xcla1_xc3p_x xcla1_t2 0.45fF
C441 xcla0_g3 xcla0_xs3_p1 0.39fF
C442 xcla0_cb1 xcla0_tb32 0.53fF
C443 xcla0_cb3 xcla0_c1 1.13fF
C444 xcla0_g2 xcla0_t2 1.18fF
C445 xcla1_g3 gnd 0.12fF
C446 xcla1_gb1 xcla1_p3 0.14fF
C447 xcla1_g1 xcla1_l3 0.10fF
C448 xcla0_t1 xcla0_t21 0.18fF
C449 s7 xcla1_t2 0.18fF
C450 xcla1_pb0 xcla1_tb3 0.84fF
C451 xcla0_gb21 s3 0.29fF
C452 xcla0_cb2 xcla0_c1 1.13fF
C453 xcla0_g2 xcla0_c2 0.63fF
C454 xcla0_g1 xcla0_tb1 0.54fF
C455 xcla0_g21 ab2 0.23fF
C456 xcla0_cb3 xcla0_xs3_p1 1.30fF
C457 xcla0_t2 xcla0_pb1 0.71fF
C458 xa5/n_n2 ab5 0.15fF
C459 xcla1_g21 xcla1_p3 0.14fF
C460 xcla1_cb1 s5 0.17fF
C461 c4 xcla0_cb1 0.45fF
C462 xcla1_c1 xcla1_gb1 0.28fF
C463 xcla1_gb32 xcla1_xc4_x 0.61fF
C464 xcla1_xs3_p1 vdd 1.29fF
C465 xcla0_gb1 a_2 0.19fF
C466 xcla1_cb1 xcla1_pb3 0.29fF
C467 xcla1_p1 gnd 0.13fF
C468 c4 xcla0_p1 0.28fF
C469 xcla1_gb3 xcla1_p3 0.19fF
C470 xcla1_g21 xcla1_c1 0.26fF
C471 c4 xcla1_gb0 0.10fF
C472 xcla1_g3 xcla1_xc3n_x 0.29fF
C473 xcla1_g1 xcla1_pb3 0.17fF
C474 xb5/a_12_151# b_5 0.02fF
C475 xcla0_xc2p_x gnd 0.27fF
C476 b_0 gnd 0.01fF
C477 xcla1_gb3 xcla1_c1 2.34fF
C478 xcla1_pb3 xcla1_cb3 0.25fF
C479 clk a_5 0.14fF
C480 xcla0_cb1 xcla0_pb0 0.29fF
C481 xcla0_l4 vdd 0.20fF
C482 xcla0_t21 xcla0_xc3n_x 0.59fF
C483 xcla1_c1 s4 0.23fF
C484 xcla0_tb21 xcla0_xg21n_x 0.29fF
C485 xcla0_g2 xcla0_gb21 0.44fF
C486 xcla0_t2 gnd 0.01fF
C487 xcla0_c1 xcla0_tb0 0.41fF
C488 xcla1_xc3p_x xcla1_cb1 0.31fF
C489 xcla0_xc4_x s1 0.81fF
C490 xcla0_c2 gnd 0.03fF
C491 a_7 xcla1_tb3 1.39fF
C492 s7 xcla1_cb1 1.27fF
C493 xcla1_xc3p_x xcla1_g1 0.25fF
C494 xcla1_l1 gnd 0.06fF
C495 xcla0_t2 bb2 0.87fF
C496 xcla1_xc2n_x xcla1_cb2 1.44fF
C497 xcla1_gb32 xcla1_g2 1.19fF
C498 xcla1_tb32 xcla1_l4 0.10fF
C499 xcla0_tb2 xcla0_g21 0.60fF
C500 s7 xcla1_g1 0.25fF
C501 xcla0_cb1 s1 0.52fF
C502 cib4 xcla1_c1 1.04fF
C503 xcla0_gb1 xcla0_gb2 0.29fF
C504 gnd bb1 0.01fF
C505 c4 b_7 0.58fF
C506 xcla1_gb2 a_6 0.70fF
C507 s7 xcla1_cb3 0.59fF
C508 xcla0_g0 xcla0_tb0 2.58fF
C509 xcla0_t3 xcla0_gb32 1.32fF
C510 s4 xcla1_g0 0.08fF
C511 xcla0_p1 s1 0.96fF
C512 xcla0_gb0 bb0 0.23fF
C513 xcla1_l0 vdd 0.17fF
C514 xcla1_t21 xcla1_tb1 0.50fF
C515 xcla1_c3 gnd 0.03fF
C516 xcla0_gb21 gnd 0.04fF
C517 xcla1_cb1 ab5 0.49fF
C518 xcla1_t21 xcla1_cb2 0.10fF
C519 xcla1_g3 clk 0.06fF
C520 c4 xcla0_xg32n_x 0.11fF
C521 xcla1_xc2p_x xcla1_c2 0.90fF
C522 xcla0_cb1 xcla0_gb0 1.18fF
C523 xcla0_g3 s0 0.34fF
C524 s5 xcla1_tb3 0.18fF
C525 xcla0_l4 s3 0.08fF
C526 xcla1_tb0 vdd 0.77fF
C527 xcla0_cb1 xcla0_l1 0.11fF
C528 xcla1_gb2 xcla1_t2 0.64fF
C529 xcla1_g1 ab5 1.16fF
C530 vdd s3 0.86fF
C531 xcla1_l2 xcla1_tb2 0.10fF
C532 xcla0_g1 xcla0_gb32 0.35fF
C533 cib4 xa4/n_n2 0.22fF
C534 clk xa7/n_n2 0.08fF
C535 xcla0_g1 xcla0_xc2n_x 0.45fF
C536 xcla1_t21 xcla1_t3 0.15fF
C537 xcla1_p0 vdd 0.48fF
C538 xcla0_p0 xcla0_xs0_p1 0.40fF
C539 xcla0_t2 ab2 1.05fF
C540 xcla0_cb2 xcla0_xs1_p1 0.39fF
C541 vdd ab7 0.40fF
C542 xcla0_gb3 vdd 0.91fF
C543 bb7 b_7 0.26fF
C544 bb0 a_0 0.26fF
C545 xcla1_t1 xcla1_t2 0.65fF
C546 xcla0_g21 xcla0_xg21p_x 0.95fF
C547 xcla1_tb2 a_5 0.18fF
C548 b_0 clk 0.48fF
C549 s7 xcla1_l3 0.72fF
C550 s6 xcla1_cb1 0.30fF
C551 xcla0_cb1 a_0 0.19fF
C552 xcla0_cb3 xcla0_t21 0.66fF
C553 xcla1_xc1n_x xcla1_tb1 0.29fF
C554 a_3 s0 0.14fF
C555 xcla1_xc2n_x xcla1_gb1 0.29fF
C556 xcla0_cb1 xcla0_l3 0.10fF
C557 xcla1_tb32 xcla1_cb2 0.64fF
C558 c4 xcla1_tb1 0.16fF
C559 xcla0_g2 xcla0_l4 0.10fF
C560 xcla0_g2 vdd 0.94fF
C561 xcla0_t2 clk 0.12fF
C562 xcla1_xs1_p1 vdd 1.72fF
C563 xcla0_c1 xcla0_g21 0.26fF
C564 s6 xcla1_g1 0.06fF
C565 b_6 a_6 2.22fF
C566 xcla1_g21 xcla1_xc2n_x 0.29fF
C567 xcla1_tb0 xcla1_l0 0.08fF
C568 bb5 a_5 0.84fF
C569 xcla0_cb2 xcla0_xs2_p1 0.45fF
C570 xcla0_pb1 vdd 0.66fF
C571 s7 xcla1_pb3 0.29fF
C572 xcla0_tb1 xcla0_gb1 0.79fF
C573 xb5/n_n1 clk 0.01fF
C574 xcla1_cb1 xcla1_gb2 0.24fF
C575 xcla1_tb32 xcla1_t3 1.84fF
C576 xcla1_p0 xcla1_l0 0.08fF
C577 xcla1_xc2n_x xcla1_gb3 0.29fF
C578 xcla0_pb2 xcla0_xs2_p1 1.32fF
C579 xcla0_tb0 s0 0.17fF
C580 c4 xcla1_t3 0.25fF
C581 xcla0_pb3 bb3 0.17fF
C582 xcla1_t21 xcla1_gb1 0.31fF
C583 xcla0_t1 ab1 0.99fF
C584 xcla1_g3 xcla1_tb21 0.29fF
C585 xcla1_g1 xcla1_gb2 0.15fF
C586 clk bb1 0.07fF
C587 xcla0_g21 b_1 0.70fF
C588 xcla0_t2 xcla0_tb2 0.10fF
C589 xcla1_tb0 xcla1_p0 0.79fF
C590 xcla1_cb1 xcla1_t1 2.15fF
C591 xcla0_l0 b_3 0.10fF
C592 xcla0_t0 vdd 0.81fF
C593 clk xqs5/n_n2 0.08fF
C594 xcla0_tb0 cb0 0.91fF
C595 xcla0_p0 c_0 0.46fF
C596 xcla0_c2 xcla0_tb2 0.10fF
C597 xcla0_cb1 xcla0_xc3p_x 0.35fF
C598 xcla0_l4 gnd 0.07fF
C599 xcla1_t21 xcla1_gb3 0.65fF
C600 xcla1_t1 xcla1_g1 0.58fF
C601 xcla1_p0 ab7 0.17fF
C602 xb2/n_n2 clk 0.03fF
C603 ab4 a_4 0.13fF
C604 xcla1_t1 xcla1_cb3 0.25fF
C605 xcla1_xs2_p1 xcla1_c2 2.02fF
C606 xcla0_g2 s3 2.30fF
C607 xcla1_pb0 xcla1_gb0 0.96fF
C608 vdd bb2 0.38fF
C609 xcla0_t3 xcla0_l0 0.10fF
C610 xcla1_t3 bb7 1.66fF
C611 xcla1_gb2 xcla1_g2 0.66fF
C612 xcla0_pb1 s3 0.14fF
C613 xcla1_gb0 xcla1_t0 0.39fF
C614 xcla1_xc3n_x vdd 0.93fF
C615 xcla0_t3 xcla0_cb1 0.34fF
C616 xcla0_g3 xcla0_p3 0.89fF
C617 b_5 xcla1_gb2 0.24fF
C618 c4 xcla1_gb1 0.34fF
C619 xcla0_xs0_p1 c_0 0.40fF
C620 s6 xcla1_pb3 0.06fF
C621 c4 xcla1_g21 0.12fF
C622 xcla0_c3 xcla0_tb21 0.42fF
C623 xcla1_pb2 vdd 0.52fF
C624 xqs7/n_n2 clk 0.08fF
C625 xcla0_tb0 xcla0_xc1p_x 0.36fF
C626 xcla1_t1 b_5 0.23fF
C627 xcla1_l0 gnd 0.04fF
C628 xcla1_p2 xcla1_t2 0.63fF
C629 xcla0_pb3 xcla0_xs3_p1 1.21fF
C630 xcla0_tb21 xcla0_t2 1.32fF
C631 xcla0_cb1 xcla0_g1 0.33fF
C632 c4 xcla1_gb3 0.08fF
C633 xcla1_g3 xcla1_p3 0.78fF
C634 c4 xcla0_g3 0.15fF
C635 xcla1_xc1p_x xcla1_c1 0.99fF
C636 c4 s4 2.09fF
C637 clk xa2/n_n2 0.03fF
C638 xcla0_g2 xcla0_pb1 0.23fF
C639 xcla0_g1 xcla0_p1 0.71fF
C640 xcla0_t2 xcla0_c1 0.47fF
C641 xcla0_tb32 xcla0_cb2 0.43fF
C642 xcla0_c3 xcla0_xs3_p1 0.98fF
C643 xcla0_cb1 xcla0_tb1 0.76fF
C644 xcla1_tb0 gnd 0.23fF
C645 gnd s3 0.07fF
C646 xcla1_g3 xcla1_c1 0.54fF
C647 c4 xcla0_cb3 0.18fF
C648 b_2 a_2 1.26fF
C649 xcla1_pb0 b_7 0.25fF
C650 xcla1_c3 xcla1_tb21 0.56fF
C651 vdd ab2 0.38fF
C652 xcla0_cb2 xcla0_p2 0.19fF
C653 xcla0_p1 xcla0_tb1 0.44fF
C654 xcla1_p0 gnd 0.18fF
C655 xcla1_l4 xcla1_xc4_x 0.31fF
C656 xcla1_p1 xcla1_p3 0.14fF
C657 gnd ab7 0.02fF
C658 c4 xcla0_cb2 0.76fF
C659 xcla1_t1 xcla1_pb3 0.66fF
C660 s6 s7 0.06fF
C661 xcla1_pb1 xcla1_p3 0.29fF
C662 xcla1_p1 xcla1_c1 0.56fF
C663 vdd ab0 0.38fF
C664 c4 cib4 0.39fF
C665 xcla1_gb3 bb7 0.25fF
C666 xcla0_c1 bb1 0.23fF
C667 xcla0_cb1 xcla0_p0 0.26fF
C668 xcla1_t2 xcla1_cb2 0.35fF
C669 xcla1_tb2 xcla1_c2 0.29fF
C670 xcla0_g21 xcla0_t21 0.25fF
C671 vdd clk 1.56fF
C672 bb7 s4 0.34fF
C673 xcla0_tb21 xcla0_gb21 0.29fF
C674 xcla1_pb1 xcla1_c1 0.29fF
C675 xcla0_g2 gnd 0.10fF
C676 xcla1_xs2_p1 vdd 1.72fF
C677 clk xrc/n_n2 0.03fF
C678 xcla0_cb3 ab1 0.50fF
C679 xcla0_t3 xcla0_xg32n_x 1.04fF
C680 xcla0_pb1 gnd 0.01fF
C681 xcla1_t3 xcla1_t2 0.64fF
C682 xcla0_g2 bb2 0.42fF
C683 xqs6/n_n2 clk 0.08fF
C684 xcla0_cb2 ab1 0.46fF
C685 a_7 b_7 2.36fF
C686 s7 xcla1_t1 0.26fF
C687 xcla0_cb1 xcla0_xs0_p1 0.92fF
C688 xcla1_l1 xcla1_c1 0.10fF
C689 xcla0_gb2 b_2 0.78fF
C690 xcla1_p1 xcla1_g0 0.26fF
C691 xcla0_tb1 a_1 1.19fF
C692 xcla1_pb0 xcla1_tb1 0.14fF
C693 xcla0_tb2 vdd 0.90fF
C694 xqs2/n_n2 clk 0.08fF
C695 xcla0_g1 xcla0_xg32n_x 0.29fF
C696 xcla0_cb2 s1 0.40fF
C697 xcla1_t21 xcla1_l2 0.09fF
C698 xcla0_gb32 xcla0_xc4_x 0.60fF
C699 xcla1_tb1 xcla1_t0 0.57fF
C700 xcla1_cb1 xcla1_tb1 1.16fF
C701 xcla1_c3 xcla1_p3 0.43fF
C702 xcla0_p0 xcla0_xc1n_x 0.25fF
C703 xcla0_pb0 xcla0_tb0 0.58fF
C704 vdd bb3 0.40fF
C705 xcla1_t2 xcla1_gb21 1.02fF
C706 xb4/n_n2 ab4 0.10fF
C707 xcla1_cb1 xcla1_cb2 0.33fF
C708 xcla1_cb2 xcla1_xc4_x 0.29fF
C709 xcla1_xc2p_x gnd 0.04fF
C710 vdd c8 0.78fF
C711 xcla1_g1 xcla1_tb1 0.92fF
C712 xcla0_pb3 s0 0.14fF
C713 xcla1_t1 ab5 0.96fF
C714 xcla1_g1 xcla1_cb2 0.50fF
C715 xcla0_cb1 xcla0_gb32 0.29fF
C716 xcla1_pb0 xcla1_t3 0.25fF
C717 xcla1_p2 xcla1_g2 1.31fF
C718 clk s3 0.19fF
C719 bb2 gnd 0.01fF
C720 xcla1_gb32 xcla1_l4 0.10fF
C721 xcla0_g1 xcla0_t1 0.74fF
C722 xcla1_cb3 xcla1_cb2 0.71fF
C723 xcla1_cb1 xcla1_t3 0.35fF
C724 xcla0_t2 xcla0_xs1_p1 0.45fF
C725 xcla0_g2 ab2 2.07fF
C726 cib4 ab4 0.15fF
C727 vdd xcla1_tb21 0.60fF
C728 clk ab7 0.89fF
C729 b_7 xcla1_tb3 0.50fF
C730 xcla1_g1 xcla1_t3 2.29fF
C731 s6 xcla1_gb2 0.35fF
C732 b_0 cb0 0.19fF
C733 xcla1_t2 xcla1_xg21n_x 0.86fF
C734 xcla1_t3 xcla1_cb3 0.28fF
C735 vdd xcla1_tb2 0.77fF
C736 xb4/n_n2 bb4 0.04fF
C737 clk xqc8/n_n2 0.08fF
C738 xcla1_g3 xcla1_xc2n_x 0.29fF
C739 xcla0_tb21 vdd 0.70fF
C740 xcla0_cb1 xcla0_gb1 0.26fF
C741 xcla0_g2 clk 0.06fF
C742 xcla0_cb1 c_0 1.37fF
C743 s6 xcla1_t1 0.06fF
C744 xcla1_tb1 b_5 0.56fF
C745 xcla0_t2 xcla0_t21 0.35fF
C746 xcla1_cb1 xcla1_gb21 0.19fF
C747 xcla1_cb2 xcla1_g2 0.19fF
C748 xcla0_t2 xcla0_xs2_p1 0.39fF
C749 xcla0_tb0 xcla0_gb0 0.36fF
C750 xcla0_cb2 xcla0_l3 0.10fF
C751 xcla0_c1 vdd 1.04fF
C752 xb5/n_n2 clk 0.08fF
C753 c4 a_5 0.48fF
C754 xcla1_g1 xcla1_gb21 1.19fF
C755 bb5 vdd 0.37fF
C756 xcla1_xs3_p1 xcla1_p3 1.20fF
C757 xcla1_cb2 xcla1_l3 0.10fF
C758 xcla0_c2 xcla0_xs2_p1 0.86fF
C759 xcla0_xs3_p1 vdd 1.62fF
C760 gnd ab2 0.01fF
C761 xcla1_g3 xcla1_t21 0.10fF
C762 xcla1_cb1 xcla1_gb1 2.01fF
C763 xcla1_t3 xcla1_g2 0.71fF
C764 xcla1_t1 xcla1_gb2 0.14fF
C765 xcla0_t0 ab0 0.74fF
C766 xcla0_g2 xcla0_tb2 1.21fF
C767 xcla1_cb1 xcla1_g21 0.35fF
C768 xcla1_pb0 xcla1_gb3 0.67fF
C769 xcla0_g3 b_3 0.33fF
C770 xcla1_g1 xcla1_gb1 0.79fF
C771 bb2 ab2 2.42fF
C772 ab6 xb6/a_75_18# 0.08fF
C773 xcla1_gb32 xcla1_cb2 0.43fF
C774 xcla0_g0 vdd 0.64fF
C775 vdd b_1 0.38fF
C776 ab0 gnd 0.01fF
C777 xcla1_pb0 s4 0.14fF
C778 xcla1_t3 xcla1_l3 0.09fF
C779 xcla0_tb0 a_0 1.52fF
C780 xcla1_pb3 xcla1_cb2 0.29fF
C781 xcla1_cb3 xcla1_gb1 0.17fF
C782 xcla1_g21 xcla1_g1 0.47fF
C783 xcla0_xg32n_x xcla0_gb32 1.79fF
C784 xcla0_cb3 xcla0_xc3p_x 0.25fF
C785 b_4 ab4 1.04fF
C786 xcla1_cb1 xcla1_gb3 0.24fF
C787 vdd xcla1_p3 0.35fF
C788 gnd clk 1.21fF
C789 xcla0_xc1n_x c_0 0.78fF
C790 xcla1_g21 xcla1_cb3 0.24fF
C791 xcla1_g1 xcla1_xg21n_x 0.85fF
C792 xcla0_pb2 xcla0_gb2 1.07fF
C793 xcla1_g1 xcla1_gb3 0.18fF
C794 xcla1_t3 s5 0.74fF
C795 xcla1_t3 xcla1_gb32 1.03fF
C796 vdd xcla1_c1 0.91fF
C797 xcla1_g2 xcla1_gb21 0.45fF
C798 clk xb1/n_n2 0.03fF
C799 xcla0_tb21 s3 0.14fF
C800 c4 xcla1_xc1p_x 0.25fF
C801 bb2 clk 0.83fF
C802 xcla0_t3 xcla0_g3 0.34fF
C803 xcla1_gb3 xcla1_cb3 0.25fF
C804 xcla1_t3 xcla1_pb3 1.26fF
C805 xcla0_gb1 a_1 0.84fF
C806 xcla1_t3 xcla1_tb3 0.29fF
C807 xcla1_g3 xcla1_tb32 0.28fF
C808 a_3 b_3 2.25fF
C809 xcla0_c1 s3 0.21fF
C810 xcla0_g3 xcla0_tb3 0.93fF
C811 c4 xcla1_g3 0.25fF
C812 xcla0_t3 xcla0_cb3 0.10fF
C813 xcla0_pb3 xcla0_p3 0.19fF
C814 xcla1_gb21 xcla1_l3 0.10fF
C815 cib4 xcla1_pb0 0.95fF
C816 xcla0_t1 xcla0_xc2n_x 0.46fF
C817 b_5 xcla1_gb1 0.76fF
C818 xcla0_tb2 gnd 0.13fF
C819 xcla0_cb1 bb0 0.23fF
C820 xcla0_xs3_p1 s3 2.14fF
C821 xcla1_gb2 b_6 0.54fF
C822 xcla0_g3 xcla0_g1 0.18fF
C823 c4 xcla1_xs0_p1 1.28fF
C824 xcla0_c3 xcla0_p3 0.39fF
C825 a_7 xcla1_gb3 1.00fF
C826 bb4 b_4 0.26fF
C827 s7 xcla1_cb2 0.47fF
C828 xcla1_g21 b_5 0.28fF
C829 a_7 s4 0.48fF
C830 xcla1_pb2 xcla1_xs2_p1 1.24fF
C831 xcla1_p1 xcla1_xc1n_x 0.29fF
C832 xcla0_tb2 bb2 0.18fF
C833 gnd bb3 0.02fF
C834 xcla1_xc3p_x xcla1_t3 0.28fF
C835 xcla0_cb3 xcla0_g1 0.34fF
C836 xcla0_tb21 xcla0_g2 0.16fF
C837 c4 xcla1_p1 0.24fF
C838 xcla1_g2 xcla1_xg21n_x 0.74fF
C839 xcla0_g3 ab3 0.98fF
C840 xcla0_t3 a_3 0.33fF
C841 vdd xcla1_g0 0.64fF
C842 gnd c8 0.11fF
C843 xcla0_t2 xcla0_tb32 0.64fF
C844 xcla0_g2 xcla0_c1 0.14fF
C845 xcla0_g1 xcla0_cb2 0.74fF
C846 xcla0_gb1 xcla0_t1 0.25fF
C847 s7 xcla1_t3 0.38fF
C848 xcla0_tb3 a_3 1.07fF
C849 xcla0_cb1 xcla0_p1 0.28fF
C850 c4 xcla1_pb1 0.46fF
C851 xcla1_t21 xcla1_c3 0.08fF
C852 xcla0_xs1_p1 vdd 1.53fF
C853 xcla1_g3 bb7 0.40fF
C854 xcla1_tb1 ab5 0.19fF
C855 s6 xcla1_p2 1.26fF
C856 clk ab2 0.07fF
C857 xcla0_t2 xcla0_p2 0.19fF
C858 xcla0_cb2 xcla0_tb1 0.19fF
C859 xcla0_g21 a_2 0.70fF
C860 xcla1_g21 s5 0.22fF
C861 xcla1_t21 xcla1_c2 0.25fF
C862 xcla1_tb0 xcla1_c1 0.74fF
C863 c4 xcla0_t2 0.51fF
C864 s0 vdd 0.99fF
C865 xcla1_xc3p_x xcla1_gb21 0.48fF
C866 xcla0_c2 xcla0_p2 0.39fF
C867 ab3 a_3 0.81fF
C868 xcla1_gb3 s5 0.35fF
C869 xcla0_t3 xcla0_xg21n_x 0.11fF
C870 xcla0_xg21p_x gnd 0.04fF
C871 xcla1_p0 xcla1_c1 0.17fF
C872 ab0 clk 0.20fF
C873 xcla1_c1 ab7 0.45fF
C874 xcla0_g2 b_1 0.19fF
C875 xcla1_l1 c4 0.10fF
C876 xcla1_gb3 xcla1_pb3 0.92fF
C877 xcla1_gb3 xcla1_tb3 0.64fF
C878 xcla0_gb1 b_2 0.18fF
C879 gnd xcla1_tb2 0.12fF
C880 s7 xcla1_gb21 0.18fF
C881 vdd cb0 0.38fF
C882 xcla1_p2 xcla1_gb2 0.28fF
C883 xcla0_t21 vdd 0.43fF
C884 xcla0_tb21 gnd 0.01fF
C885 xcla1_l0 xcla1_g0 0.08fF
C886 xcla0_cb1 xcla0_xc1n_x 1.95fF
C887 xcla1_xs1_p1 xcla1_p3 0.37fF
C888 clk xa6/n_n2 0.08fF
C889 xcla0_tb2 ab2 0.18fF
C890 xcla0_xs2_p1 vdd 1.29fF
C891 xcla0_g1 xcla0_xg21n_x 0.48fF
C892 s6 xcla1_tb1 0.24fF
C893 xcla0_c1 gnd 0.05fF
C894 vdd ab6 0.33fF
C895 s6 xcla1_cb2 0.23fF
C896 xcla1_xs1_p1 xcla1_c1 0.99fF
C897 xcla1_tb0 xcla1_g0 0.90fF
C898 xcla0_t2 ab1 0.25fF
C899 bb5 gnd 0.03fF
C900 xcla1_xg21p_x gnd 0.04fF
C901 xcla1_p0 xcla1_g0 2.29fF
C902 xcla0_cb1 xcla0_xg32n_x 0.29fF
C903 xcla0_g0 xcla0_t0 0.28fF
C904 xcla1_pb2 xcla1_tb2 0.29fF
C905 xcla0_gb2 xcla0_g21 0.72fF
C906 xcla1_tb1 xcla1_gb2 1.40fF
C907 s7 xcla1_gb3 0.75fF
C908 s6 xcla1_t3 0.06fF
C909 xcla1_cb1 xcla1_l2 0.10fF
C910 xcla0_t2 s1 0.50fF
C911 xcla1_gb2 xcla1_cb2 0.16fF
C912 gnd b_1 0.01fF
C913 xcla1_t21 xcla1_xs3_p1 0.39fF
C914 xcla1_xc2n_x vdd 0.93fF
C915 xcla0_g0 gnd 0.12fF
C916 clk bb3 0.13fF
C917 xcla0_p0 xcla0_tb0 0.98fF
C918 xcla0_g3 xcla0_gb32 0.24fF
C919 ab1 bb1 1.38fF
C920 gnd xcla1_p3 0.12fF
C921 xcla0_gb0 b_0 1.04fF
C922 bb2 b_1 0.19fF
C923 xcla1_t1 xcla1_tb1 1.63fF
C924 clk c8 0.14fF
C925 xcla1_t1 xcla1_cb2 0.64fF
C926 xcla1_cb1 a_5 0.23fF
C927 xcla1_g21 ab5 0.10fF
C928 xcla1_c1 gnd 0.03fF
C929 xcla0_cb3 xcla0_xc2n_x 0.11fF
C930 xcla1_g3 xcla1_t2 0.29fF
C931 xcla1_gb0 a_4 1.70fF
C932 xcla0_t2 xcla0_l1 0.10fF
C933 xcla1_t21 vdd 0.56fF
C934 xcla0_cb2 xcla0_gb32 0.25fF
C935 xcla1_g1 a_5 0.22fF
C936 xcla0_cb2 xcla0_xc2n_x 1.66fF
C937 xcla1_xc3n_x xcla1_p3 0.40fF
C938 clk xqs4/n_n2 0.08fF
C939 xcla0_pb1 xcla0_xs1_p1 0.93fF
C940 xcla1_t1 xcla1_t3 0.44fF
C941 b_0 a_0 1.11fF
C942 xcla0_l3 xcla0_xc2p_x 0.27fF
C943 clk xcla1_tb2 0.06fF
C944 s6 xcla1_gb1 0.56fF
C945 xcla1_xc3n_x xcla1_c1 0.80fF
C946 xcla0_p3 vdd 0.35fF
C947 xcla1_xs2_p1 xcla1_tb2 0.39fF
C948 xcla1_xc1p_x xcla1_pb0 0.45fF
C949 xcla0_g2 xcla0_t21 0.23fF
C950 gnd xcla1_g0 0.25fF
C951 xcla0_t2 xcla0_l3 0.10fF
C952 xcla0_cb2 xcla0_gb1 0.10fF
C953 xcla0_tb32 vdd 0.63fF
C954 xcla0_c1 clk 0.06fF
C955 b_1 ab2 0.19fF
C956 xcla1_pb0 xcla1_g3 0.17fF
C957 s6 xcla1_gb3 0.06fF
C958 xcla0_pb1 xcla0_t21 0.25fF
C959 xcla0_tb1 xcla0_g21 0.25fF
C960 xcla1_gb2 xcla1_gb1 0.34fF
C961 clk xb6/n_n2 0.08fF
C962 b_5 a_5 1.43fF
C963 xcla1_tb32 vdd 0.60fF
C964 bb5 clk 0.13fF
C965 xcla1_xc1n_x vdd 0.93fF
C966 xcla0_tb2 xcla0_xg21p_x 0.29fF
C967 xcla0_p2 vdd 0.35fF
C968 xcla0_t0 s0 0.25fF
C969 xcla1_g3 xcla1_cb1 2.16fF
C970 c4 xcla0_l4 0.82fF
C971 xcla1_pb0 xcla1_xs0_p1 0.97fF
C972 c4 vdd 1.48fF
C973 vdd bb6 0.40fF
C974 xcla1_g21 xcla1_gb2 0.77fF
C975 s0 gnd 0.10fF
C976 xcla0_g0 ab0 1.08fF
C977 xcla1_g3 xcla1_g1 0.19fF
C978 xcla1_pb0 xcla1_p1 0.23fF
C979 xcla0_pb3 b_3 1.18fF
C980 xcla1_t1 xcla1_gb1 1.36fF
C981 xcla0_t0 cb0 0.94fF
C982 xcla1_g3 xcla1_cb3 0.25fF
C983 clk b_1 0.28fF
C984 xcla0_c3 xcla0_xc3p_x 0.79fF
C985 xcla0_t2 xcla0_gb2 0.19fF
C986 xcla1_p1 xcla1_t0 0.26fF
C987 xcla1_cb1 xcla1_p1 0.19fF
C988 xcla1_g21 xcla1_t1 1.14fF
C989 xcla1_l4 xcla1_cb2 0.10fF
C990 xcla0_pb0 vdd 0.52fF
C991 clk xcla1_p3 0.06fF
C992 gnd cb0 0.01fF
C993 xcla0_t21 gnd 0.08fF
C994 xcla0_tb0 c_0 0.23fF
C995 xcla0_cb2 s2 0.59fF
C996 clk xa1/n_n2 0.03fF
C997 xcla1_c3 xcla1_t2 0.26fF
C998 xcla1_t1 xcla1_gb3 0.28fF
C999 xcla1_cb1 xcla1_pb1 0.50fF
C1000 xcla1_g1 xcla1_p1 0.94fF
C1001 xcla0_p3 s3 1.41fF
C1002 xcla0_t3 xcla0_pb3 2.81fF
C1003 xcla1_c1 clk 0.06fF
C1004 vdd bb7 0.40fF
C1005 xcla0_t21 bb2 0.26fF
C1006 gnd ab6 0.04fF
C1007 xcla0_pb2 s2 0.45fF
C1008 vdd ab1 0.38fF
C1009 xcla0_tb2 b_1 0.19fF
C1010 xcla0_tb32 s3 0.23fF
C1011 xcla0_t3 xcla0_c3 0.92fF
C1012 xcla0_g3 xcla0_l0 0.10fF
C1013 xcla0_pb3 xcla0_tb3 0.19fF
C1014 xcla1_p2 xcla1_cb2 0.21fF
C1015 xqs1/a_12_151# clk 0.02fF
C1016 xcla1_g3 xcla1_g2 0.18fF
C1017 s1 vdd 0.86fF
C1018 xcla0_t3 xcla0_t2 0.54fF
C1019 c4 xcla1_tb0 0.14fF
C1020 xcla0_g3 xcla0_cb1 0.91fF
C1021 c4 s3 0.41fF
C1022 xcla0_cb2 xcla0_xc4_x 0.37fF
C1023 clk xa4/n_n2 0.08fF
C1024 xcla1_g3 xcla1_l3 0.10fF
C1025 xcla0_cb3 xcla0_cb1 0.14fF
C1026 c4 xcla1_p0 1.81fF
C1027 c4 ab7 0.17fF
C1028 xcla0_pb3 ab3 0.25fF
C1029 xcla0_xc1p_x gnd 0.04fF
C1030 xcla1_gb0 s4 0.96fF
C1031 vdd ab4 0.30fF
C1032 xcla0_tb1 xcla0_xc2p_x 0.68fF
C1033 xcla0_gb21 xcla0_xc3p_x 0.44fF
C1034 xcla0_g2 xcla0_tb32 0.17fF
C1035 xcla0_g1 xcla0_t2 2.86fF
C1036 xcla0_tb21 xcla0_c1 0.53fF
C1037 xcla0_cb1 xcla0_cb2 0.34fF
C1038 xcla0_gb0 vdd 0.81fF
C1039 xcla1_g3 s5 0.43fF
C1040 xcla0_l0 a_3 0.11fF
C1041 xcla1_g3 xcla1_gb32 0.22fF
C1042 xcla1_cb1 xcla1_c3 0.97fF
C1043 xcla1_g3 xcla1_pb3 0.29fF
C1044 xcla0_l1 vdd 0.17fF
C1045 xcla1_xg21p_x xcla1_tb2 0.26fF
C1046 xcla1_g3 xcla1_tb3 0.80fF
C1047 xcla1_t21 gnd 0.19fF
C1048 xcla0_cb2 xcla0_p1 0.19fF
C1049 xcla0_g2 xcla0_p2 0.92fF
C1050 xcla0_t2 xcla0_tb1 0.19fF
C1051 xcla0_t21 ab2 0.26fF
C1052 xcla1_cb1 xcla1_c2 1.31fF
C1053 xcla1_t21 xcla1_xc2p_x 0.25fF
C1054 c4 xcla0_g2 0.51fF
C1055 xcla1_g1 xcla1_c3 0.25fF
C1056 s0 clk 1.20fF
C1057 vdd a_2 0.38fF
C1058 xcla1_xg32n_x xcla1_g2 1.12fF
C1059 xcla1_c3 xcla1_cb3 0.18fF
C1060 xcla0_tb1 xcla0_c2 0.35fF
C1061 xcla1_p1 s5 0.74fF
C1062 xcla0_t3 xcla0_gb21 0.29fF
C1063 c4 xcla0_pb1 0.15fF
C1064 vdd a_6 0.38fF
C1065 cib4 xcla1_gb0 0.30fF
C1066 xcla0_tb0 bb0 0.23fF
C1067 xcla0_g1 bb1 0.35fF
C1068 ab0 cb0 0.54fF
C1069 xcla1_p0 bb7 0.29fF
C1070 xb5/n_n1 b_5 0.18fF
C1071 bb7 ab7 1.01fF
C1072 xcla1_t3 xcla1_cb2 0.54fF
C1073 bb4 vdd 0.39fF
C1074 xcla0_p3 gnd 0.12fF
C1075 xcla0_gb1 xcla0_g21 0.97fF
C1076 cb0 clk 0.07fF
C1077 vdd a_0 0.38fF
C1078 xcla1_t21 xcla1_xc3n_x 0.85fF
C1079 s1 s3 1.60fF
C1080 xcla0_cb1 xcla0_tb0 0.26fF
C1081 xcla1_gb3 b_7 0.84fF
C1082 xcla0_l3 vdd 0.17fF
C1083 s6 xcla1_l2 0.85fF
C1084 xcla0_g1 xcla0_gb21 0.75fF
C1085 xcla0_cb1 xcla0_xg21n_x 0.29fF
C1086 b_7 s4 0.07fF
C1087 vdd xcla1_t2 1.21fF
C1088 s7 xcla1_g3 0.35fF
C1089 xcla1_xg32n_x xcla1_gb32 0.75fF
C1090 clk ab6 1.18fF
C1091 xcla0_p2 gnd 0.12fF
C1092 xcla0_g3 xcla0_xg32n_x 0.53fF
C1093 xcla1_l1 s5 1.07fF
C1094 c4 gnd 0.21fF
C1095 xcla1_cb2 xcla1_gb21 0.29fF
C1096 s0 bb3 0.52fF
C1097 xcla1_p0 ab4 0.19fF
C1098 gnd bb6 0.04fF
C1099 xcla1_l2 xcla1_gb2 0.10fF
C1100 xcla1_l1 xcla1_tb3 0.11fF
C1101 xcla0_l1 s3 0.08fF
C1102 xcla0_tb2 xcla0_t21 0.60fF
C1103 xqc4/n_n2 clk 0.08fF
C1104 xcla0_g2 s1 0.41fF
C1105 xcla1_cb1 xcla1_xs3_p1 0.39fF
C1106 xcla0_gb2 vdd 0.95fF
C1107 xcla1_tb1 xcla1_gb1 0.78fF
C1108 xcla0_t0 xcla0_pb0 0.95fF
C1109 xcla1_gb1 xcla1_cb2 0.70fF
C1110 xcla0_pb1 s1 0.06fF
C1111 xcla1_t3 xcla1_gb21 0.28fF
C1112 xcla1_g1 xcla1_xs3_p1 0.27fF
C1113 xcla1_gb2 a_5 0.18fF
C1114 xcla1_g21 xcla1_tb1 0.17fF
C1115 vdd b_3 0.40fF
C1116 xcla1_g21 xcla1_cb2 0.26fF
C1117 xcla1_pb0 vdd 0.66fF
C1118 xcla1_xs3_p1 xcla1_cb3 0.44fF
C1119 xcla1_c3 xcla1_pb3 0.29fF
C1120 b_4 xcla1_gb0 1.24fF
C1121 xcla1_c1 xcla1_p3 0.35fF
C1122 xcla0_cb3 xcla0_t1 1.57fF
C1123 xcla1_cb2 xcla1_xg21n_x 0.29fF
C1124 gnd bb7 0.02fF
C1125 gnd ab1 0.01fF
C1126 xcla1_cb1 vdd 1.35fF
C1127 xcla1_gb3 xcla1_cb2 0.26fF
C1128 xcla1_p1 ab5 0.10fF
C1129 xcla0_g2 xcla0_l1 0.08fF
C1130 xcla1_t3 xcla1_gb1 0.15fF
C1131 xcla0_t2 xcla0_gb32 0.37fF
C1132 xcla0_l3 s3 0.98fF
C1133 vdd xcla1_t0 0.81fF
C1134 xcla1_t1 a_5 0.23fF
C1135 xcla1_p0 bb4 0.23fF
C1136 xcla0_cb2 xcla0_t1 0.73fF
C1137 xcla1_g21 xcla1_t3 0.15fF
C1138 xcla1_g1 vdd 0.90fF
C1139 cib4 a_4 0.67fF
C1140 xcla0_c1 xcla0_xs1_p1 0.74fF
C1141 xcla0_t3 vdd 0.94fF
C1142 vdd xcla1_cb3 0.72fF
C1143 s6 xcla1_g3 0.06fF
C1144 s1 gnd 0.07fF
C1145 xcla0_l2 s2 0.98fF
C1146 xcla0_gb1 xcla0_xc2p_x 0.35fF
C1147 xcla1_gb3 xcla1_t3 0.58fF
C1148 xcla1_xc3p_x xcla1_c3 0.80fF
C1149 xcla0_tb3 vdd 0.50fF
C1150 xcla0_cb3 xcla0_xc3n_x 1.36fF
C1151 s7 xcla1_c3 1.09fF
C1152 c4 qs0 0.01fF
C1153 gnd ab4 0.04fF
C1154 xcla1_tb2 ab6 0.19fF
C1155 xcla0_t2 xcla0_gb1 0.38fF
C1156 xcla0_g2 xcla0_l3 0.10fF
C1157 xcla0_t0 xcla0_gb0 0.43fF
C1158 xcla0_g1 vdd 0.90fF
C1159 xcla0_c1 cb0 0.74fF
C1160 xa3/n_n2 clk 0.08fF
C1161 a_7 vdd 0.40fF
C1162 xcla0_c1 xcla0_t21 0.23fF
C1163 xcla0_tb1 vdd 0.90fF
C1164 xcla0_tb1 xcla0_l4 0.08fF
C1165 xcla0_c2 xcla0_gb1 0.86fF
C1166 xcla0_xc3p_x s3 0.55fF
C1167 ab3 vdd 0.40fF
C1168 xcla0_l1 gnd 0.04fF
C1169 xcla1_pb0 xcla1_tb0 0.14fF
C1170 xcla0_g0 s0 0.19fF
C1171 xcla1_gb21 xcla1_xg21n_x 1.99fF
C1172 c4 clk 3.37fF
C1173 vdd xcla1_g2 0.90fF
C1174 clk bb6 0.06fF
C1175 b_5 vdd 0.33fF
C1176 gnd a_2 0.01fF
C1177 xcla1_pb0 xcla1_p0 1.44fF
C1178 xcla1_g3 xcla1_t1 0.29fF
C1179 ab6 xb6/n_n2 0.06fF
C1180 xcla1_g21 xcla1_gb1 1.23fF
C1181 xcla0_gb3 b_3 1.26fF
C1182 xcla1_pb0 ab7 0.17fF
C1183 xcla1_xs3_p1 xcla1_pb3 1.23fF
C1184 gnd a_6 0.04fF
C1185 xcla0_g0 cb0 0.25fF
C1186 vdd xcla1_l3 0.17fF
C1187 xcla0_pb0 ab0 0.01fF
C1188 xcla0_t21 b_1 0.29fF
C1189 xcla1_p0 xcla1_t0 0.23fF
C1190 bb2 a_2 0.16fF
C1191 xcla1_gb3 xcla1_gb1 0.14fF
C1192 xcla0_tb21 xcla0_xc1p_x 0.49fF
C1193 bb4 gnd 0.04fF
C1194 a_0 gnd 0.01fF
C1195 xcla0_t3 s3 0.36fF
C1196 xcla0_p0 vdd 0.35fF
C1197 xcla0_t2 s2 0.35fF
C1198 xcla0_p2 xcla0_tb2 0.51fF
C1199 b_4 a_4 2.32fF
C1200 xcla1_t1 xcla1_p1 0.10fF
C1201 xcla1_g21 xcla1_gb3 1.00fF
C1202 xcla1_p0 xcla1_g1 0.10fF
C1203 xcla0_l3 gnd 0.04fF
C1204 vdd s5 0.89fF
C1205 clk xb7/n_n2 0.08fF
C1206 xcla1_xc1p_x xcla1_gb0 0.44fF
C1207 xcla0_c1 xcla0_xc1p_x 0.75fF
C1208 vdd xcla1_gb32 0.72fF
C1209 xcla0_gb3 xcla0_t3 0.39fF
C1210 vdd xcla1_pb3 0.52fF
C1211 gnd xcla1_t2 0.01fF
C1212 xcla1_t21 xcla1_tb2 0.47fF
C1213 vdd xcla1_tb3 0.50fF
C1214 clk bb7 0.06fF
C1215 xcla0_c2 s2 1.01fF
C1216 xcla1_t1 xcla1_pb1 1.20fF
C1217 clk ab1 0.17fF
C1218 xcla0_g21 a_1 0.23fF
C1219 xcla0_g1 s3 0.29fF
C1220 xcla0_pb3 xcla0_l0 0.10fF
C1221 xcla1_tb32 c8 0.80fF
C1222 xcla1_cb1 xcla1_xs1_p1 0.77fF
C1223 s6 xcla1_c3 0.06fF
C1224 bb0 b_0 0.36fF
C1225 s7 xcla1_xs3_p1 1.78fF
C1226 xcla0_tb1 s3 0.55fF
C1227 xcla0_t3 xcla0_g2 1.33fF
C1228 xcla0_xs0_p1 vdd 1.72fF
C1229 xcla0_g3 xcla0_cb3 0.10fF
C1230 a_7 xcla1_p0 0.25fF
C1231 s1 clk 0.73fF
C1232 s6 xcla1_c2 1.09fF
C1233 a_7 ab7 0.94fF
C1234 xcla0_cb1 xcla0_xc2p_x 0.27fF
C1235 xcla0_gb2 gnd 0.01fF
C1236 xcla0_cb1 b_0 0.19fF
C1237 xcla1_xc2n_x xcla1_p3 0.40fF
C1238 xcla0_c3 xcla0_cb1 1.03fF
C1239 clk ab4 0.54fF
C1240 xcla0_gb0 ab0 0.48fF
C1241 xcla0_xc3p_x gnd 0.04fF
C1242 xcla1_pb2 xcla1_t2 1.17fF
C1243 xcla1_xc2n_x xcla1_c1 0.89fF
C1244 gnd b_3 0.02fF
C1245 xcla0_cb1 xcla0_t2 0.42fF
C1246 xcla0_cb3 xcla0_cb2 0.17fF
C1247 xcla0_g2 xcla0_g1 0.33fF
C1248 xcla1_l2 xcla1_tb1 0.11fF
C1249 xcla0_g3 a_3 0.26fF
C1250 s7 vdd 0.89fF
C1251 xcla1_pb0 gnd 0.01fF
C1252 xcla0_t1 xcla0_g21 0.18fF
C1253 xcla1_gb2 xcla1_c2 0.29fF
C1254 xcla0_gb32 vdd 1.18fF
C1255 cib4 s4 0.50fF
C1256 xcla0_cb1 xcla0_c2 0.77fF
C1257 xcla0_p3 xcla0_xs3_p1 1.29fF
C1258 xcla0_tb32 xcla0_c1 0.17fF
C1259 xcla0_g1 xcla0_pb1 0.10fF
C1260 xcla0_t2 xcla0_p1 0.25fF
C1261 xcla1_tb2 bb6 0.19fF
C1262 xcla0_g2 xcla0_tb1 0.45fF
C1263 xcla1_cb1 gnd 0.05fF
C1264 xcla1_t21 xcla1_p3 0.18fF
C1265 xcla0_xc2n_x vdd 0.93fF
C1266 gnd xcla1_xc4_x 0.04fF
C1267 xcla1_cb1 xcla1_xc2p_x 0.59fF
C1268 c4 xcla0_tb21 0.24fF
C1269 xcla1_t1 xcla1_c3 0.18fF
C1270 xcla1_tb1 a_5 0.77fF
C1271 s0 cb0 0.45fF
C1272 clk a_2 0.07fF
C1273 xcla1_g1 gnd 0.13fF
C1274 xcla0_cb2 xcla0_pb2 0.21fF
C1275 clk xa5/n_n2 0.08fF
C1276 xcla1_t21 xcla1_c1 0.28fF
C1277 clk a_6 0.07fF
C1278 c4 xcla0_c1 0.35fF
C1279 gnd xcla1_cb3 0.04fF
C1280 xcla1_p0 xcla1_tb3 0.83fF
C1281 ab7 xcla1_tb3 0.17fF
C1282 vdd ab5 0.36fF
C1283 c4 bb5 0.89fF
C1284 xcla0_g3 xcla0_xg21n_x 0.40fF
C1285 xcla0_g21 b_2 0.69fF
C1286 xb6/n_n2 bb6 0.04fF
C1287 xcla0_tb3 gnd 0.12fF
C1288 bb4 clk 0.37fF
C1289 a_0 clk 0.19fF
C1290 xcla1_cb1 xcla1_xc3n_x 0.29fF
C1291 xcla0_g21 xcla0_xc3n_x 0.45fF
C1292 xcla0_gb1 vdd 1.08fF
C1293 xcla0_cb1 xcla0_gb21 0.48fF
C1294 vdd c_0 0.38fF
C1295 xa0/n_n2 clk 0.03fF
C1296 xcla0_g1 gnd 0.13fF
C1297 xcla1_g1 xcla1_xc3n_x 0.11fF
C1298 xcla1_xs1_p1 s5 0.34fF
C1299 xcla0_tb2 a_2 0.78fF
C1300 a_7 gnd 0.02fF
C1301 xcla1_xc3n_x xcla1_cb3 1.37fF
C1302 xcla0_tb1 gnd 0.21fF
C1303 ab3 gnd 0.02fF
C1304 c4 xcla1_p3 0.77fF
C1305 gnd xcla1_g2 0.13fF
C1306 xcla0_t2 a_1 0.16fF
C1307 xcla0_c1 ab1 0.23fF
C1308 b_5 gnd 0.04fF
C1309 xcla0_gb32 s3 0.31fF
C1310 s6 vdd 0.99fF
C1311 xcla0_tb1 bb2 0.25fF
C1312 c4 xcla1_c1 0.25fF
C1313 xcla1_l2 xcla1_gb1 0.08fF
C1314 gnd xcla1_l3 0.04fF
C1315 xcla0_t0 xcla0_p0 0.18fF
C1316 xcla0_g0 xcla0_pb0 0.19fF
C1317 xcla0_t2 xcla0_xg32n_x 0.29fF
C1318 xcla1_g3 xcla1_cb2 0.33fF
C1319 xcla0_xc1p_x cb0 0.25fF
C1320 xcla0_c1 s1 0.91fF
C1321 xcla0_p0 gnd 0.12fF
C1322 xcla1_t1 xcla1_xs3_p1 0.39fF
C1323 s2 vdd 0.89fF
C1324 clk b_3 0.08fF
C1325 a_1 bb1 0.68fF
C1326 xcla1_gb1 a_5 1.02fF
C1327 clk xqs3/n_n2 0.08fF
C1328 gnd s5 0.11fF
C1329 xcla1_gb32 gnd 0.04fF
C1330 vdd xcla1_gb2 0.81fF
C1331 xcla1_p1 xcla1_tb1 0.94fF
C1332 gnd xcla1_tb3 0.12fF
C1333 xcla1_g3 xcla1_t3 0.57fF
C1334 xcla1_g21 a_5 0.73fF
C1335 xcla0_g2 xcla0_gb32 1.15fF
C1336 xcla0_xg21p_x a_2 0.28fF
C1337 xcla1_cb1 clk 0.12fF
C1338 xcla0_t2 xcla0_t1 0.63fF
C1339 cib4 b_4 0.06fF
C1340 xcla0_c1 xcla0_gb0 1.01fF
C1341 xcla0_tb2 xcla0_gb2 0.18fF
C1342 xcla1_xc1n_x xcla1_g0 0.74fF
C1343 xcla1_t1 vdd 1.04fF
C1344 xcla1_tb2 a_6 0.70fF
C1345 xcla0_t0 xcla0_xs0_p1 0.41fF
C1346 xcla1_c1 bb7 0.25fF
C1347 xcla1_g1 clk 0.12fF
C1348 xcla0_t3 clk 0.06fF
C1349 xcla1_t2 xcla1_tb21 1.76fF
C1350 xcla0_tb1 ab2 0.25fF
C1351 xcla1_p1 xcla1_t3 0.15fF
C1352 bb0 vdd 0.38fF
C1353 xcla0_l0 vdd 0.17fF
C1354 xcla1_xg32n_x xcla1_cb2 0.29fF
C1355 xcla0_cb3 xcla0_g21 0.44fF
C1356 xcla1_xc3p_x gnd 0.04fF
C1357 xcla1_g3 xcla1_gb21 0.29fF
C1358 xcla1_p2 xcla1_c2 0.23fF
C1359 bb3 b_3 0.30fF
C1360 xcla1_pb1 xcla1_t3 0.53fF
C1361 xcla0_t1 bb1 0.67fF
C1362 xcla1_tb2 xcla1_t2 0.45fF
C1363 xcla0_g2 xcla0_gb1 0.36fF
C1364 xcla0_g0 xcla0_gb0 0.19fF
C1365 xcla0_cb1 xcla0_l4 0.10fF
C1366 xcla0_cb1 vdd 1.12fF
C1367 xcla0_g1 clk 0.72fF
C1368 s7 gnd 0.11fF
C1369 a_7 clk 0.13fF
C1370 xcla0_p1 vdd 0.35fF
C1371 xcla0_pb1 xcla0_gb1 0.82fF
C1372 s2 s3 0.93fF
C1373 xcla1_gb0 vdd 0.95fF
C1374 xcla0_gb32 gnd 0.04fF
C1375 xcla1_xg32n_x xcla1_t3 0.83fF
C1376 xb5/a_12_151# clk 0.02fF
C1377 ab3 clk 0.06fF
C1378 xcla1_g3 xcla1_gb1 0.95fF
C1379 c8 xcla1_xc4_x 0.53fF
C1380 xcla0_p2 xcla0_xs2_p1 1.29fF
C1381 b_5 clk 1.37fF
C1382 xcla0_gb2 xcla0_xg21p_x 0.47fF
C1383 xcla1_g3 xcla1_g21 0.10fF
C1384 xcla1_l1 xcla1_t3 0.09fF
C1385 xcla0_pb0 s0 0.07fF
C1386 xcla0_t3 bb3 1.31fF
C1387 vdd b_6 0.37fF
C1388 xcla1_c3 xcla1_cb2 1.28fF
C1389 xcla1_xc1p_x s4 0.25fF
C1390 xcla1_tb1 xcla1_c2 0.63fF
C1391 xcla1_g3 xcla1_xg21n_x 0.29fF
C1392 ab6 bb6 2.26fF
C1393 xcla1_cb1 xcla1_tb21 0.86fF
C1394 xcla1_g3 xcla1_gb3 0.35fF
C1395 gnd ab5 0.04fF
C1396 xcla0_pb0 cb0 0.52fF
C1397 xcla0_t0 c_0 0.59fF
C1398 xcla0_tb21 xcla0_xc3p_x 0.29fF
C1399 xcla0_xc4_x s3 0.31fF
C1400 xcla0_tb1 xcla0_tb2 0.66fF
C1401 xcla1_g21 xcla1_p1 0.72fF
C1402 xcla0_gb1 gnd 0.01fF
C1403 xcla1_pb1 xcla1_gb1 0.60fF
C1404 xcla1_g1 xcla1_tb21 0.56fF
C1405 gnd c_0 0.01fF
C1406 xcla0_xs1_p1 s1 1.50fF
C1407 xcla0_xc1n_x vdd 0.93fF
C1408 ab4 xcla1_g0 1.60fF
C1409 clk s5 0.92fF
C1410 xcla1_c3 xcla1_t3 0.38fF
C1411 xcla1_cb1 xcla1_tb2 0.33fF
C1412 xcla1_xs0_p1 s4 2.69fF
C1413 xcla0_pb2 xcla0_l2 0.38fF
C1414 xcla1_p1 xcla1_gb3 0.14fF
C1415 xcla1_gb0 xcla1_l0 0.09fF
C1416 xcla1_g21 xcla1_pb1 0.29fF
C1417 ab3 bb3 1.54fF
C1418 vdd xcla1_l4 0.17fF
C1419 xcla0_gb1 bb2 1.28fF
C1420 xcla0_cb1 s3 0.39fF
C1421 cib4 xcla1_xc1p_x 0.49fF
C1422 vdd b_7 0.40fF
C1423 xcla0_pb3 xcla0_g3 0.35fF
C1424 xcla1_g1 xcla1_tb2 0.15fF
C1425 vdd a_1 0.38fF
C1426 xcla1_pb1 xcla1_gb3 0.29fF
C1427 xcla0_p1 s3 0.25fF
C1428 xcla1_tb0 xcla1_gb0 0.90fF
C1429 xcla0_t3 xcla0_tb21 0.14fF
C1430 xcla0_pb3 xcla0_cb3 0.39fF
C1431 xcla0_g3 xcla0_c3 0.96fF
C1432 xcla0_xg21p_x gnd 1.69fF
C1433 xcla0_xc1p_x gnd 1.75fF
C1434 xcla0_xc3n_x gnd 0.78fF
C1435 xcla0_t21 gnd 4.82fF
C1436 xcla0_g21 gnd 9.77fF
C1437 xcla0_xc2n_x gnd 0.83fF
C1438 xcla0_t1 gnd 7.19fF
C1439 xcla0_gb0 gnd 5.80fF
C1440 xcla0_xs0_p1 gnd 1.80fF
C1441 xcla0_xc1n_x gnd 1.65fF
C1442 xcla0_tb0 gnd 10.03fF
C1443 xcla0_pb0 gnd 2.93fF
C1444 xcla0_p0 gnd 3.40fF
C1445 xcla0_t0 gnd 4.46fF
C1446 xcla0_g0 gnd 7.80fF
C1447 xcla0_xc2p_x gnd 2.30fF
C1448 xcla0_xc4_x gnd 2.21fF
C1449 xcla0_xc3p_x gnd 2.14fF
C1450 xcla0_l2 gnd 0.63fF
C1451 xcla0_gb2 gnd 4.51fF
C1452 xcla0_tb2 gnd 6.57fF
C1453 xcla0_xs2_p1 gnd 2.52fF
C1454 xcla0_l3 gnd 0.63fF
C1455 xcla0_l4 gnd 0.53fF
C1456 xcla0_gb1 gnd 9.60fF
C1457 xcla0_xs1_p1 gnd 2.20fF
C1458 xcla0_l1 gnd 0.47fF
C1459 xcla0_gb32 gnd 4.24fF
C1460 xcla0_xg32n_x gnd 1.40fF
C1461 xcla0_xg21n_x gnd 1.00fF
C1462 xcla0_gb21 gnd 3.93fF
C1463 xcla0_xs3_p1 gnd 2.93fF
C1464 xcla0_pb2 gnd 3.12fF
C1465 xcla0_p2 gnd 2.46fF
C1466 xcla0_c2 gnd 3.77fF
C1467 xcla0_tb1 gnd 6.15fF
C1468 xcla0_pb1 gnd 2.36fF
C1469 xcla0_p1 gnd 3.58fF
C1470 xcla0_c1 gnd 9.76fF
C1471 xcla0_cb2 gnd 10.04fF
C1472 xcla0_tb32 gnd 2.33fF
C1473 xcla0_t2 gnd 19.85fF
C1474 xcla0_g1 gnd 9.03fF
C1475 xcla0_g2 gnd 17.22fF
C1476 xcla0_cb1 gnd 17.57fF
C1477 xcla0_tb21 gnd 4.38fF
C1478 xcla0_cb3 gnd 8.52fF
C1479 xcla0_p3 gnd 2.06fF
C1480 xcla0_c3 gnd 3.90fF
C1481 xcla0_tb3 gnd 2.68fF
C1482 xcla0_l0 gnd 0.63fF
C1483 xcla0_g3 gnd 7.88fF
C1484 xcla0_pb3 gnd 6.95fF
C1485 xcla0_t3 gnd 11.92fF
C1486 xcla0_gb3 gnd 3.25fF
C1487 xcla1_xc2p_x gnd 2.05fF
C1488 xcla1_xg21p_x gnd 1.76fF
C1489 xcla1_xs2_p1 gnd 2.91fF
C1490 xcla1_l2 gnd 0.49fF
C1491 xcla1_pb2 gnd 2.16fF
C1492 xcla1_p2 gnd 4.01fF
C1493 xcla1_c2 gnd 2.70fF
C1494 xcla1_gb2 gnd 10.18fF
C1495 xcla1_tb2 gnd 10.61fF
C1496 xcla1_xc1n_x gnd 1.18fF
C1497 xcla1_tb1 gnd 10.08fF
C1498 xcla1_l0 gnd 0.47fF
C1499 xcla1_t0 gnd 4.90fF
C1500 xcla1_g0 gnd 6.43fF
C1501 xcla1_xc4_x gnd 2.27fF
C1502 xcla1_xc3p_x gnd 1.75fF
C1503 xcla1_xc1p_x gnd 1.73fF
C1504 xcla1_l4 gnd 0.61fF
C1505 xcla1_gb32 gnd 3.98fF
C1506 xcla1_xg32n_x gnd 1.67fF
C1507 xcla1_xg21n_x gnd 1.18fF
C1508 xcla1_l3 gnd 0.61fF
C1509 xcla1_gb21 gnd 3.68fF
C1510 xcla1_xs3_p1 gnd 2.40fF
C1511 xcla1_xc3n_x gnd 1.40fF
C1512 xcla1_xc2n_x gnd 1.40fF
C1513 xcla1_gb1 gnd 10.73fF
C1514 xcla1_l1 gnd 0.58fF
C1515 xcla1_xs1_p1 gnd 2.44fF
C1516 xcla1_cb2 gnd 12.11fF
C1517 xcla1_tb32 gnd 4.75fF
C1518 xcla1_t2 gnd 9.87fF
C1519 xcla1_g2 gnd 7.35fF
C1520 xcla1_tb21 gnd 3.14fF
C1521 xcla1_pb3 gnd 2.78fF
C1522 xcla1_cb3 gnd 2.36fF
C1523 xcla1_p3 gnd 7.03fF
C1524 xcla1_c3 gnd 4.32fF
C1525 xcla1_t21 gnd 5.61fF
C1526 xcla1_g21 gnd 7.43fF
C1527 xcla1_t1 gnd 13.54fF
C1528 xcla1_g1 gnd 16.82fF
C1529 xcla1_pb1 gnd 2.98fF
C1530 xcla1_cb1 gnd 16.79fF
C1531 xcla1_p1 gnd 3.34fF
C1532 xcla1_g3 gnd 13.18fF
C1533 xcla1_t3 gnd 19.34fF
C1534 xcla1_gb3 gnd 10.63fF
C1535 xcla1_tb3 gnd 4.61fF
C1536 xcla1_c1 gnd 10.69fF
C1537 xcla1_gb0 gnd 7.28fF
C1538 xcla1_xs0_p1 gnd 3.24fF
C1539 xcla1_tb0 gnd 5.02fF
C1540 xcla1_pb0 gnd 9.54fF
C1541 xcla1_p0 gnd 11.03fF
C1542 qc4 gnd 0.01fF
C1543 cib4 gnd 4.09fF
C1544 c4 gnd 44.47fF
C1545 qs7 gnd 0.01fF
C1546 s7 gnd 8.66fF
C1547 qs6 gnd 0.01fF
C1548 s6 gnd 5.29fF
C1549 a_7 gnd 5.36fF
C1550 a7 gnd 0.01fF
C1551 ab7 gnd 5.33fF
C1552 qs5 gnd 0.01fF
C1553 s5 gnd 7.51fF
C1554 a_6 gnd 6.80fF
C1555 a6 gnd 0.01fF
C1556 ab6 gnd 5.88fF
C1557 qs4 gnd 0.01fF
C1558 s4 gnd 10.05fF
C1559 b_7 gnd 3.91fF
C1560 b7 gnd 0.01fF
C1561 bb7 gnd 3.66fF
C1562 a_5 gnd 3.88fF
C1563 a5 gnd -0.17fF
C1564 ab5 gnd 3.77fF
C1565 qs3 gnd 0.01fF
C1566 s3 gnd 18.14fF
C1567 b_6 gnd 3.29fF
C1568 b6 gnd 0.01fF
C1569 bb6 gnd 3.11fF
C1570 a_4 gnd 3.64fF
C1571 a4 gnd 0.01fF
C1572 ab4 gnd 6.01fF
C1573 qs2 gnd 0.01fF
C1574 s2 gnd 8.28fF
C1575 b_5 gnd 5.35fF
C1576 b5 gnd 0.01fF
C1577 bb5 gnd 5.35fF
C1578 a_3 gnd 6.37fF
C1579 a3 gnd 0.01fF
C1580 ab3 gnd 4.53fF
C1581 b_4 gnd 7.38fF
C1582 b4 gnd 0.01fF
C1583 bb4 gnd 3.00fF
C1584 qs1 gnd 0.01fF
C1585 s1 gnd 7.22fF
C1586 a_2 gnd 4.56fF
C1587 a2 gnd 0.01fF
C1588 ab2 gnd 5.89fF
C1589 b_3 gnd 6.76fF
C1590 b3 gnd 0.01fF
C1591 bb3 gnd 4.62fF
C1592 qs0 gnd 0.01fF
C1593 s0 gnd 8.13fF
C1594 a_1 gnd 6.05fF
C1595 a1 gnd 0.01fF
C1596 ab1 gnd 2.55fF
C1597 b_2 gnd 5.86fF
C1598 b2 gnd -0.01fF
C1599 bb2 gnd 9.40fF
C1600 a_0 gnd 2.89fF
C1601 a0 gnd 0.01fF
C1602 ab0 gnd 2.96fF
C1603 vdd gnd 1264.51fF
C1604 b_0 gnd 3.94fF
C1605 b0 gnd -0.06fF
C1606 bb0 gnd 4.47fF
C1607 b_1 gnd 4.36fF
C1608 b1 gnd 0.01fF
C1609 bb1 gnd 5.62fF
C1610 c_0 gnd 3.11fF
C1611 clk gnd -88.02fF
C1612 c0 gnd 0.01fF
C1613 cb0 gnd 9.61fF
C1614 gnd gnd 1.11fF
C1615 qc8 gnd 0.01fF
C1616 c8 gnd 4.05fF
.ends
.subckt base8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0 clk qs0 qs1 qs2 qs3 qs4 qs5 qs6 qs7 qc4 qc8 vdd gnd
Xm clk c0 a0 b0 a1 b1 a2 b2 a3 b3 qs0 qs1 qs2 qs3 qc4 a4 b4 a5 b5 a6 b6
+ a7 b7 qs4 qs5 qs6 qs7 qc8 gnd vdd base8_m
.ends base8
