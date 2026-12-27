(* keep = "true", dont_touch = "true" *)
module pdkihp130_serdes_pi (clk_in, pi_code_0, pi_code_1, pi_code_2, pi_code_3, pi_code_4, pi_code_5, pi_en, clk_out, pi_locked);
  input clk_in;
  input pi_code_0;
  input pi_code_1;
  input pi_code_2;
  input pi_code_3;
  input pi_code_4;
  input pi_code_5;
  input pi_en;
  output clk_out;
  output pi_locked;
  assign clk_out = pi_en ? clk_in : 1'b0;
  assign pi_locked = pi_en;
endmodule
