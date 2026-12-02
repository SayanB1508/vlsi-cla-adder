* Part I Q8: full registered adder, post-layout (extracted), 1 GHz clock
* inputs (a + b + c0), one per clock, applied half a period before the capturing edge:
*   0+0+0  3+5+0  15+0+0  15+0+1  15+15+1  10+11+1  2+0+1  7+8+0  9+6+1  0+0+0
* the sum of input k appears on qs3..qs0, qc4 two clock edges later
.include "../tech/TSMC_180nm.txt"
.include "../magic/full/top4_ext.sp"
VDD vdd 0 DC 1.8
VCK clk 0 PULSE(0 1.8 1n 20p 20p 480p 1n)
Va0 a0 0 PWL(0 0.0 1.5000e-09 0.0 1.5200e-09 1.8 5.5000e-09 1.8 5.5200e-09 0.0 7.5000e-09 0.0 7.5200e-09 1.8 9.5000e-09 1.8 9.5200e-09 0.0)
Va1 a1 0 PWL(0 0.0 1.5000e-09 0.0 1.5200e-09 1.8 8.5000e-09 1.8 8.5200e-09 0.0)
Va2 a2 0 PWL(0 0.0 2.5000e-09 0.0 2.5200e-09 1.8 5.5000e-09 1.8 5.5200e-09 0.0 7.5000e-09 0.0 7.5200e-09 1.8 8.5000e-09 1.8 8.5200e-09 0.0)
Va3 a3 0 PWL(0 0.0 2.5000e-09 0.0 2.5200e-09 1.8 6.5000e-09 1.8 6.5200e-09 0.0 8.5000e-09 0.0 8.5200e-09 1.8 9.5000e-09 1.8 9.5200e-09 0.0)
Vb0 b0 0 PWL(0 0.0 1.5000e-09 0.0 1.5200e-09 1.8 2.5000e-09 1.8 2.5200e-09 0.0 4.5000e-09 0.0 4.5200e-09 1.8 6.5000e-09 1.8 6.5200e-09 0.0)
Vb1 b1 0 PWL(0 0.0 4.5000e-09 0.0 4.5200e-09 1.8 6.5000e-09 1.8 6.5200e-09 0.0 8.5000e-09 0.0 8.5200e-09 1.8 9.5000e-09 1.8 9.5200e-09 0.0)
Vb2 b2 0 PWL(0 0.0 1.5000e-09 0.0 1.5200e-09 1.8 2.5000e-09 1.8 2.5200e-09 0.0 4.5000e-09 0.0 4.5200e-09 1.8 5.5000e-09 1.8 5.5200e-09 0.0 8.5000e-09 0.0 8.5200e-09 1.8 9.5000e-09 1.8 9.5200e-09 0.0)
Vb3 b3 0 PWL(0 0.0 4.5000e-09 0.0 4.5200e-09 1.8 6.5000e-09 1.8 6.5200e-09 0.0 7.5000e-09 0.0 7.5200e-09 1.8 8.5000e-09 1.8 8.5200e-09 0.0)
Vc0 c0 0 PWL(0 0.0 3.5000e-09 0.0 3.5200e-09 1.8 7.5000e-09 1.8 7.5200e-09 0.0 8.5000e-09 0.0 8.5200e-09 1.8 9.5000e-09 1.8 9.5200e-09 0.0)
XDUT a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 top4
.control
  tran 2p 12.6n
  set curplottitle="Sayan-2025102070-I.8-full-adder-function-POSTLAYOUT"
  plot v(clk)+12 v(c0)+10 v(qc4)+8 v(qs3)+6 v(qs2)+4 v(qs1)+2 v(qs0)
  echo "input        expected  got (qc4 qs3 qs2 qs1 qs0)"
  meas tran e4 find v(qc4) at=3.600e-09
  meas tran e3 find v(qs3) at=3.600e-09
  meas tran e2 find v(qs2) at=3.600e-09
  meas tran e1 find v(qs1) at=3.600e-09
  meas tran e0 find v(qs0) at=3.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo " 3+ 5+0       8        $&got"
  meas tran e4 find v(qc4) at=4.600e-09
  meas tran e3 find v(qs3) at=4.600e-09
  meas tran e2 find v(qs2) at=4.600e-09
  meas tran e1 find v(qs1) at=4.600e-09
  meas tran e0 find v(qs0) at=4.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo "15+ 0+0      15        $&got"
  meas tran e4 find v(qc4) at=5.600e-09
  meas tran e3 find v(qs3) at=5.600e-09
  meas tran e2 find v(qs2) at=5.600e-09
  meas tran e1 find v(qs1) at=5.600e-09
  meas tran e0 find v(qs0) at=5.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo "15+ 0+1      16        $&got"
  meas tran e4 find v(qc4) at=6.600e-09
  meas tran e3 find v(qs3) at=6.600e-09
  meas tran e2 find v(qs2) at=6.600e-09
  meas tran e1 find v(qs1) at=6.600e-09
  meas tran e0 find v(qs0) at=6.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo "15+15+1      31        $&got"
  meas tran e4 find v(qc4) at=7.600e-09
  meas tran e3 find v(qs3) at=7.600e-09
  meas tran e2 find v(qs2) at=7.600e-09
  meas tran e1 find v(qs1) at=7.600e-09
  meas tran e0 find v(qs0) at=7.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo "10+11+1      22        $&got"
  meas tran e4 find v(qc4) at=8.600e-09
  meas tran e3 find v(qs3) at=8.600e-09
  meas tran e2 find v(qs2) at=8.600e-09
  meas tran e1 find v(qs1) at=8.600e-09
  meas tran e0 find v(qs0) at=8.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo " 2+ 0+1       3        $&got"
  meas tran e4 find v(qc4) at=9.600e-09
  meas tran e3 find v(qs3) at=9.600e-09
  meas tran e2 find v(qs2) at=9.600e-09
  meas tran e1 find v(qs1) at=9.600e-09
  meas tran e0 find v(qs0) at=9.600e-09
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo " 7+ 8+0      15        $&got"
  meas tran e4 find v(qc4) at=1.060e-08
  meas tran e3 find v(qs3) at=1.060e-08
  meas tran e2 find v(qs2) at=1.060e-08
  meas tran e1 find v(qs1) at=1.060e-08
  meas tran e0 find v(qs0) at=1.060e-08
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo " 9+ 6+1      16        $&got"
  meas tran e4 find v(qc4) at=1.160e-08
  meas tran e3 find v(qs3) at=1.160e-08
  meas tran e2 find v(qs2) at=1.160e-08
  meas tran e1 find v(qs1) at=1.160e-08
  meas tran e0 find v(qs0) at=1.160e-08
  let got = (e4 gt 0.9)*16 + (e3 gt 0.9)*8 + (e2 gt 0.9)*4 + (e1 gt 0.9)*2 + (e0 gt 0.9)
  echo " 0+ 0+0       0        $&got"
.endc
.end
