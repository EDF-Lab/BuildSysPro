within BuildSysPro.EnergyUsage.SwimmingPool.Components;
model EvaporativeLosses "Evaporative losses of a swimming pool"

  parameter Modelica.Units.SI.Area Ap "Area of the pool";
  parameter Real a=0.0890 "Constant coefficient of evaporative heat transfer";
  parameter Real b=0.0782 "Linear coefficient of evaporative heat transfer";
  parameter Real n=1.0 "Exponent coefficient of evaporative heat transfer";
  Modelica.Units.SI.Pressure pvsat
    "Vapour pressure saturate of the ambient air [Pa]";
  Modelica.Units.SI.CoefficientOfHeatTransfer heva
    "Coefficient of evaporative heat transfer";

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a Tamb
    annotation (Placement(transformation(extent={{-10,40},{10,60}}),
        iconTransformation(extent={{-10,40},{10,60}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Tp
    "Temperature of the swimming pool"
    annotation (Placement(transformation(extent={{-10,-104},{10,-84}})));
  Modelica.Blocks.Interfaces.RealInput w "Wind speed [m/s]" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={100,0}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,-24})));

  Modelica.Blocks.Interfaces.RealInput pvamb
    "Vapour pressure of ambient air [Pa]"                   annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-84,98}),iconTransformation(
        extent={{-15,-15},{15,15}},
        rotation=270,
        origin={-85,15})));

  Modelica.Blocks.Interfaces.RealInput coverOff "Cover off" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-86,-98}),
                         iconTransformation(
        extent={{-17,-17},{17,17}},
        rotation=90,
        origin={-83,-83})));

equation
  pvsat=exp(13.7-5120/Tamb.T)*101325;
  // heva = a+b*max(w,0)^n;
  heva=(a+b*max(w,0)^n)*coverOff; // no evaporative losses when cover is on (coverOff=0)
  Tamb.Q_flow=-heva*Ap*(pvsat-pvamb) * 1;
  Tp.Q_flow=-Tamb.Q_flow;

   annotation (
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,-90},{100,-100}},
          lineColor={28,108,200},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-100,50},{100,40}},
          fillColor={170,255,255},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Line(
          points={{-10,-24}},
          color={0,0,255},
          thickness=1),
        Ellipse(
          extent={{-36,20},{-48,8}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,8},{36,-4}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-64,-10},{-76,-22}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,-8},{-8,-20}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{50,28},{38,16}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-54},{-56,-66}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{54,-42},{42,-54}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,-62},{-6,-74}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-94,116},{94,54}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="Evaporative losses")}),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Calculation model of the evaporative losses of a swimming pool to ambient air.</p>
<p>Q<sub>evap</sub> = h<sub>eva</sub>.A<sub>p</sub>.(pv<sub>sat</sub> - pv<sub>amb</sub>)</p>
<ul>
<li>Q<sub>conv</sub> : convective losses [W]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>pv<sub>sat</sub> : saturating vapour pression of the ambient air [Pa], calculed with the Rankine formula ln(pvsat) = 13,7 - 5120/T [mbar]</li>
<li>pv<sub>amb</sub> : vapour pression of the ambient air [Pa], (data Hygro[3] in MeteoFile in Pa)</li>
</ul>
<p>h<sub>eva</sub> = a + b.w<sup>n</sup></p>
<ul>
<li>h<sub>eva</sub> : evaporative heat transfer coefficient [W/(m&sup2;.K)]</li>
<li>evaporation rate correlation of ASHRAE</li>
<li>a = 0,0890 : constant coefficient</li>
<li>b = 0,0782 : linear coefficient</li>
<li>n = 1,0 : exponent coefficient</li>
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
end EvaporativeLosses;
