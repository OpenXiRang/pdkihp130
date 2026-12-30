// Black-box behavioral shell for pdkihp130_comp
module pdkihp130_comp (
  input  wire vin_p,
  input  wire vin_n,
  input  wire clk,
  input  wire hyst_0,
  input  wire hyst_1,
  output wire dout
);
  assign dout = 1'b0;
endmodule
