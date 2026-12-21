# ihp-sg13g2 MPW 交付包

本目录交付 `OpenXiRang/pdkihp130` 的统一 `designs/soc_mcu/` MPW / `mpc-frame` 兼容包。

- 顶层：`rtl/SocMcuMpw.sv`、`rtl/FrameSocMcuMpw.sv`（66 位载荷，复位全释放）
- 焊盘环：`padring/soc_mcu_padring.{sv,def}`（`sg13g2_IOPadInOut30mA`，四边电源配比符合 `XR-PAD-001`）
- 约束：`constraints/soc_mcu.sdc`、`constraints/soc_mcu.upf`（`XR-PWR-001`）
- 验证：`tests/SocMcuMpwTb.sv`、`tests/FrameSocMcuMpwTb.sv`
- 签核回执：`signoff_receipt.yaml`
