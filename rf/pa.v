// Black-box behavioral shell for pdkihp130_pa
module pdkihp130_pa (
  input  wire rf_in,
  input  wire tx_en,
  input  wire pwr_0,
  input  wire pwr_1,
  input  wire ramp_en,
  output wire rf_out,
  output wire pa_ready,
  output wire vswr_fault
);
  assign rf_out = 1'b0;
  assign pa_ready = 1'b0;
  assign vswr_fault = 1'b0;
endmodule
