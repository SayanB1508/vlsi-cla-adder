* bit 3: c3' = aoi21(G21, c1, T21), c3 = oai21(Gb21, cb1, Tb21), s3 = aoi22(c3, p3, cb3, pb3)
.subckt bit3_block G21 T21 c1 Gb21 Tb21 cb1 p3 pb3 c3 cb3 s3 vdd gnd
M1 a1 G21 vdd vdd pfet w=6.48u l=0.18u
M2 cb3 c1 a1 vdd pfet w=6.48u l=0.18u
M3 cb3 T21 a1 vdd pfet w=6.48u l=0.18u
M4 cb3 G21 gnd gnd nfet w=1.62u l=0.18u
M5 cb3 c1 a2 gnd nfet w=3.24u l=0.18u
M6 a2 T21 gnd gnd nfet w=3.24u l=0.18u
M7 c3 Gb21 vdd vdd pfet w=3.24u l=0.18u
M8 b1 Tb21 vdd vdd pfet w=6.48u l=0.18u
M9 c3 cb1 b1 vdd pfet w=6.48u l=0.18u
M10 c3 cb1 b2 gnd nfet w=3.24u l=0.18u
M11 c3 Tb21 b2 gnd nfet w=3.24u l=0.18u
M12 b2 Gb21 gnd gnd nfet w=3.24u l=0.18u
M13 s3 c3 d1 gnd nfet w=3.24u l=0.18u
M14 d1 p3 gnd gnd nfet w=3.24u l=0.18u
M15 s3 cb3 d2 gnd nfet w=3.24u l=0.18u
M16 d2 pb3 gnd gnd nfet w=3.24u l=0.18u
M17 s3 c3 d3 vdd pfet w=6.48u l=0.18u
M18 s3 p3 d3 vdd pfet w=6.48u l=0.18u
M19 d3 cb3 vdd vdd pfet w=6.48u l=0.18u
M20 d3 pb3 vdd vdd pfet w=6.48u l=0.18u
.ends
