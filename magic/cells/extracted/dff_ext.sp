* dff: netlist extracted by Magic from magic/cells/dff.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt dff_ext D clk Q QB vdd gnd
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
C0 Q gnd 0.04fF
C1 D n_n1 0.16fF
C2 n_n1 clk 0.53fF
C3 D clk 0.19fF
C4 QB gnd 0.33fF
C5 Q QB 0.39fF
C6 QB clk 0.29fF
C7 n_n2 n_n1 0.62fF
C8 n_n1 vdd 0.45fF
C9 D vdd 0.13fF
C10 n_n2 clk 0.84fF
C11 Q vdd 0.34fF
C12 clk vdd 0.26fF
C13 QB n_n2 0.47fF
C14 QB vdd 0.47fF
C15 n_n1 gnd 0.04fF
C16 n_n2 vdd 0.31fF
C17 gnd gnd 2.01fF
C18 n_n1 gnd 0.81fF
C19 n_n2 gnd 1.35fF
C20 vdd gnd 37.52fF
C21 Q gnd -0.30fF
C22 clk gnd 0.61fF
C23 D gnd 0.28fF
C24 QB gnd 0.71fF
.ends dff_ext
