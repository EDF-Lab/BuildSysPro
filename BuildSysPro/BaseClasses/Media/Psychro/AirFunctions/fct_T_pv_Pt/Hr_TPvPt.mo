within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.fct_T_pv_Pt;
function Hr_TPvPt
  "Relative humidity as a function of temperature, specific humidity and total pressure"
public
  input Real T "Air temperature [K]";
  input Real Pv "Partial pressure of water vapor [Pa]";
  input Real Pt "Total pressure of moist air [Pa]";
  output Real Hr "Relative humidity of air [between 0 and 1]";
protected
  AirConstants.CteAH AH;
  parameter Real w=w_PvPt(Pv,Pt);
algorithm
  Hr := AH.rv*w/(AH.ra + AH.rv*w)*Pt/Psat(T);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Hr_TPvPt;
