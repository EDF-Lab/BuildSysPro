within BuildSysPro.Systems.Controls;
model PBandHysteresisDualMode

  Modelica.Blocks.Interfaces.RealInput T_int
    annotation (Placement(transformation(extent={{-122,-20},{-82,20}})));
  Modelica.Blocks.Interfaces.RealInput T_heat_sp
    annotation (Placement(transformation(extent={{-122,-100},{-82,-60}})));
  Modelica.Blocks.Interfaces.RealInput T_cool_sp
    annotation (Placement(transformation(extent={{-122,60},{-82,100}})));
  Modelica.Blocks.Interfaces.RealOutput epsilon
    annotation (Placement(transformation(extent={{96,-20},{136,20}})));
  BuildSysPro.Systems.Controls.PBandHysteresisSingleMode Regulchaud(
    epsmin=epsmin,
    epsmax=epsmax,
    Range=Range)
    annotation (Placement(transformation(extent={{-18,-54},{12,-24}})));
  BuildSysPro.Systems.Controls.PBandHysteresisSingleMode Regulfroid(
    epsmin=-epsmin,
    epsmax=-epsmax,
    Range=Range)
    annotation (Placement(transformation(extent={{-20,62},{10,32}})));
  Modelica.Blocks.Math.Gain gain(k=-1)
    annotation (Placement(transformation(extent={{-62,26},{-46,42}})));
  Modelica.Blocks.Math.Gain gain1(k=-1)
    annotation (Placement(transformation(extent={{-62,50},{-46,66}})));
  Modelica.Blocks.Math.Add add(k1=-1)
    annotation (Placement(transformation(extent={{48,-10},{68,10}})));

parameter Real epsmin=0.3;
parameter Real epsmax=1;
parameter Real Range=1;

equation
  connect(T_int, Regulchaud.X)
                             annotation (Line(
      points={{-102,0},{-76,0},{-76,-31.5},{-18,-31.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_heat_sp, Regulchaud.X_ref) annotation (Line(
      points={{-102,-80},{-76,-80},{-76,-46.5},{-18,-46.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_int, gain.u) annotation (Line(
      points={{-102,0},{-76,0},{-76,34},{-63.6,34}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.y, Regulfroid.X)  annotation (Line(
      points={{-45.2,34},{-36,34},{-36,39.5},{-20,39.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain1.y, Regulfroid.X_ref)  annotation (Line(
      points={{-45.2,58},{-36,58},{-36,54.5},{-20,54.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_cool_sp, gain1.u) annotation (Line(
      points={{-102,80},{-76,80},{-76,58},{-63.6,58}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(add.u1, Regulfroid.epsilon)  annotation (Line(
      points={{46,6},{28,6},{28,47},{10.9,47}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(add.u2, Regulchaud.epsilon) annotation (Line(
      points={{46,-6},{28,-6},{28,-39},{12.9,-39}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(add.y, epsilon) annotation (Line(
      points={{69,0},{116,0}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{0,-86},{0,88},{0,86},{0,82}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-88,0},{86,0},{30,0},{20,0}},
          color={0,0,0},
          smooth=Smooth.None),
        Polygon(
          points={{-2,86},{2,86},{0,96},{-2,86}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{3,6},{-1,6},{1,-4},{3,6}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          origin={90,-1},
          rotation=90),
        Line(
          points={{-4,66},{4,66}},
          color={0,0,0},
          smooth=Smooth.None),
        Text(
          extent={{2,64},{10,70}},
          lineColor={0,0,0},
          textString="1"),
        Line(
          points={{-42,-4},{-42,4}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{42,-4},{42,4}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-4,22},{4,22}},
          color={0,0,0},
          smooth=Smooth.None),
        Text(
          extent={{6,20},{12,26}},
          lineColor={0,0,0},
          textString="0.3"),
        Text(
          extent={{4,84},{24,96}},
          lineColor={0,0,0},
          textString="epsilon"),
        Text(
          extent={{74,-14},{98,-6}},
          lineColor={0,0,0},
          textString="T_int
"),     Line(
          points={{-4,-22},{4,-22}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-4,-66},{4,-66}},
          color={0,0,0},
          smooth=Smooth.None),
        Text(
          extent={{-12,-26},{-4,-20}},
          lineColor={0,0,0},
          textString="-0.3"),
        Text(
          extent={{-10,-70},{-4,-64}},
          lineColor={0,0,0},
          textString="-1"),
        Line(
          points={{-90,66},{-58,66},{-20,22},{-20,0},{20,0},{20,-22},{60,-66},{94,
              -66}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{20,-22},{20,0}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{18,-12},{20,-10},{22,-12}},
          color={0,0,255},
          smooth=Smooth.None),
        Text(
          extent={{-52,-14},{-30,-2}},
          lineColor={0,0,0},
          textString="T_sp_heat"),
        Text(
          extent={{32,-14},{52,-2}},
          lineColor={0,0,0},
          textString="T_sp_cool"),
        Line(
          points={{-22,12},{-20,10},{-18,12}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-58,66},{-58,0},{60,0},{60,-66}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{58,-30},{60,-32},{62,-30}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-60,28},{-58,30},{-56,28}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-40,40},{-34,38},{-36,44}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{40,-48},{38,-42},{44,-44}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{1,4},{3,8},{5,4}},
          color={0,0,255},
          smooth=Smooth.None,
          origin={28,3},
          rotation=-90),
        Line(
          points={{-1,-4},{-3,-8},{-5,-4}},
          color={0,0,255},
          smooth=Smooth.None,
          origin={-30,-3},
          rotation=-90)}),
    Documentation(info="<html>
<p>Pre-regulation for a reversible heat pump</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The model makes it possible to calculate an epsilon coefficient (between -1 and 1), used for frequency regulation.</p>
<p>It is based on the proportional hysteresis type regulation brick, used twice: for cold mode and heating mode. The two epsilon values ​​are summed to give a single epsilon.</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>You must enter the width of the proportional band (Range), as well as the minimum and maximum values ​​of epsilon, which will determine the slope of the proportional law.</p>
<p><u><b>Known limitations of the model / Precautions for use</b></u></p>
<p>Due to the summation, it is important that the two control intervals [T_heat_sp - Range, T_heat_sp + Range] and [T_cool_sp - Range, T_cool_sp + Range] do not overlap. In practice the setpoint values ​​are sufficiently wide so that the problem does not arise (generally, T_heat_sp = 20&deg;C and T_cool_sp = 27&deg;C, with Range = +/-1&deg;C).</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Frédéric GASTIGER, Sila FILFLI, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end PBandHysteresisDualMode;
