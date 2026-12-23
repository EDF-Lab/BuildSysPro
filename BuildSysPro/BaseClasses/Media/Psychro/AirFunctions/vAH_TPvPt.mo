within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function vAH_TPvPt
  "Calculation of moist air state variables based on temperature, partial vapor pressure and total pressure"
  //import Aeraulique = ThermoHygroAeraulique;
  input Real T "Air temperature [K]";
  input Real Pv "Partial pressure of water vapor [Pa]";
  input Real Pt "Total pressure of moist air [Pa]";
  output Real Psat=
      BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(         T)
    "Saturating water vapor pressure [Pa]";
  output Real Hr=min(1,Pv/Psat) "Relative humidity of air [between 0 and 1]";
  output Real w=AH.rav*Pv/(Pt-Pv) "Specific humidity of air [kg/kgas]";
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
protected
  BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH AH;
algorithm

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end vAH_TPvPt;
