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

- **Entries**: `96` BSV-emitted modules (`sg13g2_stdcell_typ_1p20V_25C.lib` + Yosys).
- **Scope**: `sta: false` (pre-STA Liberty-mapped area in `um2`; timing/STA not run).

### Usage

```console
$ ran lint pdkihp130
$ ran test pdkihp130
$ ran build <target> --target pdkihp130
```

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
- OpenSTA (`80 MHz`): `91` L4 IPs measured (`sta: true`, WNS/TNS/Fmax); OpenROAD RTL-to-GDSII `mkGpioWrap_16` verified (`1470184` B, `260.0x260.0` um, sha256 `dd88143931d6`).

- Full RTL-to-GDSII PnR receipts (`pnr/gpio/`, `pnr/picorv32/`, `pnr/rvcore/`, `pnr/soc_mcu/` — `mkSocMcu` full SoC `115411608` B, `1800.0x1800.0` um, 0 DRC, 3-corner OpenSTA).
