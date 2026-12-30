* pdkihp130_mixer directly simulatable Gilbert-cell active down-conversion mixer
.subckt pdkihp130_mixer rf_in lo_p lo_n en iq_0 iq_1 if_out ready VDD VSS
Ren en VSS 100k
Rlp lo_p VSS 100k
Rln lo_n VSS 100k
Riq0 iq_0 VSS 100k
Riq1 iq_1 VSS 100k
Erdy ready VSS value={{(v(en)>0.5) ? v(VDD) : 0}}
R_in rf_in VSS 52
C_m rf_in VSS 0.5p
G_mx if_out VSS rf_in VSS 0.105
R_mx if_out VSS 160
R_vdd VDD VSS 100k
.ends pdkihp130_mixer
