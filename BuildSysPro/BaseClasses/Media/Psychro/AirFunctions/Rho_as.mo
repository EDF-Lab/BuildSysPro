within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function Rho_as
  "Dry air density as a function of temperature, relative humidity and total pressure"
  input Real T "Air temperature [K]";
  input Real Hr "Relative humidity of air [between 0 and 1]";
  input Real Pt "Total pressure of moist air [Pa]";
  output Real rho_as "Dry air density [kgas/m3]";
protected
  AirConstants.CteAH AH;
algorithm
  rho_as := (Pt - Pvap(T, Hr))/(AH.ra*T);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Rho_as;
