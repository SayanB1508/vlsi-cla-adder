* nor2_k3: netlist extracted by Magic from magic/cells/nor2_k3.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt nor2_k3_ext A B Y vdd gnd
M1000 a_12_133# B vdd vdd CMOSP w=6.48u l=0.18u
+ ad=4.0824p pd=14.22u as=2.916p ps=13.86u
M1001 Y B gnd gnd CMOSN w=1.62u l=0.18u
+ ad=1.458p pd=8.28u as=1.458p ps=8.28u
M1002 Y A gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1003 Y A a_12_133# vdd CMOSP w=6.48u l=0.18u
+ ad=2.916p pd=13.86u as=0p ps=0u
C0 vdd A 0.13fF
C1 Y A 0.69fF
C2 Y gnd 0.12fF
C3 vdd Y 0.29fF
C4 B A 0.56fF
C5 B vdd 0.13fF
C6 B Y 0.33fF
C7 gnd gnd 0.97fF
C8 vdd gnd 20.62fF
C9 Y gnd 0.98fF
C10 A gnd 0.61fF
C11 B gnd 0.65fF
.ends nor2_k3_ext
