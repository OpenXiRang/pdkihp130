// SV-RNM real-valued behavioral model for pdkihp130_sar_cdac
module pdkihp130_sar_cdac_rnm (
  input  wire vin,
  input  wire vref,
  input  wire sample_en,
  input  wire code_0,
  input  wire code_1,
  input  wire code_2,
  input  wire code_3,
  input  wire code_4,
  input  wire code_5,
  input  wire code_6,
  input  wire code_7,
  input  wire code_8,
  input  wire code_9,
  input  wire code_10,
  input  wire code_11,
  output wire vdac
);
assign vdac = sample_en ? vin : vref;
endmodule
