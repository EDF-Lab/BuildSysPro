within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Rayleigh
  "Rayleigh number - default parameters for air at 20°C"

  parameter Modelica.Units.SI.LinearTemperatureCoefficient beta=1/293.15
    "Volumetric thermal expansion coefficient";
  parameter Modelica.Units.SI.KinematicViscosity nu=0.71*2.12*10^(-5)
    "Kinematic viscosity coefficient";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha=2.12*10^(-5)
    "Thermal diffusivity coefficient";
  parameter Modelica.Units.SI.Length L=0.1 "Characteristic length";

  Modelica.Blocks.Interfaces.RealInput delta_T "Temperature difference"
    annotation (Placement(transformation(extent={{-80,-20},{-40,20}}),
        iconTransformation(extent={{-80,-20},{-40,20}})));
  Modelica.Blocks.Interfaces.RealOutput Ra "Rayleigh number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

equation
  Ra=Modelica.Constants.g_n*beta*abs(delta_T)*L^3/(alpha*nu);

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                                    graphics={Text(
          extent={{28,-32},{-30,34}},
          lineColor={0,0,255},
          textString="Ra"), Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255})}),
      Documentation(info="<html>
<p><i><b>Rayleigh number - default parameters for air at 20&deg;C.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Classical fluid mechanics formula:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/rayleigh.png\" alt=\"Ra=g*beta*Delta_T*L^3/(nu*alpha)\"/></p>
<p>with</p>
<p>g the gravitational constant</p>
<p>&beta; the volumetric thermal expansion coefficient of the gas (for an ideal gas 1/T)</p>
<p>&Delta;<i>T</i> temperature difference</p>
<p>L characteristic length</p>
<p>&nu; kinematic viscosity</p>
<p>&alpha; thermal diffusivity</p>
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
end Rayleigh;
