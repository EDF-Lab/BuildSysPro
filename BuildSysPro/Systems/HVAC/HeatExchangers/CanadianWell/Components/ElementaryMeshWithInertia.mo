within BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell.Components;
model ElementaryMeshWithInertia
  "Elementary mesh of a material with inertia"

  parameter Real S = 1 "Surface area in m²"
  annotation (Dialog(colorSelector=true, group="Geometry"));
  parameter Real e = 0.2 "Thickness in m"
  annotation (Dialog(colorSelector=true, group="Geometry"));
  parameter Real lambda = 1.75 "Thermal conductivity in W/(m.K)"
  annotation (Dialog(colorSelector=true, group="Material physical properties"));
  parameter Real rho = 2000 "Density in kg/m3"
  annotation (Dialog(colorSelector=true, group="Material physical properties"));
  parameter Real Cp = 1000 "Specific heat capacity in J/(kg.K)"
  annotation (Dialog(colorSelector=true, group="Material physical properties"));

  final parameter Real Rcond = e/(2*lambda*S) "Half-resistance to conduction in (K/W)";
  final parameter Real C = rho*Cp*S*e "Heat capacity in J/K";
  //final parameter Real tau = 1./(Rcond*C) "Time constant in s";

  Real TC;

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
      Placement(transformation(extent={{-120,-10},{-100,10}}),
        iconTransformation(extent={{-120,-10},{-100,10}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
      Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(
          extent={{100,-10},{120,10}})));

initial equation
  TC = 273.15 + 12.5;
equation

port_a.Q_flow = (port_a.T - TC)/Rcond;
port_b.Q_flow = (port_b.T - TC)/Rcond;
C * der(TC) = (port_a.Q_flow + port_b.Q_flow);

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-100,40},{100,-40}},
          lineColor={28,108,200},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,170,170})}), Diagram(coordinateSystem(
          preserveAspectRatio=false)),
    experiment(
      StopTime=126144000,
      Interval=3600.00288,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia 07/2024</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end ElementaryMeshWithInertia;
