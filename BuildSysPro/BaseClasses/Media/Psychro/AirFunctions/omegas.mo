within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function omegas
  "Specific humidity at saturation as a function of temperature and total pressure"
  input Real T "Air temperature [K]";
  input Real Pt "Total pressure of moist air [Pa]";
  output Real ws "Specific humidity at saturation [kg/kgas]";
protected
  AirConstants.CteAH AH;
  parameter Real ps=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T);
algorithm
  ws:=AH.ra/AH.rv*ps/(Pt-ps);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end omegas;
