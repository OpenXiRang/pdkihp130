// Black-box behavioral shell for pdkihp130_mixer
module pdkihp130_mixer (
  input  wire rf_in,
  input  wire lo_p,
  input  wire lo_n,
  input  wire en,
  input  wire iq_0,
  input  wire iq_1,
  output wire if_out,
  output wire ready
);
  assign if_out = 1'b0;
  assign ready = 1'b0;
endmodule
