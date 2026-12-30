// SV-RNM real-valued behavioral model for pdkihp130_pa
module pdkihp130_pa_rnm (
  input  wire rf_in,
  input  wire tx_en,
  input  wire pwr_0,
  input  wire pwr_1,
  input  wire ramp_en,
  output wire rf_out,
  output wire pa_ready,
  output wire vswr_fault
);
assign rf_out = tx_en;
assign pa_ready = tx_en;
assign vswr_fault = 1'b0;
endmodule
