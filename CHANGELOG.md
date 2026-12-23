# Changelog - BuildSysPro

## [4.0.0] - 2026-12-22

Major release: new modeling domains and changes that break compatibility with 3.7.0.
Models built with 3.7.0 can be updated with the conversion script (see *Upgrading*).

### Added
- More than 200 new models, in particular:
  - Aeraulics and indoor air quality (IAQ): 
    `HeatAndMassTransfer` packages, `Media` package, `BuildingStock.IndividualHousing.MozartIAQ`
  - Energy management (HEMS)
  - Energy usage: electric vehicles, swimming pools
  - HVAC, heat pumps and thermal systems
- Collective housing archetype `GauguinMultizone`
- Mathematical functions
- Technical reports in `Resources`

### Changed
- Library organized by physical phenomenon: `HeatTransfer` packages for thermal studies,
  `HeatAndMassTransfer` packages for thermo-aeraulic studies with or without IAQ
- `Building.Examples` split into `HeatTransfer` and `HeatAndMassTransfer`
- New top-level package `Media` (air types for aeraulic and IAQ studies)
- Model comments and documentation translated into English
- Improved compatibility with OpenModelica (work in progress: some models may not translate or simulate)

### Upgrading
- From BuildSysPro 3.7.0: conversion script `BuildSysPro/Resources/Scripts/ConvertBuildSysPro_from_3.7.0_to_4.0.0.mos`, applied automatically by Dymola when opening a model that uses BuildSysPro 3.7.0.


---

## [3.7.0] - 2025-01-13
### Changed
- Upgraded to Modelica Standard Library (MSL) 4.0.0.
- Integrated IBPSA core library 3.6.0.
- Initial compatibility improvements for Dymola and OpenModelica.
