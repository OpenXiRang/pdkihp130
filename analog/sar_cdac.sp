* pdkihp130_sar_cdac 12-bit binary MIM capacitor array + CMOS transmission-gate switch
.subckt pdkihp130_sar_cdac vin vref sample_en code_0 code_1 code_2 code_3 code_4 code_5 code_6 code_7 code_8 code_9 code_10 code_11 vdac VDD VSS
X_c0 vdac code_0 cap_cmim cval=1e-14
X_c1 vdac code_1 cap_cmim cval=2e-14
X_c2 vdac code_2 cap_cmim cval=4e-14
X_c3 vdac code_3 cap_cmim cval=8e-14
X_c4 vdac code_4 cap_cmim cval=1.6e-13
X_c5 vdac code_5 cap_cmim cval=3.2e-13
X_c6 vdac code_6 cap_cmim cval=6.4e-13
X_c7 vdac code_7 cap_cmim cval=1.28e-12
X_c8 vdac code_8 cap_cmim cval=2.56e-12
X_c9 vdac code_9 cap_cmim cval=5.12e-12
X_c10 vdac code_10 cap_cmim cval=1.024e-11
X_c11 vdac code_11 cap_cmim cval=2.048e-11
X_cterm vdac VSS cap_cmim cval=1e-14
M_seb_p se_b sample_en VDD VDD sg13_lv_pmos w=2u l=0.35u
M_seb_n se_b sample_en VSS VSS sg13_lv_nmos w=1u l=0.35u
M_tgn vin sample_en vdac VSS sg13_lv_nmos w=4u l=0.25u
M_tgp vin se_b vdac VDD sg13_lv_pmos w=8u l=0.25u
Rleak vdac VSS 100G
X_rvin vin VSS rppd rval=100k
X_rvref vref VSS rppd rval=100k
X_rse sample_en VSS rppd rval=100k
X_rvdd VDD VSS rppd rval=100k
.ends pdkihp130_sar_cdac
