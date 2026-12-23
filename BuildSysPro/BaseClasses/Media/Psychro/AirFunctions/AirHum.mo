within BuildSysPro.BaseClasses.Media.Psychro.AirFunctions;
record AirHum "Constantes de l'air humides"
  parameter Real gamma=1.4;
  parameter Real Cpa=1003.6;
  parameter Real Cva=Cpa/gamma;
  parameter Real ra=287;
  parameter Real Cpv=1859.4;
  parameter Real Cvv=Cpv/gamma;
  parameter Real rv=462;
  parameter Real Cpe=4185;
  parameter Real Cl=4226;
  parameter Real Lv=2500776;
  parameter Real Pref=101325;
  parameter Real TKref=273.15;
  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end AirHum;
