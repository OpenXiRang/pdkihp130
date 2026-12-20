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

module mkIhp130Phy(TechPhyIfc);
  Reg#(Bool) rdyR  <- mkReg(False);
  Reg#(Bool) linkR <- mkReg(False);
  Wire#(Bool) wTx  <- mkDWire(False);
  Wire#(Bool) wRx  <- mkDWire(False);

  rule upd;
    rdyR  <= wTx || wRx;
    linkR <= wTx && wRx;
  endrule

  method Action laneCtrl(Bool txEn, Bool rxEn, Bit#(4) mode);
    wTx <= txEn;
    wRx <= rxEn;
  endmethod
  method Bool laneReady = rdyR;
  method Bool linkUp    = linkR;
endmodule

// All-digital standard-cell SerDes PMA implementing TechPhyGroupIfc (B11 PhyLinkABI).
// Provides DCO/ADPLL lock FSM, P0..P2 power-down gating, bang-bang CDR lock counters,
// and per-lane symbol loopback without analog hard macros. Uses DWire inputs so rule
// step never conflicts with laneCtrl/txSym callers.
module mkIhp130SerdesPma#(Integer lockCycles)(TechPhyGroupIfc#(lanes, sw))
    provisos (Add#(1, _a, TMul#(lanes, sw)), Add#(1, _b, lanes));
  Reg#(Bool)                   txEnR   <- mkReg(False);
  Reg#(Bool)                   rxEnR   <- mkReg(False);
  Reg#(Bit#(3))                rateR   <- mkReg(0);
  Reg#(Bit#(2))                pdR     <- mkReg(2'b11);
  Reg#(UInt#(8))               pllCnt  <- mkReg(0);
  Reg#(UInt#(8))               cdrCnt  <- mkReg(0);
  Reg#(Bit#(TMul#(lanes, sw))) txBuf   <- mkReg(0);
  Reg#(Bit#(TMul#(lanes, sw))) rxBuf   <- mkReg(0);
  Wire#(Bool)                  wCtrlV  <- mkDWire(False);
  Wire#(Bool)                  wTxEn   <- mkDWire(False);
  Wire#(Bool)                  wRxEn   <- mkDWire(False);
  Wire#(Bit#(3))               wRate   <- mkDWire(0);
  Wire#(Bit#(2))               wPd     <- mkDWire(2'b11);
  Wire#(Bool)                  wSymV   <- mkDWire(False);
  Wire#(Bit#(TMul#(lanes, sw))) wSym   <- mkDWire(0);

  Bool effTxEn   = wCtrlV ? wTxEn : txEnR;
  Bool effRxEn   = wCtrlV ? wRxEn : rxEnR;
  Bit#(2) effPd  = wCtrlV ? wPd   : pdR;
  Bit#(TMul#(lanes, sw)) effTx = wSymV ? wSym : txBuf;
  Bool activePl  = (txEnR || rxEnR) && (pdR != 2'b11);
  Bool pllIsLock = activePl && (pllCnt >= fromInteger(lockCycles));
  Bool cdrIsLock = rxEnR && (pdR == 2'b00) && pllIsLock && (cdrCnt >= fromInteger(lockCycles));

  rule step;
    if (wCtrlV) begin
      txEnR <= wTxEn;
      rxEnR <= wRxEn;
      rateR <= wRate;
      pdR   <= wPd;
    end
    if (wSymV)
      txBuf <= wSym;
    if (effPd == 2'b11 || !(effTxEn || effRxEn)) begin
      pllCnt <= 0;
      cdrCnt <= 0;
      rxBuf  <= 0;
    end else begin
      if (pllCnt < fromInteger(lockCycles))
        pllCnt <= pllCnt + 1;
      if (!effRxEn || effPd != 2'b00 || !pllIsLock)
        cdrCnt <= 0;
      else if (cdrCnt < fromInteger(lockCycles))
        cdrCnt <= cdrCnt + 1;
      if (effTxEn && effRxEn && effPd == 2'b00 && pllIsLock)
        rxBuf <= effTx;
    end
  endrule

  method Action laneCtrl(Bool txEn, Bool rxEn, Bit#(3) rate, Bit#(2) pd);
    wCtrlV <= True;
    wTxEn  <= txEn;
    wRxEn  <= rxEn;
    wRate  <= rate;
    wPd    <= pd;
  endmethod
  method Action txSym(Bit#(TMul#(lanes, sw)) sym);
    wSymV <= True;
    wSym  <= sym;
  endmethod
  method Bit#(TMul#(lanes, sw)) rxSym   = rxBuf;
  method Bit#(lanes)            cdrLock = cdrIsLock ? ~0 : 0;
  method Bool                   pllLock = pllIsLock;
endmodule

endpackage
