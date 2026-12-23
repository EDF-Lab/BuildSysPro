within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function Energie_Interne_Specifique_THr
  "Specific internal energy as a function of temperature, relative humidity and total pressure"
  public
    input Real T "Air temperature [K]";
    input Real Hr "Relative humidity of air [between 0 and 1]";
    input Real Pt "Total pressure of moist air [Pa]";
    output Real us "Specific internal energy [J/kgas]";
  protected
  AirConstants.CteAH AH;
  parameter Real ps=Psat(T);
  parameter Real w=omega(T,Hr,Pt);
  parameter Real ws=omegas(T,Pt);
  parameter Real tc=T-AH.TKref;
  Real dw;
  algorithm
  dw:=max(0,w - ws);
  us:=AH.Cva*tc + min(w,ws)*(AH.Cvv*tc+AH.Lv0) + dw*AH.Cl*tc;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Energie_Interne_Specifique_THr;
