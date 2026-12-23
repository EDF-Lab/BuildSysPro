within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function Rho_vap
  "Vapor density as a function of temperature and relative humidity"
  input Real T "Air temperature [K]";
  input Real Hr "Relative humidity of air [between 0 and 1]";
  output Real rho_v "Water vapor density [kgv/m3]";
protected
  AirConstants.CteAH AH;
algorithm
  rho_v := Pvap(T, Hr)/(AH.rv*T);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Rho_vap;
