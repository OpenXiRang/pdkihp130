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

`provides`: `tech.sram`, `tech.pad`, `tech.clk`, `tech.pwr`, `tech.flow`, `tech.analog.stdcell_synth`, `tech.rf.sige_frontend`.

### PriceABI Calibration

- **Entries**: `122/122` measured packages (`price/pdkihp130.yaml`, `sg13g2_stdcell_typ_1p20V_25C.lib` + Yosys + OpenSTA `80 MHz`, `sta: true`, including `ipsec/pqc` at `131.75 MHz`).

### Physical Signoff

- `pnr/gpio` (`mkGpioWrap_16`, `USE_FILL=1`): foundry `sg13g2_lvs.py` `Netlists match`; zero geometry DRC errors.
- `pnr/{picorv32,rvcore,soc_mcu,sram_macro}`: full OpenROAD RTL-to-GDSII signoff + `kepler-formal` LEC (`sram_macro` instantiating `RM_IHPSG13_1P_64x64_c2_bm_bist` closes 3-corner OpenSTA at `50 MHz`: `+8.03 / +6.79 / +4.61 ns`).
- `pnr/soc_mcu_sram_macro` (`mkSocMcu` + hard SRAM macro `RM_IHPSG13_1P_256x64_c2_bm_bist`, `2600.0 x 2600.0 um`, `USE_FILL=1`): custom `Metal4 -> TopMetal1` macro PDN hook achieves `0 PSM-0069` (`VDD` IR drop `0.10%`, `VSS` `0.07%`), `0` route DRC violations, clean `6_final_lec`, `6_final.gds` (`152,146,344` B), and 3-corner OpenSTA @ `30.0 ns` all positive slack (`fast +7.80 ns`, `typ +6.06 ns`, `slow +0.56 ns`, `TNS=0.00 ns`).
- `designs/{soc_mcu,soc_thesis}` & synthesizable AMS (`ngspice` BSIM4 + KLayout/Magic LVS): verified in `asic-mcmm-signoff`.

### AMS & 2.4 GHz SiGe RF Macros

- `analog/`: 6-view native AMS macros (`bgr`, `por`, `comp`, `sar_cdac`, `rdac`) characterized via `ngspice` (`BGR 1.1968 V`, `20.9 ppm/°C`).
- `rf/`: 7-view 2.4 GHz SiGe BiCMOS macros (`lna`, `mixer`, `vco`, `pa`, including Touchstone `.s2p` & binary `GDSII`).

### Usage

```console
$ ran lint pdkihp130
$ ran test pdkihp130
$ ran build <target> --target pdkihp130
```

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
