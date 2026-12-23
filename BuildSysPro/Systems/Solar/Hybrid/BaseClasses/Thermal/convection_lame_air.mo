within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.Thermal;
model convection_lame_air
  "Natural convection in an air gap, by default at an average of 50°C"

  // Fluid mechanics parameters

  parameter Modelica.Units.SI.LinearTemperatureCoefficient beta=1/323.15
    "volumetric thermal expansion coefficient";
  parameter Modelica.Units.SI.KinematicViscosity nu=0.7*2.545*10^(-5)
    "kinematic viscosity coefficient";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha=2.545*10^(-5)
    "thermal diffusivity coefficient";
  parameter Modelica.Units.SI.ThermalConductivity k=0.02795
    "thermal conductivity";

  // Model parameters

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the air gap with respect to the horizontal (0° upwards, 180° towards the ground)";
  parameter Modelica.Units.SI.Area surface=1 "exchange surface";
  parameter Modelica.Units.SI.Length e=0.025 "distance between the two plates";

  Modelica.Blocks.Interfaces.RealInput deltaT
    "temperature difference between the two plates"
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}})));
  FluidMechanics.Rayleigh rayleigh(
    beta=beta,
    nu=nu,
    alpha=alpha,
    L=e) annotation (Placement(transformation(extent={{-64,-18},{-28,18}})));
  FluidMechanics.Nusselt_NatConv_2Plates nusselt(incl=incl)
    annotation (Placement(transformation(extent={{-28,-18},{10,18}})));
  Modelica.Blocks.Math.Gain gain(k=k*surface/e)
    annotation (Placement(transformation(extent={{26,-14},{54,14}})));
  Modelica.Blocks.Interfaces.RealOutput G
    "conductance representing convective exchanges in the air gap"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));
equation
  connect(deltaT, rayleigh.delta_T) annotation (Line(
      points={{-100,0},{-56.8,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rayleigh.Ra, nusselt.Ra) annotation (Line(
      points={{-37,0},{-20.4,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(nusselt.Nu, gain.u) annotation (Line(
      points={{0.5,0},{12,0},{12,1.77636e-015},{23.2,1.77636e-015}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.y, G) annotation (Line(
      points={{55.4,0},{100,0}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Rectangle(
          extent={{-80,80},{80,60}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,-60},{80,-80}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Bitmap(extent={{-60,36},{60,-24}}, fileName="modelica://BuildSysPro/Resources/Images/PV-T/images/convection.png")}),
    Documentation(info="<html>
<p><i><b>Conductance equivalent to natural convection in an air gap, by default at 50&deg;C</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p align=\"center\"><i>Nu</i> = <i>h</i> &middot; <i>L</i> / <i>k</i></p>
<p>with </p>
<p>L the thickness between plates</p>
<p>h the convective coefficient</p>
<p>k the thermal conductivity</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p><br>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006, p. 151</p>
<p><br><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end convection_lame_air;
