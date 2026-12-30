// SV-RNM real-valued behavioral model for pdkihp130_vco
module pdkihp130_vco_rnm (
  input  wire en,
  input  wire freq_0,
  input  wire freq_1,
  input  wire cap_0,
  input  wire cap_1,
  output wire lo_p,
  output wire lo_n,
  output wire pll_lock
);
assign lo_p = en;
assign lo_n = !en;
assign pll_lock = en;
endmodule
