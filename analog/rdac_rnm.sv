// SV-RNM real-valued behavioral model for pdkihp130_rdac
module pdkihp130_rdac_rnm (
  input  wire vref,
  input  wire en,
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
  output wire vout
);
assign vout = en ? vref : 1'b0;
endmodule
