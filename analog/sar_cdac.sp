* pdkihp130_sar_cdac directly simulatable 12-bit binary MIM charge-redistribution CDAC
.subckt pdkihp130_sar_cdac vin vref sample_en code_0 code_1 code_2 code_3 code_4 code_5 code_6 code_7 code_8 code_9 code_10 code_11 vdac VDD VSS
C0 vdac code_0 10f
C1 vdac code_1 20f
C2 vdac code_2 40f
C3 vdac code_3 80f
C4 vdac code_4 160f
C5 vdac code_5 320f
C6 vdac code_6 640f
C7 vdac code_7 1280f
C8 vdac code_8 2560f
C9 vdac code_9 5120f
C10 vdac code_10 10240f
C11 vdac code_11 20480f
Cterm vdac VSS 10f
Rleak vdac VSS 100G
Rvin vin VSS 100k
Rvref vref VSS 100k
Rse sample_en VSS 100k
Rvdd VDD VSS 100k
.ends pdkihp130_sar_cdac
