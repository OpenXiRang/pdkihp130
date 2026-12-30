* pdkihp130_bgr transistor-level Kuijk BJT bandgap (5T CMOS op-amp, zero behavioral E-sources)
.subckt pdkihp130_bgr en trim_0 trim_1 trim_2 trim_3 vref vptat ok VDD VSS
M_enb_p en_b en VDD VDD sg13_lv_pmos w=2u l=0.5u
M_enb_n en_b en VSS VSS sg13_lv_nmos w=1u l=0.5u
M_pwrg vdd_i en_b VDD VDD sg13_lv_pmos w=100u l=0.25u
* 4-branch matched PMOS current mirror
M_p1 n1 n_g vdd_i vdd_i sg13_lv_pmos w=40u l=0.5u
M_p2 n2 n_g vdd_i vdd_i sg13_lv_pmos w=40u l=0.5u
M_p3 vref n_g vdd_i vdd_i sg13_lv_pmos w=40u l=0.5u
M_p4 vptat n_g vdd_i vdd_i sg13_lv_pmos w=40u l=0.5u
* 5T PMOS-input CMOS error amplifier (enforces V(n1) == V(n2))
M_bias nb_g nb_g vdd_i vdd_i sg13_lv_pmos w=12u l=0.5u
X_rbias nb_g n_bpad rppd rval=20k
M_b_en n_bpad en VSS VSS sg13_lv_nmos w=10u l=0.35u
M_tail n_tail nb_g vdd_i vdd_i sg13_lv_pmos w=60u l=0.5u
M_d1 n_am n2 n_tail vdd_i sg13_lv_pmos w=80u l=0.5u
M_d2 n_g  n1 n_tail vdd_i sg13_lv_pmos w=80u l=0.5u
M_al1 n_am n_am VSS VSS sg13_lv_nmos w=20u l=1.5u
M_al2 n_g  n_am VSS VSS sg13_lv_nmos w=20u l=1.5u
* Startup pull-down breaking degenerate zero-current state
M_st1 n_g en n_st VSS sg13_lv_nmos w=0.5u l=2u
X_rst n_st VSS rppd rval=2Meg
* Substrate PNP pair (1x and 8x emitter ratio) + PTAT resistor
Q1 VSS VSS n1 pnp_sg13 1
Q2 VSS VSS ne2 pnp_sg13 8
X_rptat n2 ne2 rppd rval=1200
* Output bandgap stack: Vref = Veb(Q3) + Iptat * (Rbg + trim)
X_rbg vref n_t0 rppd rval=6600
X_rt0 n_t0 n_t1 rppd rval=100
M_tr0 n_t0 trim_0 n_t1 VSS sg13_lv_nmos w=10u l=0.35u
X_rt1 n_t1 n_t2 rppd rval=200
M_tr1 n_t1 trim_1 n_t2 VSS sg13_lv_nmos w=10u l=0.35u
X_rt2 n_t2 n_t3 rppd rval=400
M_tr2 n_t2 trim_2 n_t3 VSS sg13_lv_nmos w=10u l=0.35u
X_rt3 n_t3 ne3 rppd rval=800
M_tr3 n_t3 trim_3 ne3 VSS sg13_lv_nmos w=10u l=0.35u
Q3 VSS VSS ne3 pnp_sg13 1
X_rvptat vptat VSS rppd rval=20k
* Power-down clamps when en=0
M_pd_ref vref en_b VSS VSS sg13_lv_nmos w=4u l=0.35u
M_pd_pt vptat en_b VSS VSS sg13_lv_nmos w=4u l=0.35u
* 2-stage CMOS inverter ok detector
M_ok1p ok_b vref vdd_i vdd_i sg13_lv_pmos w=1u l=0.5u
M_ok1n ok_b vref VSS VSS sg13_lv_nmos w=2u l=0.5u
M_ok2p ok ok_b vdd_i vdd_i sg13_lv_pmos w=4u l=0.5u
M_ok2n ok ok_b VSS VSS sg13_lv_nmos w=2u l=0.5u
M_pd_ok ok en_b VSS VSS sg13_lv_nmos w=4u l=0.35u
X_ren en VSS rppd rval=100k
X_rtr0 trim_0 VSS rppd rval=100k
X_rtr1 trim_1 VSS rppd rval=100k
X_rtr2 trim_2 VSS rppd rval=100k
X_rtr3 trim_3 VSS rppd rval=100k
.ends pdkihp130_bgr
