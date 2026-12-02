* cgate: netlist extracted by Magic from magic/cells/cgate.mag (transistors + parasitic capacitances)
.global vdd gnd
.subckt cgate_ext C MB CI CIB vdd gnd
M1000 CI CIB gnd gnd CMOSN w=1.62u l=0.18u
+ ad=0.729p pd=4.14u as=2.187p ps=11.52u
M1001 CIB C vdd vdd CMOSP w=3.24u l=0.18u
+ ad=2.916p pd=14.76u as=4.374p ps=22.14u
M1002 gnd MB a_12_18# gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=2.0412p ps=7.74u
M1003 a_12_18# C CIB gnd CMOSN w=3.24u l=0.18u
+ ad=0p pd=0u as=1.458p ps=7.38u
M1004 CI CIB vdd vdd CMOSP w=3.24u l=0.18u
+ ad=1.458p pd=7.38u as=0p ps=0u
M1005 CIB MB vdd vdd CMOSP w=3.24u l=0.18u
+ ad=0p pd=0u as=0p ps=0u
C0 C MB 0.34fF
C1 CI gnd 0.04fF
C2 MB CIB 0.52fF
C3 CI CIB 0.51fF
C4 C CIB 0.64fF
C5 MB vdd 0.13fF
C6 CI vdd 0.22fF
C7 C vdd 0.13fF
C8 vdd CIB 0.63fF
C9 gnd gnd 0.91fF
C10 vdd gnd 14.22fF
C11 CI gnd 0.00fF
C12 CIB gnd 0.20fF
C13 MB gnd 0.56fF
C14 C gnd 0.54fF
.ends cgate_ext
