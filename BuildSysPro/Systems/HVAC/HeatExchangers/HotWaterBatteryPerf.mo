within BuildSysPro.Systems.HVAC.HeatExchangers;
function HotWaterBatteryPerf
  "Performance determination of hot water battery"

// Restrictions: heat exchanger with 1 or 2 rows;

// Inputs

  input Modelica.Units.SI.MassFlowRate Me=1.6 "Fluid flow rate";
  input Modelica.Units.SI.MassFlowRate MeRat=1.87 "Nominal fluid flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tee=62.2
    "Fluid inlet temperature";
  input Modelica.Units.SI.MassFlowRate Ma=2.887 "Dry air flow rate";

  input Modelica.Units.NonSI.Temperature_degC Tae=15.6
    "Dry air inlet temperature";
  input Real Wae = 0.008 "kg/kg as Air specific humidity at the inlet";
  input Modelica.Units.SI.ThermalConductance UAintRat=4692
    "Nominal fluid-side heat transfer coefficient";
  input Modelica.Units.SI.ThermalConductance UAextRat=2482
    "Nominal air-side heat transfer coefficient";
  input Modelica.Units.SI.VolumeFlowRate VaRat=5.622
    "Nominal air volumetric flow rate";

 // OUTPUT VARIABLES

  output Modelica.Units.NonSI.Temperature_degC Tes
    "Fluid outlet temperature";
  output Modelica.Units.NonSI.Temperature_degC Tas
    "Dry air outlet temperature";
  output Real Was = 0.008
    "kg/kg as Air specific humidity at the outlet";
  output Modelica.Units.SI.Power Qtot "Nominal total power";

protected
  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;
  Modelica.Units.SI.SpecificHeatCapacity CpLiq=4180;

  Modelica.Units.SI.SpecificEnthalpy Hfg=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg;
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622;
  Real Ce;
  Real Ca;
  Real Va;
  Real rhoAir;
  Modelica.Units.SI.ThermalConductance UAext;
  Modelica.Units.SI.ThermalConductance UAint;
  Real ConfigHX;
  Real UA;

algorithm
 //Calculate air density and dry air volumic flow rate at rating
  rhoAir := Patm/Rv/(deltaG + Wae)/(Tae+273.15);
  Va := Ma/rhoAir;

  Was := Wae;

// if both flow rates are zero

//   if (Ma == 0 and Me == 0) then
//        Tes = Tee;
//        Tas = Tae;
//
//   if end;

// Calculate air-side heat transfert coefficient as a function of air face velocity
//for an exchange without any condensation.(Volumic air flow assuming front face area
//constant and water-side heat transfert coefficient as a function of water velocity
//in tubes (water mass flow assuming internal diameter and water density are constant)

  UAext := (UAextRat/(VaRat^0.67))*(Va^0.67);
  UAint := (UAintRat/(MeRat^0.8))*(Me^0.8);

  UA := 1/(1/UAext+1/UAint);

// Calculate air-side and water-side capacity rates

  Ca :=Ma*(CpAir + Wae*CpVap);
  Ce :=Me*CpLiq;

  if (Ca < Ce) then
    ConfigHX :=6;
  else
    ConfigHX :=5;
  end if;

// Determine the air and water outlet conditions using HEATEX function
// for a crossflow configuration for a dry coil

  //[Tes,Tas] = HEATEX (Cliq,Tee,Cair,Tae,UA,ConfigHX);
  (Tes,Tas) :=BuildSysPro.Systems.HVAC.HeatExchangers.HeatExNUT(
    C1=Ce,
    X1e=Tee,
    C2=Ca,
    X2e=Tae,
    UA=UA,
    ConfigHX=ConfigHX);

  Qtot := Ca*(Tas-Tae);

  annotation (Documentation(info="<html>
<p><b>Application domain</b></p>
<p>The purpose is to model a hot water battery based on a given operating point. </p>
<p><b>General description</b></p>
<p>This module calculates water and air outlet temperatures as well as specific humidity and the heating capacity of the air-water heat exchanger. Air and water conditions can be determined using the relationship between exchanger effectiveness and its number of transfer units. The exchanger is assimilated to a crossflow exchanger with mixed fluid on the air side and unmixed fluid on the water side. The global heat transfer coefficient is determined from a battery operating point. A flat-rate distribution key built on known values allows it to be distributed into a share corresponding to the exchange coefficients on the water side and air side. </p>
<p>The battery model allows the calculation of battery performance under given conditions. </p>
<p>The following preprocessor must be used upstream of this model to calculate some parameters: <a href=\"modelica://BuildSysPro.Systems.HVAC.PreProcessors.PREPHC\">PREPHC</a>.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.3.</a></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Sila Filfli 12/2010</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2010)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Sila Filfli - 05/2012 : Update of BuildSysPro documentation</p>
</html>"));
end HotWaterBatteryPerf;
