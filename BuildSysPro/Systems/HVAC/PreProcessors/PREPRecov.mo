within BuildSysPro.Systems.HVAC.PreProcessors;
function PREPRecov "Determination of heat recovery unit characteristics"

// INPUT VARIABLES  :
  input Modelica.Units.SI.MassFlowRate Man=0.7260 "Outdoor air flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tane=-7
    "Outdoor air inlet temperature";
  input Modelica.Units.NonSI.Temperature_degC Wane=0.002
    "kg/kg.as Outdoor air inlet specific humidity";
  input Modelica.Units.SI.MassFlowRate Mae=0.8142
    "Exhaust air specific flow rate";
  input Modelica.Units.NonSI.Temperature_degC Taee=22
    "Exhaust air inlet temperature";
  input Modelica.Units.NonSI.Temperature_degC Waee=0.005
    "kg/kg.as Exhaust air inlet specific humidity";
   input Real Eff=0.5 "Heat exchanger temperature efficiency";

//OUTPUT VARIABLES :

  output Modelica.Units.SI.ThermalConductance UAan
    "Outdoor air-side heat transfer coefficient";
  output Modelica.Units.SI.ThermalConductance UAae
    "Exhaust air-side heat transfer coefficient";
  output Modelica.Units.SI.VolumeFlowRate Van "Volumetric outdoor air flow rate";
  output Modelica.Units.SI.VolumeFlowRate Vae "Volumetric exhaust air flow rate";

// PARAMETERS :
protected
  Real c1=2.4101;
  Real c2=35.537;
  Real c3=638.3347;
//  coefficients used to describe saturation curve as a quadratic, for t E [4;15] °C:   //     P (Pa) = c1*t² + c2*t + c3  (t in °C)

  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;
  Modelica.Units.SI.SpecificHeatCapacity CpLiq=3800;
                                                   // Assume chilled water as a mixture 20% ethylen glycol and water

  Modelica.Units.SI.SpecificEnthalpy Hfg=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg;
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622

/* MAJOR RESTRICTIONS:   General application is for heat exchanger
                         with four or more rows in a counterflow
                         configuration. Saturation curve approximation used
                         introduce less than 0.2% error on saturation 
                         pressure (reference is AICVF formula) if the 
                         effective average coil surface temperature is 
                         include in [4;15] °C. */

// INTERNAL VARIABLES :

  Real DTlmcf;   //           log mean enthalpy                                 (J/kg)
  Modelica.Units.NonSI.Temperature_degC Taes;
  Modelica.Units.NonSI.Temperature_degC Tans;
  Real UA;   //
  Modelica.Units.SI.Density rhoane;
  Modelica.Units.SI.Density rhoaee;
  Real DELTA;
  Real Can;
  Real Cae;
  Real Qsen;
  Real qF;
  Real pF;
  Real ro;
  Real r;
  Real a;
  Real F;

algorithm
  rhoane:=Patm/Rv/(deltaG + Wane)/(Tane +273.15);
  Van:=Man/rhoane;
  rhoaee:=Patm/Rv/(deltaG + Waee)/(Taee +273.15);
  Vae:=Mae/rhoaee;
// Calculate air-side and water-side capacity rates

 Can :=Man*CpAir;
 Cae :=Mae*CpAir;

// Calculate fresh air leaving temperature

 Tans :=Eff*(Taee - Tane) + Tane;

// Calculate extract air leaving temperature

 Qsen :=Can*(Tans - Tane);
 Taes :=-Qsen/Cae + Taee;

// Calculate log mean temperature difference for a pure counter flow configuration

 DTlmcf :=((Taee - Tans) - (Taes - Tane))/Modelica.Math.log((Taee - Tans)/(Taes - Tane));

/* Calculate correction factor for cross flow configuration.
Expression used is appropriate for cross heat exchanger with one fluid mixed
and the other unmixed. Reference is Bowman*/

  qF :=(Taes - Taee)/(Tane - Taee);
  pF :=(Tane - Tans)/(Tane - Taee);
  ro :=(pF - qF)/Modelica.Math.log((1 - qF)/(1 - pF));
  r :=qF/Modelica.Math.log(1/(1 - qF/pF*Modelica.Math.log(1/(1 - pF))));

  F :=r/ro;

// Calculate global heat transfert coefficient

  UA :=Qsen/DTlmcf/F;

//Calculate UAan and UAextae from UA value

  a :=UA*(1/Van^0.8 + 1/Vae^0.8);
  UAan :=a*Van^0.8;
  UAae :=a*Vae^0.8;

  annotation (Documentation(info="<html>
<p>Model validated - Sila Filfli - 02/2011</p>
<p><h4>Description</h4></p>
<p>The determination of the heat recovery unit characteristics is based on the exchanger's nominal operating point. The exchanger is characterized by a temperature efficiency.   </p>
<p>This preprocessor must be launched before the plate heat exchanger model to retrieve, in particular, the values of two parameters: UAan and UAae.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.5.</a></p>
</html>",
    revisions="<html>
<p>Sila Filfli - May 2012 : Update of BuildSysPro documentation</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>"));
end PREPRecov;
