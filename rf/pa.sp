* pdkihp130_pa transistor-level Class-AB 2.4 GHz SiGe driver PA (npn13G2, zero G_pa/Erdy)
.subckt pdkihp130_pa rf_in tx_en pwr_0 pwr_1 ramp_en rf_out pa_ready vswr_fault VDD VSS
M_enb_p en_b tx_en VDD VDD sg13_lv_pmos w=2u l=0.5u
M_enb_n en_b tx_en VSS VSS sg13_lv_nmos w=1u l=0.5u
M_rdy_p pa_ready en_b VDD VDD sg13_lv_pmos w=4u l=0.5u
M_rdy_n pa_ready en_b VSS VSS sg13_lv_nmos w=2u l=0.5u
M_pwrg vdd_i en_b VDD VDD sg13_lv_pmos w=240u l=0.25u
M_vf_n vswr_fault VDD VSS VSS sg13_lv_nmos w=2u l=0.5u
X_rtx tx_en VSS rppd rval=100k
X_rp0 pwr_0 VSS rppd rval=100k
X_rp1 pwr_1 VSS rppd rval=100k
X_rrmp ramp_en VSS rppd rval=100k
X_cin rf_in n_m cap_cmim cval=12p
X_lin n_m n_b ind_tm2 lval=2.2n rs=0.8
X_rb1 vdd_i n_b rppd rval=1.1k
X_rb2 n_b VSS rppd rval=4.0k
M_p0 n_b pwr_0 n_p0 VSS sg13_lv_nmos w=2u l=0.25u
X_rp0l n_p0 VSS rppd rval=1.5k
M_p1 n_b pwr_1 n_p1 VSS sg13_lv_nmos w=2u l=0.25u
X_rp1l n_p1 VSS rppd rval=800
M_rmp n_b ramp_en n_rmp VSS sg13_lv_nmos w=2u l=0.25u
X_crmp n_rmp VSS cap_cmim cval=2p
Q_pa n_c n_b VSS npn13G2 12
X_rfc vdd_i n_c ind_tm2 lval=4.2n rs=1.2
X_cm n_c VSS cap_cmim cval=1.0p
X_cout n_c n_om cap_cmim cval=18p
X_rout n_om VSS rppd rval=120
X_lout n_om rf_out ind_tm2 lval=0.4n rs=0.3
.ends pdkihp130_pa
