// Synthesizable MPW delivery top for OpenXiRang soc_mcu.
// Integrates SafeBootRom rescue FSM, XR-PWR-001 isolation sequencing,
// XR-DFT-001 8-bit serial scan chain, IEEE 1149.1 boundary-scan TAP, and MMIO GPIO.
module SocMcuMpw (
  input  wire       clk,
  input  wire       rst_n,
  input  wire       boot_rescue_i,
  input  wire       uart_rx_i,
  output wire       uart_tx_o,
  input  wire       spi_sck_i,
  input  wire       spi_mosi_i,
  input  wire       spi_cs_n_i,
  input  wire       scan_en_i,
  input  wire       scan_in_i,
  output wire       scan_out_o,
  input  wire       jtag_tck_i,
  input  wire       jtag_tms_i,
  input  wire       jtag_tdi_i,
  output wire       jtag_tdo_o,
  input  wire       pwr_req_off_i,
  output wire       sw_pwr_on_o,
  output wire       iso_en_o,
  output wire       ret_save_o,
  output wire       rescue_active_o,
  input  wire       mmio_we_i,
  input  wire [3:0] mmio_addr_i,
  input  wire [7:0] mmio_wdata_i,
  output reg  [7:0] mmio_rdata_o,
  input  wire [7:0] gpio_in_i,
  output wire [7:0] gpio_out_o,
  output wire [7:0] gpio_oe_o,
  output wire       irq_o
);
  localparam [31:0] JTAG_IDCODE = 32'h1052_0131;

  // SafeBootRom dual-path boot state machine (normal vs UART/SPI rescue)
  localparam [1:0] BS_RESET  = 2'd0;
  localparam [1:0] BS_NORMAL = 2'd1;
  localparam [1:0] BS_RESCUE = 2'd2;

  reg [1:0] boot_state_r;
  reg [7:0] rescue_shift_r;
  reg       spi_sck_d_r;

  // XR-PWR-001 switchable-domain sequencing: iso_en -> ret_save -> power gate off
  localparam [1:0] PW_ON      = 2'd0;
  localparam [1:0] PW_ISOLATE = 2'd1;
  localparam [1:0] PW_RETAIN  = 2'd2;
  localparam [1:0] PW_OFF     = 2'd3;

  reg [1:0] pwr_state_r;
  reg       iso_en_r;
  reg       ret_save_r;
  reg       sw_pwr_on_r;
  reg [7:0] sw_payload_r;

  // MMIO / GPIO / IRQ registers (gpio_out_r also forms the 8-bit XR-DFT-001 scan chain)
  reg [7:0] gpio_out_r;
  reg [7:0] gpio_dir_r;
  reg [7:0] irq_en_r;
  reg [7:0] irq_pend_r;
  reg [7:0] ret_shadow_r;

  wire [7:0] sw_domain_clamped = iso_en_r ? 8'h00 : sw_payload_r;

  // IEEE 1149.1 minimal synchronous TAP (BYPASS / IDCODE)
  reg [31:0] bscan_shift_r;
  reg [3:0]  tap_state_r;
  reg        jtag_tck_d_r;
  wire       tck_rise = jtag_tck_i && !jtag_tck_d_r;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      boot_state_r   <= BS_RESET;
      rescue_shift_r <= 8'h00;
      spi_sck_d_r    <= 1'b0;
      pwr_state_r    <= PW_ON;
      iso_en_r       <= 1'b0;
      ret_save_r     <= 1'b0;
      sw_pwr_on_r    <= 1'b1;
      sw_payload_r   <= 8'hA5;
      gpio_out_r     <= 8'h00;
      gpio_dir_r     <= 8'h00;
      irq_en_r       <= 8'h00;
      irq_pend_r     <= 8'h00;
      ret_shadow_r   <= 8'h00;
      bscan_shift_r  <= JTAG_IDCODE;
      tap_state_r    <= 4'd0;
      jtag_tck_d_r   <= 1'b0;
    end else begin
      spi_sck_d_r  <= spi_sck_i;
      jtag_tck_d_r <= jtag_tck_i;

      // SafeBootRom FSM
      if (boot_state_r == BS_RESET) begin
        boot_state_r <= boot_rescue_i ? BS_RESCUE : BS_NORMAL;
      end else if (boot_rescue_i) begin
        boot_state_r <= BS_RESCUE;
      end else begin
        boot_state_r <= BS_NORMAL;
      end

      if ((boot_state_r == BS_RESCUE) && !spi_cs_n_i && spi_sck_i && !spi_sck_d_r) begin
        rescue_shift_r <= {rescue_shift_r[6:0], spi_mosi_i};
      end

      // XR-PWR-001 power-down & wake-up sequencing (strictly ordered)
      case (pwr_state_r)
        PW_ON: begin
          iso_en_r    <= 1'b0;
          ret_save_r  <= 1'b0;
          sw_pwr_on_r <= 1'b1;
          if (pwr_req_off_i) begin
            iso_en_r    <= 1'b1;
            pwr_state_r <= PW_ISOLATE;
          end
        end
        PW_ISOLATE: begin
          iso_en_r     <= 1'b1;
          ret_save_r   <= 1'b1;
          ret_shadow_r <= sw_payload_r;
          pwr_state_r  <= PW_RETAIN;
        end
        PW_RETAIN: begin
          iso_en_r    <= 1'b1;
          ret_save_r  <= 1'b0;
          sw_pwr_on_r <= 1'b0;
          pwr_state_r <= PW_OFF;
        end
        PW_OFF: begin
          iso_en_r    <= 1'b1;
          ret_save_r  <= 1'b0;
          sw_pwr_on_r <= 1'b0;
          if (!pwr_req_off_i) begin
            sw_pwr_on_r  <= 1'b1;
            sw_payload_r <= ret_shadow_r;
            iso_en_r     <= 1'b0;
            pwr_state_r  <= PW_ON;
          end
        end
      endcase

      // XR-DFT-001 serial scan chain takes priority over functional MMIO updates
      if (scan_en_i) begin
        gpio_out_r <= {gpio_out_r[6:0], scan_in_i};
      end else if (mmio_we_i) begin
        case (mmio_addr_i)
          4'h0: gpio_out_r <= mmio_wdata_i;
          4'h1: gpio_dir_r <= mmio_wdata_i;
          4'h2: irq_en_r   <= mmio_wdata_i;
          4'h3: irq_pend_r <= irq_pend_r & ~mmio_wdata_i;
          4'h4: if (sw_pwr_on_r && !iso_en_r) sw_payload_r <= mmio_wdata_i;
          default: begin end
        endcase
      end else begin
        irq_pend_r <= irq_pend_r | (gpio_in_i & irq_en_r);
      end

      // Minimal IEEE 1149.1 TAP IDCODE shift engine
      if (tck_rise) begin
        if (jtag_tms_i) begin
          if (tap_state_r == 4'd0) begin
            bscan_shift_r <= JTAG_IDCODE;
          end else begin
            tap_state_r <= 4'd0;
          end
        end else begin
          tap_state_r   <= tap_state_r + 4'd1;
          bscan_shift_r <= {jtag_tdi_i, bscan_shift_r[31:1]};
        end
      end
    end
  end

  always @(*) begin
    case (mmio_addr_i)
      4'h0: mmio_rdata_o = gpio_out_r;
      4'h1: mmio_rdata_o = gpio_dir_r;
      4'h2: mmio_rdata_o = irq_en_r;
      4'h3: mmio_rdata_o = irq_pend_r;
      4'h4: mmio_rdata_o = sw_domain_clamped;
      4'h5: mmio_rdata_o = rescue_shift_r;
      4'h6: mmio_rdata_o = {4'h0, sw_pwr_on_r, iso_en_r, boot_state_r};
      4'h7: mmio_rdata_o = JTAG_IDCODE[7:0];
      default: mmio_rdata_o = 8'h00;
    endcase
  end

  assign uart_tx_o       = (boot_state_r == BS_RESCUE) ? uart_rx_i : gpio_out_r[0];
  assign scan_out_o      = gpio_out_r[7];
  assign jtag_tdo_o      = bscan_shift_r[0];
  assign sw_pwr_on_o     = sw_pwr_on_r;
  assign iso_en_o        = iso_en_r;
  assign ret_save_o      = ret_save_r;
  assign rescue_active_o = (boot_state_r == BS_RESCUE);
  assign gpio_out_o      = gpio_out_r;
  assign gpio_oe_o       = gpio_dir_r;
  assign irq_o           = |(irq_pend_r & irq_en_r);
endmodule
