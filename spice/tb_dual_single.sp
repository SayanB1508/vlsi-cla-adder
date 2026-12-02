* dual rail vs single rail (c1 -> c3 -> s3)
* G21=0 T21=1 p3=1
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
VDD vdd 0 DC 1.8
VC1  c1  0 PULSE(0 1.8 200p 30p 30p 600p 1.2n)
VCB1 cb1 0 PULSE(1.8 0 200p 30p 30p 600p 1.2n)
* dual
XDN 0 c1 vdd cbD vdd 0 aoi21 k=3
XDP vdd cb1 0 cD vdd 0 oai21 k=3
XDS cD vdd cbD 0 sD vdd 0 aoi22 k=3
XDL sD lD vdd 0 invload
* single (inverter for c3)
XSN 0 c1 vdd cbS vdd 0 aoi21 k=3
XSI cbS cS vdd 0 inv k=3
XSS cS vdd cbS 0 sS vdd 0 aoi22 k=3
XSL sS lS vdd 0 invload
.control
  tran 1p 1.3n
  set curplottitle="Sayan-2025102070-I.2-dual-rail-vs-single-rail"
  plot v(c1)+4 v(sD)+2 v(sS)+2
  meas tran dual_fall   trig v(c1) val=0.9 rise=1 targ v(sD) val=0.9 fall=1
  meas tran dual_rise   trig v(c1) val=0.9 fall=1 targ v(sD) val=0.9 rise=1
  meas tran single_fall trig v(c1) val=0.9 rise=1 targ v(sS) val=0.9 fall=1
  meas tran single_rise trig v(c1) val=0.9 fall=1 targ v(sS) val=0.9 rise=1
.endc
.end
