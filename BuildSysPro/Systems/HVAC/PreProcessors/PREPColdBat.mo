within BuildSysPro.Systems.HVAC.PreProcessors;
function PREPColdBat
  "Preprocessor that allows the identification of the characteristics of the cold battery from a nominal operating point"

// INPUT VARIABLES  :
  input Modelica.Units.SI.MassFlowRate Me=4.2 "Nominal fluid flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tee=5.56
    "Nominal inlet fluid temperature";
  input Modelica.Units.SI.MassFlowRate Ma=6.4 "Nominal air flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tae=26.67
    "Nominal dry air inlet temperature";
   input Real Wae=0.0112
    "kg/kg as Nominal specific humidity of inlet air";
  input Modelica.Units.SI.Power Qtot=88000 "Nominal total power";
  input Modelica.Units.SI.Power Qsen=66000 "Nominal sensible power";

//OUTPUT VARIABLES :

  output Modelica.Units.SI.ThermalConductance UAint
    "Fluid-side heat transfer coefficient";
  output Modelica.Units.SI.ThermalConductance UAext
    "Air-side heat transfer coefficient";
  output Modelica.Units.SI.VolumeFlowRate Va "Volumetric air flow rate";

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
  Modelica.Units.SI.SpecificHeatCapacity CpSat;                 //effective specific heat of satured air        (J/kg°C)
  Real c4;
  Real c5;       //        coefficients of line formed by inlet and outlet air conditions
  Real Dhlm;   //           log mean enthalpy                                 (J/kg)
  Real effectivenessInf;   //  coil effectiveness for infinite coil capacity (-)
  Modelica.Units.SI.SpecificEnthalpy hae;    //         enthalpy at inlet air condition                 (J/kg)
  Modelica.Units.SI.SpecificEnthalpy has;       //      enthalpy at outlet air condition                 (J/kg)
  Modelica.Units.SI.SpecificEnthalpy heeSat;  //             fictitious enthalpy at saturation for Tee     (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hesSat;
                                           //           fictitious enthalpy at saturation for Tes     (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hms;  //            enthalpy at saturation according to Tms         (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hr;  //                  enthalpy at saturation according to Tr         (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hlat;  //
  Modelica.Units.SI.Pressure PeeSat;   //       vapor pressure at saturation for Tee                 (Pa)
  Modelica.Units.SI.Pressure Pae;     //          partial pressure at inlet air condition       (Pa)
  Modelica.Units.SI.Pressure Pas;   //          partial pressure at outlet air condition      (Pa)
  Modelica.Units.SI.Pressure Pv;  //                   vapor pressure for Wae                         (Pa)
  Modelica.Units.NonSI.Temperature_degC Tms;
                                 //           effective average surface temperature         (°C)
  Modelica.Units.NonSI.Temperature_degC Tr;
                                //                   dew point temperature at inlet air condition  (°C)
  Real UAh;   //           overall enthalpy heat transfert coefficient   (kg/s)
  Real WeeSat;   //        humidity ratio at saturation for Tee                 (-)
  Real Wms;   //           humidity ratio at saturation for Tms          (-)
  Modelica.Units.SI.Density rhoa;
  Modelica.Units.SI.Power Qlat "Latent power";
  Real Was;   //
  Modelica.Units.NonSI.Temperature_degC Tas;
  Modelica.Units.SI.Pressure PasSat;
  Real WasSat;   //
  Real DELTA;
  Modelica.Units.SI.Pressure Pms;
  Modelica.Units.SI.Temperature TaeK=Modelica.Units.Conversions.from_degC(Tae);

algorithm
// Calculate inlet air density and inlet dry air volumic flow rate

  rhoa:=Patm/Rv/(deltaG + Wae)/(Tae +273.15);
  Va:=Ma/rhoa;

// Calculate properties of air and liquid at rating point

  hae :=CpAir*Tae + Wae .* (Hfg + CpVap*Tae);
  PeeSat :=10.^(7.625*Tee ./ (241.0 + Tee) + 2.7877);
  WeeSat :=deltaG*PeeSat ./ (Patm - PeeSat);
  heeSat :=CpAir*Tee + WeeSat .* (Hfg + CpVap*Tee);

