module RegFile #(
  parameter addr_width = 1,
  parameter data_width = 1,
  parameter lo = 0,
  parameter hi = 1
) (
  input  wire                  CLK,
  input  wire [addr_width-1:0] ADDR_1,
  input  wire [addr_width-1:0] ADDR_2,
  input  wire [addr_width-1:0] ADDR_3,
  input  wire [addr_width-1:0] ADDR_4,
  input  wire [addr_width-1:0] ADDR_5,
  input  wire [addr_width-1:0] ADDR_IN,
  input  wire [data_width-1:0] D_IN,
  input  wire                  WE,
  output wire [data_width-1:0] D_OUT_1,
  output wire [data_width-1:0] D_OUT_2,
  output wire [data_width-1:0] D_OUT_3,
  output wire [data_width-1:0] D_OUT_4,
  output wire [data_width-1:0] D_OUT_5
);
  generate
    if (addr_width == 8 && data_width == 32) begin : g_ihp_sram
      wire [63:0] sram_dout;
      RM_IHPSG13_1P_256x64_c2_bm_bist u_sram (
        .A_CLK       (~CLK),
        .A_MEN       (1'b1),
        .A_WEN       (WE),
        .A_REN       (~WE),
        .A_ADDR      (WE ? ADDR_IN : ADDR_1),
        .A_DIN       ({32'd0, D_IN}),
        .A_BM        ({32'd0, {32{WE}}}),
        .A_DLY       (1'b1),
        .A_DOUT      (sram_dout),
        .A_BIST_EN   (1'b0),
        .A_BIST_CLK  (1'b0),
        .A_BIST_MEN  (1'b0),
        .A_BIST_WEN  (1'b0),
        .A_BIST_REN  (1'b0),
        .A_BIST_ADDR (8'd0),
        .A_BIST_DIN  (64'd0),
        .A_BIST_BM   (64'd0)
      );
      assign D_OUT_1 = sram_dout[31:0];
      assign D_OUT_2 = {data_width{1'b0}};
      assign D_OUT_3 = {data_width{1'b0}};
      assign D_OUT_4 = {data_width{1'b0}};
      assign D_OUT_5 = {data_width{1'b0}};
    end else begin : g_behav
      reg [data_width-1:0] arr[lo:hi];
      always @(posedge CLK) begin
        if (WE)
          arr[ADDR_IN] <= D_IN;
      end
      assign D_OUT_1 = arr[ADDR_1];
      assign D_OUT_2 = arr[ADDR_2];
      assign D_OUT_3 = arr[ADDR_3];
      assign D_OUT_4 = arr[ADDR_4];
      assign D_OUT_5 = arr[ADDR_5];
    end
  endgenerate
endmodule

(* blackbox *)
module RM_IHPSG13_1P_256x64_c2_bm_bist (
  input  wire        A_CLK,
  input  wire        A_MEN,
  input  wire        A_WEN,
  input  wire        A_REN,
  input  wire [7:0]  A_ADDR,
  input  wire [63:0] A_DIN,
  input  wire [63:0] A_BM,
  input  wire        A_DLY,
  output wire [63:0] A_DOUT,
  input  wire        A_BIST_EN,
  input  wire        A_BIST_CLK,
  input  wire        A_BIST_MEN,
  input  wire        A_BIST_WEN,
  input  wire        A_BIST_REN,
  input  wire [7:0]  A_BIST_ADDR,
  input  wire [63:0] A_BIST_DIN,
  input  wire [63:0] A_BIST_BM
);
endmodule
