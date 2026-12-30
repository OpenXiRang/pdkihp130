* pdkihp130_por directly simulatable power-on reset subcircuit
.subckt pdkihp130_por thr_0 thr_1 rst_n pok VDD VSS
Rt0 thr_0 VSS 100k
Rt1 thr_1 VSS 100k
M1 n1 VDD VSS VSS sg13_lv_nmos w=2u l=0.5u
R1 VDD n1 40k
M2 rst_n n1 VDD VDD sg13_lv_pmos w=4u l=0.5u
M3 rst_n n1 VSS VSS sg13_lv_nmos w=2u l=0.5u
Epok pok VSS value={(v(rst_n)>0.5*v(VDD)) ? v(VDD) : 0}
.ends pdkihp130_por
