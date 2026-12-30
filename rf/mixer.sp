* pdkihp130_mixer transistor-level Gilbert-cell SiGe active mixer (npn13G2, zero G_mx/Erdy)
.subckt pdkihp130_mixer rf_in lo_p lo_n en iq_0 iq_1 if_out ready VDD VSS
M_enb_p en_b en VDD VDD sg13_lv_pmos w=2u l=0.5u
M_enb_n en_b en VSS VSS sg13_lv_nmos w=1u l=0.5u
M_rdy_p ready en_b VDD VDD sg13_lv_pmos w=4u l=0.5u
M_rdy_n ready en_b VSS VSS sg13_lv_nmos w=2u l=0.5u
M_pwrg vdd_i en_b VDD VDD sg13_lv_pmos w=200u l=0.25u
X_ren en VSS rppd rval=100k
X_rlp lo_p VSS rppd rval=100k
X_rln lo_n VSS rppd rval=100k
X_riq0 iq_0 VSS rppd rval=100k
X_riq1 iq_1 VSS rppd rval=100k
* 50-ohm RF input match before DC block
X_rin rf_in VSS rppd rval=55
X_cin rf_in n_b cap_cmim cval=10p
* Base bias for Q_rf (~0.78V)
X_rb1 vdd_i n_b rppd rval=1.8k
X_rb2 n_b VSS rppd rval=4.5k
Q_rf n_tail n_b n_e npn13G2 8
X_re n_e VSS rppd rval=12
* Gilbert switching pair (Q_l1 conducts by default for small-signal AC extraction)
Q_l1 n_c1 n_lp n_tail npn13G2 6
Q_l2 n_c2 n_ln n_tail npn13G2 6
X_rlb1 vdd_i n_lp rppd rval=150
X_rlb2 vdd_i n_ln rppd rval=20k
X_clp lo_p n_lp cap_cmim cval=5p
X_cln lo_n n_ln cap_cmim cval=5p
X_rc1 vdd_i n_c1 rppd rval=220
X_rc2 vdd_i n_c2 rppd rval=220
X_ld1 vdd_i n_c1 ind_tm2 lval=3.8n rs=2.0
X_cd1 n_c1 VSS cap_cmim cval=1.05p
M_iq0 n_c1 iq_0 n_iq0 VSS sg13_lv_nmos w=2u l=0.25u
X_riq0l n_iq0 VSS rppd rval=1k
M_iq1 n_c2 iq_1 n_iq1 VSS sg13_lv_nmos w=2u l=0.25u
X_riq1l n_iq1 VSS rppd rval=1k
X_cout n_c1 if_out cap_cmim cval=20p
.ends pdkihp130_mixer
