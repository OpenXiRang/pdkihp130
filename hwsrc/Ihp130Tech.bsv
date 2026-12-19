package Ihp130Tech;

import Vector::*;
import RegIf::*;
import Pad::*;
import TechAbi::*;

// RM_IHPSG13 behavioral synchronous macro view.
module mkIhp130Sram#(Integer depth)(TechSramIfc#(aw, dw))
    provisos (Mul#(TDiv#(dw, 8), 8, dw), Add#(1, _a, aw));
  Vector#(64, Reg#(Bit#(dw))) mem <- replicateM(mkReg(0));
  Reg#(Bool)     rV <- mkReg(False);
  Reg#(Bit#(dw)) rD <- mkReg(0);
  Wire#(Bool)               inV <- mkDWire(False);
  Wire#(TechSramReq#(aw, dw)) inR <- mkDWire(unpack(0));

  rule step;
    if (inV) begin
      Bit#(TAdd#(6, aw)) extA = {6'b0, inR.addr};
      Bit#(6) idx = truncate(extA) & fromInteger((depth > 64 ? 64 : depth) - 1);
      Bit#(dw) oldD = mem[idx];
      if (inR.write) begin
        mem[idx] <= applyStrb(oldD, inR.wdata, inR.wstrb);
        rD <= oldD;
      end else begin
        rD <= oldD;
      end
      rV <= True;
    end else begin
      rV <= False;
    end
  endrule

  method Action req(Bool valid, TechSramReq#(aw, dw) r);
    inV <= valid;
    inR <= r;
  endmethod
  method Bool     ready  = True;
  method Bool     rvalid = rV;
  method Bit#(dw) rdata  = rD;
endmodule

module mkIhp130Pad(TechPadIfc#(n));
  Reg#(Bit#(n)) loopData <- mkReg(0);
  Wire#(Bit#(n)) wIe  <- mkDWire(0);
  Wire#(Bit#(n)) wOe  <- mkDWire(0);
  Wire#(Bit#(n)) wPu  <- mkDWire(0);
  Wire#(Bit#(n)) wOut <- mkDWire(0);

  rule upd;
    Bit#(n) nextV = 0;
    for (Integer i = 0; i < valueOf(n); i = i + 1) begin
      Bool oe = (wOe[i] == 1);
      Bool ie = (wIe[i] == 1);
      Bool pu = (wPu[i] == 1);
      nextV[i] = ie ? (oe ? wOut[i] : (pu ? 1'b1 : 1'b0)) : 1'b0;
    end
    loopData <= nextV;
  endrule

  method Action drive(PadCtl#(n) ctl, Bit#(n) outData);
    wIe  <= ctl.ie;
    wOe  <= ctl.oe;
    wPu  <= ctl.pu;
    wOut <= outData;
  endmethod
  method Bit#(n) padIn = loopData;
endmodule

module mkIhp130Clk#(Integer lockCycles)(TechClkIfc);
  Reg#(Bit#(8)) divR   <- mkReg(1);
  Reg#(Bool)    bypR   <- mkReg(False);
  Reg#(UInt#(8)) cntR  <- mkReg(0);
  Wire#(Bit#(8)) wDiv  <- mkDWire(1);
  Wire#(Bool)    wByp  <- mkDWire(False);

  rule tick;
    divR <= (wDiv == 0) ? 1 : wDiv;
    bypR <= wByp;
    if (wByp)
      cntR <= fromInteger(lockCycles);
    else if (cntR < fromInteger(lockCycles))
      cntR <= cntR + 1;
  endrule

  method Action setDiv(Bit#(8) div, Bool bypass);
    wDiv <= div;
    wByp <= bypass;
  endmethod
  method Bool    locked = bypR || (cntR >= fromInteger(lockCycles));
  method Bit#(8) curDiv = divR;
endmodule

module mkIhp130Pwr(TechPwrIfc);
  Reg#(Bool) ackR <- mkReg(False);
  Wire#(Bool) wReq <- mkDWire(False);

  rule upd;
    ackR <= wReq;
  endrule

  method Action ctrl(Bool pwrReq, Bool isoEn, Bool retEn);
    wReq <= pwrReq && !isoEn;
  endmethod
  method Bool pwrAck = ackR;
endmodule


module mkIhp130DelayLine(TechDelayLineIfc#(taps))
    provisos (Add#(1, _a, taps), Add#(1, _b, TLog#(taps)));
  Reg#(Bit#(TLog#(taps))) codeR <- mkReg(0);
  method Action tuneFine(Bit#(TLog#(taps)) code);
    codeR <= code;
  endmethod
  method Bit#(taps) sampleThermometer;
    Bit#(taps) m = 0;
    for (Integer i = 0; i < valueOf(taps); i = i + 1)
      if (fromInteger(i) <= codeR) m[i] = 1'b1;
    return m;
  endmethod
endmodule

module mkIhp130RingOsc(TechRingOscIfc#(stages))
    provisos (Add#(3, _a, stages));
  Reg#(Bool) enR <- mkReg(False);
  Reg#(Bit#(4)) trimR <- mkReg(0);
  Reg#(Bit#(1)) oscR <- mkReg(0);
  Reg#(Bit#(16)) cntR <- mkReg(0);
  rule step (enR);
    oscR <= ~oscR;
    cntR <= cntR + 1;
  endrule
  method Action enable(Bool en, Bit#(4) trim);
    enR <= en;
    trimR <= trim;
  endmethod
  method Bit#(1) rawOscBit = oscR;
  method Bit#(16) edgeCountSnapshot = cntR;
endmodule

module mkIhp130PowerStage(TechPowerStageIfc#(phases))
    provisos (Add#(1, _a, phases));
  Reg#(Bit#(phases)) maskR <- mkReg(0);
  method Action driveThermometer(Bit#(phases) activeMask);
    maskR <= activeMask;
  endmethod
  method Bool voutLowComp = (maskR == 0);
  method Bool overCurrentFault = False;
endmodule

endpackage
