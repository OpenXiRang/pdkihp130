// SV-RNM real-valued behavioral model for pdkihp130_mixer
module pdkihp130_mixer_rnm (
  input  wire rf_in,
  input  wire lo_p,
  input  wire lo_n,
  input  wire en,
  input  wire iq_0,
  input  wire iq_1,
  output wire if_out,
  output wire ready
);
assign if_out = en;
assign ready = en;
endmodule
