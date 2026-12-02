// cla4_eq.v: the 4-bit carry look-ahead adder written as EQUATIONS (combinational)
//  cla4_gp : the brief's form   g = a.b, p = a xor b, c(i+1) = g + p.c(i), s = p xor c
//  cla4_gt : form used here         t = a + b in the carries, G21/T21/G32/T32 group signals
`timescale 1ns/1ps
module cla4_gp (input [3:0] a, b, input c0, output [3:0] s, output c4);
  wire [3:0] g = a & b, p = a ^ b;
  wire c1 = g[0] | p[0] & c0;
  wire c2 = g[1] | p[1] & g[0] | p[1] & p[0] & c0;
  wire c3 = g[2] | p[2] & g[1] | p[2] & p[1] & g[0] | p[2] & p[1] & p[0] & c0;
  assign c4 = g[3] | p[3] & g[2] | p[3] & p[2] & g[1] | p[3] & p[2] & p[1] & g[0] | p[3] & p[2] & p[1] & p[0] & c0;
  assign s = p ^ {c3, c2, c1, c0};
endmodule

module cla4_gt (input [3:0] a, b, input c0, output [3:0] s, output c4);
  wire [3:0] g = a & b, t = a | b, p = a ^ b;          // p only for the sums
  wire G21 = g[2] | t[2] & g[1], T21 = t[2] & t[1];      // bits 2..1 as one group
  wire G32 = g[3] | t[3] & g[2], T32 = t[3] & t[2];      // bits 3..2 as one group
  wire c1 = g[0] | t[0] & c0;                            // level 1
  wire c2 = g[1] | t[1] & c1;                            // level 2
  wire c3 = G21  | T21  & c1;                            // level 2 (jumps over bits 2..1)
  assign c4 = G32 | T32 & c2;                            // level 3 (jumps over bits 3..2)
  assign s = p ^ {c3, c2, c1, c0};
endmodule
