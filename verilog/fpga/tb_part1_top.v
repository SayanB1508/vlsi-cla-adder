// simulation of the board design (fast clocks): switches + buttons by hand, then the self-test
`timescale 1ns/1ps
module tb;
  reg clk = 0; always #5 clk = ~clk;
  reg [15:0] sw = 0; reg [3:0] btn = 0;
  wire [15:0] led; wire [7:0] ja, jb; wire [3:0] a0, a1; wire [7:0] s0, s1;
  part1_top #(.HALF_MAN(20), .HALF_TEST(2), .DEB(4)) dut (.clk(clk), .sw(sw), .btn(btn), .led(led), .ja(ja), .jb(jb), .D0_AN(a0), .D1_AN(a1), .D0_SEG(s0), .D1_SEG(s1));
  task press(input integer k); begin btn[k] = 1; repeat (60) @(posedge clk); btn[k] = 0; repeat (60) @(posedge clk); end endtask
  integer errs = 0, A, B, C;
  initial begin
    repeat (50) @(posedge clk);
    for (A = 0; A < 16; A = A + 1) for (B = 0; B < 16; B = B + 1) for (C = 0; C < 2; C = C + 1) begin
      if (led[12] != C) press(0);
      sw = {4'd0, B[3:0], 4'd0, A[3:0]}; repeat (300) @(posedge clk);
      if ({led[4], led[3:0]} != A + B + C || {ja[1], ja[5:2]} != A + B + C) errs = errs + 1;
    end
    $display("part1 manual (all 512 via switches): %0d errors", errs);
    press(1); wait (jb[7]); repeat (20) @(posedge clk);
    $display("part1 self-test: done=%0d err=%0d", jb[7], led[15]);
    $finish;
  end
endmodule
