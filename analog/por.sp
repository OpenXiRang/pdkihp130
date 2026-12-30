* pdkihp130_por transistor-level power-on reset (zero behavioral E-sources)
.subckt pdkihp130_por thr_0 thr_1 rst_n pok VDD VSS
X_rt0_pin thr_0 VSS rppd rval=100k
X_rt1_pin thr_1 VSS rppd rval=100k
X_rtop VDD n_div rppd rval=30k
X_rbot n_div VSS rppd rval=15k
X_rtr0 n_div n_t0 rppd rval=15k
M_tr0 n_t0 thr_0 VSS VSS sg13_lv_nmos w=4u l=0.5u
X_rtr1 n_div n_t1 rppd rval=30k
M_tr1 n_t1 thr_1 VSS VSS sg13_lv_nmos w=4u l=0.5u
* Threshold-sensing skewed CMOS inverter (trips when n_div > Vth_n ~ 0.45V -> VDD > 1.35V)
M_i1p n1 n_div VDD VDD sg13_lv_pmos w=0.5u l=2u
M_i1n n1 n_div VSS VSS sg13_lv_nmos w=16u l=0.5u
M_i2p rst_n n1 VDD VDD sg13_lv_pmos w=6u l=0.5u
M_i2n rst_n n1 VSS VSS sg13_lv_nmos w=3u l=0.5u
M_i3p pok_b rst_n VDD VDD sg13_lv_pmos w=2u l=0.5u
M_i3n pok_b rst_n VSS VSS sg13_lv_nmos w=1u l=0.5u
M_i4p pok pok_b VDD VDD sg13_lv_pmos w=6u l=0.5u
M_i4n pok pok_b VSS VSS sg13_lv_nmos w=3u l=0.5u
.ends pdkihp130_por
