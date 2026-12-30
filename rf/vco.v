// Black-box behavioral shell for pdkihp130_vco
module pdkihp130_vco (
  input  wire en,
  input  wire freq_0,
  input  wire freq_1,
  input  wire cap_0,
  input  wire cap_1,
  output wire lo_p,
  output wire lo_n,
  output wire pll_lock
);
  assign lo_p = 1'b0;
  assign lo_n = 1'b0;
  assign pll_lock = 1'b0;
endmodule
