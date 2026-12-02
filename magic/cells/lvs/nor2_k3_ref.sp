* nor2, k=3 (T21)
.subckt nor2_k3 A B Y vdd gnd
M1 n2 B vdd vdd pfet w=6.48u l=0.18u
M2 Y A n2 vdd pfet w=6.48u l=0.18u
M3 Y A gnd gnd nfet w=1.62u l=0.18u
M4 Y B gnd gnd nfet w=1.62u l=0.18u
.ends
