// tb_simd8.v: EVERY input of both modes: 256 x 256 x 2 (cin) x 2 (mode) = 262,144 cases
`timescale 1ns/1ps
module tb_simd8;
  reg [7:0] a, b; reg cin, m; wire [7:0] s; wire c4, c8;
  simd8 dut (.a(a), .b(b), .cin(cin), .simd_mode(m), .s(s), .c4(c4), .c8(c8));
  integer i, e0 = 0, e1 = 0; reg [8:0] lo, hi;
  initial begin
    for (i = 0; i < 262144; i = i + 1) begin
      {m, cin, a, b} = i; #1;
      if (m == 0) begin if ({c8, s} !== a + b + cin) e0 = e0 + 1; end
      else begin
        lo = a[3:0] + b[3:0] + cin; hi = a[7:4] + b[7:4];
        if ({c4, s[3:0]} !== lo[4:0] || {c8, s[7:4]} !== hi[4:0]) e1 = e1 + 1;
      end
    end
    $display("simd8: 8-bit mode %0d errors in 131072; dual 4-bit mode %0d errors in 131072", e0, e1);
    $finish;
  end
endmodule
