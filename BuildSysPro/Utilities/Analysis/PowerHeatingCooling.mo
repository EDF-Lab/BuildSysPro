within BuildSysPro.Utilities.Analysis;
model PowerHeatingCooling

  Modelica.Blocks.Math.MultiProduct MultiProduct1(nu=2)
    annotation (Placement(transformation(extent={{30,40},{42,52}})));
  Modelica.Blocks.Math.MultiProduct MultiProduct2(nu=2) annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=0,
        origin={30,-28})));
  Modelica.Blocks.Interfaces.RealInput u annotation (Placement(
        transformation(extent={{-124,8},{-84,48}}), iconTransformation(
          extent={{-124,8},{-84,48}})));
  Modelica.Blocks.Interfaces.RealOutput Pchaud annotation (Placement(
        transformation(extent={{84,60},{104,80}}), iconTransformation(
          extent={{84,60},{104,80}})));
  Modelica.Blocks.Interfaces.RealOutput Pfroid annotation (Placement(
        transformation(extent={{84,-26},{104,-6}}), iconTransformation(
          extent={{84,-26},{104,-6}})));
  Modelica.Blocks.Math.BooleanToReal booleanToReal
    annotation (Placement(transformation(extent={{-8,-10},{6,4}})));
  Modelica.Blocks.Logical.GreaterEqualThreshold greaterEqualThreshold
    annotation (Placement(transformation(extent={{-32,-10},{-18,4}})));
  Modelica.Blocks.Logical.LessEqualThreshold lessEqualThreshold
    annotation (Placement(transformation(extent={{-36,52},{-20,68}})));
  Modelica.Blocks.Math.BooleanToReal booleanToReal1
    annotation (Placement(transformation(extent={{-10,52},{4,66}})));
  Modelica.Blocks.Math.Abs Abs
    annotation (Placement(transformation(extent={{56,40},{68,52}})));
equation
  connect(u, MultiProduct2.u[1]) annotation (Line(
      points={{-104,28},{-54,28},{-54,-25.9},{24,-25.9}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(u, MultiProduct1.u[1]) annotation (Line(
      points={{-104,28},{-55,28},{-55,48.1},{30,48.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(greaterEqualThreshold.y, booleanToReal.u) annotation (Line(
      points={{-17.3,-3},{-9.4,-3}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(lessEqualThreshold.y, booleanToReal1.u) annotation (Line(
      points={{-19.2,60},{-12,60},{-12,59},{-11.4,59}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(u, greaterEqualThreshold.u) annotation (Line(
      points={{-104,28},{-70,28},{-70,-3},{-33.4,-3}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(u, lessEqualThreshold.u) annotation (Line(
      points={{-104,28},{-70,28},{-70,60},{-37.6,60}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(booleanToReal1.y, MultiProduct1.u[2]) annotation (Line(
      points={{4.7,59},{17.35,59},{17.35,43.9},{30,43.9}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(booleanToReal.y, MultiProduct2.u[2]) annotation (Line(
      points={{6.7,-3},{6.7,-30.5},{24,-30.5},{24,-30.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(MultiProduct1.y, Abs.u) annotation (Line(
      points={{43.02,46},{54.8,46}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Abs.y, Pchaud) annotation (Line(
      points={{68.6,46},{78,46},{78,70},{94,70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(MultiProduct2.y, Pfroid) annotation (Line(
      points={{37.02,-28},{62,-28},{62,-16},{94,-16}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -60},{100,120}}),        graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-60},{100,120}}),
        graphics={
        Rectangle(
          extent={{-82,110},{84,-50}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={175,175,175}),
        Text(
          extent={{-40,116},{42,48}},
          lineColor={255,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          textString="Pchaud"),
        Text(
          extent={{-42,22},{50,-46}},
          lineColor={0,0,255},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          textString="Pfroid")}),
    Documentation(info="<html>
<h4>Calculation of heating and cooling power
</h4>
<p><u><b>Assumptions and equations</b></u></p>
<p>The model filters the power exchanged between a reversible heating system and a building to obtain two distinct powers at the output: heating and cooling (air conditioning) power.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>This model can for example be connected to the output \"Q_ech_ext\" of the <a href=\"modelica://BuildSysPro.Systems.HVAC.Production.VariableRefrigerantFlow.VRFSystem\">VRFSystem</a> model.</p>
<p>The two powers obtained at the outputs can be integrated (via <a href=\"modelica://BuildSysPro.Utilities.Analysis.TimeIntegral\">TimeIntegral</a>) to obtain the warm and cold consumption.
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>None</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Florian Pichard 07/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Florian PICHARD, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
end PowerHeatingCooling;
