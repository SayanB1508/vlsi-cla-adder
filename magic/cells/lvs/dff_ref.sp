* TSPC D flip-flop, the one cell used 14 times (kf = 1, ko = 3), 11 transistors
.subckt dff D clk Q QB vdd gnd
M1 x1 D vdd vdd pfet w=4.32u l=0.18u
M2 n1 clk x1 vdd pfet w=4.32u l=0.18u
M3 n1 D gnd gnd nfet w=1.62u l=0.18u
M4 n2 clk vdd vdd pfet w=2.16u l=0.18u
M5 n2 n1 y1 gnd nfet w=3.24u l=0.18u
M6 y1 clk gnd gnd nfet w=3.24u l=0.18u
M7 QB n2 vdd vdd pfet w=6.48u l=0.18u
M8 QB clk y2 gnd nfet w=6.48u l=0.18u
M9 y2 n2 gnd gnd nfet w=6.48u l=0.18u
M10 Q QB vdd vdd pfet w=6.48u l=0.18u
M11 Q QB gnd gnd nfet w=3.24u l=0.18u
.ends
