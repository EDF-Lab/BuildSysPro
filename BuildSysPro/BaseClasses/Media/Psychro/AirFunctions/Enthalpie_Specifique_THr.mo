within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function Enthalpie_Specifique_THr
  "Specific enthalpy as a function of temperature, relative humidity and total pressure"
  public
    input Real T "Air temperature [K]";
    input Real Hr "Relative humidity of air [between 0 and 1]";
    input Real Pt "Total pressure of moist air [Pa]";
    output Real hs "Specific enthalpy of air [J/kg]";
protected
  AirConstants.CteAH AH;
  parameter Real ps=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T);
  parameter Real w=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.omega(T,Hr,Pt);
  parameter Real ws=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.omegas(T,Pt);
  parameter Real tc=T-AH.TKref;
  Real dw;
algorithm
  dw:=max(0,w - ws);
  hs:=AH.Cpa*tc + min(w,ws)*(AH.Cpv*tc+AH.Lv0) + dw*AH.Cl*tc;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Enthalpie_Specifique_THr;
