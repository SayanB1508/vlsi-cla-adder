// tb_wave_simd8.v (Part III Q1): behavioural SIMD-reconfigurable 8-bit adder (simd8/simd8.v)
//  directed vectors in both modes (one every 10 ns): every pair is the same a, b, cin in mode 0 then mode 1
`timescale 1ns/1ps
module tb_wave_simd8;
  reg [7:0] a = 0, b = 0; reg cin = 0, m = 0; wire [7:0] s; wire c4, c8;
  simd8 dut (.a(a), .b(b), .cin(cin), .simd_mode(m), .s(s), .c4(c4), .c8(c8));
  reg [16:0] dir [0:5]; integer k;
  initial begin
    // {a, b, cin}: 0xFF+0x00+1 (carry through all 8 bits), 0x0F+0x01+0 (carry across the nibble boundary),
    //              0x88+0x88+0, 0x7F+0x00+1, 0xA5+0x5A+1, 0x00+0x00+0
    dir[0] = {8'hFF, 8'h00, 1'b1}; dir[1] = {8'h0F, 8'h01, 1'b0}; dir[2] = {8'h88, 8'h88, 1'b0};
    dir[3] = {8'h7F, 8'h00, 1'b1}; dir[4] = {8'hA5, 8'h5A, 1'b1}; dir[5] = {8'h00, 8'h00, 1'b0};
    $dumpfile("tb_wave_simd8.vcd"); $dumpvars(0, tb_wave_simd8);
    for (k = 0; k < 6; k = k + 1) begin
      {a, b, cin} = dir[k]; m = 0; #10;
      $display("mode 0: %h + %h + %b = c8 %b s %h          (c4 %b)", a, b, cin, c8, s, c4);
      m = 1; #10;
      $display("mode 1: %h + %h + %b = hi c8 %b s %h | lo c4 %b s %h", a, b, cin, c8, s[7:4], c4, s[3:0]);
    end
    $finish;
  end
endmodule
