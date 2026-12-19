`timescale 1ps/1fs
module pdkihp130_power_stage_rnm (ph_0, ph_1, ph_2, ph_3, vout_low, oc_fault);
  input ph_0;
  input ph_1;
  input ph_2;
  input ph_3;
  output reg vout_low;
  output reg oc_fault;
  real vdd_v = 1.2;
  always @(*) begin
    vout_low = ph_0;
    oc_fault = 1'b0;
  end
endmodule
