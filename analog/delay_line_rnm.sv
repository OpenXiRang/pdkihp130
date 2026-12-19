`timescale 1ps/1fs
module pdkihp130_delay_line_rnm (clk_in, tune_0, tune_1, tap_0, tap_1, tap_2, tap_3);
  input clk_in;
  input tune_0;
  input tune_1;
  output reg tap_0;
  output reg tap_1;
  output reg tap_2;
  output reg tap_3;
  real vdd_v = 1.2;
  always @(*) begin
    tap_0 = clk_in;
    tap_1 = 1'b0;
    tap_2 = 1'b0;
    tap_3 = 1'b0;
  end
endmodule
