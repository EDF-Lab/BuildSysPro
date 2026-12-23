within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
model Trosse
  "Model to calculate the inverse of the saturation pressure"
  parameter Real ps=1100;
  Real T "Temperature in degC";
equation
  ps = Psat(T);
  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Trosse;
