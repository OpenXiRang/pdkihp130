* pdkihp130_comp transistor-level clocked StrongARM comparator (matched hyst + node caps)
.subckt pdkihp130_comp vin_p vin_n clk hyst_0 hyst_1 dout VDD VSS
X_rh0 hyst_0 VSS rppd rval=100k
X_rh1 hyst_1 VSS rppd rval=100k
X_rclk clk VSS rppd rval=100k
M_tail tail clk VSS VSS sg13_lv_nmos w=8u l=0.25u
M_in1 n1 vin_p tail VSS sg13_lv_nmos w=8u l=0.25u
M_in2 n2 vin_n tail VSS sg13_lv_nmos w=8u l=0.25u
* Programmable hysteresis legs on n2 + layout-matched dummy legs on n1
M_hy0_en n_h0 hyst_0 tail VSS sg13_lv_nmos w=1u l=0.25u
M_hy0 n2 vin_n n_h0 VSS sg13_lv_nmos w=0.5u l=0.25u
M_hy1_en n_h1 hyst_1 tail VSS sg13_lv_nmos w=2u l=0.25u
M_hy1 n2 vin_n n_h1 VSS sg13_lv_nmos w=1.0u l=0.25u
M_hy0d_en n_hd0 VSS tail VSS sg13_lv_nmos w=1u l=0.25u
M_hy0d n1 vin_p n_hd0 VSS sg13_lv_nmos w=0.5u l=0.25u
M_hy1d_en n_hd1 VSS tail VSS sg13_lv_nmos w=2u l=0.25u
M_hy1d n1 vin_p n_hd1 VSS sg13_lv_nmos w=1.0u l=0.25u
* Cross-coupled CMOS regenerative latch
M_nl1 lp ln n1 VSS sg13_lv_nmos w=6u l=0.25u
M_nl2 ln lp n2 VSS sg13_lv_nmos w=6u l=0.25u
M_pl1 lp ln VDD VDD sg13_lv_pmos w=6u l=0.25u
M_pl2 ln lp VDD VDD sg13_lv_pmos w=6u l=0.25u
* PMOS precharge switches (active when clk=0)
M_pc1 n1 clk VDD VDD sg13_lv_pmos w=4u l=0.25u
M_pc2 n2 clk VDD VDD sg13_lv_pmos w=4u l=0.25u
M_pc3 lp clk VDD VDD sg13_lv_pmos w=4u l=0.25u
M_pc4 ln clk VDD VDD sg13_lv_pmos w=4u l=0.25u
* Physical parasitic node capacitances for clean differential integration
X_cp1 n1 VSS cap_cmim cval=2e-14
X_cp2 n2 VSS cap_cmim cval=2e-14
X_cpl lp VSS cap_cmim cval=1e-14
X_cpn ln VSS cap_cmim cval=1e-14
* Output CMOS inverter buffer: vin_p > vin_n => lp=0 => dout=VDD
M_bp dout lp VDD VDD sg13_lv_pmos w=6u l=0.25u
M_bn dout lp VSS VSS sg13_lv_nmos w=3u l=0.25u
.ends pdkihp130_comp
