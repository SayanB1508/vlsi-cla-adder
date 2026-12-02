* aoi21, k=3, Y = (A + B.C)' (carries, true rail)
.subckt aoi21_k3 A B C Y vdd gnd
M1 n1 A vdd vdd pfet w=6.48u l=0.18u
M2 Y B n1 vdd pfet w=6.48u l=0.18u
M3 Y C n1 vdd pfet w=6.48u l=0.18u
M4 Y A gnd gnd nfet w=1.62u l=0.18u
M5 Y B n2 gnd nfet w=3.24u l=0.18u
M6 n2 C gnd gnd nfet w=3.24u l=0.18u
.ends
