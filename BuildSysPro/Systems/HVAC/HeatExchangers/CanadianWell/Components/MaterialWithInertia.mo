within BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell.Components;
model MaterialWithInertia "Material with inertia"

  parameter Integer n = 1 "Number of mesh"
  annotation (Dialog(colorSelector=true, group="Discretization"));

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

 BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell.Components.ElementaryMeshWithInertia MAI[n](
    each S=S,
    each e=e/n,
    each lambda=lambda,
    each rho=rho,
    each Cp=Cp);


  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
      Placement(transformation(extent={{-120,-10},{-100,10}}),
        iconTransformation(extent={{-120,-10},{-100,10}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
      Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(
          extent={{100,-10},{120,10}})));

equation
connect(port_a, MAI[1].port_a);
connect(MAI[n].port_b, port_b);
for i in 2:n loop
    connect(MAI[i-1].port_b, MAI[i].port_a);
end for;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-100,60},{100,-60}},
          lineColor={28,108,200},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,170,170})}), Diagram(coordinateSystem(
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
end MaterialWithInertia;
