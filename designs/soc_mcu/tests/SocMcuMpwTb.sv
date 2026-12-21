`timescale 1ns/1ps
module SocMcuMpwTb;
  reg clk = 0;
  reg rst_n = 0;
  reg boot_rescue_i = 0;
  reg uart_rx_i = 1;
  wire uart_tx_o;
  reg spi_sck_i = 0, spi_mosi_i = 0, spi_cs_n_i = 1;
  reg scan_en_i = 0, scan_in_i = 0;
  wire scan_out_o;
  reg jtag_tck_i = 0, jtag_tms_i = 1, jtag_tdi_i = 0;
  wire jtag_tdo_o;
  reg pwr_req_off_i = 0;
  wire sw_pwr_on_o, iso_en_o, ret_save_o, rescue_active_o;
  reg mmio_we_i = 0;
  reg [3:0] mmio_addr_i = 0;
  reg [7:0] mmio_wdata_i = 0;
  wire [7:0] mmio_rdata_o;
  reg [7:0] gpio_in_i = 0;
  wire [7:0] gpio_out_o, gpio_oe_o;
  wire irq_o;

  integer i;
  reg [7:0] shifted;
  reg [31:0] idcode_cap;

  SocMcuMpw uut (.*);
  always #5 clk = ~clk;

  task automatic mmio_write(input [3:0] addr, input [7:0] data);
    begin
      mmio_we_i = 1'b1; mmio_addr_i = addr; mmio_wdata_i = data;
      @(posedge clk); #1;
      mmio_we_i = 1'b0;
    end
  endtask

  initial begin
    repeat (2) @(posedge clk);
    rst_n = 1'b1;
    @(posedge clk); #1;

    // 1. MMIO GPIO + IRQ write/readback
    mmio_write(4'h0, 8'h3C);
    mmio_write(4'h1, 8'hFF);
    if (gpio_out_o !== 8'h3C || gpio_oe_o !== 8'hFF) begin
      $display("FAIL_GPIO out=%h oe=%h", gpio_out_o, gpio_oe_o); $fatal(1);
    end
    mmio_addr_i = 4'h0; #1;
    if (mmio_rdata_o !== 8'h3C) begin
      $display("FAIL_MMIO_RD got=%h", mmio_rdata_o); $fatal(1);
    end

    // 2. IRQ enable + trigger + W1C clear
    mmio_write(4'h2, 8'h04);
    gpio_in_i = 8'h04; @(posedge clk); #1;
    if (irq_o !== 1'b1) begin $display("FAIL_IRQ_ASSERT"); $fatal(1); end
    gpio_in_i = 8'h00; mmio_write(4'h3, 8'h04); @(posedge clk); #1;
    if (irq_o !== 1'b0) begin $display("FAIL_IRQ_CLEAR"); $fatal(1); end

    // 3. SafeBootRom rescue mode toggle
    boot_rescue_i = 1'b1; @(posedge clk); #1;
    if (rescue_active_o !== 1'b1) begin $display("FAIL_RESCUE_ENTER"); $fatal(1); end
    uart_rx_i = 1'b0; #1;
    if (uart_tx_o !== 1'b0) begin $display("FAIL_RESCUE_UART_ECHO"); $fatal(1); end
    boot_rescue_i = 1'b0; uart_rx_i = 1'b1; @(posedge clk); #1;

    // 4. XR-PWR-001 isolation-before-power-off & retention restore
    mmio_write(4'h4, 8'h5A);
    pwr_req_off_i = 1'b1;
    @(posedge clk); #1;
    if (iso_en_o !== 1'b1 || sw_pwr_on_o !== 1'b1) begin $display("FAIL_PWR_ISO_FIRST"); $fatal(1); end
    mmio_addr_i = 4'h4; #1;
    if (mmio_rdata_o !== 8'h00) begin $display("FAIL_PWR_CLAMP got=%h", mmio_rdata_o); $fatal(1); end
    repeat (2) @(posedge clk); #1;
    if (sw_pwr_on_o !== 1'b0 || iso_en_o !== 1'b1) begin $display("FAIL_PWR_OFF"); $fatal(1); end
    pwr_req_off_i = 1'b0;
    @(posedge clk); #1;
    mmio_addr_i = 4'h4; #1;
    if (sw_pwr_on_o !== 1'b1 || iso_en_o !== 1'b0 || mmio_rdata_o !== 8'h5A) begin
      $display("FAIL_PWR_RESTORE got=%h on=%b iso=%b", mmio_rdata_o, sw_pwr_on_o, iso_en_o); $fatal(1);
    end

    // 5. XR-DFT-001 8-bit serial scan shift-in/out (0xA5 then 0x5A)
    scan_en_i = 1'b1;
    for (i = 0; i < 8; i = i + 1) begin
      scan_in_i = ((8'hA5 >> (7 - i)) & 1'b1);
      @(posedge clk); #1;
    end
    if (gpio_out_o !== 8'hA5) begin $display("FAIL_SCAN_IN got=%h", gpio_out_o); $fatal(1); end
    shifted = 8'h00;
    for (i = 0; i < 8; i = i + 1) begin
      shifted = {shifted[6:0], scan_out_o};
      scan_in_i = ((8'h5A >> (7 - i)) & 1'b1);
      @(posedge clk); #1;
    end
    scan_en_i = 1'b0;
    if (shifted !== 8'hA5 || gpio_out_o !== 8'h5A) begin
      $display("FAIL_SCAN_OUT got=%h inv=%h", shifted, gpio_out_o); $fatal(1);
    end

    // 6. IEEE 1149.1 boundary-scan IDCODE shift-out
    idcode_cap = 32'h0;
    jtag_tms_i = 1'b0;
    for (i = 0; i < 32; i = i + 1) begin
      idcode_cap[i] = jtag_tdo_o;
      jtag_tck_i = 1'b1; @(posedge clk); #1;
      jtag_tck_i = 1'b0; @(posedge clk); #1;
    end
    if (idcode_cap !== 32'h1052_0131) begin
      $display("FAIL_JTAG_IDCODE got=%h want=%h", idcode_cap, 32'h1052_0131); $fatal(1);
    end

    $display("SOC_MCU_MPW_UNIT_PASS idcode=%h", idcode_cap);
    $finish(0);
  end
endmodule
