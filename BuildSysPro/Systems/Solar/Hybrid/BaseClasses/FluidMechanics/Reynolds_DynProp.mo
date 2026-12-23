within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Reynolds_DynProp "Reynolds number - Variable thermophysical properties"

  //Parameters//
  parameter Modelica.Units.SI.Length L=0.1 "Characteristic length";

  //Input//
  Modelica.Blocks.Interfaces.RealInput V "Fluid speed [m/s]"
    annotation (Placement(transformation(extent={{-80,-20},{-40,20}}),
        iconTransformation(extent={{-80,-20},{-40,20}})));
  Modelica.Blocks.Interfaces.RealInput nu_cin
    "Kinematic viscosity coefficient [m²/s]"
                                                   annotation (Placement(
        transformation(extent={{-80,20},{-40,60}}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,60})));
  //Output//
  Modelica.Blocks.Interfaces.RealOutput Re "Reynolds number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

equation
  Re=V*L/nu_cin;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}),            graphics={Text(
          extent={{28,-32},{-30,34}},
          lineColor={0,0,255},
          textString="Re"), Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255})}),
Documentation(info="<html>
<p><i><b>Reynolds number - Variable thermophysical properties.</b></i></p>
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
<p>Validated model - Amy Lindsay 01/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2016)<br>
--------------------------------------------------------------</b></p></html>",
        revisions="<html>
</html>"));
end Reynolds_DynProp;
