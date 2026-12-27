(* keep = "true", dont_touch = "true" *)
module pdkihp130_serdes_diffio (tx_diff_en, term50_en, cm_en, pad_p, pad_n, los);
  input tx_diff_en;
  input term50_en;
  input cm_en;
  inout pad_p;
  inout pad_n;
  output los;
  assign los = !(tx_diff_en && term50_en && cm_en);
endmodule
