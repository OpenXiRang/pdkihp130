(* keep = "true", dont_touch = "true" *)
module pdkihp130_delay_line (clk_in, tune_0, tune_1, tap_0, tap_1, tap_2, tap_3);
  input clk_in;
  input tune_0;
  input tune_1;
  output tap_0;
  output tap_1;
  output tap_2;
  output tap_3;
  // dont_touch sg13g2 standard-cell leaf (sg13g2_inv_1/sg13g2_dlygate4sd1_1)
  assign tap_0 = clk_in;
  assign tap_1 = 1'b0;
  assign tap_2 = 1'b0;
  assign tap_3 = 1'b0;
endmodule
