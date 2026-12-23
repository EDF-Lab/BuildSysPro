within BuildSysPro.BaseClasses.Media.OLD_PSYCHRO;
function HUMIDRATIO "Determination of the specific humidity of the air
from the dry bulb temperature and the wet bulb temperature"

// REFERENCE : AICVF Guide No. 10, "Design guide for air conditioning and industrial air treatment installations", work coordinated by Roger CASARI.

  input Modelica.Units.NonSI.Temperature_degC DBT=25
    "Dry bulb temperature of the air";
  input Modelica.Units.NonSI.Temperature_degC WBT=15
    "Wet bulb temperature of the air";
output Real W "kg/kg.as Specific humidity of the air";

protected
  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=Air.Cpas;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=Air.Cpvap;

  Modelica.Units.SI.SpecificEnthalpy Hfg=Air.Lv;
  Real Rv=Air.rvap;
  Real Ra=Air.ras;
   Real deltaG=Ra/Rv; // 0.622

  Modelica.Units.SI.SpecificHeatCapacity CpWater=4190;

   Real Pvsath;
   Real Wsat;

algorithm
Pvsath:=10^(7.625*WBT/(241 + WBT) + 2.7877);
Wsat:=deltaG*Pvsath/(Patm - Pvsath);
                                 // HR=100
W:=(Wsat*CpWater*WBT + CpAir*(DBT - WBT) - Wsat*(Hfg + CpVap*WBT))/(CpWater*WBT -
    (Hfg + CpVap*DBT));

  annotation (Documentation(info="<html>
<p>Validated model - Sila Filfli - 03/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>"),
   conversion(noneFromVersion=""));
end HUMIDRATIO;
