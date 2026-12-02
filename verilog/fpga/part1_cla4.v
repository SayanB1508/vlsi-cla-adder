// part 1 on the boolean board (xc7s50csga324-1), top = part1_top, pins in part1_cla4.xdc
// sw[3:0]=A sw[11:8]=B, btn0 = cin, btn1 = self test, leds = sum/c4, led15 = error, pmod ja/jb for the scope
`timescale 1ns/1ps

// adder (same as cla4_reg.v)
// gates
module g_nand2 (input a, b, output y);       assign y = ~(a & b);              endmodule
module g_nor2  (input a, b, output y);       assign y = ~(a | b);              endmodule
module g_aoi21 (input a, b, c, output y);    assign y = ~(a | (b & c));        endmodule
module g_oai21 (input a, b, c, output y);    assign y = ~(a & (b | c));        endmodule
module g_aoi22 (input a, b, c, d, output y); assign y = ~((a & b) | (c & d));  endmodule

// D flip-flop (TSPC in the circuit), gives q and q'
module dff (input clk, d, output reg q, output qb);
  always @(posedge clk) q <= d;
  assign qb = ~q;
endmodule

module cla4_reg (input clk, input [3:0] a, b, input c0, output [3:0] qs, output qc4);
  wire [3:0] a_q, ab, b_q, bb, g, gb, t, tb, p, pb, s;
  wire c_0, cb0, c1, cb1, c2, cb2, c3, cb3, c4;
  wire G21, Gb21, T21, Tb21, Gb32, Tb32;
  genvar i;
  // input flip-flops
  generate for (i = 0; i < 4; i = i + 1) begin : R
    dff fa (.clk(clk), .d(a[i]), .q(a_q[i]), .qb(ab[i]));
    dff fb (.clk(clk), .d(b[i]), .q(b_q[i]), .qb(bb[i]));
  end endgenerate
  dff fc (.clk(clk), .d(c0), .q(c_0), .qb(cb0));
  // level 1: g = a.b, t = a + b, both polarities
  generate for (i = 0; i < 4; i = i + 1) begin : L1
    g_nor2  XG  (ab[i], bb[i], g[i]);     // g  = (a' + b')' = a.b
    g_nand2 XGB (a_q[i], b_q[i], gb[i]);  // g'
    g_nand2 XT  (ab[i], bb[i], t[i]);     // t  = (a'.b')' = a + b
    g_nor2  XTB (a_q[i], b_q[i], tb[i]);  // t'
  end endgenerate
  // level 2
  g_aoi21 XC1N  (g[0],  c_0, t[0],  cb1);       g_oai21 XC1P  (gb[0], cb0, tb[0], c1);
  g_aoi21 XG21N (g[2],  g[1], t[2], Gb21);      g_oai21 XG21P (gb[2], gb[1], tb[2], G21);
  g_nand2 XT21N (t[2],  t[1], Tb21);            g_nor2  XT21P (tb[2], tb[1], T21);
  g_aoi21 XG32N (g[3],  g[2], t[3], Gb32);      g_nand2 XT32N (t[3],  t[2], Tb32);
  generate for (i = 0; i < 4; i = i + 1) begin : P
    g_nor2  XP (g[i], tb[i], p[i]);   // p = t.g'
    g_nand2 XQ (t[i], gb[i], pb[i]);  // p'
  end endgenerate
  // level 3
  g_aoi21 XC2N (g[1], c1,  t[1], cb2);          g_oai21 XC2P (gb[1], cb1, tb[1], c2);
  g_aoi21 XC3N (G21,  c1,  T21,  cb3);          g_oai21 XC3P (Gb21,  cb1, Tb21,  c3);
  g_aoi22 XS0  (c_0, p[0], cb0, pb[0], s[0]);
  g_aoi22 XS1  (c1,  p[1], cb1, pb[1], s[1]);
  // level 4
  g_oai21 XC4  (Gb32, cb2, Tb32, c4);
  g_aoi22 XS2  (c2,  p[2], cb2, pb[2], s[2]);
  g_aoi22 XS3  (c3,  p[3], cb3, pb[3], s[3]);
  // output flip-flops
  generate for (i = 0; i < 4; i = i + 1) begin : Q
    dff q (.clk(clk), .d(s[i]), .q(qs[i]), .qb());
  end endgenerate
  dff qc (.clk(clk), .d(c4), .q(qc4), .qb());
endmodule

// board top
module part1_top #(
  parameter integer HALF_MAN  = 5_000_000,   // 100 MHz / (2 * 5e6) = 10 Hz adder clock (manual)
  parameter integer HALF_TEST = 50,          // 100 MHz / (2 * 50)  = 1 MHz adder clock (self-test)
  parameter integer DEB       = 100_000      // button sampled every 1 ms
) (
  input clk,
  input [15:0] sw,
  input [3:0] btn,
  output [15:0] led,
  output [7:0] ja, jb,
  output [3:0] D0_AN, D1_AN,
  output [7:0] D0_SEG, D1_SEG
);
  // 7-segment displays not used: all off (active low)
  assign D0_AN = 4'hF; assign D1_AN = 4'hF; assign D0_SEG = 8'hFF; assign D1_SEG = 8'hFF;

  // toggled by the buttons
  reg cin_t = 0, test_t = 0;

  // buttons: debounce + toggle on each press
  reg [16:0] dcnt = 0; reg dtick = 0;
  always @(posedge clk) begin dtick <= (dcnt == DEB - 1); dcnt <= (dcnt == DEB - 1) ? 0 : dcnt + 1; end
  reg [3:0] b1 = 0, b2 = 0, b3 = 0, bst = 0, bprev = 0;
  always @(posedge clk) begin
    b1 <= btn; b2 <= b1;                               // synchronise
    if (dtick) begin
      b3 <= b2;
      if (b3 == b2) bst <= b2;                         // stable for 1 ms
    end
    bprev <= bst;
  end
  wire [3:0] press = bst & ~bprev;

  // adder clock: 10 Hz manual, 1 MHz self-test
  reg [22:0] ccnt = 0; reg aclk = 0;
  wire [22:0] half = test_t ? HALF_TEST : HALF_MAN;
  always @(posedge clk)
    if (ccnt >= half - 1) begin ccnt <= 0; aclk <= ~aclk; end
    else ccnt <= ccnt + 1;

  always @(posedge clk) begin
    if (press[0]) cin_t  <= ~cin_t;
    if (press[1]) test_t <= ~test_t;
  end

  // adder clock domain
  reg st1 = 0, st2 = 0, st_last = 0;
  reg [8:0] sweep = 0; reg [9:0] nchk = 0; reg [1:0] warm = 0;
  reg err = 0, done = 0;
  always @(posedge aclk) begin st1 <= test_t; st2 <= st1; end
  wire restart = (st2 != st_last);

  wire [3:0] a   = st2 ? sweep[8:5] : sw[3:0];
  wire [3:0] b   = st2 ? sweep[4:1] : sw[11:8];
  wire       cin = st2 ? sweep[0]   : cin_t;

  wire [3:0] s; wire c4;
  cla4_reg adder (.clk(aclk), .a(a), .b(b), .c0(cin), .qs(s), .qc4(c4));

  // checker: the result of an input is in the output flip-flops 2 adder clocks later
  reg [8:0] d1 = 0, d2 = 0;
  always @(posedge aclk) begin
    st_last <= st2;
    if (restart) begin
      sweep <= 0; nchk <= 0; warm <= 0; err <= 0; done <= 0; d1 <= 0; d2 <= 0;
    end else begin
      if (st2) sweep <= sweep + 1;
      d1 <= {a, b, cin}; d2 <= d1;
      if (warm != 2'd3) warm <= warm + 1;
      if (st2 && warm == 2'd3) begin
        nchk <= nchk + 1;
        if (nchk == 10'd512) done <= 1;
        if ({c4, s} != d2[8:5] + d2[4:1] + d2[0]) err <= 1;
      end
    end
  end

  // outputs
  assign led = {err, 2'b00, cin, st2, aclk, 5'b00000, c4, s};
  assign ja  = {err, cin, s, c4, aclk};
  assign jb  = {done, (st2 && sweep == 0), 2'b00, b[1:0], a[1:0]};
endmodule
