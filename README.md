# VLSI Design course project: registered 4-bit CLA, SIMD 8-bit adder, FPGA

Sayan Biswas · 2025102070 · Monsoon 2026, IIIT Hyderabad
TSMC 180 nm (ngspice, BSIM3), VDD = 1.8 V · Magic (SCN6M_DEEP, λ = 0.09 µm) · netgen · Icarus Verilog · Vivado

**Report:** [`report/Sayan_Biswas_2025102070.pdf`](report/Sayan_Biswas_2025102070.pdf) (every question of the brief, with plots and tables).
**How to run everything:** [`commands.txt`](commands.txt).

## Part I: registered 4-bit carry look-ahead adder

- One TSPC D flip-flop cell (11 transistors, outputs Q and Q′, kf = 1, ko = 3) on all 9 inputs and 5 outputs, one clock.
- Four levels of static CMOS gates between the flip-flops:
  level 1 g = a·b, t = a + b · level 2 c1, G21, T21, G32′, T32′, p · level 3 c2, c3, s0, s1 · level 4 c4, s2, s3.
- Every signal in both polarities (a gate and its De Morgan dual), so no inverters; each sum is one AOI22.
- Each output drives the 20λ/10λ load inverter of the brief.

|                                         | schematic          | post-layout          |
|-----------------------------------------|--------------------|----------------------|
| clock (all 512 inputs × 5 input orders) | 750 ps (1.33 GHz)  | **860 ps (1.16 GHz)** |
| Q9 t_pd,max (slowest output)            | 317 ps (S3 rises)  | **380 ps (S2 rises)** |
| Q9 c0 → C4                              | 283 ps             | 348 ps               |
| average power (all-transitions order)   | 8.9 mW             | 8.6 mW               |
| PDP = P × t_pd,max                      |                    | 3.3 pJ               |
| flip-flop t_cq / setup / hold (capturing 1, 0) | 57 / −25 / −40 ps, 149 / 70 / 30 ps | |
| transistors, layout                     | 364                | 152 × 197 µm, DRC 0, hierarchical LVS match |

## Part II: SIMD-reconfigurable 8-bit adder (post-layout)

Two copies of the CLA logic (`spice/cla4.sp`); the carry into the upper one is `c4 · SIMD_MODE′`
(carry-gating cell `spice/cgate.sp`: NAND2 + inverter). Baseline for comparison: `spice/base8.sp` (C4 wired directly).
Layouts `magic/simd8/simd8.mag` (734 transistors, 211 × 252 µm) and `magic/base8/base8.mag`; DRC 0, LVS match.

|                                          | baseline    | SIMD, mode 0 | SIMD, mode 1 |
|------------------------------------------|-------------|--------------|--------------|
| Cin0 → S7, A = FF, B = 00, Cin0 0 → 1    | 960 ps      | 1106 ps      | –            |
| delay penalty                            |             | +145 ps (+15.1 %) |         |
| worst-case t_pd                          | 1114 ps (C8) | 1153 ps (S7) | 566 ps (b4 → C8) |
| maximum clock (checked vectors)          | 1400 ps     | 1450 ps      | 850 ps       |
| P_avg, 10 cycles at 1450 ps              | 11.29 mW       | 11.61 mW        | 10.01 mW        |
| power penalty                            |             | +2.9 %       |              |
| EDP = P_avg × t_pd² (Cin0 → S7)          | 10.41 × 10⁻²¹ J·s | 14.19 × 10⁻²¹ J·s (+36 %) | |

## Part III: Verilog and FPGA

- `verilog/simd8/cla4_eq.v` (behavioural 4-bit CLA), `verilog/simd8/simd8.v` (SIMD adder), `verilog/cla4_reg.v` (gate-level model of the circuit).
- Testbenches: 512 inputs (CLA), 1024 registered results with dual-rail checks, 262 144 cases of the SIMD adder in both modes: 0 errors.
- FPGA (Real Digital Boolean, xc7s50csga324-1): `verilog/fpga/part1_cla4.v/.xdc`, `part2_simd8.v/.xdc`; switches/LEDs, a self-test that sweeps all inputs, Pmod pins for the oscilloscope.

## Folders

| folder | contents |
|---|---|
| `spice/` | `gates.sp`, `tspc.sp` (flip-flop), `top4.sp` (the adder), `cla4.sp`, `cgate.sp`, `simd8.sp`, `base8.sp`; testbenches `tb_*.sp` |
| `magic/cells/` | the cells (dff, nand2/nor2/aoi21/oai21/aoi22 k = 3, cgate, cbase), per-cell LVS, extracted cells |
| `magic/full/` | `top4.mag` (14 × dff + 6 gate cells + 3 gate rows), extracted netlist `top4_ext.sp`, `lvs_report.txt` |
| `magic/simd8/`, `magic/base8/` | Part II layouts, extracted netlists, LVS reports |
| `verilog/` | Verilog models and testbenches, `fpga/` board files |
| `results/` | `summary.txt`, `clock_check.txt` (+ `clock_runs/`), `flipflop.txt`, `sizing_tries.txt`, `part2.txt` |
| `stick_diagram/` | stick diagrams of the cells and the full adder |
| `report/` | the report PDF and its figures (`plots/`) |
| `tech/` | 180 nm models, Magic technology file |
