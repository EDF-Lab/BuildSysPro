within BuildSysPro.Systems.HVAC.HeatExchangers;
model PlateHeatEx

// INPUT VARIABLES  :
  parameter Modelica.Units.SI.MassFlowRate Man=0.7260 "Outdoor air mass flow rate"
    annotation (Dialog(group="Outdoor air"));
  parameter Modelica.Units.SI.VolumeFlowRate VanRat=0.6050
    "Nominal volumetric outdoor air flow rate" annotation (Dialog(group="Outdoor air"));
  parameter Modelica.Units.SI.ThermalConductance UAanRat=1507.6
    "Outdoor air-side heat transfer coefficient"
    annotation (Dialog(group="Outdoor air"));

  parameter Modelica.Units.SI.MassFlowRate Mae=0.8142
    "Exhaust air specific flow rate" annotation (Dialog(group="Exhaust air"));
  parameter Modelica.Units.SI.VolumeFlowRate VaeRat=0.6785
    "Nominal volumetric exhaust air flow rate"
    annotation (Dialog(group="Exhaust air"));
  parameter Modelica.Units.SI.ThermalConductance UAaeRat=1652.5
    "Exhaust air-side heat transfer coefficient"
    annotation (Dialog(group="Exhaust air"));

//OUTPUT VARIABLES :

  //output Modelica.SIunits.Temp_C Tans "Volumetric fresh air temperature";

  //output Modelica.SIunits.Temp_C Taes "Volumetric exhaust air temperature";

// PARAMETERS :
protected
  Real c1=2.4101;
  Real c2=35.537;
  Real c3=638.3347;
//  coefficients used to describe saturation curve as a quadratic, for t E [4;15] °C:   //     P (Pa) = c1*t² + c2*t + c3  (t in °C)

  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;
  Modelica.Units.SI.SpecificHeatCapacity CpLiq=4190;
                                                   // Assume chilled water as a mixture 20% ethylen glycol and water

  Modelica.Units.SI.SpecificEnthalpy Hfg=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg;
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622
//   Modelica.SIunits.VolumeFlowRate Vans "Volumetric outdoor air flow rate";
//   Modelica.SIunits.VolumeFlowRate Vaes "Volumetric exhaust air flow rate";
  Modelica.Units.SI.Power Qtot "Total exchanged power";

/* MAJOR RESTRICTIONS:   General application is for heat exchanger
                         with four or more rows in a counterflow
                         configuration. Saturation curve approximation used
                         introduce less than 0.2% error on saturation 
                         pressure (reference is AICVF formula) if the 
                         effective average coil surface temperature is 
                         include in [4;15] °C. */

// INTERNAL VARIABLES :
  Real UA( start = 50);
  Real UAae(start=50);
  Real UAan( start=50);
  Modelica.Units.SI.Density rhoAire(start=1.2);
  Modelica.Units.SI.Density rhoAirn(start=1.2);
  Real Can( start = 100);
  Real Cae( start = 50);
  Modelica.Units.SI.VolumeFlowRate Vae(start=0.015);
  Modelica.Units.SI.VolumeFlowRate Van(start=0.015);

public
  Modelica.Blocks.Interfaces.RealInput Tane(start=265)
    "Outdoor air inlet temperature"
    annotation (Placement(transformation(extent={{-90,10},{-50,50}}),
        iconTransformation(extent={{-100,40},{-60,80}})));
  Modelica.Blocks.Interfaces.RealOutput Wans
    "Outdoor air specific humidity"
    annotation (Placement(transformation(extent={{52,14},{86,48}}),
        iconTransformation(extent={{60,-40},{100,0}})));
  Modelica.Blocks.Interfaces.RealInput Wane(start=0.0015)
    "kg/kg.as Outdoor air inlet specific humidity"
    annotation (Placement(transformation(extent={{-90,-24},{-50,16}}),
        iconTransformation(extent={{-100,-38},{-60,2}})));
  Modelica.Blocks.Interfaces.RealOutput Tans
    "Outdoor air temperature"
    annotation (Placement(transformation(extent={{52,-30},{86,4}}),
        iconTransformation(extent={{60,20},{100,60}})));
public
  Modelica.Blocks.Interfaces.RealInput Taee(start=295)
    "Exhaust air inlet temperature"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={24,62}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-40,80})));
