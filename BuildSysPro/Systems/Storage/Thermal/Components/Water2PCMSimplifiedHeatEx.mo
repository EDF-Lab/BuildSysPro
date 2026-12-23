within BuildSysPro.Systems.Storage.Thermal.Components;
model Water2PCMSimplifiedHeatEx
  "Simple modelization of a Water to PCM heat exchanger"

  parameter Modelica.Units.SI.Volume V=0.004 "Volume of water";
  parameter Modelica.Units.SI.Density rho=1000 "Water density";
  parameter Modelica.Units.SI.SpecificHeatCapacity Cpeau=4185
    "Water Specific Heat Capacity";

  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Output Vector with: 1- Fluid temperature (K), 2- Mass Flow (kg/s)"
    annotation (Placement(transformation(extent={{80,-10},{120,30}}),
        iconTransformation(extent={{80,-20},{100,0}})));

  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Input Vector with: 1- Fluid temperature (K), 2- Mass Flow (kg/s)"
    annotation (Placement(transformation(extent={{-120,-10},{-80,30}}),
        iconTransformation(extent={{-100,-20},{-80,0}})));
  Modelica.Units.SI.Temperature T_eau "Water Temperature";
// -----------------------------------------------------------------------------------
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a port
    annotation (Placement(transformation(extent={{-10,60},{10,80}}),
        iconTransformation(extent={{-10,60},{10,80}})));

equation
  // First law of thermodynamics

  V*rho*Cpeau*der(T_eau)=port.Q_flow + WaterIn[2]*Cpeau*(WaterIn[1] - WaterOut[
    1]);
  T_eau=(WaterIn[1] + WaterOut[1])/2;
  port.T =WaterIn[1];

  connect(WaterIn[2], WaterOut[2]) annotation (Line(points={{-100,20},{-7,20},{
          -7,20},{100,20}}, color={0,0,127}));
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Water to PCM heat exchanger.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Bastien Maumy, Rémi Le Berre 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bastien MAUMY, Rémi LE BERRE, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>",
    revisions="<html>
<p>Hubert Blervaque - June 2012 : Updated BuildSysPro documentation</p>
</html>"), Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}})),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
         graphics={
        Rectangle(
          extent={{-68,40},{72,-20}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255},
          lineThickness=1),
        Ellipse(
          extent={{66,40},{78,-20}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          lineThickness=1),
        Ellipse(
          extent={{-76,40},{-62,-20}},
          lineColor={0,0,255},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid,
          lineThickness=1)}));
end Water2PCMSimplifiedHeatEx;
