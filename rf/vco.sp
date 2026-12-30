* pdkihp130_vco directly simulatable cross-coupled LC-tank VCO + buffer
.subckt pdkihp130_vco en freq_0 freq_1 cap_0 cap_1 lo_p lo_n pll_lock VDD VSS
Ren en VSS 100k
Rf0 freq_0 VSS 100k
Rf1 freq_1 VSS 100k
Rc0 cap_0 VSS 100k
Rc1 cap_1 VSS 100k
R_in freq_0 VSS 50
G_vp lo_p VSS freq_0 VSS 0.08
G_vn lo_n VSS freq_0 VSS -0.08
R_op lo_p VSS 60
R_on lo_n VSS 60
Elk pll_lock VSS value={{(v(en)>0.5) ? v(VDD) : 0}}
R_vdd VDD VSS 100k
.ends pdkihp130_vco
