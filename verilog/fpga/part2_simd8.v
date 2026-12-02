// part 2 (simd 8 bit) on the boolean board, top = part2_top, pins in part2_simd8.xdc
// sw[7:0]=A sw[15:8]=B, btn0 = cin, btn1 = simd mode, btn2 = self test, led15 = error
`timescale 1ns/1ps

// part II: SIMD 8-bit adder
// 4-bit CLA, behavioural: t = a + b for carries, group signals G21/T21, G32/T32
module cla4_gt (input [3:0] a, b, input c0, output [3:0] s, output c4);
  wire [3:0] g = a & b, t = a | b, p = a ^ b;
  wire G21 = g[2] | t[2] & g[1], T21 = t[2] & t[1];
  wire G32 = g[3] | t[3] & g[2], T32 = t[3] & t[2];
  wire c1 = g[0] | t[0] & c0;
  wire c2 = g[1] | t[1] & c1;
  wire c3 = G21  | T21  & c1;
  assign c4 = G32 | T32 & c2;
  assign s = p ^ {c3, c2, c1, c0};
endmodule

// simd_mode = 0: one 8-bit add.  simd_mode = 1: two separate 4-bit adds (carry between them blocked)
module simd8 (input [7:0] a, b, input cin, simd_mode, output [7:0] s, output c4, c8);
  wire cin_hi = c4 & ~simd_mode;      // carry gating cell
  cla4_gt lo (.a(a[3:0]), .b(b[3:0]), .c0(cin),    .s(s[3:0]), .c4(c4));
  cla4_gt hi (.a(a[7:4]), .b(b[7:4]), .c0(cin_hi), .s(s[7:4]), .c4(c8));
endmodule

// simd adder with flip-flops on inputs and outputs (same as part I)
module simd8_reg (input clk, input [7:0] a, b, input cin, mode, output reg [7:0] s, output reg c4, c8);
  reg [7:0] ra, rb; reg rc, rm; wire [7:0] sw; wire c4w, c8w;
  simd8 core (.a(ra), .b(rb), .cin(rc), .simd_mode(rm), .s(sw), .c4(c4w), .c8(c8w));
  always @(posedge clk) begin ra <= a; rb <= b; rc <= cin; rm <= mode; s <= sw; c4 <= c4w; c8 <= c8w; end
endmodule

// board top
module part2_top #(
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
  reg cin_t = 0, mode_t = 0, test_t = 0;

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
    if (press[1]) mode_t <= ~mode_t;
    if (press[2]) test_t <= ~test_t;
  end

  // adder clock domain
  reg st1 = 0, st2 = 0, st_last = 0;
  reg [17:0] sweep = 0; reg [18:0] nchk = 0; reg [1:0] warm = 0;
  reg err = 0, done = 0;
  always @(posedge aclk) begin st1 <= test_t; st2 <= st1; end
  wire restart = (st2 != st_last);

  wire [7:0] a   = st2 ? sweep[15:8] : sw[7:0];
  wire [7:0] b   = st2 ? sweep[7:0]  : sw[15:8];
  wire       cin = st2 ? sweep[16]   : cin_t;
  wire       mod = st2 ? sweep[17]   : mode_t;

  wire [7:0] s; wire c4, c8;
  simd8_reg adder (.clk(aclk), .a(a), .b(b), .cin(cin), .mode(mod), .s(s), .c4(c4), .c8(c8));

  // checker: the result of an input is in the output flip-flops 2 adder clocks later
  reg [17:0] d1 = 0, d2 = 0; reg [8:0] want8; reg [4:0] lo, hi;
  always @(posedge aclk) begin
    st_last <= st2;
    if (restart) begin
      sweep <= 0; nchk <= 0; warm <= 0; err <= 0; done <= 0; d1 <= 0; d2 <= 0;
    end else begin
      if (st2) sweep <= sweep + 1;
      d1 <= {mod, cin, a, b}; d2 <= d1;
      if (warm != 2'd3) warm <= warm + 1;
      if (st2 && warm == 2'd3) begin
        nchk <= nchk + 1;
        if (nchk == 19'd262144) done <= 1;
        want8 = d2[15:8] + d2[7:0] + d2[16];
        lo = d2[11:8] + d2[3:0] + d2[16]; hi = d2[15:12] + d2[7:4];
        if (d2[17] ? ({c4, s[3:0]} != lo || {c8, s[7:4]} != hi) : ({c8, s} != want8 || c4 != lo[4])) err <= 1;
      end
    end
  end

  // outputs
  assign led = {err, 1'b0, mod, cin, st2, aclk, c8, c4, s};
  assign ja  = {err, cin, s[3:0], c4, aclk};
  assign jb  = {done, (st2 && sweep == 0), mod, s[7:4], c8};
endmodule
