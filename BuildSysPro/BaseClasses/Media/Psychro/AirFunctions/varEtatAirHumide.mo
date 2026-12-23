within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function varEtatAirHumide
  "Calculation of moist air state variables based on vapor pressure and temperature"
  public
    input Real T "Moist air temperature [K]";
    input Real Pv "Partial pressure of water vapor [Pa]";
    input Real Pt "Total pressure of moist air [Pa]";
    output Real w=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.fct_T_pv_Pt.w_PvPt(Pv,Pt) "Specific humidity [kg/kgas]";
    output Real ws=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.omegas(T,Pt) "Specific humidity at saturation [kg/kgas]";
    output Real Hr=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.fct_T_pv_Pt.Hr_TPvPt(T,Pv,Pt)
      "Relative humidity [between 0 and 1]";
    output Real psat=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T) "Saturating water vapor pressure [Pa]";
    output Real rho_as=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Rho_as(T,Hr,Pt) "Dry air density [kgas/m3]";
    output Real rho_v=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Rho_vap(T,Hr) "Water vapor density [kgv/m3]";
    output Real rho_ah=rho_as+rho_v "Moist air density [kg(as+v)/m3]";
    output Real us=BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Energie_Interne_Specifique_THr(T,Hr,Pt)
      "Specific internal energy [J/kgas]";
    output Real hs= BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Enthalpie_Specifique_THr(T,Hr,Pt)
      "Specific internal enthalpy [J/kgas]";
algorithm

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end varEtatAirHumide;
