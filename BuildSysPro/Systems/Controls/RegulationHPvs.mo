within BuildSysPro.Systems.Controls;
model RegulationHPvs

  Modelica.Blocks.Interfaces.RealInput T_int "Temperature to be regulated [K]"
    annotation (Placement(transformation(extent={{-112,38},{-88,62}})));
  Modelica.Blocks.Interfaces.RealInput T_sp "Setpoint temperature [K]"
    annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=-90,
        origin={-70,100})));
  Modelica.Blocks.Interfaces.RealOutput cmd_puiss
    "Power control (in %)"
    annotation (Placement(transformation(extent={{92,-10},{112,10}})));
  BuildSysPro.Systems.Controls.PBand f_cible(
    Range=-25/2,
    Ymin=fmin,
    Ymax=fmax) annotation (Placement(transformation(extent={{-4,-22},{16,-2}})));
  Modelica.Blocks.Interfaces.RealInput T_ext "Outdoor temperature [K]"
    annotation (Placement(transformation(extent={{-112,-62},{-88,-38}})));
  Modelica.Blocks.Sources.RealExpression Text_median(y=273.15 - 15 + 25/2)
    "Average temperature for the linear control zone"
    annotation (Placement(transformation(extent={{-44,-42},{-16,-22}})));
Boolean prefreq(start=true)
    "Boolean which returns the previous state of the regulation: true if on, false if off";

  parameter Real Range=1
    "Half width of the proportional control band";
  parameter Real fmin=35 "Minimum operating frequency";
  parameter Real fmax=75 "Maximum operating frequency";

algorithm
  if T_int >= T_sp + 2*Range then
  cmd_puiss := 0;
  prefreq := false;
  elseif T_int >= T_sp then
  cmd_puiss :=min(abs(fmax), max(abs(fmin), abs(fmax - (T_int - T_sp)*(fmax -
      fmin)/(2*Range))))/fmax*100;
  elseif T_int >= T_sp - 2*Range then
  cmd_puiss :=min(abs(fmax), max(abs(fmin), abs(fmax - (T_int - T_sp + 2*Range)
      *(fmax - fmin)/(2*Range))))/fmax*100;
  elseif T_int < T_sp - 3*Range then
  cmd_puiss := f_cible.Y/fmax*100;
  prefreq := true;
else
  if prefreq == false then
    cmd_puiss := 0;
  else
    cmd_puiss := f_cible.Y/fmax*100;
  end if;
end if;



equation
  connect(T_ext, f_cible.X)     annotation (Line(
      points={{-100,-50},{-90,-50},{-90,-7.2},{-4,-7.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Text_median.y, f_cible.X_ref)        annotation (Line(
      points={{-14.6,-32},{-10,-32},{-10,-16.6},{-4,-16.6}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Text(
          extent={{2,30},{12,40}},
          lineColor={0,0,0},
          textString="fmax"),
        Rectangle(
          extent={{-98,102},{102,-98}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-4,-48},{-4,94},{-4,92},{-4,88}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-88,-40},{86,-40},{30,-40},{20,-40}},
          color={0,0,0},
          smooth=Smooth.None),
        Polygon(
          points={{-6,86},{-2,86},{-4,96},{-6,86}},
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
          origin={92,-41},
          rotation=90),
        Text(
          extent={{-50,-58},{42,-88}},
          lineColor={0,0,255},
          textString="Regulation"),
        Line(
          points={{-96,36},{-52,36}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-52,60},{-4,-4}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-4,60},{44,-4}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-52,60},{-52,-42}},
          color={0,0,0},
          smooth=Smooth.None,
          pattern=LinePattern.Dash),
        Line(
          points={{-52,60},{-4,60}},
          color={0,0,0},
          smooth=Smooth.None,
          pattern=LinePattern.Dash),
        Line(
          points={{-54,36},{-2,36}},
          color={0,0,0},
          smooth=Smooth.None,
          pattern=LinePattern.Dash),
        Line(
          points={{-4,-4},{44,-4}},
          color={0,0,0},
          smooth=Smooth.None,
          pattern=LinePattern.Dash),
        Line(
          points={{44,-4},{44,-44}},
          color={0,0,0},
          smooth=Smooth.None,
          pattern=LinePattern.Dash),
        Text(
          extent={{-4,96},{14,84}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="f"),
        Text(
          extent={{80,-30},{98,-42}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="Tint-T_sp"),
        Text(
          extent={{-12,-40},{0,-48}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="0"),
        Text(
          extent={{36,-40},{54,-50}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="2*Range"),
        Text(
          extent={{-60,-40},{-42,-50}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="-2*Range"),
        Line(
          points={{-74,-40},{-74,36}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-74,-40},{74,-40}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-64,38},{-60,36},{-64,34}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-24,26},{-22,20},{-28,22}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{26,24},{28,18},{22,20}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{20,-38},{16,-40},{20,-42}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-72,2},{-74,6},{-76,2}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-52,36},{-52,60}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-4,-4},{-4,60}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-50,44},{-52,48},{-54,44}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-2,24},{-4,28},{-6,24}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{44,-40},{44,-4}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{46,-22},{44,-26},{42,-22}},
          color={0,0,0},
          smooth=Smooth.None),
        Text(
          extent={{-84,-40},{-66,-50}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="-3*Range"),
        Text(
          extent={{-2,66},{12,58}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="f_max"),
        Text(
          extent={{-18,-2},{-4,-10}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="f_min"),
        Text(
          extent={{-18,44},{-4,36}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="f_cible")}),
    Documentation(info="<html>
<p>Regulation logic for a variable speed Air/Water heat pump</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The logic was developed from the study of manufacturer documents and test benches</p>
<p>4 regulation zones exist:</p>
<ol>
<li>A low temperature zone, where the regulation imposes an operating frequency which depends on the outside temperature</li>
<li>A temperature zone slightly lower than the setpoint, where the frequency regulation is carried out in a decreasing proportional manner</li>
<li>A temperature zone slightly higher than the setpoint, which follows the same regulation as in 2.</li>
<li>An area of ​​high temperatures, where the compressor frequency is set to 0.</li>
</ol>
<p><br>The developed logic also includes hysteresis behavior: if the frequency falls to 0, the regulation will only restart if the water leaving temperature becomes too low (lower than T_sp - 3*Range)</p>
<p><u><b>Instructions for use</b></u></p>
<p>The parameters to be entered are the minimum and maximum frequencies of the compressor, and the width of the proportional regulation band (Range). For the model studied, Range = 1.</p>
<p><u><b>Known limitations of the model / Precautions for use</b></u></p>
<p>Some manufacturers have implemented slow start systems, which allow the compressor to be restarted at a moderate speed, even if the needs are high. The current model does not take this into account.</p>
<p><u><b>Bibliography</b></u></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Frédéric GASTIGER, Sila FILFLI, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end RegulationHPvs;
