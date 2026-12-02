* aoi22_k3: netlist extracted by Magic from magic/cells/aoi22_k3.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt aoi22_k3_ext A B C D Y vdd gnd
M1000 a_48_18# C Y gnd CMOSN w=3.24u l=0.18u
+ ad=2.0412p pd=7.74u as=2.916p ps=14.76u
M1001 Y A n_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=11.664p ps=55.44u
M1002 gnd B a_12_18# gnd CMOSN w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=2.0412p ps=7.74u
M1003 gnd D a_48_18# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1004 n_p1 D vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=5.832p ps=27.72u
M1005 a_12_18# A Y gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1006 n_p1 C vdd vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1007 Y B n_p1 vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 A n_p1 0.32fF
C1 A Y 0.48fF
C2 B A 0.23fF
C3 n_p1 vdd 1.29fF
C4 Y vdd 0.62fF
C5 Y n_p1 1.33fF
C6 B vdd 0.13fF
C7 B n_p1 0.33fF
C8 D vdd 0.13fF
C9 C vdd 0.13fF
C10 D n_p1 0.34fF
C11 n_p1 C 0.38fF
C12 B Y 0.40fF
C13 Y C 0.39fF
C14 D C 0.45fF
C15 gnd Y 0.03fF
C16 A vdd 0.13fF
C17 gnd gnd 0.94fF
C18 Y gnd 1.26fF
C19 n_p1 gnd 1.37fF
C20 D gnd 0.67fF
C21 C gnd 0.26fF
C22 B gnd 0.24fF
C23 A gnd 0.36fF
C24 vdd gnd 20.70fF
.ends aoi22_k3_ext
