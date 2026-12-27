module pdkihp130_serdes_diffio_rnm (
  input logic tx_diff_en,
  input logic term50_en,
  input logic cm_en,
  inout logic pad_p,
  inout logic pad_n,
  output logic los
);
  assign los = !(tx_diff_en && term50_en && cm_en);
endmodule
