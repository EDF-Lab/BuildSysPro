within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Reynolds
  "Reynolds number - default parameters for water at 20°C"

  parameter Modelica.Units.SI.KinematicViscosity nu=7.02*1.43*10^(-7)
    "Kinematic viscosity coefficient";
  parameter Modelica.Units.SI.Length L=0.1 "Characteristic length";

  Modelica.Blocks.Interfaces.RealInput V "Fluid speed (m/s)"
    annotation (Placement(transformation(extent={{-80,-20},{-40,20}}),
        iconTransformation(extent={{-80,-20},{-40,20}})));
  Modelica.Blocks.Interfaces.RealOutput Re "Reynolds number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

equation
  Re=V*L/nu;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
            -100,-100},{100,100}}), graphics={Text(
          extent={{28,-32},{-30,34}},
          lineColor={0,0,255},
          textString="Re"), Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255})}),
      Documentation(info="<html>
<p><i><b>Reynolds number - default parameters for water at 20&deg;C.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Classical fluid mechanics formula:</p>
<p align=\"center\"><i>Re</i> = <i>V</i> &middot; <i>L</i> / &nu;</p>
<p>with</p>
<p>V fluid speed</p>
<p>L characteristic length</p>
<p>&nu; kinematic viscosity</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Classical fluid mechanics</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end Reynolds;
