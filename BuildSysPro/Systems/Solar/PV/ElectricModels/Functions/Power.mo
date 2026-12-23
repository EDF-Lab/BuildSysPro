within BuildSysPro.Systems.Solar.PV.ElectricModels.Functions;
function Power
  "Function calculating power from current and voltage"
  extends
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Interfaces.f;
  input Real T "temperature", E "irradiance", tol
    "tolerance for the Newton method",                                                  eps
    "epsilon for the derivative calculation";
  input
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    param2diodes "2 diodes parameters";

protected
  Real I;
  Real V;

algorithm
  V:=u;

  I :=
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
    f=function Current(
      param2diodes=param2diodes,
      V=V,
      T=T,
      E=E),
    u=param2diodes.Isc,
    eps=eps,
    tol=tol);
  y:=I*V;

  annotation (Documentation(info="<html>
<p><i><b>Function calculating power from current and voltage</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p><br>P= I x V</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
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
end Power;
