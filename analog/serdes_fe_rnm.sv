module pdkihp130_serdes_fe_rnm (
  input logic tx_seg_0,
  input logic tx_seg_1,
  input logic tx_seg_2,
  input logic tx_seg_3,
  input logic elec_idle,
  input logic vref_0,
  input logic vref_1,
  input logic vref_2,
  input logic vref_3,
  input logic vref_4,
  input logic vref_5,
  input logic rx_p,
  input logic rx_n,
  output logic rx_out_0,
  output logic rx_out_1,
  output logic rx_out_2,
  output logic rx_out_3
);
  assign rx_out_0 = elec_idle ? 1'b0 : rx_p;
  assign rx_out_1 = elec_idle ? 1'b0 : rx_n;
  assign rx_out_2 = elec_idle ? 1'b0 : tx_seg_0;
  assign rx_out_3 = elec_idle ? 1'b0 : vref_0;
endmodule
