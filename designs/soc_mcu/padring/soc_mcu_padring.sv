module SocMcuMpw_padring (
  inout  wire pad_gpio_0,
  inout  wire pad_gpio_1,
  inout  wire pad_gpio_2,
  inout  wire pad_gpio_3,
  inout  wire pad_gpio_4,
  inout  wire pad_gpio_5,
  inout  wire pad_gpio_6,
  inout  wire pad_gpio_7,
  input  wire pad_clk,
  input  wire pad_rst_n,
  input  wire pad_boot_rescue_i,
  input  wire pad_uart_rx_i,
  output wire pad_uart_tx_o,
  input  wire pad_spi_sck_i,
  input  wire pad_spi_mosi_i,
  input  wire pad_spi_cs_n_i,
  output wire pad_irq_o,
  input  wire pad_scan_en_i,
  input  wire pad_scan_in_i,
  output wire pad_scan_out_o,
  input  wire pad_jtag_tck_i,
  input  wire pad_jtag_tms_i,
  input  wire pad_jtag_tdi_i,
  output wire pad_jtag_tdo_o,
  input  wire pad_pwr_req_off_i,
  output wire pad_sw_pwr_on_o,
  output wire pad_iso_en_o,
  output wire pad_ret_save_o,
  output wire pad_rescue_active_o
);
  // slot north: io_vdd_n0 (power, IO_VDD_3V3, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_0 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_1 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_2 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_3 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: io_vss_n0 (ground, IO_VSS, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: io_vdd_n1 (power, IO_VDD_3V3, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_4 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_5 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_6 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: gpio_7 (bidir, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot north: io_vss_n1 (ground, IO_VSS, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: io_vdd_s0 (power, IO_VDD_3V3, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: clk (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: rst_n (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: boot_rescue_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: uart_rx_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: uart_tx_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: io_vss_s0 (ground, IO_VSS, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: io_vdd_s1 (power, IO_VDD_3V3, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: spi_sck_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: spi_mosi_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: spi_cs_n_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: irq_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot south: io_vss_s1 (ground, IO_VSS, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: io_vdd_e0 (power, IO_VDD_3V3, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: scan_en_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: scan_in_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: scan_out_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: jtag_tck_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: jtag_tms_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: jtag_tdi_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: jtag_tdo_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot east: io_vss_e0 (ground, IO_VSS, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: io_vdd_w0 (power, IO_VDD_3V3, 0mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: pwr_req_off_i (input, IO_VDD_3V3, 4mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: sw_pwr_on_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: iso_en_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: ret_save_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: rescue_active_o (output, IO_VDD_3V3, 8mA, cell=sg13g2_IOPadInOut30mA)
  // slot west: io_vss_w0 (ground, IO_VSS, 0mA, cell=sg13g2_IOPadInOut30mA)
  // auto-instances: 4x Corner, Filler, PowerCut, SealRing, mkBoundaryScanRing (target=pdkihp130)
endmodule
