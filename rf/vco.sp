* pdkihp130_vco transistor-level cross-coupled npn13G2 LC-tank VCO + emitter buffers
.subckt pdkihp130_vco en freq_0 freq_1 cap_0 cap_1 lo_p lo_n pll_lock VDD VSS
M_enb_p en_b en VDD VDD sg13_lv_pmos w=2u l=0.5u
M_enb_n en_b en VSS VSS sg13_lv_nmos w=1u l=0.5u
M_lk_p pll_lock en_b VDD VDD sg13_lv_pmos w=4u l=0.5u
M_lk_n pll_lock en_b VSS VSS sg13_lv_nmos w=2u l=0.5u
M_pwrg vdd_i en_b VDD VDD sg13_lv_pmos w=160u l=0.25u
X_ren en VSS rppd rval=100k
X_rf0 freq_0 VSS rppd rval=100k
X_rf1 freq_1 VSS rppd rval=100k
X_rc0 cap_0 VSS rppd rval=100k
X_rc1 cap_1 VSS rppd rval=100k
Q1 n_p n_b1 n_tail npn13G2 3
Q2 n_n n_b2 n_tail npn13G2 3
X_cc1 n_n n_b1 cap_cmim cval=0.8p
X_cc2 n_p n_b2 cap_cmim cval=0.8p
X_rb1 vdd_i n_b1 rppd rval=4k
X_rb2 vdd_i n_b2 rppd rval=4k
M_tail n_tail en VSS VSS sg13_lv_nmos w=40u l=0.25u
X_lp vdd_i n_p ind_tm2 lval=0.94n rs=0.9
X_ln vdd_i n_n ind_tm2 lval=0.94n rs=0.9
X_ct n_p n_n cap_cmim cval=2.00p
X_csw0 n_p n_s0 cap_cmim cval=0.06p
M_sw0 n_s0 cap_0 n_n VSS sg13_lv_nmos w=12u l=0.25u
X_csw1 n_p n_s1 cap_cmim cval=0.12p
M_sw1 n_s1 cap_1 n_n VSS sg13_lv_nmos w=12u l=0.25u
X_fsw0 n_p n_fs0 cap_cmim cval=0.03p
M_fs0 n_fs0 freq_0 n_n VSS sg13_lv_nmos w=8u l=0.25u
X_fsw1 n_p n_fs1 cap_cmim cval=0.03p
M_fs1 n_fs1 freq_1 n_n VSS sg13_lv_nmos w=8u l=0.25u
Q_bp vdd_i n_p lo_p npn13G2 2
Q_bn vdd_i n_n lo_n npn13G2 2
X_rep lo_p VSS rppd rval=250
X_renb lo_n VSS rppd rval=250
.ends pdkihp130_vco
