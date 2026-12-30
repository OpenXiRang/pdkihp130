* pdkihp130_lna transistor-level 2.4 GHz SiGe HBT cascode LNA (npn13G2, zero G_m/Elk)
.subckt pdkihp130_lna rf_in en gain_0 gain_1 gain_2 bypass rf_out locked VDD VSS
M_enb_p en_b en VDD VDD sg13_lv_pmos w=2u l=0.5u
M_enb_n en_b en VSS VSS sg13_lv_nmos w=1u l=0.5u
M_lk_p locked en_b VDD VDD sg13_lv_pmos w=4u l=0.5u
M_lk_n locked en_b VSS VSS sg13_lv_nmos w=2u l=0.5u
M_pwrg vdd_i en_b VDD VDD sg13_lv_pmos w=160u l=0.25u
X_ren en VSS rppd rval=100k
X_rg0 gain_0 VSS rppd rval=100k
X_rg1 gain_1 VSS rppd rval=100k
X_rg2 gain_2 VSS rppd rval=100k
X_rbyp bypass VSS rppd rval=100k
X_cin rf_in n_m cap_cmim cval=10.0p
X_lg n_m n_b ind_tm2 lval=5.0n rs=0.8
X_rb1 vdd_i n_b rppd rval=1.4k
X_rb2 n_b VSS rppd rval=4.5k
Q1 n_mid n_b n_e npn13G2 8
X_le n_e VSS ind_tm2 lval=0.25n rs=0.2
Q2 n_c n_cb n_mid npn13G2 8
X_rcb1 vdd_i n_cb rppd rval=600
X_ccb n_cb VSS cap_cmim cval=20p
M_g0 n_c gain_0 n_g0 VSS sg13_lv_nmos w=4u l=0.25u
X_rg0l n_g0 VSS rppd rval=120
M_g1 n_c gain_1 n_g1 VSS sg13_lv_nmos w=4u l=0.25u
X_rg1l n_g1 VSS rppd rval=80
M_g2 n_c gain_2 n_g2 VSS sg13_lv_nmos w=4u l=0.25u
X_rg2l n_g2 VSS rppd rval=50
M_bp n_b bypass n_c VSS sg13_lv_nmos w=10u l=0.25u
X_ld vdd_i n_c ind_tm2 lval=3.9n rs=1.8
X_cd n_c VSS cap_cmim cval=0.95p
X_cout n_c rf_out cap_cmim cval=15p
.ends pdkihp130_lna
