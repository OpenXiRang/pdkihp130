# ihp-sg13g2 MPW Delivery Package

Uniform `designs/soc_mcu/` MPW and `mpc-frame` delivery package for `OpenXiRang/pdkihp130`.

- Tops: `rtl/SocMcuMpw.sv`, `rtl/FrameSocMcuMpw.sv` (66-bit payload, released under reset)
- Padring: `padring/soc_mcu_padring.{sv,def}` (`sg13g2_IOPadInOut30mA`, `XR-PAD-001` SSO ratios)
- Constraints: `constraints/soc_mcu.sdc`, `constraints/soc_mcu.upf` (`XR-PWR-001`)
- Verification: `tests/SocMcuMpwTb.sv`, `tests/FrameSocMcuMpwTb.sv`
- Signoff receipt: `signoff_receipt.yaml`
