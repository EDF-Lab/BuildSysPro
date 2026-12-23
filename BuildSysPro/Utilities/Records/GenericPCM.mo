within BuildSysPro.Utilities.Records;
record GenericPCM
  "Generic structure for Phase Change Materials (PCM)."

  Modelica.Units.SI.ThermalConductivity lambda "Thermal conductivity";
  Modelica.Units.SI.Density rho "Density";
  Modelica.Units.SI.SpecificHeatCapacity c "Basic specific heat";
  Modelica.Units.SI.SpecificEnergy L "Enthalpy of fusion";
  Modelica.Units.SI.Temperature Tfusion "Melting temperature";

  annotation (Documentation(info="<html>
<p>Format for phase change material library.</p>
<p>Subsequently, this format may evolve to take into account the properties according to the phase considered (liquid or solid). </p>
<p>Gilles Plessis 02/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Gilles PLESSIS, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>"),
     Icon(graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,54},{-46,34}},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Ellipse(
          extent={{38,0},{58,-20}},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Ellipse(
          extent={{-64,-44},{-44,-64}},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Ellipse(
          extent={{50,-76},{70,-96}},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Ellipse(
          extent={{40,94},{60,74}},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0})}));
end GenericPCM;
