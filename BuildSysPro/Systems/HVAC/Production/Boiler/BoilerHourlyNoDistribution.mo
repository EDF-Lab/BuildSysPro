within BuildSysPro.Systems.HVAC.Production.Boiler;
model BoilerHourlyNoDistribution
  "Boiler configurable from data at 30 and 100% load - Model adapted for assembly WITHOUT distribution system"

  import      Modelica.Units.SI;

  // PARAMETERS //

  // Operating setpoints
  parameter SI.Temperature Teech=343.15
    "Boiler setpoint temperature"
    annotation (Dialog(group="Operating setpoints"));

  // Nominal characteristics
  parameter SI.Power Pchaudnom100=8000
    "Nominal boiler power at 100%"
    annotation (Dialog(group="Nominal characteristics"));
  parameter SI.Temperature Tchaudnom100=343.15
    "Test temperature at 100% load"
    annotation (Dialog(group="Nominal characteristics"));
  parameter Real EffchaudnomPCI100=0.87
    "Boiler efficiency at Tchaudnom100 [0-1]"
    annotation (Dialog(group="Nominal characteristics"));

  parameter SI.Temperature Tchaudnom30=323.15
    "Test temperature at 30% load"
    annotation (Dialog(group="Nominal characteristics"));
  parameter Real EffchaudnomPCI30=0.85
    "Boiler efficiency at Tchaudnom30 [0-1]"
    annotation (Dialog(group="Nominal characteristics"));

  parameter Real Rpcspci=1.111
    "HHV/LHV ratio [1-1.3]"
    annotation (Dialog(group="Nominal characteristics"));
  parameter Real Cchaudnomact=0.001
    "Coefficient of performance evolution according to boiler temperature[0.0005 - 0.008]"
    annotation (Dialog(group="Nominal characteristics"));

  parameter Real PAux = 420
    "Auxiliary power at nominal power in W"
    annotation (Dialog(group="Nominal characteristics"));


  // Standby characteristics
  parameter SI.Power Perteschaudnom0=80
    "Nominal shutdown losses excluding pilot light"
    annotation (Dialog(group="Standby characteristics"));
  parameter SI.TemperatureDifference dTchaudnom0=30
    "Nominal Dt for shutdown losses excluding pilot light"
    annotation (Dialog(group="Standby characteristics"));
  parameter SI.Power Pveill=10
    "Pilot light power"
    annotation (Dialog(group="Standby characteristics"));
  parameter Real Effveill=0.7
    "Pilot light recovery efficiency [0.5 - 1]"
    annotation (Dialog(group="Standby characteristics"));
  parameter SI.Temperature Tlocchaud=293.15
    "Boiler room temperature"
    annotation (Dialog(group="Standby characteristics"));


  // INTERNAL VARIABLES //

  SI.Power Perteschaud;
protected
  Real EffchaudnomPCS100 = EffchaudnomPCI100/ Rpcspci;
  Real EffchaudnomPCS30 =  EffchaudnomPCI30/ Rpcspci;
  Real Effchaudact100 "Boiler efficiency at the time step at 100%";
  Real Effchaudact30 "Boiler efficiency at the time step at 30%";
  SI.Power Perteschaud100
    "Boiler losses at 100% load for the time step";
  SI.Power Perteschaud30
    "Boiler losses at 30% load for the time step";
  SI.Power Perteschaud0
    "Boiler losses at 0% load for the time step";
  SI.Power Pchaudnom30 = 0.3*Pchaudnom100
    "Nominal boiler power at 30%";


  // INTERFACES //

  // Inputs