// Calculate leaving air states at rating point

  has :=hae - Qtot ./ Ma;
  Qlat :=Qtot - Qsen;
  hlat :=hae - Qlat ./ Ma;
  Was :=(hlat - CpAir*Tae) ./ (Hfg + Tae*CpVap);
  Tas :=(has - Was*Hfg) ./ (CpAir + Was*CpVap);

// Checking leaving air states is not above the saturation curve

  PasSat :=10.^(7.625*Tas ./ (241.0 + Tas) + 2.7877);
  WasSat :=deltaG*PasSat ./ (Patm - PasSat);

  if (Was>WasSat) then
  //disp ('You have a problem: leaving air states is above the saturation curve')
  else

  // Calculate leaving liquid states at rating point assuming fictitious
  // enthalpy with corresponding fictitious specific heat

    Pv :=Patm*Wae ./ (deltaG + Wae);

  // Saturation curve equation used is log10(Psat) = 7.625*t/(241.0+t)+2.7877
  // This is AICVF formula (Association of Heating, Ventilation and Air Conditioning
  // Engineers of France).

    Tr :=31.61 ./ (1./(Modelica.Math.log10(Pv) - 2.7877) - 0.13);
    hr :=CpAir*Tr + Wae .* (Hfg + CpVap*Tr);
    CpSat :=(hr - heeSat) ./ (Tr - Tee);

    hesSat :=heeSat + CpSat/CpLiq ./ Me .* Qtot;

  // Log mean enthalpy evaluation

    Dhlm :=((hae - hesSat) - (has - heeSat)) ./ Modelica.Math.log((hae - hesSat)
       ./ (has - heeSat));

  // Calculate global heat exchange coefficient

    UAh :=Qtot ./ Dhlm;

  /* Determine air-side coefficient UAext assuming that the surface temperature is uniform
   and is the effective average surface temperature ( or apparatus dew point). The heat 
   transfert between the air and the surface can be modeled using the effectiveness-Ntu
   model with infinite coil capacity. As UAext just depends on air-side flow and air-side 
   geometry, UAext can be identified using this method.
   Average surface temperature is calculated as the intersection of the saturation curve and
   the straight line formed by air conditions bewteen inlet and outlet. For direct and 
   non-iterative resolution saturation curve is approximate using a quadratic equation:
   P (Pa) = c1*t² + c2*t + c3
   The line equation is: P = c4*t + c5. Equation to solve is: c1*t² + (c2-c4)*t + c3-c5 = 0
  */

    Pae :=Wae*Patm ./ (deltaG + Wae);
    Pas :=Was*Patm ./ (deltaG + Was);
    c4 :=(Pae - Pas) ./ (Tae - Tas);
    c5 :=Pae - c4 .* Tae;
    DELTA :=(c2 - c4) .^ 2 - 4*c1*(c3 - c5);

    if (DELTA>0) then
    Tms :=(-(c2 - c4) + sqrt(DELTA)) ./ (2*c1);
    Pms :=c4 .* Tms + c5;
    Wms :=deltaG*Pms ./ (Patm - Pms);
    hms :=CpAir*Tms + Wms .* (Hfg + CpVap*Tms);
    effectivenessInf :=(hae - has) ./ (hae - hms);

  // Calculate UAext assuming infinite capacity coil with uniform surface temperature

    UAext :=-Ma .* (CpAir + Wae*CpVap) .* Modelica.Math.log(1 - effectivenessInf);

  // Calculate Uaint in the case of the real cooling coil

    UAint :=CpSat ./ (1./UAh - (CpAir + Wae*CpVap) ./ UAext);

    else
  //disp ('You have a problem: no intersection bewteen the inlet-outlet air line and the saturation curve')
    end if;
  end if;

  annotation (Documentation(info="<html>
<p>Model validated - Sila Filfli - 02/2011</p>
<p><h4>Description</h4></p>
<p>The performance of the heat exchanger is dictated by the heat exchange coefficients. The parameterization module therefore identifies the different coefficients involved in order to characterize the cold battery. The parameterization is carried out by considering a wet regime operation. The primary fluid is therefore represented by a fictitious enthalpy corresponding to that which the saturated air would have at the water temperature. </p>
<p>This preprocessor must be launched downstream of the use of the cold battery model, it allows to calculate the parameters necessary for the use of the latter.</p>
<p><u><b>Bibliography</b></u></p><p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.2.</a></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
    revisions="<html>
<p>Sila Filfli - May 2012 : Update of BuildSysPro documentation</p>
</html>"));
end PREPColdBat;
