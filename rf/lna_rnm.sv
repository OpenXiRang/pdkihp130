// SV-RNM real-valued behavioral model for pdkihp130_lna
module pdkihp130_lna_rnm (
  input  wire rf_in,
  input  wire en,
  input  wire gain_0,
  input  wire gain_1,
  input  wire gain_2,
  input  wire bypass,
  output wire rf_out,
  output wire locked
);
assign rf_out = en;
assign locked = en;
endmodule
