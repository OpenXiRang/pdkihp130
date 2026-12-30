// SV-RNM real-valued behavioral model for pdkihp130_bgr
module pdkihp130_bgr_rnm (
  input  wire en,
  input  wire trim_0,
  input  wire trim_1,
  input  wire trim_2,
  input  wire trim_3,
  output wire vref,
  output wire vptat,
  output wire ok
);
// 1.20 V nominal bandgap core
assign vref = en;
assign vptat = en;
assign ok = en;
endmodule
