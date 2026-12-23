within BuildSysPro.Systems.HVAC.PreProcessors;
function PREPROTHEATEX
  "Preprocessor to parameterize a non-hygroscopic rotary heat exchanger"

// INPUT VARIABLES :

  input Modelica.Units.SI.MassFlowRate ManRat=3.48
    "Nominal mass flow rate of outdoor or exhaust air";
  input Modelica.Units.SI.Efficiency EffRat=0.85
    "Efficiency at the operating point";
  input Modelica.Units.SI.Mass M=150 "Weight of the accumulating mass";
  input Modelica.Units.NonSI.AngularVelocity_rpm Nrat=5
    "Wheel rotation speed";
  input Modelica.Units.SI.SpecificHeatCapacity cm=896
    "Specific heat of the accumulating mass";

// OUTPUT VARIABLES

  output Modelica.Units.SI.ThermalConductance UAnRat
    "Outdoor air-side conductance at the operating point";
  output Modelica.Units.SI.ThermalConductance UArRat
    "Exhaust air-side conductance at the operating point";

protected
  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.ThermalConductance Cmin;//minimum flow stream heat capacity rate
  Modelica.Units.SI.ThermalConductance Cmax;//maximum flow stream heat capacity rate
  Real Cr;        //total matrix heat capacity rate ratio,(M.cm.N)/Cmin
  Real NUT0; //Number of Transfer Unit
  Modelica.Units.SI.ThermalConductance hAt;// total conductance
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622
  Modelica.Units.SI.Pressure Patm=101325;
  Real f=0.5; //wheel fraction on exhaust air side
  Real Corr; // Corrective factor
  //Real x;

algorithm
//Calculation of Cmin (Cmin=Cmax), Cr
  Cmin:=ManRat*CpAir;
  Cr:=M*cm*Nrat/60/Cmin;

// Calculation of NUT0
  Corr:=1 - 1/(9*Cr^1.93);
  NUT0:=(EffRat/Corr)/(1 - EffRat/Corr);
                                      // C=1

// Calculation of the total conductance
  hAt:=Cmin*NUT0/(f*(1 - f));

// Calculation of the heat transfer coefficients
  UAnRat:=hAt*(1 - f);
  UArRat:=hAt*f;
// Test of applicability

/*
APPLICABILITY DOMAIN for 1% accuracy:  
(1)        3 <= NUT0 <= 9,                 0.9 <= C* <= 1,         1,25 <= Cr <= 5 ;
(2)        2 <= NUT0 <= 14,                 C* = 1,                                 1,5 <= Cr   ;
(3)        NUT0 <= 20,                         C* = 1,                                  Cr = 2 ;
(4)        whatever NUT0                        C* = 1,                                 5 <= Cr
*/

if ((Cr>=5) or ((Cr>=1.5) and (NUT0<=14) and (NUT0>=2)) or ((NUT0<=20) and (Cr==2)) or ((Cr>=1.25) and (Cr<=5) and (NUT0<=9) and (NUT0>=3))) then
  //x:=0;
// no warning
else
  //x:=1;
   //warning('out of 1% accuracy');
end if;

  annotation (Documentation(info="<html>
<p>Model validated - Sila Filfli - 12/2010</p>
<p><h4>Description</h4></p>
<p>The characteristics of the non-hygroscopic rotary heat exchanger are determined from an operating point, indexed Rat, using the NTU-Effectiveness relationship. </p>
<p>To determine the outdoor and exhaust air-side conductances, it is necessary that the outdoor and exhaust air-side capacity flow rates are identical, C*=1. </p>
<p>The outputs of this preprocessor will serve as inputs in the ECHROT model (UAnRat and UArRat)</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.1.</a></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2010)<br>
--------------------------------------------------------------</b></p></html>",
    revisions="<html>
<p>Sila Filfli - May 2012 : Update of BuildSysPro documentation</p>
</html>"));
end PREPROTHEATEX;
