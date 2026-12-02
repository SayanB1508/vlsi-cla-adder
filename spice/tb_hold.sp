* Part I Q4: hold time sweep of the d flip-flop cell (kf=1, ko=3), 20/10 lambda load, no plot
* d crosses 0.9 V h ps AFTER the clock crosses 0.9 V at 2.01 ns (negative h = before). hold = smallest h at which q keeps the captured value
.include "../tech/TSMC_180nm.txt"
.include "gates.sp"
.include "tspc.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
VD  d   0 PULSE(0 1.8 2n 20p 20p 2n 4n)
XFF d clk q qb vdd 0 dff kf=1 ko=3
XL  q l vdd 0 invload
.control
  echo "capturing a 0 (d = 0 at the edge, rises h ps after it)"
  foreach h 80 50 40 30 20 10 0
    let td = 2.01e-9 + $h*1e-12 - 10e-12
    alter @vd[pulse] = [ 0 1.8 $&td 20e-12 20e-12 2e-9 4e-9 ]
    tran 1p 2.45n
    meas tran qv find v(q) at=2.4n
    echo "hold $h ps -> q at 2.4 ns = $&qv V (0 is right)"
  end
  echo "capturing a 1 (d = 1 at the edge, falls h ps after it)"
  foreach h 40 0 -20 -30 -40 -50 -60
    let td = 2.01e-9 + $h*1e-12 - 10e-12
    alter @vd[pulse] = [ 1.8 0 $&td 20e-12 20e-12 2e-9 4e-9 ]
    tran 1p 2.45n
    meas tran qv find v(q) at=2.4n
    echo "hold $h ps -> q at 2.4 ns = $&qv V (1.8 is right)"
  end
.endc
.end
