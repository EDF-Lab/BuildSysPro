within BuildSysPro.BaseClasses.Media.OLD_PSYCHRO;
package Air "Functions and constants dedicated to calculating air state variables"

final constant Modelica.Units.SI.SpecificHeatCapacity ras=287
  "Dry air constant";
final constant Modelica.Units.SI.SpecificHeatCapacity rvap=462
  "Water constant";
final constant Modelica.Units.SI.SpecificHeatCapacity Cpas=1006
  "Specific heat at constant pressure of dry air";
final constant Modelica.Units.SI.SpecificHeatCapacity Cpvap=1850
  "Specific heat at constant pressure of water gas";
final constant Modelica.Units.SI.SpecificHeatCapacity Cpliq=4186
  "Specific heat at constant pressure of liquid water";
final constant Modelica.Units.SI.SpecificEnergy Lv=2500800
  "Vaporization energy";
final constant Modelica.Units.SI.SpecificHeatCapacity Cvas=710
  "Specific heat at constant volume of dry air";
final constant Modelica.Units.SI.SpecificHeatCapacity Cvvap=1410
  "Specific heat at constant volume of water vapor";
final constant Modelica.Units.SI.Pressure Pref=101325 "Reference pressure";
final constant Modelica.Units.NonSI.Temperature_degC Tref=273.15
  "Reference temperature";

end Air;
