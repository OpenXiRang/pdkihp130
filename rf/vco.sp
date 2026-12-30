* pdkihp130_vco native-device netlist
.subckt pdkihp130_vco en freq_0 freq_1 cap_0 cap_1 lo_p lo_n pll_lock VDD VSS
Q1 lo_p lo_n tail npn13G2
Q2 lo_n lo_p tail npn13G2
L1 lo_p lo_n 2.7n
C1 lo_p lo_n 1.5p
R1 tail VSS 120
.ends pdkihp130_vco
