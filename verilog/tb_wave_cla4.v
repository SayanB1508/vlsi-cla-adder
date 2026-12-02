// tb_wave_cla4.v (Part III Q1): behavioural 4-bit CLA (cla4_gt in simd8/cla4_eq.v)
//  1) directed vectors for the waveform (one every 10 ns), 2) all 512 inputs checked against a + b + c0
`timescale 1ns/1ps
module tb_wave_cla4;
  reg [3:0] a = 0, b = 0; reg c0 = 0; wire [3:0] s; wire c4; wire [4:0] sum = {c4, s};
  cla4_gt dut (.a(a), .b(b), .c0(c0), .s(s), .c4(c4));
  reg [8:0] dir [0:7]; integer k, errs = 0;
  initial begin
    // a, b, c0:  0+0+0, 3+5+0, 15+0+0, 15+0+1 (Q9 carry chain), 10+11+1, 7+8+0, 15+15+1, 9+6+1
    dir[0] = {4'd0, 4'd0, 1'b0};  dir[1] = {4'd3, 4'd5, 1'b0};   dir[2] = {4'd15, 4'd0, 1'b0}; dir[3] = {4'd15, 4'd0, 1'b1};
    dir[4] = {4'd10, 4'd11, 1'b1}; dir[5] = {4'd7, 4'd8, 1'b0};  dir[6] = {4'd15, 4'd15, 1'b1}; dir[7] = {4'd9, 4'd6, 1'b1};
    $dumpfile("tb_wave_cla4.vcd"); $dumpvars(0, tb_wave_cla4);
    for (k = 0; k < 8; k = k + 1) begin {a, b, c0} = dir[k]; #10; end
    $dumpoff;
    for (k = 0; k < 512; k = k + 1) begin {a, b, c0} = k; #1; if (sum !== a + b + c0) errs = errs + 1; end
    $display("cla4_gt: 8 directed vectors shown; all 512 inputs checked: %0d errors", errs);
    $finish;
  end
endmodule
