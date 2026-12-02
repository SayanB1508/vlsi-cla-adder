* oai21_k3: netlist extracted by Magic from magic/cells/oai21_k3.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt oai21_k3_ext A B C Y vdd gnd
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
C0 n_x A 0.25fF
C1 B vdd 0.13fF
C2 n_x Y 0.75fF
C3 A B 0.24fF
C4 B Y 0.70fF
C5 n_x gnd 0.04fF
C6 C n_x 0.25fF
C7 A vdd 0.13fF
C8 vdd Y 0.51fF
C9 C B 0.28fF
C10 A Y 0.53fF
C11 n_x B 0.38fF
C12 C vdd 0.13fF
C13 C A 0.20fF
C14 gnd Y 0.03fF
C15 C Y 0.45fF
C16 gnd gnd 0.80fF
C17 n_x gnd 1.27fF
C18 vdd gnd 20.62fF
C19 Y gnd 0.77fF
C20 A gnd 0.62fF
C21 B gnd 0.89fF
C22 C gnd 0.40fF
.ends oai21_k3_ext
