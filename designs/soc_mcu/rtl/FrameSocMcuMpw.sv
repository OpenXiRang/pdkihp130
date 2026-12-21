// ECOS mpc-frame 5-port 66-bit payload wrapper for SocMcuMpw.
// Releases all 66 bidirectional pads (io_oe == 66'b0) whenever reset is asserted.
module FrameSocMcuMpw (
  input  wire        clock,
  input  wire        reset,
  input  wire [65:0] io_in,
  output wire [65:0] io_out,
  output wire [65:0] io_oe
);
  wire       rst_n = !reset;
  wire       uart_tx;
  wire       scan_out;
  wire       jtag_tdo;
  wire       sw_pwr_on;
  wire       iso_en;
  wire       ret_save;
  wire       rescue_active;
  wire [7:0] mmio_rdata;
  wire [7:0] gpio_out;
  wire [7:0] gpio_oe_int;
  wire       irq;

  SocMcuMpw u_core (
    .clk             (clock),
    .rst_n           (rst_n),
    .boot_rescue_i   (io_in[8]),
    .uart_rx_i       (io_in[9]),
    .uart_tx_o       (uart_tx),
    .spi_sck_i       (io_in[11]),
    .spi_mosi_i      (io_in[12]),
    .spi_cs_n_i      (io_in[13]),
    .scan_en_i       (io_in[16]),
    .scan_in_i       (io_in[17]),
    .scan_out_o      (scan_out),
    .jtag_tck_i      (io_in[20]),
    .jtag_tms_i      (io_in[21]),
    .jtag_tdi_i      (io_in[22]),
    .jtag_tdo_o      (jtag_tdo),
    .pwr_req_off_i   (io_in[24]),
    .sw_pwr_on_o     (sw_pwr_on),
    .iso_en_o        (iso_en),
    .ret_save_o      (ret_save),
    .rescue_active_o (rescue_active),
    .mmio_we_i       (io_in[28]),
    .mmio_addr_i     (io_in[32:29]),
    .mmio_wdata_i    (io_in[40:33]),
    .mmio_rdata_o    (mmio_rdata),
    .gpio_in_i       (io_in[7:0]),
    .gpio_out_o      (gpio_out),
    .gpio_oe_o       (gpio_oe_int),
    .irq_o           (irq)
  );

  // Explicit bit-sliced mapping (zero width ambiguity):
  //   [7:0]   gpio bidir       [10] uart_tx       [14] rescue_active
  //   [18]    scan_out         [23] jtag_tdo      [24] sw_pwr_on
  //   [25]    iso_en           [26] ret_save      [27] irq
  //   [48:41] mmio_rdata       [65:49] reserved 0
  wire [65:0] drv_out;
  wire [65:0] drv_oe;

  assign drv_out = {17'b0, mmio_rdata, 13'b0, irq, ret_save, iso_en, sw_pwr_on, jtag_tdo, 4'b0, scan_out, 3'b0, rescue_active, 3'b0, uart_tx, 2'b0, gpio_out};
  assign drv_oe  = {17'b0, 8'hFF,      13'b0, 4'b1111,                          1'b1,     4'b0, 1'b1,     3'b0, 1'b1,          3'b0, 1'b1,    2'b0, gpio_oe_int};

  assign io_out = reset ? 66'b0 : drv_out;
  assign io_oe  = reset ? 66'b0 : drv_oe;

  /* verilator lint_off UNUSEDSIGNAL */
  wire _unused_io_in = &{1'b0, io_in[65:41], io_in[27:25], io_in[23], io_in[19:18], io_in[15:14], io_in[10]};
  /* verilator lint_on UNUSEDSIGNAL */
endmodule
