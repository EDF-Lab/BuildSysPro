within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function HumRel
  "Relative humidity as a function of temperature, specific humidity and total pressure"
  input Real T "Air temperature [K]";
  input Real w "Specific humidity of air [kg/kgas]";
  input Real Pt "Total pressure of moist air [Pa]";
  output Real Hr "Relative humidity of air [between 0 and 1]";
protected
  AirConstants.CteAH AH;
algorithm
  Hr := AH.rv*w/(AH.ra + AH.rv*w)*Pt/BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end HumRel;
