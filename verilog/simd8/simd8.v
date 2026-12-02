// simd8.v: SIMD-reconfigurable 8-bit adder, behavioural (Part II)
//  two 4-bit CLAs (cla4_gt from cla4_eq.v); the carry into the upper one is gated by simd_mode:
//  simd_mode = 0 : one 8-bit addition          simd_mode = 1 : two independent 4-bit additions
`timescale 1ns/1ps
module simd8 (input [7:0] a, b, input cin, simd_mode, output [7:0] s, output c4, c8);
  wire cin_hi = c4 & ~simd_mode;                       // the carry-gating cell
  cla4_gt lo (.a(a[3:0]), .b(b[3:0]), .c0(cin),    .s(s[3:0]), .c4(c4));
  cla4_gt hi (.a(a[7:4]), .b(b[7:4]), .c0(cin_hi), .s(s[7:4]), .c4(c8));
endmodule

// simd adder with flip-flops on inputs and outputs (as in part I); this one goes on the fpga
module simd8_reg (input clk, input [7:0] a, b, input cin, mode, output reg [7:0] s, output reg c4, c8);
  reg [7:0] ra, rb; reg rc, rm; wire [7:0] sw; wire c4w, c8w;
  simd8 core (.a(ra), .b(rb), .cin(rc), .simd_mode(rm), .s(sw), .c4(c4w), .c8(c8w));
  always @(posedge clk) begin ra <= a; rb <= b; rc <= cin; rm <= mode; s <= sw; c4 <= c4w; c8 <= c8w; end
endmodule
