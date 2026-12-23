within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.fct_T_pv_Pt;
function w_PvPt
  "Specific humidity as a function of relative humidity and total pressure"
  protected
    AirConstants.CteAH AH;
  public
    input Real Pv "Partial pressure of water vapor [Pa]";
    input Real Pt "Total pressure of moist air [Pa]";
    output Real w "Specific humidity of air [kg/kgas]";
algorithm
  w:=AH.ra/AH.rv*Pv/(Pt-Pv);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end w_PvPt;
