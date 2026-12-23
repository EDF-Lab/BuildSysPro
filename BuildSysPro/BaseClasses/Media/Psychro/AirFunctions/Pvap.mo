within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function Pvap
  "Vapor pressure as a function of temperature and relative humidity"
  input Real T "Air temperature [K]";
  input Real Hr "Relative humidity of air [between 0 and 1]";
  output Real Pv "Partial pressure of water vapor [Pa]";
algorithm
  Pv := Hr*BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Pvap;
