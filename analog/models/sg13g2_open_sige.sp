* Open IHP SG13G2-style 130nm BiCMOS + SiGe HBT npn13G2 (~300 GHz fT) characterization card
.model sg13_lv_nmos nmos level=54 version=4.8.2
+ toxe=2.9e-9 vth0=0.38 u0=0.042 vsat=1.35e5 rdsw=180
.model sg13_lv_pmos pmos level=54 version=4.8.2
+ toxe=3.0e-9 vth0=-0.40 u0=0.017 vsat=1.1e5 rdsw=320
.model npn13G2 npn is=2.5e-17 bf=220 vaf=120 ikf=25m rb=18 rc=8 re=1.5
+ tf=0.52p cje=28f cjc=12f cjs=6f tr=25p
.model pnp_sg13 pnp is=1.8e-17 bf=100 vaf=55 rb=90 rc=28
.subckt cap_cmim top bot cval=100f
C1 top bot {cval}
.ends cap_cmim
.subckt rppd a b rval=1k
R1 a b {rval}
.ends rppd
.subckt ind_tm2 p1 p2 lval=2.0n rs=2.8 cox=35f rsub=400
L1 p1 nmid {lval}
Rser nmid p2 {rs}
C1 p1 ns1 {cox}
R1 ns1 0 {rsub}
C2 p2 ns2 {cox}
R2 ns2 0 {rsub}
.ends ind_tm2
