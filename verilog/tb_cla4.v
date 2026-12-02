// testbench: all 512 inputs twice (normal + shuffled), checks a+b+c0 and that x, x' are opposite
`timescale 1ps/1ps
module tb_cla4;
  parameter T = 820;   // ps
  reg clk = 0; reg [3:0] a = 0, b = 0; reg c0 = 0;
  wire [3:0] qs; wire qc4;
  cla4_reg dut (.clk(clk), .a(a), .b(b), .c0(c0), .qs(qs), .qc4(qc4));
  always #(T/2) clk = ~clk;
  integer k, j, r, errs = 0, rail_errs = 0, n = 0;
  reg [8:0] vec [0:1023]; reg [8:0] pipe1, pipe2, tmp;
  initial begin
    $dumpfile("tb_cla4.vcd"); $dumpvars(0, tb_cla4);
    for (k = 0; k < 512; k = k + 1) begin vec[k] = k; vec[512 + k] = k; end
    r = 12345;
    for (k = 511; k > 0; k = k - 1) begin
      r = (r * 1103515245 + 12345) & 32'h7fffffff; j = r % (k + 1);
      tmp = vec[512 + k]; vec[512 + k] = vec[512 + j]; vec[512 + j] = tmp;
    end
    pipe1 = 0; pipe2 = 0;
    for (k = 0; k < 1026; k = k + 1) begin
      @(negedge clk);
      if (k >= 2) begin
        n = n + 1;
        if ({qc4, qs} !== pipe2[8:5] + pipe2[4:1] + pipe2[0]) begin
          errs = errs + 1;
          $display("ERROR %0d + %0d + %0d : got %0d", pipe2[8:5], pipe2[4:1], pipe2[0], {qc4, qs});
        end
        if ((dut.c1 === dut.cb1) || (dut.c2 === dut.cb2) || (dut.c3 === dut.cb3) || (dut.G21 === dut.Gb21) ||
            (dut.T21 === dut.Tb21) || (dut.p !== ~dut.pb) || (dut.g !== ~dut.gb) || (dut.t !== ~dut.tb))
          rail_errs = rail_errs + 1;
      end
      pipe2 = pipe1;
      if (k < 1024) begin {a, b, c0} = vec[k]; pipe1 = vec[k]; end
    end
    $display("checked %0d results (512 natural + 512 shuffled): %0d sum errors, %0d dual-rail errors", n, errs, rail_errs);
    $finish;
  end
endmodule
