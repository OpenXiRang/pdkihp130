// SV-RNM real-valued behavioral model for pdkihp130_por
module pdkihp130_por_rnm (
  input  wire thr_0,
  input  wire thr_1,
  output wire rst_n,
  output wire pok
);
assign rst_n = 1'b1;
assign pok = 1'b1;
endmodule
