// SV-RNM real-valued behavioral model for pdkihp130_comp
module pdkihp130_comp_rnm (
  input  wire vin_p,
  input  wire vin_n,
  input  wire clk,
  input  wire hyst_0,
  input  wire hyst_1,
  output wire dout
);
assign dout = (vin_p >= vin_n);
endmodule
