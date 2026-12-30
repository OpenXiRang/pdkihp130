* pdkihp130_bgr native-device netlist
.subckt pdkihp130_bgr en trim_0 trim_1 trim_2 trim_3 vref vptat ok VDD VSS
Q1 VSS VSS ne1 pnp_sg13 1
Q2 VSS VSS ne2 pnp_sg13 8
M1 vref en VDD VDD sg13_lv_pmos w=2u l=0.5u
R1 vref vptat 12k
R2 vptat VSS 12k
.ends pdkihp130_bgr