public
  Modelica.Blocks.Interfaces.BooleanInput OnOff(start=true)
    "Seasonal boiler shutdown"
    annotation (Placement(
        transformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={10,80}),
      iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,70})));
  Modelica.Blocks.Interfaces.RealInput QaFournir
    "Power to be supplied by the boiler"
    annotation (Placement(transformation(extent={{-120,-6},{-80,34}}),
        iconTransformation(extent={{-120,-6},{-80,34}})));

  // Outputs
  Modelica.Blocks.Interfaces.RealOutput FlagChaudiere
    "False if boiler capacity is sufficient, True if capacity is exceeded"
    annotation (Placement(transformation(extent={{92,30},{112,50}}),
        iconTransformation(extent={{94,48},{114,68}})));
  Modelica.Blocks.Interfaces.RealOutput Pconsommee
    "Power required by the boiler (fossil and electric)"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={102,12}),
        iconTransformation(extent={{92,12},{112,32}})));
  Modelica.Blocks.Interfaces.RealOutput PFournie
    "Thermal power (W) supplied by the boiler"
    annotation (Placement(transformation(extent={{92,-14},{112,6}}),
        iconTransformation(extent={{92,-10},{112,10}})));
  Modelica.Blocks.Interfaces.RealOutput Tcons
    "Setpoint temperature (K) (specified in the parameters)"
    annotation (Placement(transformation(extent={{92,-46},{112,-26}}),
        iconTransformation(extent={{92,-54},{112,-34}})));


  Modelica.Blocks.Interfaces.RealOutput PElec
    "Electrical power required by the boiler (W)" annotation (Placement(
        transformation(extent={{92,-30},{112,-10}}), iconTransformation(extent={{92,-32},
            {112,-12}})));

