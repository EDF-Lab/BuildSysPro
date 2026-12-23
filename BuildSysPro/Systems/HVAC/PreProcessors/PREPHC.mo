within BuildSysPro.Systems.HVAC.PreProcessors;
function PREPHC "Determination of hot water battery characteristics"

// Restrictions: heat exchanger with 1 or 2 rows;

// Inputs

  input Modelica.Units.SI.MassFlowRate Me=1.87 "Nominal fluid flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tee=48.9
    "Nominal inlet fluid temperature";
  input Modelica.Units.SI.MassFlowRate Ma=6.8 "Nominal air flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tae=15.6
    "Nominal dry air inlet temperature";
  input Real Wae = 0.007
    "kg/kg as Nominal specific humidity of inlet air";
  input Modelica.Units.SI.Power Qtot=44000 "Nominal total power";

 // OUTPUT VARIABLES

  output Modelica.Units.SI.ThermalConductance UAint
    "Fluid-side heat transfer coefficient";
  output Modelica.Units.SI.ThermalConductance UAext
    "Air-side heat transfer coefficient";
  output Modelica.Units.SI.VolumeFlowRate Va "Volumetric air flow rate";

protected
  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;
  Modelica.Units.SI.SpecificHeatCapacity CpLiq=4180;

  Modelica.Units.SI.SpecificEnthalpy Hfg=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg;
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622
  Real UA; //Global heat transfer coefficient
  Real n=1.89; //Coefficient used to calculate U on the inside and outside"
  Real Tes;
  Real Tas;
  Real DTlmcf;
  Real qF;
  Real pF;
  Real ro;
  Real r;
  Real F;
  Real Ce;
  Real Ca;
  Real rhoAir;

algorithm
 //Calculate air density and dry air volumic flow rate at rating
        rhoAir := Patm/Rv/(deltaG + Wae)/(Tae+273.15);
        Va := Ma/rhoAir;

// Calculate air-side and water-side capacity rates

        Ca :=Ma*(CpAir + Wae*CpVap);
        Ce :=Me*CpLiq;

// Calculate air and water leaving temperatures

        Tas :=Qtot/Ca + Tae;
        Tes :=-Qtot/Ce + Tee;

// Calculate log mean temperature difference for a pure counter flow configuration

        DTlmcf :=((Tes - Tae) - (Tee - Tas))/Modelica.Math.log((Tes - Tae)/(Tee - Tas));

// Calculate correction factor for cross flow configuration.
// Expression used is appropriate for cross heat exchanger with one fluid mixed
// and the other unmixed. Reference is Bowman

                qF := (Tes-Tee)/(Tae-Tee);
                pF := (Tae-Tas)/(Tae-Tee);
                ro := (pF-qF)/Modelica.Math.log((1-qF)/(1-pF));
                r := qF/Modelica.Math.log(1/(1-qF/pF*Modelica.Math.log(1/(1-pF))));

                F := r/ro;

// Calculate global heat transfert coefficient

                UA := Qtot/DTlmcf/F;

// Calculate UAext and UAint as a repartition of UA
// UAext = 1/n UAint

        UAint := (n+1)*UA;
        UAext := (n+1)/n*UA;

  annotation (Documentation(info="<html>
<p>Model validated - Sila Filfli - 12/2010</p>
<p><h4>Description</h4></p>
<p>This preprocessor allows the identification of internal and external exchange coefficients from an operating point, to be used downstream of the hot battery model.</p>
<p>The characteristics of the hot battery are determined from an operating point using the logarithmic mean temperature difference method applied to a counterflow exchanger. A correction factor is introduced because the hot battery cannot be assimilated to a counterflow exchanger due to its configuration (crossflow with 1 or 2 rows). The determination of this correction factor F is carried out using SMITH's correlations.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.3.</a></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2010)<br>
--------------------------------------------------------------</b></p></html>",
    revisions="<html>
<p>Sila Filfli - May 2012 : Update of BuildSysPro documentation</p>
</html>"));
end PREPHC;
