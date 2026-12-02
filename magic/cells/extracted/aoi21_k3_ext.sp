* aoi21_k3: netlist extracted by Magic from magic/cells/aoi21_k3.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt aoi21_k3_ext A B C Y vdd gnd
M1000 gnd C a_39_18# gnd CMOSN w=3.24u l=0.18u
+ ad=2.187p pd=11.52u as=2.0412p ps=7.74u
M1001 n_x A vdd vdd CMOSP w=6.48u l=0.18u
+ ad=8.748p pd=41.58u as=2.916p ps=13.86u
M1002 a_39_18# B Y gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.187p ps=11.52u
M1003 Y A gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
M1004 Y C n_x vdd CMOSP w=6.48u l=0.18u
+ ad=5.832p pd=27.72u as=0p ps=0u
M1005 Y B n_x vdd CMOSP w=6.48u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 n_x Y 1.59fF
C1 Y C 0.52fF
C2 n_x B 0.54fF
C3 B C 0.40fF
C4 A Y 0.16fF
C5 n_x C 0.40fF
C6 Y gnd 0.04fF
C7 vdd Y 0.59fF
C8 vdd B 0.13fF
C9 A n_x 0.37fF
C10 vdd n_x 0.93fF
C11 vdd C 0.13fF
C12 A vdd 0.13fF
C13 Y B 0.55fF
C14 gnd gnd 0.91fF
C15 n_x gnd 0.74fF
C16 vdd gnd 20.62fF
C17 Y gnd 0.01fF
C18 C gnd 0.19fF
C19 B gnd 0.61fF
C20 A gnd 0.51fF
.ends aoi21_k3_ext
