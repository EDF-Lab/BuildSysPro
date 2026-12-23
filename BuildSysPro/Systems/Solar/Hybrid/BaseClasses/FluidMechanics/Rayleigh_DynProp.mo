within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Rayleigh_DynProp "Rayleigh Number - Variable thermophysical properties"

  // Parameters //
  parameter Modelica.Units.SI.Length L "Characteristic length";

  Modelica.Blocks.Interfaces.RealInput Tin
    "Inlet temperature (same as ambient)" annotation (Placement(transformation(
          extent={{-80,-20},{-40,20}}), iconTransformation(extent={{-76,2},{-36,42}})));
  Modelica.Blocks.Interfaces.RealOutput Ra "Rayleigh number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

  Modelica.Blocks.Interfaces.RealInput proprietes_thermophysiques[7]
    annotation (Placement(transformation(extent={{-80,16},{-40,56}}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,60})));
  Modelica.Blocks.Interfaces.RealInput Ts "Surface temperature" annotation (
      Placement(transformation(extent={{-80,-48},{-40,-8}}), iconTransformation(
          extent={{-76,-46},{-36,-6}})));
equation
  Ra=Modelica.Constants.g_n*proprietes_thermophysiques[5]*(proprietes_thermophysiques[1]^2)*
    proprietes_thermophysiques[3]*abs(Ts - Tin)*L^3/(
    proprietes_thermophysiques[2]*proprietes_thermophysiques[4]);

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics={Text(
          extent={{28,-32},{-30,34}},
          lineColor={0,0,255},
          textString="Ra"), Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255})}),
      Documentation(info="<html>
<p><i><b>Rayleigh Number - Variable thermophysical properties.</b></i></p>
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
<p>Validated model - Naixin Chen 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Naixin CHEN, EDF (2016)<br>
--------------------------------------------------------------</b></p></html>"));
end Rayleigh_DynProp;
