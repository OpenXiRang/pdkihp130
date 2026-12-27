module pdkihp130_serdes_pi_rnm (
  input logic clk_in,
  input logic pi_code_0,
  input logic pi_code_1,
  input logic pi_code_2,
  input logic pi_code_3,
  input logic pi_code_4,
  input logic pi_code_5,
  input logic pi_en,
  output logic clk_out,
  output logic pi_locked
);
  assign clk_out = pi_en ? clk_in : 1'b0;
  assign pi_locked = pi_en;
endmodule
