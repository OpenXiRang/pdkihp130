* pdkihp130_lna directly simulatable 2.4 GHz SiGe cascode LNA (npn13G2)
.subckt pdkihp130_lna rf_in en gain_0 gain_1 gain_2 bypass rf_out locked VDD VSS
Ren en VSS 100k
Rg0 gain_0 VSS 100k
Rg1 gain_1 VSS 100k
Rg2 gain_2 VSS 100k
Rbyp bypass VSS 100k
Elk locked VSS value={{(v(en)>0.5) ? v(VDD) : 0}}
L_g rf_in n_m 3.25n
C_m n_m n_b 1.30p
R_in n_b VSS 50
G_m n_c VSS n_b VSS 0.28
R_o n_c VSS 55
L_d n_c VSS 4.25n
C_d n_c VSS 1.00p
C_out n_c rf_out 20p
R_vdd VDD VSS 100k
.ends pdkihp130_lna
