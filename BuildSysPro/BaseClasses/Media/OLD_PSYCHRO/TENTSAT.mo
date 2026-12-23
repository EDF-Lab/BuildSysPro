within BuildSysPro.BaseClasses.Media.OLD_PSYCHRO;
function TENTSAT "Determination of saturated moist air temperature
from specific enthalpy"

// REFERENCE : AICVF Guide No. 10, "Design guide for air conditioning and industrial air treatment installations", work coordinated by Roger CASARI.

  input Modelica.Units.SI.SpecificEnthalpy h=25235 "Specific enthalpy";
  output Modelica.Units.NonSI.Temperature_degC TSAT
    "Saturated moist air temperature";

protected
  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=Air.Cpas;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=Air.Cpvap;

  Modelica.Units.SI.SpecificEnthalpy Hfg=Air.Lv;
  Real Rv=Air.rvap;
  Real Ra=Air.ras;
   Real deltaG=Ra/Rv; // 0.622

  Modelica.Units.SI.SpecificHeatCapacity CpWater=4190;

   Real Ttest=0;
   Real Ts=1;
   Real TMin=0;
   Real TMax=60;
   Integer N=0;
   Real H;
   Real Pvs;
   Real Ws;

algorithm
      while ((abs(Ttest-Ts)>0.001) and (N<=100)) loop
        Ts:=(TMin + TMax)/2;
        Pvs:=10^(7.625*Ts/(241 + Ts) + 2.7877);
        Ws:=deltaG*Pvs/(Patm - Pvs);
                                 // HR=100
        Ttest:=(h - Ws*Hfg)/(CpAir + Ws*CpVap);
      if (Ttest<Ts) then
        TMax:=Ts;
      else
        TMin:=Ts;
      end if;
      N:=N + 1;
      end while;

      if (N<100) then
      TSAT:=Ts;
      else //warning('not converged');
      N:=50;
      end if;

  annotation (Documentation(info="<html>
<p>Validated model - Sila Filfli - 02/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>"));
end TENTSAT;
