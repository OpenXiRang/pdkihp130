package Ihp130TechTb;

import RegIf::*;
import Pad::*;
import TechAbi::*;
import RfAbi::*;
import Ihp130Tech::*;

(* synthesize *)
module mkIhp130TechTb(Empty);
  TechSramIfc#(8, 32)     sram   <- mkIhp130Sram(16);
  TechPadIfc#(4)          pad    <- mkIhp130Pad;
  TechClkIfc              clk    <- mkIhp130Clk(2);
  TechPwrIfc              pwr    <- mkIhp130Pwr;
  TechPhyIfc              phy    <- mkIhp130Phy;
  TechPhyGroupIfc#(2, 10) serdes <- mkIhp130SerdesPma(1);
  TechPiIfc#(2, 6)          spi    <- mkIhp130SerdesPi;
  TechFrontEndIfc#(2, 4, 4) sfe    <- mkIhp130SerdesFrontEnd;
  TechDiffIoIfc#(2)         sio    <- mkIhp130SerdesDiffIo;

  TechBgrIfc              bgr    <- mkIhp130Bgr;
  TechPorIfc              por    <- mkIhp130Por;
  TechCompIfc             cmp    <- mkIhp130Comp;
  TechSarFrontendIfc#(12) sar    <- mkIhp130SarFrontend;
  TechDacFrontendIfc#(12) dac    <- mkIhp130DacFrontend;
  TechLnaIfc              lna    <- mkIhp130Lna;
  TechMixerIfc            mix    <- mkIhp130Mixer;
  TechVcoPllIfc           vco    <- mkIhp130VcoPll;
  TechPaIfc               pa     <- mkIhp130Pa;
  Reg#(Bit#(4)) st <- mkReg(0);

  rule drive;
    PadCtl#(4) pctl = (interface PadCtl;
      method Bit#(4) ie      = 4'hF;
      method Bit#(4) oe      = 4'h3;
      method Bit#(4) od      = 0;
      method Bit#(4) pu      = 4'h4;
      method Bit#(4) pd      = 0;
      method Bit#(4) schmitt = 0;
      method Bit#(8) ds      = 0;
      method Bit#(4) analog  = 0;
    endinterface);
    pad.drive(pctl, 4'h5);
    clk.setDiv(4, False);
    pwr.ctrl(True, False, False);
    phy.laneCtrl(True, True, 0);
    bgr.enable(True, 4'd8);
    por.porThreshold(2'd1);
    cmp.configure(True, 6'd16, True, False);
    sar.driveDac(False, 12'h100, 4'd0);
    dac.driveCode(True, 12'h555);
    lna.ctrl(True, 3'd2, False);
    mix.ctrl(True, True, 4'd4);
    vco.tune(True, 8'h40, 4'd2);
    pa.ctrl(True, 4'd8, False);


    if (st == 0) begin
      serdes.laneCtrl(True, True, 3'd2, 2'b11);
      serdes.txSym({10'h0FA, 10'h305});
      spi.setPhaseCode(12'h2A5, True);
      sfe.driveTxSst(8'hAA, False);
      sfe.setVrefOffset(12'h004);
      sio.ioCtrl(True, True, True);
      sram.req(True, TechSramReq { addr: 8'h03, write: True, wdata: 32'hCAFE_5A5A, wstrb: 4'hF });
    end else if (st == 1) begin
      serdes.laneCtrl(True, True, 3'd2, 2'b00);
      spi.setPhaseCode(12'h2A5, True);
      sfe.driveTxSst(8'hAA, False);
      sfe.setVrefOffset(12'h004);
      sio.ioCtrl(True, True, True);
      serdes.txSym({10'h0FA, 10'h305});
      sram.req(True, TechSramReq { addr: 8'h03, write: False, wdata: 0, wstrb: 0 });
    end else begin
      serdes.laneCtrl(True, True, 3'd2, 2'b00);
      spi.setPhaseCode(12'h2A5, True);
      sfe.driveTxSst(8'hAA, False);
      sfe.setVrefOffset(12'h004);
      sio.ioCtrl(True, True, True);
      serdes.txSym({10'h0FA, 10'h305});
      sram.req(False, unpack(0));
    end
  endrule

  rule step;
    if (st == 1) begin
      if (serdes.pllLock || serdes.cdrLock != 2'b00) begin
        $display("FAIL Ihp130 SerDes power-down guard failed");
        $finish(1);
      end
    end
    if (st == 2) begin
      if (!sram.rvalid || sram.rdata != 32'hCAFE_5A5A) begin
        $display("FAIL Ihp130 Sram mismatch rdata=%h", sram.rdata);
        $finish(1);
      end
      if (pad.padIn != 4'h5) begin
        $display("FAIL Ihp130 Pad padIn=%h", pad.padIn);
        $finish(1);
      end
      if (!clk.locked || clk.curDiv != 4 || !pwr.pwrAck || !phy.linkUp) begin
        $display("FAIL Ihp130 Clk/Pwr/Phy check");
        $finish(1);
      end
    end
    if (st == 5) begin
      if (!spi.piLocked || sfe.rxSample != 8'hAA || sio.losDetect != 2'b00) begin
        $display("FAIL Ihp130 SerDes leaves pi=%b rx=%h los=%b", spi.piLocked, sfe.rxSample, sio.losDetect);
        $finish(1);
      end
      if (!serdes.pllLock || serdes.cdrLock != 2'b11 || serdes.rxSym != {10'h0FA, 10'h305}) begin
        $display("FAIL Ihp130 SerDes PMA pll=%b cdr=%b rx=%h", serdes.pllLock, serdes.cdrLock, serdes.rxSym);
        $finish(1);
      end
      if (!bgr.bgrReady || bgr.vrefMv != 12'd1200 || !por.porResetN || !cmp.compOut || !sar.compDecision || !dac.dacReady) begin
        $display("FAIL Ihp130 AMS check");
        $finish(1);
      end
      if (!lna.locked || !mix.ready || !vco.pllLocked || !pa.paReady || pa.vswrFault) begin
        $display("FAIL Ihp130 RF check");
        $finish(1);
      end
      $display("PASS Ihp130TechTb: TechAbi + all-digital SerDes PMA verified");
      $finish(0);
    end
    st <= st + 1;
  endrule
endmodule

endpackage
