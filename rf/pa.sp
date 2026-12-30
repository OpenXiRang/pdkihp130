* pdkihp130_pa native-device netlist
.subckt pdkihp130_pa rf_in tx_en pwr_0 pwr_1 ramp_en rf_out pa_ready vswr_fault VDD VSS
Q1 nc rf_in VSS npn13G2
L1 VDD nc 3.4n
C1 nc rf_out 20p
R1 nc VSS 90
.ends pdkihp130_pa
