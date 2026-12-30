* pdkihp130_mixer native-device netlist
.subckt pdkihp130_mixer rf_in lo_p lo_n en iq_0 iq_1 if_out ready VDD VSS
Q1 n1 rf_in ne npn13G2
Q2 if_out lo_p n1 npn13G2
Q3 VSS lo_n n1 npn13G2
R1 VDD if_out 160
R2 ne VSS 80
.ends pdkihp130_mixer
