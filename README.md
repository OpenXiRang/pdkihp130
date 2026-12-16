<div align="center">

<h1>pdkihp130</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-4C6A92?style=flat-square"></a>
<img alt="kind" src="https://img.shields.io/badge/kind-target-5E81AC?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>IHP SG13G2 TechABI socket provider and 130nm PriceABI calibration package.</sub>

</div>

<hr>

### Capabilities

`provides`: `tech.sram`, `tech.pad`, `tech.clk`, `tech.pwr`, `tech.flow`.

### PriceABI Calibration

- **Entries**: `109` packages measured (`sg13g2_stdcell_typ_1p20V_25C.lib` + Yosys + OpenSTA `80 MHz`).
- **Scope**: `109/109` `sta: true` (`WNS`/`TNS`/`slack_ns`/`fmax_mhz` all measured).

### Usage

```console
$ ran lint pdkihp130
$ ran test pdkihp130
$ ran build <target> --target pdkihp130
```

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
- OpenSTA (`80 MHz`): `109/109` entries measured (`sta: true`, WNS/TNS/Fmax); OpenROAD RTL-to-GDSII `mkGpioWrap_16` verified (`1470184` B, `260.0x260.0` um, sha256 `dd88143931d6`).

- Full RTL-to-GDSII PnR receipts (`pnr/gpio/`, `pnr/picorv32/`, `pnr/rvcore/`, `pnr/soc_mcu/` — `mkSocMcu` full SoC `115411608` B, `1800.0x1800.0` um, 0 DRC, 3-corner OpenSTA).

## KLayout DRC/LVS 与 SRAM 硬宏签核

- `pnr/gpio` (`mkGpioWrap_16`，已开启 `USE_FILL=1` 金属填充)：Foundry `sg13g2_lvs.py` **LVS 通过**（`Netlists match`）；`6_final.gds` `1,809,362` B（`56` cells），`sg13g2_minimal_drc.py` 由 `12` 降至 `9` 项（余 `AFil.g/g1` 及小芯片局部金属密度提示，零线宽/间距几何违规）。
- `pnr/sram_macro` (`sram_macro_wrap` 例化真实 `RM_IHPSG13_1P_64x64_c2_bm_bist` 硬宏，已开启 `USE_FILL=1`)：ORFS 6 阶段 RTL-to-GDSII + `6_1_fill` + `kepler-formal` LEC 全通，`6_final.gds` 含真实宏单元（`3,112,036` B，`159` cells，`920.0×260.0` um），`sg13g2_minimal_drc.py` 由 `16` 降至 `8` 项，50 MHz 三工艺角 OpenSTA 均零违例（`fast` `+8.03`/`+2.06` ns、`typ` `+6.79`/`+2.08` ns、`slow` `+4.61`/`+2.13` ns）。
- `pnr/soc_mcu_sram_macro` (`mkSocMcu` 全 SoC 例化真实 `RM_IHPSG13_1P_256x64_c2_bm_bist` 256×64 硬核 SRAM 宏，`USE_FILL=1`)：ORFS 6 阶段 RTL-to-GDSII + `6_1_fill` + `kepler-formal` LEC 全通，`6_final.gds`（`116,042,288` B，`210` cells，`2100.0×2100.0` um，`has_sram_macro_in_gds: true`），VDD/VSS IR drop `0.10%`/`0.12%`，`sg13g2_minimal_drc.py` `26` 项（含 `M2..M5` 及 `Fil` 密度项）；50 MHz OpenSTA `fast` (`+3.79`/`+0.17` ns)、`typ` (`+1.53`/`+0.26` ns) 零违例，`slow` `-3.89`/`+0.41` ns。
