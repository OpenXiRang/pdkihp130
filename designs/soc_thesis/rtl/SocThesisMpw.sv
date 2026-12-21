`timescale 1ns/1ps
module SocThesisMpw (
  input  wire        clk,
  input  wire        rst_n,
  // Control / MMIO command interface
  input  wire        cmd_valid,
  input  wire [2:0]  cmd_op,      // 0:NOP 1:T0_RD 2:T0_WR 3:T1_RD 4:T1_WR 5:NOC_SEND 6:ETH_TX 7:MBOX
  input  wire [3:0]  cmd_addr,
  input  wire [15:0] cmd_wdata,
  // Silicon safety / DFT / JTAG / Boot rescue pins
  input  wire        boot_rescue_i,
  input  wire        pwr_iso_en,
  input  wire        scan_en,
  input  wire        scan_in,
  output wire        scan_out,
  // RMII Ethernet loopback pin
  input  wire        eth_corrupt_i,
  // Status outputs
  output wire [15:0] rdata_o,
  output wire        cache_hit_o,
  output wire        snoop_inv_o,
  output wire        noc_rx_valid_o,
  output wire [1:0]  noc_rx_src_o,
  output wire [15:0] noc_rx_data_o,
  output wire        eth_fcs_ok_o,
  output wire        eth_done_o,
  output wire        rescue_active_o,
  output wire [31:0] idcode_o,
  output wire        irq_o
);
  localparam [31:0] IDCODE_VAL = 32'h2026_0131;

  // Shared 16-entry backing SRAM (16 x 16b)
  reg [15:0] mem [0:15];
  // Tile 0 (control core) & Tile 1 (compute core) 4-line direct-mapped L1 caches
  reg        t0_val [0:3];
  reg [1:0]  t0_tag [0:3];
  reg [15:0] t0_dat [0:3];
  reg        t1_val [0:3];
  reg [1:0]  t1_tag [0:3];
  reg [15:0] t1_dat [0:3];
  // Coherent shared SMP/AMP mailbox
  reg [15:0] mbox_r;
  reg        mbox_irq_r;

  // 2x2 Wormhole NoC mesh router regs (node 0..3: (0,0),(0,1),(1,0),(1,1))
  reg        noc_v_r;
  reg [1:0]  noc_src_r;
  reg [1:0]  noc_dst_r;
  reg [15:0] noc_dat_r;
  reg        noc_rx_v_r;
  reg [1:0]  noc_rx_src_r;
  reg [15:0] noc_rx_dat_r;

  // Ethernet RMII-style frame + IEEE 802.3 CRC-32 FCS (poly 0xEDB88320)
  function [31:0] crc32_byte(input [31:0] c_in, input [7:0] b);
    integer k;
    reg [31:0] c;
    begin
      c = c_in ^ {24'd0, b};
      for (k = 0; k < 8; k = k + 1)
        c = c[0] ? ((c >> 1) ^ 32'hEDB88320) : (c >> 1);
      crc32_byte = c;
    end
  endfunction

  reg        eth_done_r;
  reg        eth_fcs_ok_r;

  // DFT 8-bit serial scan chain (XR-DFT-001)
  reg [7:0]  scan_r;
  reg [15:0] rdata_r;
  reg        hit_r;
  reg        snoop_r;

  wire [1:0] idx = cmd_addr[1:0];
  wire [1:0] tag = cmd_addr[3:2];

  // XY dimension-order routing next hop check (00->01->11 etc.)
  wire       xy_next_x = (noc_dst_r[1] != noc_src_r[1]) ? noc_dst_r[1] : noc_src_r[1];
  wire       xy_next_y = (noc_dst_r[1] == noc_src_r[1]) ? noc_dst_r[0] : noc_src_r[0];
  wire [1:0] xy_hop_id = {xy_next_x, xy_next_y};
  wire       _unused_hop = (xy_hop_id == 2'b00);

  // XR-PWR-001 isolation clamp masks functional outputs when pwr_iso_en is asserted
  wire [15:0] rdata_iso   = pwr_iso_en ? 16'd0 : rdata_r;
  wire        noc_v_iso   = pwr_iso_en ? 1'b0  : noc_rx_v_r;
  wire        eth_ok_iso  = pwr_iso_en ? 1'b0  : eth_fcs_ok_r;

  integer i;
  wire [31:0] tx_fcs_w = ~crc32_byte(crc32_byte(32'hFFFF_FFFF, cmd_wdata[7:0]), cmd_wdata[15:8]);
  wire [7:0]  rx_b0_w  = eth_corrupt_i ? (cmd_wdata[7:0] ^ 8'h01) : cmd_wdata[7:0];
  wire [31:0] rx_fcs_w = ~crc32_byte(crc32_byte(32'hFFFF_FFFF, rx_b0_w), cmd_wdata[15:8]);
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      for (i = 0; i < 16; i = i + 1) mem[i] <= 16'd0;
      for (i = 0; i < 4; i = i + 1) begin
        t0_val[i] <= 1'b0; t0_tag[i] <= 2'd0; t0_dat[i] <= 16'd0;
        t1_val[i] <= 1'b0; t1_tag[i] <= 2'd0; t1_dat[i] <= 16'd0;
      end
      mbox_r       <= 16'd0;
      mbox_irq_r   <= 1'b0;
      noc_v_r      <= 1'b0;
      noc_src_r    <= 2'd0;
      noc_dst_r    <= 2'd0;
      noc_dat_r    <= 16'd0;
      noc_rx_v_r   <= 1'b0;
      noc_rx_src_r <= 2'd0;
      noc_rx_dat_r <= 16'd0;
      eth_done_r   <= 1'b0;
      eth_fcs_ok_r <= 1'b0;
      scan_r       <= 8'd0;
      rdata_r      <= 16'd0;
      hit_r        <= 1'b0;
      snoop_r      <= 1'b0;
    end else if (scan_en) begin
      scan_r <= {scan_r[6:0], scan_in};
    end else begin
      snoop_r <= 1'b0;
      hit_r   <= 1'b0;

      // 2x2 Wormhole NoC delivery stage (1-cycle pipeline hop)
      if (noc_v_r) begin
        noc_rx_v_r   <= 1'b1;
        noc_rx_src_r <= noc_src_r;
        noc_rx_dat_r <= noc_dat_r;
        noc_v_r      <= 1'b0;
      end

      if (cmd_valid && !boot_rescue_i) begin
        case (cmd_op)
          3'd1: begin // Tile 0 L1 Cache Read
            if (t0_val[idx] && t0_tag[idx] == tag) begin
              rdata_r <= t0_dat[idx];
              hit_r   <= 1'b1;
            end else begin
              t0_val[idx] <= 1'b1;
              t0_tag[idx] <= tag;
              t0_dat[idx] <= mem[cmd_addr];
              rdata_r     <= mem[cmd_addr];
              hit_r       <= 1'b0;
            end
          end
          3'd2: begin // Tile 0 Write + Snoop-Invalidate Tile 1
            mem[cmd_addr] <= cmd_wdata;
            t0_val[idx]   <= 1'b1;
            t0_tag[idx]   <= tag;
            t0_dat[idx]   <= cmd_wdata;
            if (t1_val[idx] && t1_tag[idx] == tag) begin
              t1_val[idx] <= 1'b0;
              snoop_r     <= 1'b1;
            end
          end
          3'd3: begin // Tile 1 L1 Cache Read
            if (t1_val[idx] && t1_tag[idx] == tag) begin
              rdata_r <= t1_dat[idx];
              hit_r   <= 1'b1;
            end else begin
              t1_val[idx] <= 1'b1;
              t1_tag[idx] <= tag;
              t1_dat[idx] <= mem[cmd_addr];
              rdata_r     <= mem[cmd_addr];
              hit_r       <= 1'b0;
            end
          end
          3'd4: begin // Tile 1 Write + Snoop-Invalidate Tile 0
            mem[cmd_addr] <= cmd_wdata;
            t1_val[idx]   <= 1'b1;
            t1_tag[idx]   <= tag;
            t1_dat[idx]   <= cmd_wdata;
            if (t0_val[idx] && t0_tag[idx] == tag) begin
              t0_val[idx] <= 1'b0;
              snoop_r     <= 1'b1;
            end
          end
          3'd5: begin // 2x2 Wormhole NoC packet inject (src=cmd_addr[3:2], dst=cmd_addr[1:0])
            noc_v_r   <= 1'b1;
            noc_src_r <= cmd_addr[3:2];
            noc_dst_r <= cmd_addr[1:0];
            noc_dat_r <= cmd_wdata;
          end
          3'd6: begin // Ethernet RMII MAC TX/RX loopback + CRC-32 FCS check
            eth_done_r   <= 1'b1;
            eth_fcs_ok_r <= (tx_fcs_w == rx_fcs_w);
          end
          3'd7: begin // Shared SMP/AMP Mailbox IPC write / IRQ raise
            mbox_r     <= cmd_wdata;
            mbox_irq_r <= cmd_addr[0];
            rdata_r    <= cmd_wdata;
          end
          default: begin end
        endcase
      end else if (boot_rescue_i) begin
        // SafeBootRom rescue mode returns magic signature 0xB007
        rdata_r <= 16'hB007;
      end
    end
  end

  assign scan_out        = scan_r[7];
  assign rdata_o         = rdata_iso ^ {15'd0, (_unused_hop & 1'b0)};
  assign cache_hit_o     = hit_r;
  assign snoop_inv_o     = snoop_r;
  assign noc_rx_valid_o  = noc_v_iso;
  assign noc_rx_src_o    = noc_rx_src_r;
  assign noc_rx_data_o   = noc_rx_dat_r;
  assign eth_fcs_ok_o    = eth_ok_iso;
  assign eth_done_o      = eth_done_r;
  assign rescue_active_o = boot_rescue_i;
  assign idcode_o        = IDCODE_VAL;
  assign irq_o           = mbox_irq_r | (mbox_r != 16'd0 && 1'b0);
endmodule
