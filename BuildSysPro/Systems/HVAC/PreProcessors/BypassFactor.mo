within BuildSysPro.Systems.HVAC.PreProcessors;
function BypassFactor "Determination of cold battery bypass factor"

// INPUT VARIABLES  :
  input Modelica.Units.SI.Power QfRat=1000 "Nominal cooling capacity";
  input Modelica.Units.SI.Power QsenRat=930 "Nominal sensible power";
  input Modelica.Units.NonSI.Temperature_degC TaeRatF=27
    "Inlet air temperature";

  input Modelica.Units.NonSI.Temperature_degC TaewRatF=19
    "Nominal wet-bulb temperature of the air at the evaporator inlet";
  input Modelica.Units.SI.VolumeFlowRate VaRat=0.07
    "Nominal volumetric air flow rate";

//OUTPUT VARIABLES :

  output Modelica.Units.NonSI.Temperature_degC TasRat
    "Outlet air temperature";
  output Real WasRat "outlet air specific humidity";
  output Real BF "Bypass factor";

// PARAMETERS :

protected
  Real c1=2.339;
  Real c2 =        40.506;
  Real c3 =                  600.92;
  Real SHR; //sensible heat ratio
  Modelica.Units.SI.Pressure Patm=101325;
  Real DW;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;
  Modelica.Units.SI.SpecificHeatCapacity CpLiq=3800;
                                                   // Assume chilled water as a mixture 20% ethylen glycol and water

  Modelica.Units.SI.SpecificEnthalpy Hfg=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg;
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622
  Modelica.Units.SI.SpecificEnthalpy Dh;
//   Real Cair;
//   Real Cliq;
//   Real CpSat;                  //effective specific heat of satured air        (J/kg°C)
  Real c4;
  Real c5;       //        coefficients of line formed by inlet and outlet air conditions

  Modelica.Units.SI.SpecificEnthalpy haeRat;    //         enthalpy at inlet air condition                 (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hasRat;       //      enthalpy at outlet air condition                 (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hmsRat;
  Modelica.Units.SI.Density rhoae;
  Modelica.Units.SI.Pressure PeeSat;   //       vapor pressure at saturation for Tee                 (Pa)
  Modelica.Units.SI.Pressure Pae;     //          partial pressure at inlet air condition       (Pa)
  Modelica.Units.SI.Pressure Pas;     //          partial pressure at outlet air condition       (Pa)
  Modelica.Units.SI.Pressure Pms;     //          partial pressure at saturation air condition       (Pa)
  Modelica.Units.SI.Pressure PasSat;   //
  Modelica.Units.SI.Pressure Pv;  //                   vapor pressure for Wae                         (Pa)
  Real resistRatio;//   ratio of resistances
  Real WasSat;
  Real WmsRat;
  Real WaeRat;
  Real DELTA;
  Modelica.Units.SI.MassFlowRate MaRat;
  Modelica.Units.NonSI.Temperature_degC TmsRat;

  Modelica.Units.SI.Temperature tae=Modelica.Units.Conversions.from_degC(
      TaeRatF);

algorithm
  (WaeRat) := BuildSysPro.BaseClasses.Media.OLD_PSYCHRO.HUMIDRATIO(DBT=TaeRatF,
    WBT=TaewRatF);

//air mass flow rate

rhoae:=Patm/(Rv*(deltaG + WaeRat)*tae);
MaRat:=rhoae*VaRat;

//inlet inside air enthalpy determination

haeRat:=CpAir*TaeRatF + WaeRat*(Hfg + CpVap*TaeRatF);
SHR:=QsenRat/QfRat;
Dh:=QfRat/MaRat;
DW:=Dh*(1 - SHR)/Hfg;
hasRat:=haeRat - Dh;
WasRat:=WaeRat - DW;

TasRat:=(hasRat - WasRat*Hfg)/(CpAir + CpVap*WasRat);

//checking that leaving air is not above the saturation curve
PasSat:=10^(7.625*TasRat/(241 + TasRat) + 2.7877);
WasSat:=deltaG*PasSat/(Patm - PasSat);

if (WasRat>WasSat) then
    //disp('problem:leaving air states is above saturation curve')
end if;

Pae:=WaeRat*Patm/(deltaG + WaeRat);
Pas:=WasRat*Patm/(deltaG + WasRat);
c4:=(Pae - Pas)/(TaeRatF - TasRat);
c5:=Pae - c4*TaeRatF;

DELTA:=(c2 - c4)^2 - 4*c1*(c3 - c5);

if (DELTA>0) then
    TmsRat:=(-(c2 - c4) + sqrt(DELTA))/(2*c1);
    Pms:=c4*TmsRat + c5;
    WmsRat:=deltaG*Pms/(Patm - Pms);
else //disp('error no intersection')
end if;

hmsRat:=CpAir*TmsRat + WmsRat*(Hfg + CpVap*TmsRat);
BF:=(hasRat - hmsRat)/(haeRat - hmsRat);

  annotation (Documentation(info="<html>
  <p>Model validated - Sila Filfli - 03/2011</p>
  <p><h4>Description and application domain</h4></p>
  <p>This model calculates the efficiency of the cold battery. It is used for data concerning the cold battery of direct expansion air conditioning systems such as SPLIT and VRF. From nominal data such as inlet air temperature, specific humidity or wet-bulb temperature, cooling capacity and sensible or latent power, a nominal efficiency is deduced. </p>
  <p><h4>Model</h4></p>
  <p>The efficiency of the fictitious battery with infinite capacity is then defined as the ratio between the total exchanged power and the maximum exchangeable power in an ideal case. By applying this definition to a battery of infinite capacity, the fictitious enthalpy corresponding to the water inlet temperature is equal to the saturation enthalpy calculated at the average surface temperature. It is then possible to link efficiency and overall enthalpy exchange coefficient.</p>
  <p><u><b>Bibliography</b></u></p>
  <p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.2.</a></p>
  </html>",
    revisions="<html>
  <p>Sila Filfli - May 2012 : Update of BuildSysPro documentation</p>
  <p><b>--------------------------------------------------------------<br>
  Copyright &copy; EDF 2009 - 2026<br>
  BuildSysPro version 4.0.0<br>
  Author : Sila FILFLI, EDF (2011)<br>
  --------------------------------------------------------------</b></p></html>"));
end BypassFactor;
