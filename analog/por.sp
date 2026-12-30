* pdkihp130_por native-device netlist
.subckt pdkihp130_por thr_0 thr_1 rst_n pok VDD VSS
M1 n1 VDD VSS VSS sg13_lv_nmos w=2u l=0.5u
R1 VDD n1 40k
M2 rst_n n1 VDD VDD sg13_lv_pmos w=4u l=0.5u
M3 rst_n n1 VSS VSS sg13_lv_nmos w=2u l=0.5u
M4 pok rst_n VSS VSS sg13_lv_nmos w=1u l=0.5u
.ends pdkihp130_por
