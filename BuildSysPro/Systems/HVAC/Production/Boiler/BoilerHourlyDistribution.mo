within BuildSysPro.Systems.HVAC.Production.Boiler;
model BoilerHourlyDistribution
  "Boiler configurable from data at 30 and 100% load - Model adapted for assembly WITH distribution system"

  import      Modelica.Units.SI;

  // PARAMETERS //

  // Operating setpoints
  parameter SI.Temperature Teech=343.15
    "Boiler setpoint temperature = distribution network temperature"
    annotation (Dialog(group="Operating setpoints"));
  parameter SI.MassFlowRate Debit=0.1
    "Circulation flow rate in the network"
    annotation (Dialog(group="Operating setpoints"));
  parameter SI.SpecificHeatCapacity CpLiq=4180
    "Heat transfer fluid Cp of the network"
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
    "Coefficient of performance evolution according to boiler temperature [0.0005 - 0.008]"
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


  // INTERFACES //


  // Inputs
  Modelica.Blocks.Interfaces.BooleanInput OnOff(start=true)
    "Seasonal boiler shutdown"
    annotation (Placement(
        transformation(extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-20,100}),
      iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={2,72})));
  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{-120,30},{-80,70}}),
        iconTransformation(extent={{-112,-40},{-92,-20}})));

  // Outputs
  Modelica.Blocks.Interfaces.RealOutput FlagChaudiere
    "False if boiler capacity is sufficient, True if capacity is exceeded"
    annotation (Placement(transformation(extent={{92,10},{112,30}}),
        iconTransformation(extent={{94,52},{106,64}})));
  Modelica.Blocks.Interfaces.RealOutput Pconsommee
    "Power required by the boiler (fossil and electric)"
    annotation (Placement(transformation(extent={{90,-30},{110,-10}}),
        iconTransformation(extent={{94,20},{108,34}})));
  Modelica.Blocks.Interfaces.RealOutput PFournie
    "Thermal power (W) supplied by the boiler (excluding losses)"
    annotation (Placement(transformation(extent={{90,-50},{110,-30}}),
        iconTransformation(extent={{94,2},{108,16}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{80,30},{120,70}}),
        iconTransformation(extent={{92,-40},{112,-20}})));

  // BOILER MODEL
  BoilerHourlyNoDistribution chaudiere(
    Pchaudnom100=Pchaudnom100,
    Tchaudnom100=Tchaudnom100,
    EffchaudnomPCI100=EffchaudnomPCI100,
    Tchaudnom30=Tchaudnom30,
    EffchaudnomPCI30=EffchaudnomPCI30,
    Rpcspci=Rpcspci,
    Cchaudnomact=Cchaudnomact,
    PAux=0,
    Perteschaudnom0=Perteschaudnom0,
    dTchaudnom0=dTchaudnom0,
    Pveill=Pveill,
    Effveill=Effveill,
    Tlocchaud=Tlocchaud,
    Teech=Teech)
    annotation (Placement(transformation(extent={{-60,-60},{20,20}})));

equation

//Calculation of the power to be supplied to raise the inlet temperature to the setpoint temperature
  chaudiere.QaFournir=Debit*CpLiq*(Teech - WaterIn[1]);

//The boiler sets the flow rate on the network
  WaterOut[2] = if OnOff then Debit else 1E-10;

