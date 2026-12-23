within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Prandtl
  "Prandtl number - default parameters for water at 20°C"

  parameter Modelica.Units.SI.KinematicViscosity nu=7.02*1.43*10^(-7)
    "kinematic viscosity coefficient";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha=1.43*10^(-7)
    "thermal diffusivity coefficient";

  Modelica.Blocks.Interfaces.RealOutput Pr "Prandtl number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

equation
  Pr=nu/alpha;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
            -100,-100},{100,100}}), graphics={Text(
          extent={{28,-32},{-30,34}},
          lineColor={0,0,255},
          textString="Pr"), Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255})}),
      Documentation(info="<html>
<p><i><b>Prandtl number - default parameters for water at 20&deg;C.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Classical fluid mechanics formula:</p>
<p align=\"center\"><i>Pr</i> = &nu; / &alpha;</p>
<p>with</p>
<p>&nu; kinematic viscosity</p>
<p>&alpha; thermal diffusivity</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>classical fluid mechanics</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end Prandtl;
