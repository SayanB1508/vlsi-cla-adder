* nand2, k=3 (T21', T32')
.subckt nand2_k3 A B Y vdd gnd
M1 Y A vdd vdd pfet w=3.24u l=0.18u
M2 Y B vdd vdd pfet w=3.24u l=0.18u
M3 Y A n1 gnd nfet w=3.24u l=0.18u
M4 n1 B gnd gnd nfet w=3.24u l=0.18u
.ends
