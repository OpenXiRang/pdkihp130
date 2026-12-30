* pdkihp130_comp native-device netlist
.subckt pdkihp130_comp vin_p vin_n clk hyst_0 hyst_1 dout VDD VSS
M1 n1 vin_p tail VSS sg13_lv_nmos w=4u l=0.35u
M2 n2 vin_n tail VSS sg13_lv_nmos w=4u l=0.35u
M3 tail clk VSS VSS sg13_lv_nmos w=6u l=0.35u
M4 dout n1 VDD VDD sg13_lv_pmos w=2u l=0.35u
.ends pdkihp130_comp
