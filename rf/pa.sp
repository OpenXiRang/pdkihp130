* pdkihp130_pa directly simulatable Class-AB 2.4 GHz SiGe driver PA
.subckt pdkihp130_pa rf_in tx_en pwr_0 pwr_1 ramp_en rf_out pa_ready vswr_fault VDD VSS
Rtx tx_en VSS 100k
Rp0 pwr_0 VSS 100k
Rp1 pwr_1 VSS 100k
Rrmp ramp_en VSS 100k
Erdy pa_ready VSS value={{(v(tx_en)>0.5) ? v(VDD) : 0}}
Vvswr vswr_fault VSS DC 0
R_in rf_in VSS 50
G_pa n_p VSS rf_in VSS 0.165
R_pa n_p VSS 90
L_m n_p VSS 3.4n
C_m n_p VSS 1.25p
C_out n_p rf_out 20p
R_vdd VDD VSS 100k
.ends pdkihp130_pa
