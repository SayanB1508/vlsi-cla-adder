* nand2_k3: netlist extracted by Magic from magic/cells/nand2_k3.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt nand2_k3_ext A B Y vdd gnd
M1000 Y A vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=2.916p ps=14.76u
M1001 gnd B a_12_18# gnd CMOSN w=3.24u l=0.18u
+ ad=1.458p pd=7.38u as=2.0412p ps=7.74u
M1002 a_12_18# A Y gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1003 Y B vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 Y vdd 0.47fF
C1 A vdd 0.13fF
C2 B vdd 0.13fF
C3 A Y 0.79fF
C4 B Y 0.67fF
C5 A B 0.34fF
C6 gnd gnd 0.80fF
C7 vdd gnd 20.62fF
C8 Y gnd 1.17fF
C9 B gnd 0.62fF
C10 A gnd 0.54fF
.ends nand2_k3_ext
