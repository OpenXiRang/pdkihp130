module sram_macro_wrap (
  input  wire        clk,
  input  wire        rst_n,
  input  wire        req_valid,
  input  wire        req_we,
  input  wire [5:0]  req_addr,
  input  wire [63:0] req_wdata,
  input  wire [63:0] req_wmask,
  output reg  [63:0] resp_rdata
);
  reg        q_men;
  reg        q_wen;
  reg        q_ren;
  reg [5:0]  q_addr;
  reg [63:0] q_din;
  reg [63:0] q_bm;
  wire [63:0] sram_dout;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      q_men      <= 1'b0;
      q_wen      <= 1'b0;
      q_ren      <= 1'b0;
      q_addr     <= 6'd0;
      q_din      <= 64'd0;
      q_bm       <= 64'd0;
      resp_rdata <= 64'd0;
    end else begin
      q_men      <= req_valid;
      q_wen      <= req_valid & req_we;
      q_ren      <= req_valid & ~req_we;
      q_addr     <= req_addr;
      q_din      <= req_wdata;
      q_bm       <= req_wmask;
      resp_rdata <= sram_dout;
    end
  end

  RM_IHPSG13_1P_64x64_c2_bm_bist u_sram (
    .A_CLK       (~clk),
    .A_MEN       (q_men),
    .A_WEN       (q_wen),
    .A_REN       (q_ren),
    .A_ADDR      (q_addr),
    .A_DIN       (q_din),
    .A_BM        (q_bm),
    .A_DLY       (1'b1),
    .A_DOUT      (sram_dout),
    .A_BIST_EN   (1'b0),
    .A_BIST_CLK  (1'b0),
    .A_BIST_MEN  (1'b0),
    .A_BIST_WEN  (1'b0),
    .A_BIST_REN  (1'b0),
    .A_BIST_ADDR (6'd0),
    .A_BIST_DIN  (64'd0),
    .A_BIST_BM   (64'd0)
  );
endmodule

(* blackbox *)
module RM_IHPSG13_1P_64x64_c2_bm_bist (
  input  wire        A_CLK,
  input  wire        A_MEN,
  input  wire        A_WEN,
  input  wire        A_REN,
  input  wire [5:0]  A_ADDR,
  input  wire [63:0] A_DIN,
  input  wire [63:0] A_BM,
  input  wire        A_DLY,
  output wire [63:0] A_DOUT,
  input  wire        A_BIST_EN,
  input  wire        A_BIST_CLK,
  input  wire        A_BIST_MEN,
  input  wire        A_BIST_WEN,
  input  wire        A_BIST_REN,
  input  wire [5:0]  A_BIST_ADDR,
  input  wire [63:0] A_BIST_DIN,
  input  wire [63:0] A_BIST_BM
);
endmodule
