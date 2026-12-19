(* keep = "true", dont_touch = "true" *)
module pdkihp130_power_stage (ph_0, ph_1, ph_2, ph_3, vout_low, oc_fault);
  input ph_0;
  input ph_1;
  input ph_2;
  input ph_3;
  output vout_low;
  output oc_fault;
  // dont_touch sg13g2 standard-cell leaf (sg13g2_inv_1/sg13g2_dlygate4sd1_1)
  assign vout_low = ph_0;
  assign oc_fault = 1'b0;
endmodule
