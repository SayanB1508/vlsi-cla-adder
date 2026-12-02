* setup time sweep
* move d edge towards the 2ns clock edge
* setup = smallest gap with q ok and tcq < +10%
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
VD  d   0 PULSE(0 1.8 1.5n 20p 20p 2n 4n)
XFF d clk q qb vdd 0 dff kf=1 ko=3
XL  q l vdd 0 invload
.control
  echo "capturing a 1 (d rises before the edge)"
  foreach su 200 30 10 0 -10 -20 -25 -30
    let td = 2e-9 - $su*1e-12
    alter @vd[pulse] = [ 0 1.8 $&td 20e-12 20e-12 2e-9 4e-9 ]
    tran 1p 2.6n
    meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 rise=1
    echo "setup $su ps -> tcq = $&tcq"
  end
  echo "capturing a 0 (d falls before the edge)"
  foreach su 200 80 75 70 65 60 50
    let td = 2e-9 - $su*1e-12
    alter @vd[pulse] = [ 1.8 0 $&td 20e-12 20e-12 2e-9 4e-9 ]
    tran 1p 2.6n
    meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 fall=1
    echo "setup $su ps -> tcq = $&tcq"
  end
.endc
.end
