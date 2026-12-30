* pdkihp130_rdac directly simulatable 12-bit weighted resistor ladder DAC
.subckt pdkihp130_rdac vref en code_0 code_1 code_2 code_3 code_4 code_5 code_6 code_7 code_8 code_9 code_10 code_11 vout VDD VSS
R0 code_0 nsum 40960.000k
R1 code_1 nsum 20480.000k
R2 code_2 nsum 10240.000k
R3 code_3 nsum 5120.000k
R4 code_4 nsum 2560.000k
R5 code_5 nsum 1280.000k
R6 code_6 nsum 640.000k
R7 code_7 nsum 320.000k
R8 code_8 nsum 160.000k
R9 code_9 nsum 80.000k
R10 code_10 nsum 40.000k
R11 code_11 nsum 20.000k
Rterm nsum VSS 40960k
Ren en VSS 100k
Rvref vref VSS 100k
Rvdd VDD VSS 100k
Evout vout VSS value={{(v(en)>0.5) ? v(nsum) : 0}}
.ends pdkihp130_rdac
