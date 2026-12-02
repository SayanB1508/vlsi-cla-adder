// M20 4-bit cla, gate level (same as top4.sp)
// ffs -> L1 g,t -> L2 c1,groups,p -> L3 c2,c3,s0,s1 -> L4 c4,s2,s3 -> ffs
`timescale 1ps/1ps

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
