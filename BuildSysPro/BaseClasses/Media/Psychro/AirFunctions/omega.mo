within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function omega
  "Specific humidity as a function of temperature, relative humidity and total pressure"
  input Real T "Air temperature [K]";
  input Real Hr "Relative humidity of air [between 0 and 1]";
  input Real Pt "Total pressure of water vapor [Pa]";
  output Real w "Specific humidity of air [kg/kgas]";
protected
  AirConstants.CteAH AH;
  parameter Real pv=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Pvap(T,Hr);
algorithm
  w:=AH.ra/AH.rv*pv/(Pt-pv);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end omega;
