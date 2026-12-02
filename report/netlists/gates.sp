* gates for the adder
* AD,AS,PD,PS added for junction cap (5 lambda diffusion = 0.45u)
* k=1 -> same drive as inverter 0.54/1.08

* nand2
.subckt nand2 a b out vdd gnd k=1
Mpa out a vdd vdd CMOSP W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mpb out b vdd vdd CMOSP W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mna out a x   gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mnb x   b gnd gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
.ends nand2

* nor2
.subckt nor2 a b out vdd gnd k=1
Mpb y   b vdd vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpa out a y   vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mna out a gnd gnd CMOSN W={0.54u*k} L=0.18u AD={0.54u*k*0.45u} AS={0.54u*k*0.45u} PD={2*0.54u*k+0.9u} PS={2*0.54u*k+0.9u}
Mnb out b gnd gnd CMOSN W={0.54u*k} L=0.18u AD={0.54u*k*0.45u} AS={0.54u*k*0.45u} PD={2*0.54u*k+0.9u} PS={2*0.54u*k+0.9u}
.ends nor2

* aoi21  out=(a+b.c)'
* carry on b
.subckt aoi21 a b c out vdd gnd k=1
Mpa x   a vdd vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpb out b x   vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpc out c x   vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mna out a gnd gnd CMOSN W={0.54u*k} L=0.18u AD={0.54u*k*0.45u} AS={0.54u*k*0.45u} PD={2*0.54u*k+0.9u} PS={2*0.54u*k+0.9u}
Mnb out b y   gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mnc y   c gnd gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
.ends aoi21

* oai21  out=(a.(b+c))'
.subckt oai21 a b c out vdd gnd k=1
Mpa out a vdd vdd CMOSP W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mpc y   c vdd vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpb out b y   vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mnb out b x   gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mnc out c x   gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mna x   a gnd gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
.ends oai21

* aoi22  out=(a.b+c.d)'
* sum = aoi22(c,p,c',p') = p xor c
.subckt aoi22 a b c d out vdd gnd k=1
Mna out a n1  gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mnb n1  b gnd gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mnc out c n2  gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mnd n2  d gnd gnd CMOSN W={1.08u*k} L=0.18u AD={1.08u*k*0.45u} AS={1.08u*k*0.45u} PD={2*1.08u*k+0.9u} PS={2*1.08u*k+0.9u}
Mpa out a p1  vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpb out b p1  vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpc p1  c vdd vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
Mpd p1  d vdd vdd CMOSP W={2.16u*k} L=0.18u AD={2.16u*k*0.45u} AS={2.16u*k*0.45u} PD={2*2.16u*k+0.9u} PS={2*2.16u*k+0.9u}
.ends aoi22
