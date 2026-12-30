// Black-box behavioral shell for pdkihp130_lna
module pdkihp130_lna (
  input  wire rf_in,
  input  wire en,
  input  wire gain_0,
  input  wire gain_1,
  input  wire gain_2,
  input  wire bypass,
  output wire rf_out,
  output wire locked
);
  assign rf_out = 1'b0;
  assign locked = 1'b0;
endmodule
