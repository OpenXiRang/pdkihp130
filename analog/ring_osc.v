(* keep = "true", dont_touch = "true" *)
module pdkihp130_ring_osc (en, trim_0, trim_1, osc_out);
  input en;
  input trim_0;
  input trim_1;
  output osc_out;
  // dont_touch sg13g2 standard-cell leaf (sg13g2_inv_1/sg13g2_dlygate4sd1_1)
  assign osc_out = en;
endmodule
