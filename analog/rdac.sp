* pdkihp130_rdac transistor-level 12-bit R-2R ladder DAC (zero behavioral E-sources)
.subckt pdkihp130_rdac vref en code_0 code_1 code_2 code_3 code_4 code_5 code_6 code_7 code_8 code_9 code_10 code_11 vout VDD VSS
M_enb_p en_b en VDD VDD sg13_lv_pmos w=2u l=0.5u
M_enb_n en_b en VSS VSS sg13_lv_nmos w=1u l=0.5u
M_vref_p vref_sw en_b vref VDD sg13_lv_pmos w=40u l=0.25u
M_vref_n vref_sw en_b VSS VSS sg13_lv_nmos w=20u l=0.25u
M_cb0p cb_0 code_0 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb0n cb_0 code_0 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw0p leg_0 cb_0 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw0n leg_0 cb_0 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_0 leg_0 rnode_0 rppd rval=20k
X_rterm rnode_0 VSS rppd rval=20k
M_cb1p cb_1 code_1 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb1n cb_1 code_1 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw1p leg_1 cb_1 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw1n leg_1 cb_1 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_1 leg_1 rnode_1 rppd rval=20k
X_rs_1 rnode_0 rnode_1 rppd rval=10k
M_cb2p cb_2 code_2 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb2n cb_2 code_2 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw2p leg_2 cb_2 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw2n leg_2 cb_2 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_2 leg_2 rnode_2 rppd rval=20k
X_rs_2 rnode_1 rnode_2 rppd rval=10k
M_cb3p cb_3 code_3 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb3n cb_3 code_3 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw3p leg_3 cb_3 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw3n leg_3 cb_3 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_3 leg_3 rnode_3 rppd rval=20k
X_rs_3 rnode_2 rnode_3 rppd rval=10k
M_cb4p cb_4 code_4 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb4n cb_4 code_4 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw4p leg_4 cb_4 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw4n leg_4 cb_4 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_4 leg_4 rnode_4 rppd rval=20k
X_rs_4 rnode_3 rnode_4 rppd rval=10k
M_cb5p cb_5 code_5 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb5n cb_5 code_5 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw5p leg_5 cb_5 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw5n leg_5 cb_5 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_5 leg_5 rnode_5 rppd rval=20k
X_rs_5 rnode_4 rnode_5 rppd rval=10k
M_cb6p cb_6 code_6 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb6n cb_6 code_6 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw6p leg_6 cb_6 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw6n leg_6 cb_6 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_6 leg_6 rnode_6 rppd rval=20k
X_rs_6 rnode_5 rnode_6 rppd rval=10k
M_cb7p cb_7 code_7 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb7n cb_7 code_7 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw7p leg_7 cb_7 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw7n leg_7 cb_7 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_7 leg_7 rnode_7 rppd rval=20k
X_rs_7 rnode_6 rnode_7 rppd rval=10k
M_cb8p cb_8 code_8 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb8n cb_8 code_8 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw8p leg_8 cb_8 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw8n leg_8 cb_8 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_8 leg_8 rnode_8 rppd rval=20k
X_rs_8 rnode_7 rnode_8 rppd rval=10k
M_cb9p cb_9 code_9 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb9n cb_9 code_9 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw9p leg_9 cb_9 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw9n leg_9 cb_9 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_9 leg_9 rnode_9 rppd rval=20k
X_rs_9 rnode_8 rnode_9 rppd rval=10k
M_cb10p cb_10 code_10 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb10n cb_10 code_10 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw10p leg_10 cb_10 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw10n leg_10 cb_10 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_10 leg_10 rnode_10 rppd rval=20k
X_rs_10 rnode_9 rnode_10 rppd rval=10k
M_cb11p cb_11 code_11 VDD VDD sg13_lv_pmos w=2u l=0.35u
M_cb11n cb_11 code_11 VSS VSS sg13_lv_nmos w=1u l=0.35u
M_sw11p leg_11 cb_11 vref_sw VDD sg13_lv_pmos w=40u l=0.25u
M_sw11n leg_11 cb_11 VSS VSS sg13_lv_nmos w=20u l=0.25u
X_r2_11 leg_11 vout rppd rval=20k
X_rs_11 rnode_10 vout rppd rval=10k
X_ren en VSS rppd rval=100k
X_rvref vref VSS rppd rval=100k
X_rvdd VDD VSS rppd rval=100k
.ends pdkihp130_rdac
