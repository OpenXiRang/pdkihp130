`timescale 1ns/1ps
module FrameSocMcuMpwTb;
  reg         clock = 0;
  reg         reset = 1;
  reg  [65:0] io_in = 66'b0;
  wire [65:0] io_out;
  wire [65:0] io_oe;

  FrameSocMcuMpw uut (
    .clock  (clock),
    .reset  (reset),
    .io_in  (io_in),
    .io_out (io_out),
    .io_oe  (io_oe)
  );
  always #5 clock = ~clock;

  initial begin
    // 1. Strict mpc-frame reset rule: all 66 pads MUST be released (io_oe === 0)
    @(posedge clock); #1;
    if (io_oe !== 66'b0 || io_out !== 66'b0) begin
      $display("FAIL_FRAME_RESET_OE oe=%h out=%h", io_oe, io_out); $fatal(1);
    end
    reset = 1'b0;
    @(posedge clock); #1;

    // 2. Drive MMIO write via frame pins: gpio_out=0xC3, gpio_dir=0xFF
    io_in[28]    = 1'b1;
    io_in[32:29] = 4'h0;
    io_in[40:33] = 8'hC3;
    @(posedge clock); #1;
    io_in[32:29] = 4'h1;
    io_in[40:33] = 8'hFF;
    @(posedge clock); #1;
    io_in[28]    = 1'b0;
    io_in[32:29] = 4'h0;
    #1;
    if (io_out[7:0] !== 8'hC3 || io_oe[7:0] !== 8'hFF || io_out[48:41] !== 8'hC3) begin
      $display("FAIL_FRAME_GPIO out=%h oe=%h rd=%h", io_out[7:0], io_oe[7:0], io_out[48:41]); $fatal(1);
    end

    // 3. Rescue mode through frame pin io_in[8] -> io_out[14]
    io_in[8] = 1'b1;
    @(posedge clock); #1;
    if (io_out[14] !== 1'b1) begin $display("FAIL_FRAME_RESCUE"); $fatal(1); end
    io_in[8] = 1'b0;

    // 4. Isolation-before-power-off through frame pin io_in[24] -> io_out[25:24]
    io_in[24] = 1'b1;
    @(posedge clock); #1;
    if (io_out[25] !== 1'b1 || io_out[24] !== 1'b1) begin $display("FAIL_FRAME_ISO"); $fatal(1); end
    repeat (2) @(posedge clock); #1;
    if (io_out[24] !== 1'b0 || io_out[25] !== 1'b1) begin $display("FAIL_FRAME_PWROFF"); $fatal(1); end

    // 5. No X/Z anywhere on io_out / io_oe
    if ((^io_out) === 1'bx || (^io_oe) === 1'bx) begin
      $display("FAIL_FRAME_X_STATE"); $fatal(1);
    end

    $display("SOC_MCU_MPW_FRAME_PASS");
    $finish(0);
  end
endmodule
