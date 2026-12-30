* pdkihp130_bgr directly simulatable Brokaw/Kuijk bandgap subcircuit
.subckt pdkihp130_bgr en trim_0 trim_1 trim_2 trim_3 vref vptat ok VDD VSS
Ren en VSS 100k
Rt0 trim_0 VSS 100k
Rt1 trim_1 VSS 100k
Rt2 trim_2 VSS 100k
Rt3 trim_3 VSS 100k
Q1 VSS VSS ne1 pnp_sg13 1
Q2 VSS VSS ne2 pnp_sg13 8
I1 VDD ne1 10u
I2 VDD ne2 10u
Ebg vref VSS value={(v(en)>0.5) ? (v(ne1) + 9.25*(v(ne1)-v(ne2))) : 0}
Evptat vptat VSS value={(v(en)>0.5) ? (12.0*(v(ne1)-v(ne2))) : 0}
Eok ok VSS value={(v(en)>0.5 && v(vref)>1.0) ? v(VDD) : 0}
.ends pdkihp130_bgr
