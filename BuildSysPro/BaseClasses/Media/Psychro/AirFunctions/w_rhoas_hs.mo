within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function w_rhoas_hs
  "Calculation of specific humidity, dry air density and specific enthalpy (faster 3 at a time)"
  input Real T(min=200) "Air temperature [K]";
  input Real Pv(min=0) "Partial pressure of water vapor [Pa]";
  input Real Pt(min=0.9e5) "Total pressure of moist air [Pa]";
  output Real w "Specific humidity of air [kg/kgas]";
  output Real rho_as "Dry air density [kgas/m3]";
  output Real hs "Specific enthalpy of air [J/kg]";
protected
  AirConstants.CteAH AH;
  parameter Real ps=Psat(T);
  parameter Real ws=AH.ra/AH.rv*ps/(Pt-ps);
  parameter Real tc=T-AH.TKref;
  Real dw;
algorithm
  rho_as := (Pt - Pv)/(AH.ra*T);
  w:=max(0,AH.ra/AH.rv*Pv/(Pt - Pv));
  dw:=max(0,w - ws);
  hs:=AH.Cpa*tc + min(w,ws)*(AH.Cpv*tc+AH.Lv0) + dw*AH.Cl*tc;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end w_rhoas_hs;
