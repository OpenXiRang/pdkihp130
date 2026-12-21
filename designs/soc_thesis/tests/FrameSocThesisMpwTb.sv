`timescale 1ns/1ps
module FrameSocThesisMpwTb;
  reg clk=0, rst_n=0;
  reg [65:0] io_in=0;
  wire [65:0] io_out, io_oe;
  always #5 clk = ~clk;
  FrameSocThesisMpw dut (.clk(clk), .rst_n(rst_n), .io_in(io_in), .io_out(io_out), .io_oe(io_oe));
  initial begin
    #1;
    if (io_oe !== 66'd0) $fatal(1, "Frame reset io_oe nonzero");
    #12; rst_n = 1; #10;
    if (io_oe !== 66'h3_FFFF_FFFF_FFFF_FFFF) $fatal(1, "Frame active io_oe wrong");
    $display("PASS FrameSocThesisMpwTb");
    $finish(0);
  end
endmodule
