within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function vAH_TwPt
  "Calculation of moist air state variables based on temperature, specific humidity and total pressure"
protected
  BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH AH;
public
  input Real T "Air temperature [K]";
  input Real w "Specific humidity of air [kg/kgas]";
  input Real Pt "Total pressure of moist air [Pa]";
  output Real Psat=
      BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(         T)
    "Saturating water vapor pressure [Pa]";
  output Real Pv=Hr*Psat "Partial pressure of water vapor [Pa]";
  /*output Real Hr=if w<ws then w/(AH.rav+w)*Pt/Psat else 1 "Relative humidity of air [between 0 and 1]";*/
  output Real Hr=max(w/(AH.rav+w)*Pt/Psat,1)
    "Relative humidity of air [between 0 and 1]";
  output Real ws= AH.rav*Psat/(Pt-Psat)
    "Specific humidity of air at saturation [kg/kgas]";
  output Real dw=max(0,w-ws) "max(0,w-ws)";
  output Real hs=AH.Cpa*tc+min(w,ws)*(AH.Cpv*tc+AH.Lv0)+dw*AH.Cl*tc
    "Specific enthalpy [J/kgas]";
  output Real us=AH.Cva*tc+min(w,ws)*(AH.Cvv*tc+AH.Lv0)+dw*AH.Cl*tc
    "Specific internal energy [J/kgas]";
  output Real rho_as=(Pt-Pv)/(AH.ra*T) "Dry air density [kgas/m3]";
  output Real rho_v=Pv/(AH.rv*T) "Water vapor density [kgv/m3]";
  output Real rho_ah=rho_as+rho_v
    "Moist air density [kg(as+v)/m3]";
  output Real tc=T-AH.TKref "Air temperature [°C]";
algorithm

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end vAH_TwPt;