//Calculation of the outlet temperature
  WaterOut[1] = WaterIn[1] + PFournie/(Debit*CpLiq);

  connect(Pconsommee, Pconsommee) annotation (Line(
      points={{100,-20},{100,-20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(FlagChaudiere, FlagChaudiere) annotation (Line(
      points={{102,20},{102,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(OnOff, chaudiere.OnOff) annotation (Line(
      points={{-20,100},{-20,8}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(chaudiere.Pconsommee, Pconsommee) annotation (Line(
      points={{20.8,-11.2},{60.8,-11.2},{60.8,-20},{100,-20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(chaudiere.FlagChaudiere, FlagChaudiere) annotation (Line(
      points={{21.6,3.2},{60,3.2},{60,20},{102,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(chaudiere.PFournie, PFournie) annotation (Line(
      points={{20.8,-20},{58.8,-20},{58.8,-40},{100,-40}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (                   Icon(graphics={
        Rectangle(
          extent={{-100,70},{100,-70}},
          lineColor={245,0,0},
          lineThickness=1,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{44,32},{90,22}},
          lineColor={0,0,255},
          textString="Consumed Power"),
        Text(
          extent={{74,64},{90,54}},
          lineColor={0,0,255},
          textString="Flag"),
        Text(
          extent={{50,14},{94,4}},
          lineColor={0,0,255},
          textString="Supplied Power"),
        Polygon(
          points={{-58,-80},{-58,-80},{-50,-70},{-42,-80},{-44,-88},{-48,-90},{-56,
              -88},{-58,-80},{-58,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-54,-84},{-54,-84},{-50,-76},{-44,-84},{-46,-88},{-48,-90},{-52,
              -88},{-54,-84},{-54,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{-38,-80},{-38,-80},{-30,-70},{-22,-80},{-24,-88},{-28,-90},{-36,
              -88},{-38,-80},{-38,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-34,-84},{-34,-84},{-30,-76},{-24,-84},{-26,-88},{-28,-90},{-32,
              -88},{-34,-84},{-34,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{-18,-80},{-18,-80},{-10,-70},{-2,-80},{-4,-88},{-8,-90},{-16,
              -88},{-18,-80},{-18,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-14,-84},{-14,-84},{-10,-76},{-4,-84},{-6,-88},{-8,-90},{-12,
              -88},{-14,-84},{-14,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{2,-80},{2,-80},{10,-70},{18,-80},{16,-88},{12,-90},{4,-88},{2,
              -80},{2,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{6,-84},{6,-84},{10,-76},{16,-84},{14,-88},{12,-90},{8,-88},{6,
              -84},{6,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{22,-80},{22,-80},{30,-70},{38,-80},{36,-88},{32,-90},{24,-88},
              {22,-80},{22,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{26,-84},{26,-84},{30,-76},{36,-84},{34,-88},{32,-90},{28,-88},
              {26,-84},{26,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{42,-80},{42,-80},{50,-70},{58,-80},{56,-88},{52,-90},{44,-88},
              {42,-80},{42,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{46,-84},{46,-84},{50,-76},{56,-84},{54,-88},{52,-90},{48,-88},
              {46,-84},{46,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{64,-80},{64,-80},{72,-70},{80,-80},{78,-88},{74,-90},{66,-88},
              {64,-80},{64,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{68,-84},{68,-84},{72,-76},{78,-84},{76,-88},{74,-90},{70,-88},
              {68,-84},{68,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Polygon(
          points={{-78,-80},{-78,-80},{-70,-70},{-62,-80},{-64,-88},{-68,-90},{-76,
              -88},{-78,-80},{-78,-80}},
          smooth=Smooth.None,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Polygon(
          points={{-74,-84},{-74,-84},{-70,-76},{-64,-84},{-66,-88},{-68,-90},{-72,
              -88},{-74,-84},{-74,-84}},
          lineColor={255,128,0},
          smooth=Smooth.None,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0},
          lineThickness=1),
        Rectangle(
          extent={{-82,-20},{-40,-40}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{78,-20},{90,-40}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-86,-20},{-78,-40}},
          lineColor={0,0,255},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{40,-20},{84,-40}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Rectangle(
          extent={{-40,-20},{40,-40}},
          lineColor={0,0,255},
          pattern=LinePattern.Dash),
        Polygon(
          points={{10,-20},{-2,16},{6,16},{-8,22},{-10,10},{-6,14},{6,
              -22},{10,-20}},
          smooth=Smooth.None,
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          origin={12,-56},
          rotation=360)}),
    Documentation(info="<html>
<p>Model detailed in: <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D.</a></p>
<p>Model validated - Hubert Blervaque, Sila Filfli 07/2011</p>
<p><br><b><a name=\"_Toc290993848\">A</a>pplication domain</b> </p>
<p>The model allows calculating the power supplied by a boiler as well as generation losses. The model can be applied to different types of gas or oil boilers. </p>
<p><b><a name=\"_Toc290993849\">G</a>eneral description        </b></p>
<p>From the nominal characteristics on LHV, the efficiencies at 30 and 100% load on HHV are calculated for the operating conditions of the boiler and the ambient conditions. </p>
<p>The losses at 100, 30 and 0% load are then calculated. </p>
<p>The losses are obtained by linear interpolation between these values according to the required power. </p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 11.</a></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hubert BLERVAQUE, Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Hubert Blervaque - June 2012: Consideration of the following message: <font style=\"color: #ff0000; \">/// Remark Aurélie Kaemmerlen, 10/2011 - the graphical assembly is erroneous for Dymola regarding the connections of the outputs <b>Perteschaud</b> and <b>PFournie</b> since they are used as inputs in the add model of the assembly: calculating the sum of these 2 values directly in the code would certainly solve this problem.</font></p>
<p>Hubert Blervaque - May 2012 : Update of BuildSysPro documentation</p>
<p>Mathias Bouquerel - September 2021 : PAux (the auxiliary power of the boiler model) is set to zero since for this model, the distribution is explicitly simulated outside from this model, so that the power required for auxiliaries is calculated outside from this model too.</p>
</html>"));
end BoilerHourlyDistribution;
