// Black-box behavioral shell for pdkihp130_bgr
module pdkihp130_bgr (
  input  wire en,
  input  wire trim_0,
  input  wire trim_1,
  input  wire trim_2,
  input  wire trim_3,
  output wire vref,
  output wire vptat,
  output wire ok
);
  assign vref = 1'b0;
  assign vptat = 1'b0;
  assign ok = 1'b0;
endmodule
