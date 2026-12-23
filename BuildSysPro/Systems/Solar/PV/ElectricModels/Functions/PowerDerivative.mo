within BuildSysPro.Systems.Solar.PV.ElectricModels.Functions;
function PowerDerivative
  "Function calculating the power derivative"
  extends
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Interfaces.f;
  input Real T "temperature", E "irradiance", eps
    "epsilon for calculating the derivative",                                                  tol
    "tolerance of the Newton method";
  input
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    param2diodes "2 diodes parameters";

algorithm
  y :=
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Derivate(
    f=function Power(
      param2diodes=param2diodes,
      T=T,
      E=E,
      tol=tol,
      eps=eps),
    u=u,
    eps=eps);
  annotation (Documentation(info="<html>
<p><i><b>Function calculating the power derivative</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p><br>Simple derivative of the function <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.Power\">Power</a>.</p>
<p><u><b>Bibliography</b></u></p>
<p>none </p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><br><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>none</p>
<p><br><u><b>Validations performed</b></u></p>
<p>Model validated - Amy Lindsay 11/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end PowerDerivative;
