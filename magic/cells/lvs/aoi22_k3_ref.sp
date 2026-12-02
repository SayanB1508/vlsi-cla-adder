* aoi22, k=3, Y = (A.B + C.D)' (sum = p xor c)
.subckt aoi22_k3 A B C D Y vdd gnd
M1 Y A n1 gnd nfet w=3.24u l=0.18u
M2 n1 B gnd gnd nfet w=3.24u l=0.18u
M3 Y C n2 gnd nfet w=3.24u l=0.18u
M4 n2 D gnd gnd nfet w=3.24u l=0.18u
M5 Y A p1 vdd pfet w=6.48u l=0.18u
M6 Y B p1 vdd pfet w=6.48u l=0.18u
M7 p1 C vdd vdd pfet w=6.48u l=0.18u
M8 p1 D vdd vdd pfet w=6.48u l=0.18u
.ends
