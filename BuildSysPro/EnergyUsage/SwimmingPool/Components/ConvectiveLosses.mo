within BuildSysPro.EnergyUsage.SwimmingPool.Components;
model ConvectiveLosses "Convective losses of a swimming pool"

  parameter Modelica.Units.SI.Area Ap "Area of the pool";
  parameter Real a=3.1 "Constant coefficient of convective heat transfer";
  parameter Real b=4.1 "Linear coefficient of convective heat transfer";
  Modelica.Units.SI.CoefficientOfHeatTransfer hc
    "Coefficient of convective heat transfer";

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a Tamb
    annotation (Placement(transformation(extent={{-12,36},{8,56}}),
        iconTransformation(extent={{-12,36},{8,56}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Tp
    "Temperature of the swimming pool"
    annotation (Placement(transformation(extent={{-10,-104},{10,-84}})));
  Modelica.Blocks.Interfaces.RealInput w "Wind speed [m/s]" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={100,0})));

equation
  hc = a+b*w;
  Tamb.Q_flow=-hc*Ap*(Tp.T-Tamb.T);
  Tp.Q_flow=-Tamb.Q_flow;

   annotation (
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,-90},{100,-100}},
          lineColor={28,108,200},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-100,46},{100,36}},
          fillColor={170,255,255},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Line(
          points={{-10,-24}},
          color={0,0,255},
          thickness=1),
        Ellipse(
          extent={{96,46},{-96,-46}},
          lineColor={0,0,255},
          origin={-4,-30},
          rotation=360),
        Text(
          extent={{-94,114},{94,52}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="Convective losses")}),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Calculation model of the convection losses of a swimming pool to ambient air.</p>
<p>Q<sub>conv</sub> = h<sub>c</sub>.A<sub>p</sub>.(T<sub>p</sub> - T<sub>amb</sub>)</p>
<ul>
<li>Q<sub>conv</sub> : convective losses [W]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>T<sub>p</sub> : temperature of the swimming pool [K]</li>
<li>T<sub>amb</sub> : temperature of the ambient air [K]</li>
</ul>
<p>h<sub>c</sub> = 3,1 + 4,1.w</p>
<ul>
<li>h<sub>c</sub> : convective heat transfer coefficient [W/(m&sup2;.K)]</li>
<li>w : wind speed [m/s]</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>Analysis of an open air swimming pool solar heating system by using an experimentally validated TRNSYS model, E. Ruiz, PJ. Martinez, 2009</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Vincent Magnaudeix 04/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end ConvectiveLosses;
