![BuildSysPro](BuildSysPro/Resources/Images/LOGO_BUILDSYSPRO.png)

## About BuildSysPro

[BuildSysPro](https://github.com/EDF-Lab/BuildSysPro) is an open-source Modelica library for modelling building physics, districts, HVAC systems, and indoor environmental quality. It has been developed in the Modelica language from the [Modelica Association](https://www.modelica.org) and is compliant with the Modelica Standard Library (MSL 4.0.0).

The library is released under the open source [3-Clause BSD License](https://opensource.org/licenses/BSD-3-Clause).

BuildSysPro has been designed for building energy performance evaluation, HVAC technology integration, district-scale simulation, and indoor air quality assessment. Developed for research and industrial applications, it is also widely used for academic and teaching purposes.

## Current release and Compatibilities

Current release of BuildSysPro is [![GitHub Release](https://img.shields.io/github/v/release/EDF-Lab/BuildSysPro)](https://github.com/EDF-Lab/BuildSysPro/releases). \
It is developed on Dymola and is also mostly compatible with OpenModelica.

The library is compatible with models from the Modelica Standard Library, in particular with `Modelica.Thermal.HeatTransfer`, `Modelica.Fluid`, and `Modelica.Media`.

## Key Features

- **Building Envelope & Thermal Physics:** Multilayer walls, 1D/2D thermal conduction, thermal bridges, dynamic double glazing, solar radiation and masks, weather readers.
- **Indoor Air Quality (IAQ) & Ventilation (New in v4.0.0):** Air pollutant transport ($CO_2$, VOCs, $PM_{2.5}$), surface sorption and deposition, coupled thermo-aeraulic ventilation (self-regulating and humidity-controlled MEV).
- **HVAC Systems & Renewable Energy:** Heat pumps, domestic hot water (DHW), boilers, radiators, fan coils, thermal and PV solar systems.
- **Energy Management & Smart Grids:** Home Energy Management Systems (HEMS), electric vehicle charging, thermal energy storage, and self-consumption controls.
- **Building Archetypes:** Ready-to-simulate individual houses (*Mozart*) and collective residential buildings (*Gauguin*, *Matisse*, *Picasso*).

## Library structure

BuildSysPro is organised by physical phenomenon. The type of study determines which models to use:

- **Thermal studies**: use the thermal models, in particular the `HeatTransfer` packages
  (e.g. `Building.BuildingEnvelope.HeatTransfer`, `Building.Zones.HeatTransfer`),
  as well as the other thermal models of the library (systems, building archetypes, ...).
- **Thermo-aeraulic studies, with or without IAQ**: use the `HeatAndMassTransfer` packages
  (e.g. `Building.BuildingEnvelope.HeatAndMassTransfer`, `Building.AirFlow.HeatAndMassTransfer`)
  and the IAQ building archetype `BuildingStock.IndividualHousing.MozartIAQ`.
  The air type, chosen in the `Media` package, sets which pollutants are tracked:
  - `Pure_Air`: thermo-aeraulic study without IAQ (moist air, no pollutant)
  - `Air_CO2`, `Air_PM25`, `Air_6Gazes_3Particles`: thermo-aeraulic study with IAQ
  - `GenericAirType`: to define your own set of pollutants

All connected IAQ components (rooms, walls, sources, sensors) must use the same air type.

## Getting Started

### Prerequisites
- A Modelica-compliant simulation environment: **Dymola** or **OpenModelica**.
- **Modelica Standard Library 4.0.0**.

### Installation & Usage
1. Open `BuildSysPro/package.mo` in your Modelica tool (Dymola or OMEdit).
2. Explore and simulate example models, for instance:
   - `BuildSysPro.BuildingStock.Examples.MozartGV`
   - `BuildSysPro.BuildingStock.Examples.MozartAeraulicMEV`

## Documentation and Tutorials

- Detailed documentation is available directly within the components inside the Modelica environment.

## How to contribute

Contributions from the community are welcome! You can ask questions, report bugs or request a new feature by opening an [issue](https://github.com/EDF-Lab/BuildSysPro/issues/new/choose).

## Citation and References

To cite the BuildSysPro library, please refer to:
- Plessis G., Kaemmerlen A., Lindsay A. (2014) [BuildSysPro: a Modelica library for modelling buildings and energy systems](https://ep.liu.se/ecp/096/122/ecp14096122.pdf). Modelica Conference 2014.

Other relevant publications:
- Schumann M. (2015) [Vers une plate-forme de modélisation du bâtiment au quartier multiphysique avec Modelica et BuildSysPro](http://ibpsa.fr/jdownloads/Simurex/2015/Presentations/29_01_mathieuschumann.pdf), SIMUREX 2015.
- Bouquerel M., Bermes S., Brun A., Bouia H., Lecussan R., Charrier B. (2019) [Building Energy Modeling at District Scale through BIM Based Automatic Model Generation](http://www.ibpsa.org/proceedings/BS2019/BS2019_211008.pdf), Building Simulation Conference 2019.
- Bouquerel M. et al. (2021) [Application of MyBEM to a building renovation concept with solar harvesting technologies](https://publications.ibpsa.org/proceedings/bs/2021/papers/bs2021_30153.pdf), Building Simulation Conference 2021.
