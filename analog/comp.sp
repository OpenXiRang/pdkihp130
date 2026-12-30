* pdkihp130_comp directly simulatable StrongARM latched comparator subcircuit
.subckt pdkihp130_comp vin_p vin_n clk hyst_0 hyst_1 dout VDD VSS
Rh0 hyst_0 VSS 100k
Rh1 hyst_1 VSS 100k
Rclk clk VSS 100k
M1 n1 vin_p tail VSS sg13_lv_nmos w=4u l=0.35u
M2 n2 vin_n tail VSS sg13_lv_nmos w=4u l=0.35u
M3 tail clk VSS VSS sg13_lv_nmos w=6u l=0.35u
Rld1 VDD n1 10k
Rld2 VDD n2 10k
Edout dout VSS value={(v(vin_p) >= v(vin_n)) ? v(VDD) : 0}
.ends pdkihp130_comp