equation

  //Calculation of HHV efficiencies at the time step (temperature correction)
  Effchaudact100 = EffchaudnomPCS100 - Cchaudnomact * (Teech-Tchaudnom100);
  Effchaudact30 = EffchaudnomPCS30 - Cchaudnomact * (Teech-Tchaudnom30);

  //Calculation of losses at 30 and 100% load at the time step
  Perteschaud100 = Pchaudnom100 * (1 - Effchaudact100)/ Effchaudact100;
  Perteschaud30 = Pchaudnom30 * (1 - Effchaudact30)/ Effchaudact30;

  //Calculation of losses at 0% load (Formula applicable if the boiler is outside the heated volume)
  Perteschaud0 = Perteschaudnom0 * (((Teech-Tlocchaud)/( dTchaudnom0))^(1.25))+ Pveill*(1 - Effveill);

  //The boiler sets the network temperature, which is an output variable of the system
  Tcons= Teech;

  //Boiler operation
  if OnOff then
    if QaFournir > Pchaudnom100 then
      FlagChaudiere = 1; // incorrect boiler sizing
      Perteschaud   = Perteschaud100;
      PFournie      = Pchaudnom100;//Calculation of power at the time step
    elseif QaFournir >= (0.3*Pchaudnom100) then
      FlagChaudiere = 0;
      Perteschaud   = (QaFournir - 0.3 * Pchaudnom100)* (Perteschaud100-Perteschaud30) / (0.7*Pchaudnom100) + Perteschaud30;
      PFournie      = QaFournir;
    elseif QaFournir > 0 then
      FlagChaudiere = 0;
      Perteschaud   = QaFournir * (Perteschaud30-Perteschaud0) / (0.3*Pchaudnom100) + Perteschaud0;
      PFournie      = QaFournir;
    else
      FlagChaudiere = 0;
      Perteschaud   = Perteschaud0;
      PFournie      = 0;
    end if;
  else //The boiler is completely shut down
    FlagChaudiere = 0;
    Perteschaud   = 0;
    PFournie      = 0;
  end if;
  // Calculation of the electrical power required for the overall heating installation
  if PFournie > 0 then
    PElec = PAux;
  else
    PElec = Pveill;
  end if;

  Pconsommee = Perteschaud+PFournie;


  annotation (                  Icon(graphics={
        Rectangle(
          extent={{-100,72},{100,-56}},
          lineColor={245,0,0},
          lineThickness=1,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{44,24},{90,16}},
          lineColor={0,0,255},
          textString="Consumed Power"),
        Text(
          extent={{72,62},{88,54}},
          lineColor={0,0,255},
          textString="Flag"),
        Text(
          extent={{50,2},{96,-6}},
          lineColor={0,0,255},
          textString="Supplied Power"),
        Text(
          extent={{-102,38},{-46,26}},
          lineColor={0,0,255},
          textString="Power to be supplied"),
        Polygon(
          points={{-58,-70},{-58,-70},{-50,-60},{-42,-70},{-44,-78},{-48,-80},
              {-56,-78},{-58,-70},{-58,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-54,-74},{-54,-74},{-50,-66},{-44,-74},{-46,-78},{-48,-80},
              {-52,-78},{-54,-74},{-54,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{-38,-70},{-38,-70},{-30,-60},{-22,-70},{-24,-78},{-28,-80},
              {-36,-78},{-38,-70},{-38,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-34,-74},{-34,-74},{-30,-66},{-24,-74},{-26,-78},{-28,-80},
              {-32,-78},{-34,-74},{-34,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{-18,-70},{-18,-70},{-10,-60},{-2,-70},{-4,-78},{-8,-80},{
              -16,-78},{-18,-70},{-18,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-14,-74},{-14,-74},{-10,-66},{-4,-74},{-6,-78},{-8,-80},{
              -12,-78},{-14,-74},{-14,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{2,-70},{2,-70},{10,-60},{18,-70},{16,-78},{12,-80},{4,-78},
              {2,-70},{2,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{6,-74},{6,-74},{10,-66},{16,-74},{14,-78},{12,-80},{8,-78},
              {6,-74},{6,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{22,-70},{22,-70},{30,-60},{38,-70},{36,-78},{32,-80},{24,
              -78},{22,-70},{22,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{26,-74},{26,-74},{30,-66},{36,-74},{34,-78},{32,-80},{28,
              -78},{26,-74},{26,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{42,-70},{42,-70},{50,-60},{58,-70},{56,-78},{52,-80},{44,
              -78},{42,-70},{42,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{46,-74},{46,-74},{50,-66},{56,-74},{54,-78},{52,-80},{48,-78},
              {46,-74},{46,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{64,-70},{64,-70},{72,-60},{80,-70},{78,-78},{74,-80},{66,
              -78},{64,-70},{64,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{68,-74},{68,-74},{72,-66},{78,-74},{76,-78},{74,-80},{70,
              -78},{68,-74},{68,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{-78,-70},{-78,-70},{-70,-60},{-62,-70},{-64,-78},{-68,-80},
              {-76,-78},{-78,-70},{-78,-70}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-74,-74},{-74,-74},{-70,-66},{-64,-74},{-66,-78},{-68,-80},
              {-72,-78},{-74,-74},{-74,-74}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Text(
          extent={{56,-40},{90,-48}},
          lineColor={0,0,255},
          textString="Setpoint Temp."),
        Text(
          extent={{62,-18},{96,-26}},
          lineColor={0,0,255},
          textString="PElec")}),
    Documentation(info="<html>
<p>Model detailed in: <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D.</a></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 11.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>From the nominal characteristics on LHV, the efficiencies at 30 and 100% load on HHV are calculated for the operating conditions of the boiler and the ambient conditions. </p>
<p>The losses at 100, 30 and 0% load are then calculated. </p>
<p>The losses are obtained by linear interpolation between these values according to the required power. </p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>The model allows to calculate the power supplied by a boiler as well as the generation losses. The model can be applied to different types of gas or oil boilers.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hubert Blervaque, Sila Filfli 07/2011 </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hubert BLERVAQUE, Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p>
</html>",
  revisions="<html>
<p>Hubert Blervaque - May 2012</p>
<p>Update of BuildSysPro documentation</p>
<p>Hubert Blervaque - June 2012</p>
<p>Consideration of the following message: <font style=\"color: #ff0000; \">/// Remark Aurélie Kaemmerlen, 10/2011 - the graphical assembly is erroneous for Dymola regarding the connections of the outputs <b>Perteschaud</b> and <b>PFournie</b> since they are used as inputs in the add model of the assembly: calculating the sum of these 2 values directly in the code would certainly solve this problem.</font></p>
<p>Stéphanie Froidurot, Benoît Charrier - January 2018</p>
<p>Addition of a Pelec output to retrieve the electrical power required by the boiler, allowing to distinguish between electrical and fossil consumption.</p>
</html>"));
end BoilerHourlyNoDistribution;
