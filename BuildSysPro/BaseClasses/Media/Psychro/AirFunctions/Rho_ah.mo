within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
function Rho_ah
  "Moist air density as a function of temperature, relative humidity and total pressure"
  public
    input Real T "Air temperature [K]";
    input Real Hr "Relative humidity of air [between 0 and 1]";
    input Real Pt "Total pressure of moist air [Pa]";
    output Real rho_ah "Moist air density [kg(as+v)/m3]";
protected
  AirConstants.CteAH AH;
algorithm
  rho_ah := Rho_as(T,Hr,Pt) + Rho_vap(T, Hr);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Rho_ah;
