// simulation of the board design (fast clocks): switches + buttons by hand, then the self-test
`timescale 1ns/1ps
module tb;
  reg clk = 0; always #5 clk = ~clk;
  reg [15:0] sw = 0; reg [3:0] btn = 0;
  wire [15:0] led; wire [7:0] ja, jb; wire [3:0] a0, a1; wire [7:0] s0, s1;
  part2_top #(.HALF_MAN(20), .HALF_TEST(2), .DEB(4)) dut (.clk(clk), .sw(sw), .btn(btn), .led(led), .ja(ja), .jb(jb), .D0_AN(a0), .D1_AN(a1), .D0_SEG(s0), .D1_SEG(s1));
  task press(input integer k); begin btn[k] = 1; repeat (60) @(posedge clk); btn[k] = 0; repeat (60) @(posedge clk); end endtask
  integer errs = 0, A, B, C;
  initial begin
    repeat (50) @(posedge clk);
    for (A = 0; A < 256; A = A + 23) for (B = 0; B < 256; B = B + 29) for (C = 0; C < 4; C = C + 1) begin
      if (led[12] != C[0]) press(0);
      if (led[13] != C[1]) press(1);
      sw = {B[7:0], A[7:0]}; repeat (300) @(posedge clk);
      if (C[1] == 0) begin if ({led[9], led[7:0]} != A + B + C[0] || {jb[0], jb[4:1], ja[5:2]} != A + B + C[0]) errs = errs + 1; end
      else if ({led[8], led[3:0]} != A[3:0] + B[3:0] + C[0] || {led[9], led[7:4]} != A[7:4] + B[7:4]) errs = errs + 1;
    end
    $display("part2 manual (both modes): %0d errors", errs);
    press(2); wait (jb[7]); repeat (20) @(posedge clk);
    $display("part2 self-test: done=%0d err=%0d", jb[7], led[15]);
    $finish;
  end
endmodule
