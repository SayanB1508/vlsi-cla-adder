* oai21, k=3, Y = (A.(B + C))' (carries, complement rail)
.subckt oai21_k3 A B C Y vdd gnd
M1 Y A vdd vdd pfet w=3.24u l=0.18u
M2 n2 C vdd vdd pfet w=6.48u l=0.18u
M3 Y B n2 vdd pfet w=6.48u l=0.18u
M4 Y B n1 gnd nfet w=3.24u l=0.18u
M5 Y C n1 gnd nfet w=3.24u l=0.18u
M6 n1 A gnd gnd nfet w=3.24u l=0.18u
.ends
