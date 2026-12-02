* post-layout netlist extracted by Magic from top4.mag (hierarchical: dff cell x 14, all parasitic C)
.global vdd gnd
.subckt nand2_k3 A B Y gnd vdd
M1000 Y A vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=2.916p ps=14.76u
M1001 gnd B a_12_18# gnd CMOSN w=3.24u l=0.18u
+ ad=1.458p pd=7.38u as=2.0412p ps=7.74u
M1002 a_12_18# A Y gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1003 Y B vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 B Y 0.67fF
C1 vdd B 0.13fF
C2 vdd Y 0.47fF
C3 A B 0.34fF
C4 A Y 0.79fF
C5 vdd A 0.13fF
C6 Y gnd 1.17fF
C7 B gnd 0.62fF
C8 A gnd 0.54fF
C9 gnd gnd 0.80fF
C10 vdd gnd 20.62fF
.ends
.subckt aoi21_k3 A B C Y gnd a_39_18# vdd n_x
M1000 gnd C a_39_18# gnd CMOSN w=3.24u l=0.18u
+ ad=2.187p pd=11.52u as=2.0412p ps=7.74u
M1001 n_x A vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=2.916p ps=13.86u
M1002 a_39_18# B Y gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1003 Y A gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1004 Y C n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1005 Y B n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 n_x C 0.40fF
C1 B Y 0.55fF
C2 A Y 0.16fF
C3 vdd Y 0.59fF
C4 vdd B 0.13fF
C5 vdd A 0.13fF
C6 n_x Y 1.59fF
C7 n_x B 0.54fF
C8 n_x A 0.37fF
C9 vdd n_x 0.93fF
C10 C Y 0.52fF
C11 B C 0.40fF
C12 vdd C 0.13fF
C13 gnd Y 0.04fF
C14 Y gnd 0.01fF
C15 C gnd 0.19fF
C16 B gnd 0.61fF
C17 A gnd 0.51fF
C18 gnd gnd 0.91fF
C19 n_x gnd 0.74fF
C20 vdd gnd 20.62fF
.ends
.subckt nor2_k3 A B Y gnd vdd
M1000 a_12_133# B vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=2.916p ps=13.86u
M1001 Y B gnd gnd CMOSN w=1.62u l=0.18u
+ ad=1.458p pd=8.28u as=1.458p ps=8.28u
M1002 Y A gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1003 Y A a_12_133# vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=0p ps=0u
C0 A Y 0.69fF
C1 vdd A 0.13fF
C2 vdd Y 0.29fF
C3 gnd Y 0.12fF
C4 B A 0.56fF
C5 B Y 0.33fF
C6 vdd B 0.13fF
C7 Y gnd 0.98fF
C8 A gnd 0.61fF
C9 B gnd 0.65fF
C10 gnd gnd 0.97fF
C11 vdd gnd 20.62fF
.ends
.subckt dff D clk Q QB a_12_151# a_39_54# gnd vdd n_n1 n_n2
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
C0 n_n1 D 0.16fF
C1 n_n2 QB 0.47fF
C2 n_n2 clk 0.84fF
C3 n_n1 gnd 0.04fF
C4 vdd n_n1 0.45fF
C5 vdd D 0.13fF
C6 clk QB 0.29fF
C7 Q QB 0.39fF
C8 n_n2 n_n1 0.62fF
C9 vdd n_n2 0.31fF
C10 n_n1 clk 0.53fF
C11 clk D 0.19fF
C12 gnd QB 0.33fF
C13 vdd QB 0.47fF
C14 vdd clk 0.26fF
C15 gnd Q 0.04fF
C16 vdd Q 0.34fF
C17 Q gnd -0.30fF
C18 clk gnd 0.61fF
C19 D gnd 0.28fF
C20 QB gnd 0.71fF
C21 gnd gnd 2.01fF
C22 n_n1 gnd 0.81fF
C23 n_n2 gnd 1.35fF
C24 vdd gnd 37.52fF
.ends
.subckt oai21_k3 A B C Y gnd vdd n_x
M1000 n_x A gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=1.458p ps=7.38u
M1001 Y A vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=4.374p ps=21.24u
M1002 Y C n_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1003 Y B n_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1004 Y B a_39_133# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=4.0824p ps=14.22u
M1005 a_39_133# C vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 C A 0.20fF
C1 n_x Y 0.75fF
C2 C B 0.28fF
C3 vdd C 0.13fF
C4 B A 0.24fF
C5 vdd A 0.13fF
C6 vdd B 0.13fF
C7 n_x gnd 0.04fF
C8 gnd Y 0.03fF
C9 n_x C 0.25fF
C10 n_x A 0.25fF
C11 n_x B 0.38fF
C12 C Y 0.45fF
C13 A Y 0.53fF
C14 B Y 0.70fF
C15 vdd Y 0.51fF
C16 Y gnd 0.77fF
C17 A gnd 0.62fF
C18 B gnd 0.89fF
C19 C gnd 0.40fF
C20 gnd gnd 0.80fF
C21 n_x gnd 1.27fF
C22 vdd gnd 20.62fF
.ends
.subckt top4_m clk c0 a0 b0 a1 b1 a2 b2 a3 b3 qs0 qs1 qs2 qs3 qc4 gnd vdd
Xxt21n t2 t1 Tb21 gnd vdd nand2_k3
Xxg32n g3 g2 t3 Gb32 gnd xg32n/a_39_18# vdd xg32n/n_x aoi21_k3
Xxt21p tb2 tb1 T21 gnd vdd nor2_k3
Xxrc c0 clk c_0 cb0 xrc/a_12_151# xrc/a_39_54# gnd vdd xrc/n_n1 xrc/n_n2 dff
Xxb1 b1 clk b_1 bb1 xb1/a_12_151# xb1/a_39_54# gnd vdd xb1/n_n1 xb1/n_n2 dff
Xxb0 b0 clk b_0 bb0 xb0/a_12_151# xb0/a_39_54# gnd vdd xb0/n_n1 xb0/n_n2 dff
Xxa0 a0 clk a_0 ab0 xa0/a_12_151# xa0/a_39_54# gnd vdd xa0/n_n1 xa0/n_n2 dff
Xxb2 b2 clk b_2 bb2 xb2/a_12_151# xb2/a_39_54# gnd vdd xb2/n_n1 xb2/n_n2 dff
Xxa1 a1 clk a_1 ab1 xa1/a_12_151# xa1/a_39_54# gnd vdd xa1/n_n1 xa1/n_n2 dff
Xxqs0 s0 clk qs0 xqs0/QB xqs0/a_12_151# xqs0/a_39_54# gnd vdd xqs0/n_n1 xqs0/n_n2
+ dff
Xxb3 b3 clk b_3 bb3 xb3/a_12_151# xb3/a_39_54# gnd vdd xb3/n_n1 xb3/n_n2 dff
Xxa2 a2 clk a_2 ab2 xa2/a_12_151# xa2/a_39_54# gnd vdd xa2/n_n1 xa2/n_n2 dff
Xxqs1 s1 clk qs1 xqs1/QB xqs1/a_12_151# xqs1/a_39_54# gnd vdd xqs1/n_n1 xqs1/n_n2
+ dff
Xxa3 a3 clk a_3 ab3 xa3/a_12_151# xa3/a_39_54# gnd vdd xa3/n_n1 xa3/n_n2 dff
Xxqs2 s2 clk qs2 xqs2/QB xqs2/a_12_151# xqs2/a_39_54# gnd vdd xqs2/n_n1 xqs2/n_n2
+ dff
Xxqs3 s3 clk qs3 xqs3/QB xqs3/a_12_151# xqs3/a_39_54# gnd vdd xqs3/n_n1 xqs3/n_n2
+ dff
Xxt32n t3 t2 Tb32 gnd vdd nand2_k3
Xxg21n g2 g1 t2 Gb21 gnd xg21n/a_39_18# vdd xg21n/n_x aoi21_k3
Xxg21p gb2 gb1 tb2 G21 gnd vdd xg21p/n_x oai21_k3
Xxqc4 c4 clk qc4 xqc4/QB xqc4/a_12_151# xqc4/a_39_54# gnd vdd xqc4/n_n1 xqc4/n_n2
+ dff
M1000 s2 p2 xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1001 xc1p_x gb0 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=64.962p ps=341.82u
M1002 a_642_806# tb21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=131.382p ps=637.92u
M1003 a_336_806# tb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1004 p0 g0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1005 p3 tb3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1006 xc3n_x g21 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=0p ps=0u
M1007 pb1 t1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1008 tb0 a_0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1009 gnd p2 a_651_1283# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1010 xs1_p1 cb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1011 cb2 c1 xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1012 gnd b_1 a_903_335# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1013 a_201_1434# b_2 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1014 l2 s2 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1015 cb2 g1 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1016 c2 cb1 a_516_806# vdd CMOSP w=6.48u l=0.18u
+ ad=4.374p pd=21.24u as=4.0824p ps=14.22u
M1017 gnd bb0 a_795_335# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1018 a_903_335# a_1 gb1 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1019 a_516_806# tb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1020 xs3_p1 pb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1021 a_741_1283# cb2 s2 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1022 c3 gb21 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1023 p3 g3 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1024 pb2 gb2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1025 xs1_p1 pb1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1026 gnd gb0 a_408_359# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1027 xc2p_x gb1 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=0p ps=0u
M1028 xs2_p1 pb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1029 a_12_1434# bb2 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1030 c3 tb21 xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1031 tb0 b_0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1032 a_201_498# tb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1033 cb3 g21 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=2.187p pd=11.52u as=0p ps=0u
M1034 gnd pb2 a_741_1283# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1035 a_408_359# t0 pb0 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1036 a_435_1283# c1 cb2 gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=0p ps=0u
M1037 gnd bb3 a_822_1271# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1038 cb2 t1 xc2n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1039 l3 s3 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1040 gnd gb1 a_435_676# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1041 gnd pb1 a_210_664# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1042 t0 ab0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1043 cb1 c_0 xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=8.748p ps=41.58u
M1044 a_435_676# t1 pb1 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1045 gnd t1 a_435_1283# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1046 xs0_p1 cb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=11.664p pd=55.44u as=0p ps=0u
M1047 c2 tb1 xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1048 a_210_664# cb1 s1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1049 c3 cb1 xc3p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1050 tb2 a_2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1051 t1 bb1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1052 l2 s2 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1053 g1 ab1 a_1173_498# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1054 gb0 b_0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1055 p1 g1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1056 a_930_1434# bb3 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=5.4432p pd=18.54u as=0p ps=0u
M1057 a_615_1434# tb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=0p ps=0u
M1058 a_1173_498# bb1 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1059 a_795_335# ab0 t0 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1060 c1 tb0 xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1061 s0 p0 xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1062 g3 ab3 a_930_1434# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1063 g2 ab2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1064 l1 s1 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1065 p2 g2 a_615_1434# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1066 tb1 a_1 a_957_498# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1067 gnd t0 a_489_347# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1068 l4 c4 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1069 s1 p1 xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1070 t1 ab1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1071 a_957_498# b_1 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1072 gb0 a_0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1073 tb3 b_3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1074 tb2 a_2 a_201_1434# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1075 a_489_347# c_0 cb1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1076 g0 ab0 a_741_498# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1077 p1 tb1 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1078 g2 ab2 a_12_1434# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=0p ps=0u
M1079 t2 ab2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1080 l0 s0 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1081 cb3 t21 xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1082 c2 gb1 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1083 xs3_p1 cb3 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1084 gnd pb0 a_48_347# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1085 a_741_498# bb0 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1086 gnd bb1 a_1056_335# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1087 c4 gb32 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1088 gnd b_0 a_651_335# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1089 a_48_347# cb0 s0 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1090 a_147_1271# ab2 t2 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1091 gb3 a_3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1092 pb3 t3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1093 a_1056_335# ab1 t1 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1094 c1 gb0 vdd vdd CMOSP w=3.24u l=0.18u
+ ad=4.374p pd=21.24u as=0p ps=0u
M1095 tb3 a_3 a_1173_806# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1096 g3 ab3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1097 a_651_335# a_0 gb0 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1098 gb1 b_1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1099 gnd b_3 a_1083_652# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=2.7216p ps=9.9u
M1100 tb1 b_1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1101 gnd bb2 a_147_1271# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1102 xc4_x gb32 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=4.374p pd=22.14u as=0p ps=0u
M1103 a_1173_806# b_3 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1104 s3 p3 xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1105 a_1083_652# a_3 gb3 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1106 pb2 t2 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1107 cb3 c1 xc3n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1108 t2 bb2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1109 g1 bb1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1110 xc1n_x g0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1111 c2 cb1 xc2p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1112 gb2 a_2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1113 g0 bb0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1114 l4 c4 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1115 p2 g2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0.972p pd=6.12u as=0p ps=0u
M1116 l3 s3 gnd gnd CMOSN w=0.9u l=0.18u
+ ad=0.405p pd=2.7u as=0p ps=0u
M1117 c4 cb2 xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=0p ps=0u
M1118 gnd p0 a_12_347# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1119 pb3 gb3 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1120 xs0_p1 pb0 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1121 a_1083_1434# tb32 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=0p ps=0u
M1122 gnd pb3 a_777_664# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1123 c3 cb1 a_642_806# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1124 p2 tb2 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1125 tb1 a_1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1126 a_777_664# cb3 s3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.916p ps=14.76u
M1127 l0 s0 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1128 a_309_1271# a_2 gb2 gnd CMOSN w=4.32u l=0.18u
+ ad=2.7216p pd=9.9u as=1.944p ps=9.54u
M1129 g3 bb3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1130 gnd t21 a_39_664# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1131 c4 cb2 a_1083_1434# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1132 s3 c3 xs3_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1133 gnd gb3 a_984_676# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=1.3608p ps=5.58u
M1134 c1 cb0 xc1p_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1135 xc3p_x gb21 gnd gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1136 pb0 gb0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=1.944p pd=10.44u as=0p ps=0u
M1137 s0 c_0 xs0_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1138 p3 g3 a_930_806# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1139 g0 ab0 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1140 a_39_664# c1 cb3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1141 a_984_676# t3 pb3 gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0.972p ps=5.22u
M1142 tb2 b_2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1143 gnd b_2 a_309_1271# gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1144 s1 c1 xs1_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1145 g2 bb2 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1146 s2 c2 xs2_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1147 t3 ab3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=3.888p pd=19.08u as=0p ps=0u
M1148 a_930_806# tb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1149 gb2 b_2 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1150 tb3 a_3 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1151 cb1 g0 gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1152 tb0 a_0 a_615_498# vdd CMOSP w=8.64u l=0.18u
+ ad=3.888p pd=18.18u as=5.4432p ps=18.54u
M1153 p0 g0 a_309_498# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=2.7216p ps=9.9u
M1154 c4 tb32 xc4_x gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1155 a_489_1295# t2 pb2 gnd CMOSN w=2.16u l=0.18u
+ ad=1.3608p pd=5.58u as=0.972p ps=5.22u
M1156 t0 bb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1157 gnd p3 a_741_664# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1158 xc2n_x g1 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1159 cb1 t0 xc1n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1160 c1 cb0 a_201_498# vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1161 p0 tb0 gnd gnd CMOSN w=1.08u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1162 a_615_498# b_0 vdd vdd CMOSP w=8.64u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1163 pb1 gb1 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1164 a_309_498# tb0 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1165 a_822_1271# ab3 t3 gnd CMOSN w=4.32u l=0.18u
+ ad=0p pd=0u as=1.944p ps=9.54u
M1166 pb0 t0 vdd vdd CMOSP w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1167 t3 bb3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1168 a_741_664# c3 s3 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1169 gb3 b_3 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1170 gnd gb2 a_489_1295# gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1171 gnd p1 a_174_664# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1172 l1 s1 vdd vdd CMOSP w=1.8u l=0.18u
+ ad=0.81p pd=4.5u as=0p ps=0u
M1173 g1 ab1 gnd gnd CMOSN w=2.16u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1174 p1 g1 a_336_806# vdd CMOSP w=4.32u l=0.18u
+ ad=1.944p pd=9.54u as=0p ps=0u
M1175 a_174_664# c1 s1 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1176 gb1 a_1 vdd vdd CMOSP w=4.32u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1177 xs2_p1 cb2 vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1178 a_651_1283# c2 s2 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1179 a_12_347# c_0 s0 gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 tb2 c2 0.24fF
C1 clk xqs0/n_n2 0.08fF
C2 p2 c2 0.70fF
C3 gnd Tb32 0.02fF
C4 l4 vdd 0.17fF
C5 clk ab3 0.26fF
C6 vdd l0 0.17fF
C7 t1 pb2 0.25fF
C8 gb1 bb0 0.23fF
C9 g2 ab2 1.18fF
C10 gb1 b_1 0.66fF
C11 clk b_2 0.12fF
C12 bb2 l0 0.08fF
C13 xc2n_x cb2 1.43fF
C14 t1 b_0 0.23fF
C15 clk t2 0.12fF
C16 vdd ab0 0.38fF
C17 g0 ab0 0.79fF
C18 cb3 s0 0.06fF
C19 gnd s1 0.15fF
C20 b_2 gb2 0.48fF
C21 t2 G21 0.01fF
C22 t2 gb2 0.71fF
C23 g1 tb21 0.08fF
C24 ab3 bb3 1.03fF
C25 clk s2 1.14fF
C26 a_2 c1 0.78fF
C27 s3 p3 0.89fF
C28 bb3 t2 0.71fF
C29 xs2_p1 gb1 0.06fF
C30 t1 s0 0.06fF
C31 g1 clk 2.03fF
C32 t0 tb1 0.14fF
C33 xs0_p1 s0 1.91fF
C34 clk c4 0.57fF
C35 s2 bb3 0.19fF
C36 gnd g2 0.34fF
C37 g1 gb2 0.26fF
C38 xc2n_x vdd 0.93fF
C39 c3 cb3 0.25fF
C40 l1 c1 0.09fF
C41 t1 cb2 0.84fF
C42 t1 Tb21 0.09fF
C43 g1 xc2p_x 0.25fF
C44 gnd g3 0.34fF
C45 cb0 gnd 0.01fF
C46 bb3 c4 0.16fF
C47 a_1 ab1 0.07fF
C48 xc3n_x cb3 1.81fF
C49 ab0 a_0 0.51fF
C50 vdd ab1 0.38fF
C51 pb1 gb1 0.32fF
C52 g2 gb1 0.29fF
C53 gnd tb2 0.18fF
C54 gb32 tb32 0.08fF
C55 vdd cb3 0.72fF
C56 gnd p2 0.08fF
C57 g1 p1 0.91fF
C58 vdd b_3 0.40fF
C59 t2 Tb32 0.08fF
C60 ab2 l0 0.09fF
C61 clk a_3 0.07fF
C62 b_3 gb3 0.54fF
C63 cb0 pb0 0.95fF
C64 c_0 xs0_p1 1.36fF
C65 t1 a_1 0.19fF
C66 xs2_p1 t2 0.75fF
C67 t3 cb2 0.25fF
C68 c_0 xc1n_x 0.48fF
C69 g1 bb0 0.23fF
C70 p0 tb0 0.47fF
C71 g1 b_1 0.23fF
C72 t1 vdd 1.32fF
C73 tb2 gb1 0.67fF
C74 p0 gb0 0.26fF
C75 t1 g0 0.10fF
C76 xs0_p1 vdd 1.59fF
C77 vdd xc1n_x 0.93fF
C78 cb2 pb2 0.59fF
C79 b_2 s1 0.06fF
C80 t2 s1 0.12fF
C81 g0 xc1n_x 0.37fF
C82 a_3 bb3 0.37fF
C83 s2 xs2_p1 1.41fF
C84 cb3 cb1 0.31fF
C85 t2 tb32 0.08fF
C86 cb3 c2 0.17fF
C87 gnd l4 0.04fF
C88 l3 pb3 0.10fF
C89 gnd l0 0.04fF
C90 tb3 g3 1.04fF
C91 g1 xs2_p1 0.06fF
C92 gb32 tb2 0.10fF
C93 gnd ab0 0.01fF
C94 t1 cb1 0.24fF
C95 b_2 g2 0.65fF
C96 g2 t2 1.80fF
C97 t1 c2 0.23fF
C98 ab3 g3 1.07fF
C99 xc1n_x cb1 1.28fF
C100 t3 Gb32 0.09fF
C101 vdd t3 1.02fF
C102 tb32 c4 0.25fF
C103 t3 gb3 0.20fF
C104 t2 g3 0.47fF
C105 vdd pb2 0.52fF
C106 Gb21 gb2 0.07fF
C107 ab3 tb2 0.19fF
C108 xa3/a_39_54# gb1 0.02fF
C109 vdd b_0 0.38fF
C110 g0 b_0 0.29fF
C111 ab0 gb1 0.23fF
C112 t1 a_0 0.37fF
C113 s2 g3 0.16fF
C114 b_2 tb2 0.44fF
C115 t2 tb2 3.29fF
C116 g1 pb1 0.18fF
C117 g1 g2 0.26fF
C118 p2 t2 0.25fF
C119 clk xa2/n_n2 0.08fF
C120 xs1_p1 l1 0.57fF
C121 clk tb1 0.12fF
C122 c_0 s0 1.11fF
C123 s2 tb2 0.31fF
C124 p2 s2 0.33fF
C125 g3 c4 0.25fF
C126 vdd s0 1.35fF
C127 tb0 tb1 0.14fF
C128 a_2 gb2 0.64fF
C129 tb1 gb2 0.06fF
C130 c2 pb2 0.14fF
C131 gb0 tb1 0.19fF
C132 bb2 s0 0.74fF
C133 clk s3 0.49fF
C134 g1 tb2 0.57fF
C135 tb1 xc2p_x 0.53fF
C136 gnd ab1 0.01fF
C137 g1 p2 0.28fF
C138 gnd cb3 0.04fF
C139 tb2 c4 0.41fF
C140 xs1_p1 c1 0.54fF
C141 vdd cb2 1.28fF
C142 bb1 b_1 0.07fF
C143 xc4_x tb32 0.26fF
C144 gnd b_3 0.02fF
C145 gb21 xc3p_x 0.25fF
C146 l4 t2 0.08fF
C147 pb3 g3 0.24fF
C148 s3 bb3 0.06fF
C149 a_0 b_0 0.72fF
C150 tb1 p1 0.44fF
C151 l4 s2 0.10fF
C152 vdd c3 0.64fF
C153 t1 gnd 0.05fF
C154 cb3 gb1 0.23fF
C155 clk c1 0.06fF
C156 a_3 g3 0.06fF
C157 cb0 p0 0.66fF
C158 tb1 bb0 0.23fF
C159 tb0 c1 0.70fF
C160 gb2 c1 0.55fF
C161 tb1 b_1 0.71fF
C162 gb0 c1 0.46fF
C163 xc3n_x vdd 0.93fF
C164 c2 cb2 0.27fF
C165 clk xa0/n_n2 0.03fF
C166 c_0 vdd 0.38fF
C167 c_0 g0 0.29fF
C168 l4 c4 0.62fF
C169 s3 l3 0.69fF
C170 clk t0 0.06fF
C171 a_1 vdd 0.38fF
C172 xg21p/n_x gb1 0.07fF
C173 g1 xa3/a_39_54# 0.02fF
C174 g0 vdd 0.64fF
C175 t1 gb1 1.50fF
C176 tb0 t0 0.96fF
C177 pb0 xs0_p1 0.66fF
C178 vdd gb3 0.68fF
C179 bb2 vdd 0.38fF
C180 g1 ab0 0.23fF
C181 t0 gb0 0.67fF
C182 cb3 t21 0.70fF
C183 c3 cb1 0.84fF
C184 gb21 tb21 0.08fF
C185 gnd T21 0.02fF
C186 gnd t3 0.06fF
C187 xc2n_x t2 0.29fF
C188 ab2 s0 0.33fF
C189 l3 p3 0.11fF
C190 g2 Gb21 0.08fF
C191 c1 p1 0.35fF
C192 a_2 s1 0.12fF
C193 s1 tb1 0.06fF
C194 c_0 cb1 0.90fF
C195 tb3 b_3 0.81fF
C196 xc1p_x c1 0.75fF
C197 gnd b_0 0.01fF
C198 vdd cb1 1.12fF
C199 vdd c2 0.89fF
C200 g0 cb1 0.44fF
C201 t3 gb1 0.07fF
C202 tb21 xc3p_x 0.25fF
C203 g1 xc2n_x 0.78fF
C204 b_2 xb2/n_n1 0.08fF
C205 Gb21 tb2 0.01fF
C206 gb1 pb2 0.06fF
C207 c_0 a_0 0.48fF
C208 l1 s1 0.99fF
C209 gb1 b_0 0.12fF
C210 t0 bb0 0.87fF
C211 g2 a_2 0.19fF
C212 pb1 tb1 0.19fF
C213 g2 tb1 0.65fF
C214 gnd s0 0.22fF
C215 vdd a_0 0.38fF
C216 g0 a_0 0.35fF
C217 t1 t2 1.71fF
C218 g1 ab1 1.62fF
C219 c2 cb1 1.01fF
C220 s3 g2 0.06fF
C221 g1 cb3 1.14fF
C222 gnd cb2 0.04fF
C223 Tb21 gnd 0.02fF
C224 s1 c1 2.43fF
C225 vdd ab2 0.38fF
C226 a_2 tb2 1.03fF
C227 tb1 tb2 1.06fF
C228 pb0 s0 0.15fF
C229 tb3 t3 0.19fF
C230 bb2 ab2 2.32fF
C231 p2 tb1 0.06fF
C232 g1 t1 1.46fF
C233 a_0 cb1 0.56fF
C234 gnd c3 0.03fF
C235 ab3 t3 1.87fF
C236 s3 tb2 0.12fF
C237 cb3 pb3 0.41fF
C238 gb1 cb2 0.06fF
C239 p3 g3 0.91fF
C240 pb1 c1 0.15fF
C241 g2 c1 0.21fF
C242 t3 t2 0.45fF
C243 c_0 gnd 0.01fF
C244 t2 pb2 1.08fF
C245 gnd a_1 0.01fF
C246 gnd Gb32 0.02fF
C247 s2 t3 0.25fF
C248 c3 gb1 0.23fF
C249 gnd g0 0.12fF
C250 cb0 c1 0.82fF
C251 gnd bb2 0.06fF
C252 a_3 b_3 1.66fF
C253 s2 pb2 0.26fF
C254 gb32 cb2 0.20fF
C255 tb2 c1 0.58fF
C256 g1 t3 0.07fF
C257 c_0 pb0 0.17fF
C258 clk gb2 0.06fF
C259 ab0 tb1 0.80fF
C260 xs1_p1 p1 0.84fF
C261 g1 pb2 0.76fF
C262 a_1 gb1 0.77fF
C263 g1 xa3/n_n1 0.24fF
C264 pb0 vdd 0.52fF
C265 vdd gb1 1.31fF
C266 g1 b_0 0.12fF
C267 g0 gb1 0.10fF
C268 t2 s0 0.06fF
C269 pb0 g0 0.19fF
C270 p0 xs0_p1 0.89fF
C271 tb0 gb0 0.43fF
C272 clk bb3 0.21fF
C273 gnd cb1 0.05fF
C274 ab3 cb2 0.19fF
C275 gnd c2 0.06fF
C276 l2 tb2 0.10fF
C277 xs3_p1 cb3 0.82fF
C278 Tb21 t2 0.07fF
C279 clk xqs3/n_n2 0.08fF
C280 t3 pb3 0.78fF
C281 t2 cb2 0.43fF
C282 ab1 bb1 1.28fF
C283 xc3n_x t21 0.63fF
C284 vdd gb32 0.13fF
C285 vdd t21 0.13fF
C286 s2 cb2 1.65fF
C287 gnd a_0 0.01fF
C288 pb0 cb1 0.32fF
C289 gb1 cb1 0.94fF
C290 gb1 c2 0.39fF
C291 a_3 t3 0.06fF
C292 xc1p_x tb0 0.25fF
C293 xa3/n_n2 gb1 0.05fF
C294 tb3 vdd 0.50fF
C295 xc1p_x gb0 0.43fF
C296 clk bb0 0.28fF
C297 tb3 gb3 0.51fF
C298 b_2 xb2/n_n2 0.05fF
C299 g1 cb2 0.41fF
C300 t1 bb1 0.89fF
C301 xs1_p1 s1 1.33fF
C302 c4 cb2 0.67fF
C303 ab3 vdd 0.38fF
C304 gnd ab2 0.04fF
C305 pb0 a_0 0.08fF
C306 t0 ab0 1.36fF
C307 cb3 tb1 0.25fF
C308 g3 xb3/a_12_151# 0.03fF
C309 b_2 vdd 0.35fF
C310 vdd t2 0.81fF
C311 b_2 bb2 0.30fF
C312 bb2 t2 0.70fF
C313 g1 c3 0.23fF
C314 clk xs2_p1 0.06fF
C315 s3 cb3 0.66fF
C316 vdd s2 0.97fF
C317 clk s1 0.35fF
C318 xs1_p1 pb1 0.51fF
C319 p0 s0 0.93fF
C320 t1 tb1 2.12fF
C321 l1 cb3 0.10fF
C322 xc2n_x c1 0.65fF
C323 g1 a_1 0.50fF
C324 t3 Gb21 0.07fF
C325 g1 vdd 1.16fF
C326 g1 g0 0.29fF
C327 vdd c4 0.89fF
C328 p3 cb3 0.31fF
C329 t2 c2 0.14fF
C330 clk g2 0.06fF
C331 cb3 c1 0.93fF
C332 xc4_x cb2 0.26fF
C333 s2 c2 0.59fF
C334 g2 G21 0.07fF
C335 g2 gb2 1.69fF
C336 gnd gb1 0.10fF
C337 clk g3 0.16fF
C338 s1 p1 0.80fF
C339 tb1 T21 0.01fF
C340 vdd pb3 0.49fF
C341 cb3 g21 0.16fF
C342 cb0 clk 0.13fF
C343 pb3 gb3 0.67fF
C344 g1 cb1 0.33fF
C345 g1 c2 0.32fF
C346 tb1 pb2 0.06fF
C347 g1 xa3/n_n2 0.05fF
C348 t1 c1 0.28fF
C349 cb0 tb0 0.45fF
C350 c_0 p0 1.34fF
C351 tb1 b_0 0.23fF
C352 clk tb2 0.12fF
C353 cb0 gb0 0.19fF
C354 s3 t3 1.71fF
C355 a_3 vdd 0.40fF
C356 p0 vdd 0.35fF
C357 bb3 g3 1.23fF
C358 t2 ab2 0.86fF
C359 tb2 G21 0.10fF
C360 a_3 gb3 0.70fF
C361 p0 g0 1.03fF
C362 tb2 gb2 0.36fF
C363 t1 t0 0.14fF
C364 clk xa1/n_n2 0.03fF
C365 pb1 p1 0.52fF
C366 t0 xc1n_x 0.78fF
C367 bb3 tb2 0.19fF
C368 gb21 cb3 0.24fF
C369 xs3_p1 c3 0.41fF
C370 gnd tb3 0.12fF
C371 s0 xa2/n_n2 0.22fF
C372 t3 p3 0.25fF
C373 clk xb0/n_n2 0.03fF
C374 xc1p_x cb0 0.25fF
C375 gnd ab3 0.04fF
C376 gnd b_2 0.03fF
C377 gnd t2 0.06fF
C378 tb1 cb2 0.06fF
C379 xs3_p1 vdd 1.29fF
C380 clk ab0 0.13fF
C381 vdd bb1 0.38fF
C382 gnd s2 0.07fF
C383 s3 cb2 0.06fF
C384 l4 bb3 0.08fF
C385 t0 b_0 0.36fF
C386 t3 l2 0.27fF
C387 tb0 ab0 0.08fF
C388 ab0 gb0 0.25fF
C389 pb1 s1 0.14fF
C390 g2 s1 0.06fF
C391 t2 gb1 0.12fF
C392 g1 gnd 0.15fF
C393 s0 c1 0.06fF
C394 gnd c4 0.12fF
C395 s3 c3 0.49fF
C396 xs2_p1 tb2 0.39fF
C397 s2 gb1 0.06fF
C398 a_1 tb1 1.06fF
C399 vdd tb1 1.15fF
C400 p2 xs2_p1 1.46fF
C401 vdd a_2 0.38fF
C402 g0 tb1 0.10fF
C403 bb2 a_2 0.23fF
C404 s1 tb2 0.12fF
C405 cb2 c1 0.73fF
C406 gb32 t2 0.25fF
C407 t3 xg32n/n_x 0.07fF
C408 tb2 tb32 0.10fF
C409 g1 gb1 2.02fF
C410 tb21 cb3 0.08fF
C411 c3 p3 0.25fF
C412 s3 vdd 1.25fF
C413 xc2n_x gb2 0.29fF
C414 g2 g3 0.07fF
C415 t3 xg32n/a_39_18# 0.02fF
C416 ab0 bb0 0.83fF
C417 clk xrc/n_n2 0.03fF
C418 l1 vdd 0.17fF
C419 clk ab1 0.07fF
C420 clk cb3 0.06fF
C421 gnd a_3 0.02fF
C422 l2 cb2 0.10fF
C423 tb1 cb1 0.75fF
C424 ab3 t2 0.19fF
C425 gnd p0 0.12fF
C426 g2 tb2 1.03fF
C427 tb1 c2 1.42fF
C428 vdd p3 0.35fF
C429 p2 g2 0.86fF
C430 gb32 c4 0.89fF
C431 xc3n_x c1 0.76fF
C432 c_0 c1 0.17fF
C433 b_2 t2 0.19fF
C434 g3 tb2 0.47fF
C435 gnd xc4_x 0.04fF
C436 ab3 s2 0.19fF
C437 cb3 xc2p_x 0.25fF
C438 vdd c1 1.29fF
C439 clk t1 0.12fF
C440 bb2 c1 0.06fF
C441 c_0 t0 0.41fF
C442 xc3n_x g21 0.59fF
C443 s2 t2 0.31fF
C444 a_0 tb1 0.39fF
C445 p0 pb0 0.18fF
C446 xg21p/n_x G21 0.20fF
C447 xg21p/n_x gb2 0.08fF
C448 t1 tb0 0.14fF
C449 vdd g21 0.13fF
C450 t1 gb2 0.24fF
C451 t0 vdd 0.81fF
C452 t1 gb0 0.51fF
C453 p2 tb2 0.91fF
C454 g0 t0 0.77fF
C455 tb0 xc1n_x 0.29fF
C456 t1 xc2p_x 0.25fF
C457 cb3 p1 0.88fF
C458 g1 t2 0.77fF
C459 gb21 c3 0.39fF
C460 vdd l2 0.17fF
C461 t2 c4 0.72fF
C462 tb3 pb3 0.18fF
C463 c1 cb1 0.15fF
C464 gnd Gb21 0.02fF
C465 gnd bb1 0.01fF
C466 g2 l0 0.08fF
C467 g1 s2 0.15fF
C468 ab1 b_1 0.17fF
C469 l4 g3 0.08fF
C470 s2 c4 0.10fF
C471 clk t3 0.12fF
C472 gb21 vdd 0.13fF
C473 xc4_x gb32 0.41fF
C474 t0 cb1 0.70fF
C475 tb3 a_3 1.09fF
C476 clk pb2 0.06fF
C477 c3 xc3p_x 0.75fF
C478 t3 G21 0.07fF
C479 l4 tb2 0.10fF
C480 clk xa3/n_n1 0.11fF
C481 t3 gb2 1.03fF
C482 clk b_0 0.13fF
C483 ab3 a_3 0.14fF
C484 gb2 pb2 0.53fF
C485 t1 bb0 0.23fF
C486 clk xqs2/n_n2 0.08fF
C487 t1 b_1 0.23fF
C488 tb0 b_0 0.51fF
C489 t3 bb3 1.17fF
C490 gb0 b_0 0.56fF
C491 gnd a_2 0.04fF
C492 gnd tb1 0.20fF
C493 t0 a_0 0.36fF
C494 cb3 s1 0.67fF
C495 xc2n_x g2 0.40fF
C496 gnd s3 0.15fF
C497 gb21 cb1 0.19fF
C498 clk s0 0.15fF
C499 tb1 gb1 1.20fF
C500 gnd l1 0.04fF
C501 l3 t3 0.09fF
C502 t1 s1 0.06fF
C503 clk cb2 0.06fF
C504 bb3 xb3/n_n1 0.19fF
C505 gnd p3 0.12fF
C506 tb21 c3 0.35fF
C507 pb1 cb3 0.17fF
C508 xc2n_x tb2 0.29fF
C509 xc3p_x cb1 0.25fF
C510 gb2 cb2 0.54fF
C511 bb0 b_0 0.99fF
C512 xc4_x c4 1.25fF
C513 xs1_p1 vdd 1.49fF
C514 gnd c1 0.07fF
C515 t3 Tb32 0.08fF
C516 clk c3 0.06fF
C517 t2 Gb21 0.09fF
C518 bb3 cb2 0.19fF
C519 t1 pb1 0.52fF
C520 vdd tb21 0.13fF
C521 t1 g2 0.21fF
C522 clk xb2/n_n2 0.08fF
C523 xs2_p1 pb2 1.03fF
C524 s1 T21 0.15fF
C525 clk c_0 0.26fF
C526 clk a_1 0.51fF
C527 pb0 c1 0.42fF
C528 gnd l2 0.04fF
C529 clk vdd 1.16fF
C530 clk g0 0.06fF
C531 c_0 tb0 0.26fF
C532 cb0 xs0_p1 0.79fF
C533 clk bb2 0.98fF
C534 c_0 gb0 1.17fF
C535 xg21p/n_x tb2 0.06fF
C536 xs1_p1 cb1 0.88fF
C537 g1 bb1 0.40fF
C538 t1 tb2 1.13fF
C539 b_2 a_2 1.50fF
C540 vdd gb2 0.81fF
C541 tb0 vdd 1.07fF
C542 t2 tb1 0.19fF
C543 t2 a_2 0.19fF
C544 vdd gb0 0.81fF
C545 pb0 t0 0.93fF
C546 tb0 g0 0.75fF
C547 t1 p2 0.06fF
C548 t0 gb1 0.14fF
C549 g0 gb0 1.38fF
C550 s3 ab3 0.12fF
C551 tb21 cb1 0.28fF
C552 xg21n/a_39_18# t2 0.02fF
C553 vdd bb3 0.33fF
C554 g2 t3 0.34fF
C555 s3 t2 0.12fF
C556 tb3 p3 0.56fF
C557 xs3_p1 pb3 0.67fF
C558 c1 t21 0.29fF
C559 g2 pb2 0.67fF
C560 t3 g3 0.41fF
C561 clk c2 0.06fF
C562 s3 s2 0.12fF
C563 g1 tb1 1.94fF
C564 clk xa3/n_n2 0.23fF
C565 vdd p1 0.35fF
C566 xs2_p1 cb2 0.70fF
C567 tb0 cb1 0.25fF
C568 gb0 cb1 0.26fF
C569 gb21 gb1 0.25fF
C570 l3 vdd 0.17fF
C571 gnd xc3p_x 0.04fF
C572 t3 tb2 0.38fF
C573 cb1 xc2p_x 0.59fF
C574 c2 xc2p_x 1.19fF
C575 tb2 pb2 0.37fF
C576 a_1 b_1 1.51fF
C577 tb32 cb2 0.36fF
C578 vdd bb0 0.38fF
C579 clk a_0 0.48fF
C580 b_2 c1 0.16fF
C581 p2 pb2 0.25fF
C582 t2 c1 0.14fF
C583 vdd b_1 0.38fF
C584 g0 bb0 0.34fF
C585 g2 s0 0.26fF
C586 t1 ab0 0.23fF
C587 tb0 a_0 0.73fF
C588 a_0 gb0 1.03fF
C589 g3 xb3/n_n1 0.43fF
C590 p1 cb1 0.24fF
C591 clk xb3/n_n2 0.08fF
C592 cb0 s0 0.52fF
C593 g2 cb2 0.26fF
C594 s3 pb3 0.24fF
C595 vdd xs2_p1 1.76fF
C596 l2 t2 0.10fF
C597 g1 c1 0.19fF
C598 g3 cb2 0.16fF
C599 clk xqc4/n_n2 0.08fF
C600 vdd s1 1.25fF
C601 bb3 xb3/n_n2 0.30fF
C602 vdd tb32 0.13fF
C603 s2 l2 0.41fF
C604 bb2 s1 0.06fF
C605 s3 a_3 0.31fF
C606 g1 t0 0.14fF
C607 t1 xc2n_x 0.33fF
C608 p3 pb3 1.00fF
C609 tb2 cb2 0.43fF
C610 p2 cb2 0.19fF
C611 ab0 b_0 0.36fF
C612 clk gnd 0.56fF
C613 xs2_p1 c2 0.48fF
C614 vdd pb1 0.52fF
C615 vdd g2 0.64fF
C616 t1 ab1 0.84fF
C617 tb21 gb1 0.08fF
C618 gnd G21 0.02fF
C619 gnd tb0 0.08fF
C620 gnd gb2 0.00fF
C621 bb2 g2 0.85fF
C622 s1 cb1 0.42fF
C623 t1 cb3 0.51fF
C624 clk xb1/n_n2 0.03fF
C625 cb0 c_0 0.23fF
C626 gnd xc2p_x 0.04fF
C627 vdd g3 0.83fF
C628 g1 gb21 0.08fF
C629 p0 c1 0.17fF
C630 g3 gb3 0.14fF
C631 gnd bb3 0.04fF
C632 clk xqs1/n_n2 0.08fF
C633 s0 l0 0.75fF
C634 cb0 vdd 0.38fF
C635 s3 xs3_p1 2.18fF
C636 clk gb1 0.61fF
C637 Gb32 tb2 0.01fF
C638 vdd tb2 0.64fF
C639 l4 cb2 0.10fF
C640 pb0 tb0 0.36fF
C641 vdd p2 0.35fF
C642 gb1 gb2 0.02fF
C643 pb0 gb0 0.65fF
C644 pb1 cb1 1.22fF
C645 gnd p1 0.08fF
C646 g2 c2 0.16fF
C647 xg21n/n_x t2 0.07fF
C648 gb1 xc2p_x 0.57fF
C649 xc1p_x gnd 0.04fF
C650 g1 xc3p_x 0.20fF
C651 gnd l3 0.06fF
C652 xs3_p1 p3 0.83fF
C653 gnd bb0 0.01fF
C654 gnd b_1 0.01fF
C655 xc1p_x gnd 1.75fF
C656 xc1n_x gnd 0.69fF
C657 gb0 gnd 7.39fF
C658 xs0_p1 gnd 2.57fF
C659 t0 gnd 5.18fF
C660 g0 gnd 7.01fF
C661 tb0 gnd 5.34fF
C662 pb0 gnd 4.87fF
C663 p0 gnd 4.38fF
C664 xc3p_x gnd 1.75fF
C665 xc2p_x gnd 1.60fF
C666 gb3 gnd 2.37fF
C667 l3 gnd 0.46fF
C668 tb3 gnd 4.00fF
C669 xs3_p1 gnd 2.05fF
C670 gb21 gnd 1.08fF
C671 l1 gnd 0.43fF
C672 xs1_p1 gnd 2.01fF
C673 xc3n_x gnd 1.00fF
C674 pb3 gnd 3.56fF
C675 cb3 gnd 9.31fF
C676 p3 gnd 2.98fF
C677 c3 gnd 2.29fF
C678 tb21 gnd 0.37fF
C679 pb1 gnd 3.19fF
C680 cb1 gnd 7.98fF
C681 p1 gnd 3.45fF
C682 t21 gnd 0.58fF
C683 g21 gnd 0.55fF
C684 xc4_x gnd 1.67fF
C685 l4 gnd 0.41fF
C686 gb32 gnd 1.04fF
C687 tb32 gnd 0.45fF
C688 l2 gnd 0.54fF
C689 xs2_p1 gnd 2.29fF
C690 xc2n_x gnd 1.14fF
C691 pb2 gnd 4.44fF
C692 cb2 gnd 7.46fF
C693 p2 gnd 2.20fF
C694 c2 gnd 2.95fF
C695 c1 gnd 7.90fF
C696 l0 gnd 0.44fF
C697 qc4 gnd 0.01fF
C698 c4 gnd 5.94fF
C699 G21 gnd 0.28fF
C700 gb2 gnd 7.45fF
C701 gb1 gnd 8.57fF
C702 tb2 gnd 21.60fF
C703 Gb21 gnd 0.25fF
C704 g1 gnd 16.31fF
C705 Tb32 gnd 0.21fF
C706 t2 gnd 24.05fF
C707 qs3 gnd 0.01fF
C708 s3 gnd 5.51fF
C709 qs2 gnd 0.01fF
C710 s2 gnd 9.10fF
C711 a_3 gnd 5.63fF
C712 a3 gnd -0.09fF
C713 ab3 gnd 3.94fF
C714 qs1 gnd 0.01fF
C715 s1 gnd 4.42fF
C716 a_2 gnd 3.70fF
C717 a2 gnd 0.01fF
C718 ab2 gnd 3.16fF
C719 b_3 gnd 2.80fF
C720 b3 gnd 0.01fF
C721 bb3 gnd 4.36fF
C722 qs0 gnd 0.01fF
C723 s0 gnd 5.15fF
C724 a_1 gnd 4.41fF
C725 a1 gnd 0.01fF
C726 ab1 gnd 3.13fF
C727 b_2 gnd 5.05fF
C728 b2 gnd 0.01fF
C729 bb2 gnd 7.10fF
C730 a_0 gnd 5.91fF
C731 a0 gnd 0.01fF
C732 ab0 gnd 4.65fF
C733 vdd gnd 774.71fF
C734 b_0 gnd 3.47fF
C735 b0 gnd -0.06fF
C736 bb0 gnd 2.98fF
C737 b_1 gnd 7.57fF
C738 b1 gnd 0.01fF
C739 bb1 gnd 5.66fF
C740 c_0 gnd 6.94fF
C741 clk gnd -41.73fF
C742 c0 gnd 0.01fF
C743 cb0 gnd 2.96fF
C744 gnd gnd 1.11fF
C745 T21 gnd 0.26fF
C746 tb1 gnd 13.40fF
C747 Gb32 gnd 0.26fF
C748 t3 gnd 10.71fF
C749 g2 gnd 14.48fF
C750 g3 gnd 4.61fF
C751 Tb21 gnd 0.26fF
C752 t1 gnd 16.27fF
.ends
.subckt top4 a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd gnd
Xm clk c0 a0 b0 a1 b1 a2 b2 a3 b3 qs0 qs1 qs2 qs3 qc4 gnd vdd top4_m
.ends top4
