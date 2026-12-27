(* keep = "true", dont_touch = "true" *)
module pdkihp130_serdes_fe (tx_seg_0, tx_seg_1, tx_seg_2, tx_seg_3, elec_idle, vref_0, vref_1, vref_2, vref_3, vref_4, vref_5, rx_p, rx_n, rx_out_0, rx_out_1, rx_out_2, rx_out_3);
  input tx_seg_0;
  input tx_seg_1;
  input tx_seg_2;
  input tx_seg_3;
  input elec_idle;
  input vref_0;
  input vref_1;
  input vref_2;
  input vref_3;
  input vref_4;
  input vref_5;
  input rx_p;
  input rx_n;
  output rx_out_0;
  output rx_out_1;
  output rx_out_2;
  output rx_out_3;
  assign rx_out_0 = elec_idle ? 1'b0 : rx_p;
  assign rx_out_1 = elec_idle ? 1'b0 : rx_n;
  assign rx_out_2 = elec_idle ? 1'b0 : tx_seg_0;
  assign rx_out_3 = elec_idle ? 1'b0 : vref_0;
endmodule
