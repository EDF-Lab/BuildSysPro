within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.Thermal;
model convection_tuyau
  "forced convection in a pipe with water by default at an average of 60°C"

  // Fluid mechanics parameters

  parameter Modelica.Units.SI.Density rho=985 "density";
  parameter Modelica.Units.SI.KinematicViscosity nu=3.02*1.55*10^(-7)
    "kinematic viscosity coefficient";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha=1.55*10^(-7)
    "thermal diffusivity coefficient";
  parameter Modelica.Units.SI.ThermalConductivity k=0.651
    "thermal conductivity";

  // Model parameters

  parameter Modelica.Units.SI.Area surface=1 "exchange surface";
  parameter Modelica.Units.SI.Length d=0.01 "tube diameter";
  parameter Modelica.Units.SI.Length longueur=0.1 "tube length";

  Modelica.Blocks.Interfaces.RealInput debit "water flow rate in kg/s"
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}})));
  Modelica.Blocks.Math.Gain gain3(k=1/(rho*Modelica.Constants.pi*(d/2)^2))
    annotation (Placement(transformation(extent={{-70,-6},{-58,6}})));
  FluidMechanics.Reynolds_DynProp reynolds(L=d)
    annotation (Placement(transformation(extent={{-50,-16},{-16,16}})));
  FluidMechanics.Prandtl prandtl(nu=nu, alpha=alpha)
    annotation (Placement(transformation(extent={{-50,-36},{-16,-4}})));
  FluidMechanics.Nusselt_ForcedConv_Tube nusselt_conv_forcee_tuyau(d=d, L=
        longueur)
    annotation (Placement(transformation(extent={{-10,-16},{24,16}})));
  Modelica.Blocks.Math.Gain gain2(k=k*surface/d)
    annotation (Placement(transformation(extent={{42,-6},{54,6}})));
  Modelica.Blocks.Interfaces.RealOutput G
    "conductance of forced convection in the pipe"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression(y=nu)
    annotation (Placement(transformation(extent={{-58,18},{-38,38}})));
equation
  connect(debit, gain3.u) annotation (Line(
      points={{-100,0},{-71.2,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain3.y, reynolds.V) annotation (Line(
      points={{-57.4,0},{-43.2,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prandtl.Pr, nusselt_conv_forcee_tuyau.Pr) annotation (Line(
      points={{-24.5,-20},{-18,-20},{-18,-3.2},{-3.2,-3.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(reynolds.Re, nusselt_conv_forcee_tuyau.Re) annotation (Line(
      points={{-24.5,0},{-20,0},{-20,3.2},{-3.2,3.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(nusselt_conv_forcee_tuyau.Nu, gain2.u) annotation (Line(
      points={{15.5,0},{40.8,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain2.y, G) annotation (Line(
      points={{54.6,0},{100,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(realExpression.y, reynolds.nu_cin)
    annotation (Line(points={{-37,28},{-33,28},{-33,9.6}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={
        Ellipse(
          extent={{-90,40},{-70,-40}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Ellipse(extent={{70,40},{90,-40}}, lineColor={0,0,0}),
        Bitmap(extent={{-60,30},{60,-30}}, fileName="modelica://BuildSysPro/Resources/Images/PV-T/images/convection.png"),
        Line(
          points={{-80,40},{80,40}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-80,-40},{80,-40}},
          color={0,0,0},
          smooth=Smooth.None)}), Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}})),
    Documentation(info="<html>
<p><i><b>Conductance equivalent to forced convection in a water pipe, by default at 60&deg;C</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p align=\"center\"><i>Nu</i> = <i>h</i> &middot; <i>L</i> / <i>k</i></p>
<p>with </p>
<p>L the pipe diameter</p>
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
end convection_tuyau;
