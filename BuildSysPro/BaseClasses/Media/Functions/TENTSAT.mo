within BuildSysPro.BaseClasses.Media.Functions;
function TENTSAT "Determination of saturated moist air temperature"
  input Modelica.Units.SI.SpecificEnthalpy h=25235 "Specific enthalpy";
  output Modelica.Units.NonSI.Temperature_degC TSAT
    "Saturated moist air temperature";


protected
  constant Real T_min=0*190+263.15 "Lower boundary of solution";
  constant Real T_max=0*647+333.15 "Upper boundary of solution";

algorithm

  TSAT :=Modelica.Math.Nonlinear.solveOneNonlinearEquation(
      function BuildSysPro.BaseClasses.Media.Functions.f_Tsat_from_h(h=h),
    T_min,
    T_max);


end TENTSAT;
