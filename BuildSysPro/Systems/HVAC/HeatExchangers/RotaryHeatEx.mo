within BuildSysPro.Systems.HVAC.HeatExchangers;
function RotaryHeatEx "Non-hygroscopic rotary heat exchanger"

// INPUT VARIABLES :

  input Modelica.Units.SI.MassFlowRate Man=5 "Outdoor air mass flow rate";
  input Modelica.Units.SI.MassFlowRate Mar=5 "Exhaust air mass flow rate";
  input Modelica.Units.NonSI.Temperature_degC Tane=46.5
    "Outdoor air inlet temperature";
  input Modelica.Units.NonSI.Temperature_degC Tare=18
    "Exhaust air inlet temperature";
  input Modelica.Units.SI.Mass M=150 "Matrix mass";
  input Modelica.Units.NonSI.AngularVelocity_rpm N=5
    "Wheel rotational speed";
  input Modelica.Units.SI.SpecificHeatCapacity cm=896
    "Matrix specific heat capacity";
  input Modelica.Units.SI.ThermalConductance UAnRat=43057
    "Outdoor air side conductance";
  input Modelica.Units.SI.ThermalConductance UArRat=43057
    "Exhaust air side conductance";
  input Modelica.Units.SI.MassFlowRate ManRat=3.48
    "Outdoor air specific flow rate at rating point";
  input Modelica.Units.SI.Power Pe=370
    "Motor electrical power to spin the wheel";

// OUTPUT VARIABLES

  output Modelica.Units.NonSI.Temperature_degC Tans
    "Outdoor air outlet temperature";
  output Modelica.Units.NonSI.Temperature_degC Tars
    "Exhaust air outlet temperature";
  output Modelica.Units.SI.Efficiency Eff "Efficiency";

  output Modelica.Units.SI.Power Qtot "Total exchanged power";

protected
  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.ThermalConductance Cmin;//minimum flow stream heat capacity rate
  Modelica.Units.SI.ThermalConductance Cmax;//maximum flow stream heat capacity rate
  Real C; //heat capacity rate ratio
  Real Cr;        //total matrix heat capacity rate ratio,(M.cm.N)/Cmin
  Real NUT0; //Number of Transfer Unit
  Modelica.Units.SI.ThermalConductance ChAt;// total conductance
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622
  Modelica.Units.SI.Pressure Patm=101325;
  Real Can;
  Real Car;
  Modelica.Units.SI.ThermalConductance UAr;
  Modelica.Units.SI.ThermalConductance UAn;

algorithm
//Calculation of flow stream capacity rate
  Can:=Man*CpAir;
  Car:=Mar*CpAir;
// Determination of the minimum and maximum flow stream capacity rate
  if (Car<Can) then
     Cmin:=Car;
     Cmax:=Can;
  else
     Cmin:=Can;
     Cmax:=Car;
  end if;

// Calculation of the supply and exhaust side conductances
  UAr:=UArRat*(Mar/ManRat)^0.8;
                              // at rating point, MarRat should be equal to ManRat
  UAn:=UAnRat*(Man/ManRat)^0.8;

// Calculation of NUT0
  NUT0:=1/Cmin*1/(1/UAr + 1/UAn);

// Calculation of a counter flow heat exchanger effectiveness
  C:=Cmin/Cmax;
  if (C==1) then
     Eff:=NUT0/(1 + NUT0);
  else
     Eff:=(1 - exp(-NUT0*(1 - C)))/(1 - C*exp(-NUT0*(1 - C)));
  end if;

// Application of the correction factor of the empirical correlation of Kays and London
  Cr:=M*cm*N/60/Cmin;
  Eff:=Eff*(1 - 1/(9*Cr^1.93));

// Calculation of the outlet temperatures
  Tans:=Tane + Eff*(Tare - Tane)*Cmin/Can;
  Tars:=Tare - Eff*(Tare - Tane)*Cmin/Car;

// Calculation of total power

  Qtot:=Can*(Tans - Tane);

  annotation (Documentation(info="<html>
<p><b><a name=\"_Toc292700558\">A</a><u>pplication domain</b></u> </p>
<p>This is a simplified model of a non-hygroscopic rotary heat exchanger parameterized with a single operating point. A wheel, in slow rotation 5 to 10 rpm, is crossed simultaneously by outdoor air and exhaust air stream in counterflow. Its structure is made of an aluminum honeycomb, which stores sensible heat in contact with the hottest air stream, to restore it to the coldest air. The model's purpose is to calculate the rotary heat exchanger performances under given conditions.</p>
<p><b><a name=\"_Toc292700560\">P</a><u>re-processor</b></u> </p>
<p>To be able to parameterize this model, in particular to calculate the values of UAnRat and UArRat, you must first launch the pre-processor <a href=\"modelica://BuildSysPro.Systems.HVAC.PreProcessors.PREPROTHEATEX\">PREPROTHEATEX</a>.</p>
<p>The characteristics of the non-hygroscopic rotary heat exchanger are determined from an operating point, using the NUT-Efficiency relationship.</p>
<p>To determine outdoor and exhaust air side conductances, it is necessary that capacity flow rates on outdoor and exhaust sides are identical, C*=1.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.1.</a></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Sila Filfli 01/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Sila Filfli - 05/2012 : Update of BuildSysPro documentation</p>
</html>"));
end RotaryHeatEx;
