* pdkihp130_lna native-device netlist
.subckt pdkihp130_lna rf_in en gain_0 gain_1 gain_2 bypass rf_out locked VDD VSS
Q1 nc nb ne npn13G2
Q2 rf_out bias nc npn13G2
L1 ne VSS 0.35n
L2 nb rf_in 1.8n
L3 rf_out VDD 4.2n
C1 nc VSS 1.0p
.ends pdkihp130_lna
