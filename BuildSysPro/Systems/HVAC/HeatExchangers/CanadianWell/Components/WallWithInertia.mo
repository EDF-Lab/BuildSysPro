within BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell.Components;
model WallWithInertia "Wall with or without inertia"

parameter Integer nM = 1 "Number of constituent materials";
  parameter Integer n[nM] = fill(1, nM) "Number of meshes"
  annotation (Dialog(colorSelector=true, group="Discretization"));

  parameter Real S = 1 "Surface area in m²"
  annotation (Dialog(colorSelector=true, group="Geometry"));
  parameter Real e[nM] = fill(0.2, nM) "Thickness in m"
  annotation (Dialog(colorSelector=true, group="Geometry"));

  parameter Real lambda[nM] = fill(1.75, nM) "Thermal conductivity in  W/(m.K)"
  annotation (Dialog(colorSelector=true, group="Material physical properties"));
  parameter Real rho[nM] = fill(2000, nM) "Density in kg/m3"
  annotation (Dialog(colorSelector=true, group="Material physical properties", enable = (TypeModele==2)));
  parameter Real Cp[nM] = fill(1000, nM) "Specific heat capacity in J/(kg.K)"
  annotation (Dialog(colorSelector=true, group="Material physical properties", enable = (TypeModele==2)));

  Components.MaterialWithInertia M[nM](
    n=n,
    each S=S,
    e=e,
    lambda=lambda,
    rho=rho,
    Cp=Cp);

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
      Placement(transformation(extent={{-120,-10},{-100,10}}),
        iconTransformation(extent={{-120,-10},{-100,10}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
      Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(
          extent={{100,-10},{120,10}})));

equation
  connect(port_a, M[1].port_a);
  connect(port_b, M[nM].port_b);
  for i in 2:nM loop
    connect(M[i-1].port_b, M[i].port_a);
  end for;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-100,80},{100,-80}},
          lineColor={28,108,200},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,85,85})}),   Diagram(coordinateSystem(
          preserveAspectRatio=false)),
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
end WallWithInertia;