public
  Modelica.Blocks.Interfaces.RealInput Waee(start=0.008)
    "kg/kg.as Exhaust air inlet specific humidity"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-22,62}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={20,80})));
  Modelica.Blocks.Interfaces.RealOutput Taes
    "Exhaust air temperature"
    annotation (Placement(transformation(extent={{-17,-17},{17,17}},
        rotation=270,
        origin={-21,-69}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-40,-80})));
  Modelica.Blocks.Interfaces.RealOutput Waes
    "Exhaust air specific humidity"
    annotation (Placement(transformation(extent={{-17,-17},{17,17}},
        rotation=270,
        origin={21,-69}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={20,-80})));
equation
//Calculate air density and dry air volumic flow rate
//Calculate extract air density

rhoAire = Patm/Rv/(deltaG + Waee)/(Taee);
Vae = Mae/rhoAire;

// Calculate fresh air density

rhoAirn = Patm/Rv/(deltaG + Wane)/(Tane);
Van = (Man)/(rhoAirn);

Wans = Wane;
Waes = Waee;

// If both flows are zero, set outputs to inputs and return

// if ((abs(Man) < 0) and (abs(Mae) < 0)) then
// Taes = Taee;
// Tans = Tane;
// Wans = Wane;
// Waes = Waee;
// Qtot= 0;
// else

//Calculate air-side heat transfert coefficient as a function of air face velocity
//for an exchange without any condensation.
//(Volumic air flow assuming front face area constant)

UAae = (UAaeRat./VaeRat^0.8)*Vae^0.8;
UAan = (UAanRat./VanRat^0.8)*Van^0.8;
//UAae=100;
//UAan=100;

UA = 1/(1/UAae + 1/UAan);

//Calculate air and liquid capacities

Cae = Mae*(CpAir + Waee*CpVap);
Can = (Man)*(CpAir + Wane*CpVap);
//Can=1000;

//Determine the air leaving conditions using HEATEX function
//for a cross flow configuration for a dry coil
  (Tans,Taes) =BuildSysPro.Systems.HVAC.HeatExchangers.HeatExNUT(
    X1e=Tane,
    C1=Can,
    X2e=Taee,
    C2=Cae,
    UA=UA,
    ConfigHX=5);

Qtot = Can*(Tans - Tane); //%>0

// end if;

  annotation (Documentation(info="<html>
<p><b>Application domain</b></p>
<p>The calculation module determines the performance of a plate heat exchanger. The objective of this secondary component of air conditioning systems is to preheat outdoor air in winter by causing a heat exchange with exhaust air. In the same way, the heat exchanger pre-cools outdoor air in summer. </p>
<p><b>General description</b></p>
<p>The plate heat exchanger consists of a large number of thin aluminum plates, which form narrow channels. In the anti-corrosion version, the plates are covered with a thin plastic coating. Hot exhaust air passes through every other channel while cold outdoor air passes through the others, in counterflow. Thus, the air flows cross in the exchanger and the heat transfer takes place without them meeting. Pressed metal spacers have been placed between the plates in order to ensure efficient heat transfer and prevent them from bending against each other when there is a large pressure difference between outdoor air and exhaust air. </p>
<p>It is essentially a sensible heat transfer that occurs. When the outdoor temperature is low, in preheating mode, water vapor in the exhaust air condenses on the plates, releasing condensation heat to the outdoor air. At very low outdoor temperatures, frost may form on the exhaust side plates. Defrosting is then required. </p>
<p>The defrost function is activated when the outdoor temperature drops below a setpoint, typically set at -7 °C. The defrost register has independently controlled sashes upstream of the exchanger. During defrosting, sashes close sequentially for 10 to 15 minutes. This minimizes the fresh air reduction to at most 10% under 700 Pa. </p>
<p>To be able to parameterize this model, you must first launch the pre-processor <a href=\"modelica://BuildSysPro.Systems.HVAC.PreProcessors.PREPRecov\">PREPRecov</a>.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.5.</a></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Sila Filfli 02/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Sila Filfli - 05/2012 : Update of BuildSysPro documentation</p>
</html>"), Diagram(graphics={   Rectangle(extent={{-50,42},{52,-52}}, lineColor=
             {0,0,255}), Text(
          extent={{-42,2},{46,-8}},
          lineColor={0,0,255},
          textString="Plate heat exchanger")}),
    Icon(graphics));
end PlateHeatEx;
