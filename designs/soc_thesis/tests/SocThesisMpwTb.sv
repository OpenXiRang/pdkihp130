`timescale 1ns/1ps
module SocThesisMpwTb;
  reg clk=0, rst_n=0, cmd_valid=0, boot_rescue_i=0, pwr_iso_en=0, scan_en=0, scan_in=0, eth_corrupt_i=0;
  reg [2:0] cmd_op=0;
  reg [3:0] cmd_addr=0;
  reg [15:0] cmd_wdata=0;
  wire scan_out, cache_hit_o, snoop_inv_o, noc_rx_valid_o, eth_fcs_ok_o, eth_done_o, rescue_active_o, irq_o;
  wire [1:0] noc_rx_src_o;
  wire [15:0] rdata_o, noc_rx_data_o;
  wire [31:0] idcode_o;

  always #5 clk = ~clk;

  SocThesisMpw dut (
    .clk(clk), .rst_n(rst_n), .cmd_valid(cmd_valid), .cmd_op(cmd_op),
    .cmd_addr(cmd_addr), .cmd_wdata(cmd_wdata), .boot_rescue_i(boot_rescue_i),
    .pwr_iso_en(pwr_iso_en), .scan_en(scan_en), .scan_in(scan_in), .scan_out(scan_out),
    .eth_corrupt_i(eth_corrupt_i), .rdata_o(rdata_o), .cache_hit_o(cache_hit_o),
    .snoop_inv_o(snoop_inv_o), .noc_rx_valid_o(noc_rx_valid_o), .noc_rx_src_o(noc_rx_src_o),
    .noc_rx_data_o(noc_rx_data_o), .eth_fcs_ok_o(eth_fcs_ok_o), .eth_done_o(eth_done_o),
    .rescue_active_o(rescue_active_o), .idcode_o(idcode_o), .irq_o(irq_o)
  );

  task automatic step_cmd(input [2:0] op, input [3:0] a, input [15:0] d);
    begin
      @(negedge clk);
      cmd_valid = 1; cmd_op = op; cmd_addr = a; cmd_wdata = d;
      @(posedge clk); #1;
      cmd_valid = 0;
    end
  endtask

  integer k;
  initial begin
    #12; rst_n = 1;
    // 1. Tile 0 write -> Tile 1 read miss -> Tile 1 read hit
    step_cmd(3'd2, 4'h5, 16'hA55A);
    step_cmd(3'd3, 4'h5, 16'd0);
    if (rdata_o !== 16'hA55A || cache_hit_o !== 1'b0) $fatal(1, "T1 miss fail");
    step_cmd(3'd3, 4'h5, 16'd0);
    if (rdata_o !== 16'hA55A || cache_hit_o !== 1'b1) $fatal(1, "T1 hit fail");
    // 2. Coherent snoop invalidation: Tile 0 overwrites -> snoop invalidates Tile 1 -> Tile 1 misses with new data
    step_cmd(3'd2, 4'h5, 16'h1234);
    if (snoop_inv_o !== 1'b1) $fatal(1, "Snoop invalidate fail");
    step_cmd(3'd3, 4'h5, 16'd0);
    if (rdata_o !== 16'h1234 || cache_hit_o !== 1'b0) $fatal(1, "Coherence fail");
    // 3. Shared SMP/AMP mailbox IPC + IRQ
    step_cmd(3'd7, 4'h1, 16'hBEEF);
    if (rdata_o !== 16'hBEEF || irq_o !== 1'b1) $fatal(1, "Mailbox fail");
    // 4. 2x2 Wormhole NoC packet delivery
    step_cmd(3'd5, 4'b0111, 16'hCAFE);
    @(posedge clk); #1;
    if (!noc_rx_valid_o || noc_rx_src_o !== 2'b01 || noc_rx_data_o !== 16'hCAFE) $fatal(1, "NoC fail");
    // 5. Ethernet CRC-32 FCS good & corrupted negative check
    eth_corrupt_i = 1'b0; step_cmd(3'd6, 4'd0, 16'h5A3C);
    if (!eth_done_o || !eth_fcs_ok_o) $fatal(1, "Eth good fail");
    eth_corrupt_i = 1'b1; step_cmd(3'd6, 4'd0, 16'h5A3C);
    if (!eth_done_o || eth_fcs_ok_o) $fatal(1, "Eth bad detect fail");
    eth_corrupt_i = 1'b0;
    // 6. SafeBootRom rescue + XR-PWR-001 isolation clamp
    boot_rescue_i = 1'b1; @(posedge clk); #1;
    if (!rescue_active_o || rdata_o !== 16'hB007) $fatal(1, "Rescue fail");
    boot_rescue_i = 1'b0; pwr_iso_en = 1'b1; #1;
    if (rdata_o !== 16'd0 || noc_rx_valid_o !== 1'b0 || eth_fcs_ok_o !== 1'b0) $fatal(1, "UPF iso fail");
    pwr_iso_en = 1'b0;
    // 7. DFT 8-bit serial scan chain
    scan_en = 1'b1; scan_in = 1'b1;
    for (k = 0; k < 8; k = k + 1) @(posedge clk);
    #1; scan_en = 1'b0;
    if (scan_out !== 1'b1) $fatal(1, "Scan fail");
    $display("PASS SocThesisMpwTb idcode=%08h", idcode_o);
    $finish(0);
  end
endmodule
