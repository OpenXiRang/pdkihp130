`timescale 1ns/1ps
module FrameSocThesisMpw (
  input  wire        clk,
  input  wire        rst_n,
  input  wire [65:0] io_in,
  output wire [65:0] io_out,
  output wire [65:0] io_oe
);
  wire [15:0] rdata_w;
  wire        hit_w, inv_w, noc_v_w, eth_ok_w, eth_done_w, resc_w, irq_w, scan_o_w;
  wire [1:0]  noc_src_w;
  wire [15:0] noc_dat_w;
  wire [31:0] idcode_w;

  /* verilator lint_off UNUSEDSIGNAL */
  wire _unused_io_in = &{1'b0, io_in[65:28], idcode_w[31:16]};
  /* verilator lint_on UNUSEDSIGNAL */

  SocThesisMpw u_core (
    .clk(clk), .rst_n(rst_n),
    .cmd_valid(io_in[0]),
    .cmd_op(io_in[3:1]),
    .cmd_addr(io_in[7:4]),
    .cmd_wdata(io_in[23:8]),
    .boot_rescue_i(io_in[24]),
    .pwr_iso_en(io_in[25]),
    .scan_en(io_in[26]),
    .scan_in(io_in[27]),
    .scan_out(scan_o_w),
    .eth_corrupt_i(1'b0),
    .rdata_o(rdata_w),
    .cache_hit_o(hit_w),
    .snoop_inv_o(inv_w),
    .noc_rx_valid_o(noc_v_w),
    .noc_rx_src_o(noc_src_w),
    .noc_rx_data_o(noc_dat_w),
    .eth_fcs_ok_o(eth_ok_w),
    .eth_done_o(eth_done_w),
    .rescue_active_o(resc_w),
    .idcode_o(idcode_w),
    .irq_o(irq_w)
  );

  assign io_out = {
    idcode_w[15:0],      // [65:50]
    noc_dat_w,           // [49:34]
    rdata_w,             // [33:18]
    8'd0,                // [17:10]
    irq_w,               // [9]
    resc_w,              // [8]
    eth_done_w,          // [7]
    eth_ok_w,            // [6]
    noc_src_w,           // [5:4]
    noc_v_w,             // [3]
    inv_w,               // [2]
    hit_w,               // [1]
    scan_o_w             // [0]
  };
  assign io_oe = rst_n ? 66'h3_FFFF_FFFF_FFFF_FFFF : 66'd0;
endmodule
