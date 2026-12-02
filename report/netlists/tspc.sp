* tspc d flip flop (all inputs and outputs)
* clk=0: n1=d', n2 precharged. clk rises: n2=d, qb=d'. q=inv(qb)
* kf: stage 1-2 size, ko: stage 3 + inv size. M20 one-cell: kf=1, ko=3 for all 14 flip-flops
.subckt dff d clk q qb vdd gnd kf=1 ko=1
Mp1 x1 d   vdd vdd CMOSP W={4.32u*kf} L=0.18u AD={4.32u*kf*0.45u} AS={4.32u*kf*0.45u} PD={2*4.32u*kf+0.9u} PS={2*4.32u*kf+0.9u}
Mp2 n1 clk x1  vdd CMOSP W={4.32u*kf} L=0.18u AD={4.32u*kf*0.45u} AS={4.32u*kf*0.45u} PD={2*4.32u*kf+0.9u} PS={2*4.32u*kf+0.9u}
Mn3 n1 d   gnd gnd CMOSN W={1.62u*kf} L=0.18u AD={1.62u*kf*0.45u} AS={1.62u*kf*0.45u} PD={2*1.62u*kf+0.9u} PS={2*1.62u*kf+0.9u}
Mp4 n2 clk vdd vdd CMOSP W={2.16u*kf} L=0.18u AD={2.16u*kf*0.45u} AS={2.16u*kf*0.45u} PD={2*2.16u*kf+0.9u} PS={2*2.16u*kf+0.9u}
Mn5 n2 n1  y1  gnd CMOSN W={3.24u*kf} L=0.18u AD={3.24u*kf*0.45u} AS={3.24u*kf*0.45u} PD={2*3.24u*kf+0.9u} PS={2*3.24u*kf+0.9u}
Mn6 y1 clk gnd gnd CMOSN W={3.24u*kf} L=0.18u AD={3.24u*kf*0.45u} AS={3.24u*kf*0.45u} PD={2*3.24u*kf+0.9u} PS={2*3.24u*kf+0.9u}
Mp7 qb n2  vdd vdd CMOSP W={2.16u*ko} L=0.18u AD={2.16u*ko*0.45u} AS={2.16u*ko*0.45u} PD={2*2.16u*ko+0.9u} PS={2*2.16u*ko+0.9u}
Mn8 qb clk y2  gnd CMOSN W={2.16u*ko} L=0.18u AD={2.16u*ko*0.45u} AS={2.16u*ko*0.45u} PD={2*2.16u*ko+0.9u} PS={2*2.16u*ko+0.9u}
Mn9 y2 n2  gnd gnd CMOSN W={2.16u*ko} L=0.18u AD={2.16u*ko*0.45u} AS={2.16u*ko*0.45u} PD={2*2.16u*ko+0.9u} PS={2*2.16u*ko+0.9u}
Mpo q  qb  vdd vdd CMOSP W={2.16u*ko} L=0.18u AD={2.16u*ko*0.45u} AS={2.16u*ko*0.45u} PD={2*2.16u*ko+0.9u} PS={2*2.16u*ko+0.9u}
Mno q  qb  gnd gnd CMOSN W={1.08u*ko} L=0.18u AD={1.08u*ko*0.45u} AS={1.08u*ko*0.45u} PD={2*1.08u*ko+0.9u} PS={2*1.08u*ko+0.9u}
.ends dff

.subckt invload in out vdd gnd
Mp out in vdd vdd CMOSP W=1.8u L=0.18u AD={1.8u*0.45u} AS={1.8u*0.45u} PD={2*1.8u+0.9u} PS={2*1.8u+0.9u}
Mn out in gnd gnd CMOSN W=0.9u L=0.18u AD={0.9u*0.45u} AS={0.9u*0.45u} PD={2*0.9u+0.9u} PS={2*0.9u+0.9u}
.ends invload

.subckt inv in out vdd gnd k=1
Mp out in vdd vdd CMOSP W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mn out in gnd gnd CMOSN W={0.54u*k} L=0.18u AD={0.54u*k*0.45u} AS={0.54u*k*0.45u} PD={2*0.54u*k+0.9u} PS={2*0.54u*k+0.9u}
.ends inv
