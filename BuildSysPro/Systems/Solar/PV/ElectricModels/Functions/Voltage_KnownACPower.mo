within BuildSysPro.Systems.Solar.PV.ElectricModels.Functions;
function Voltage_KnownACPower
  "Function calculating the voltage of a photovoltaic plant from the imposed AC output power (curtailment), the received irradiance and the modules temperature"
  extends
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Interfaces.f;
  input Real T "temperature", E "irradiance", tol
    "tolerance of the Newton method",                                                  eps
    "epsilon for calculating the derivative",                                                                                             Pac_imposee
    "imposed AC power";
  input Integer N_chaines_modules_para
    "number of parallel module strings",                                    N_modules_serie
    "number of modules in series in a string";
  input
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    param2diodes "2 diodes parameters";
  input
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    paramond "inverter parameters";
protected
  Real Idc;
  Real Vdc;
  Real A,B,C;
  Real Pdc;
algorithm
  Vdc:=u;
  Idc :=
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
    f=function Current(
      param2diodes=param2diodes,
      V=Vdc,
      T=T,
      E=E),
    u=1.5*param2diodes.Isc,
    eps=eps,
    tol=tol);

  y :=BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.InverterACPower(
    u=Vdc*N_modules_serie,
    Pdc=Idc*Vdc*N_chaines_modules_para*N_modules_serie,
    paramond=paramond) - Pac_imposee;

  annotation (Documentation(info="<html>
<p><i><b>Function calculating the voltage of a photovoltaic plant from the imposed AC output power (curtailment), the received irradiance and the modules temperature</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>Assuming the voltage Vdc is known (which is actually what we want to determine), Idc can be expressed using the function <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.Current\">Current</a>.</p>
<p>Therefore, Pdc = Vdc x Idc, and using the function <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.InverterACPower\">InverterACPower</a>, the AC power Pac at the inverter output is known.</p>
<p>We then search for Vdc such that the calculated Pac is equal to Pac_curtailment (the curtailment setpoint).</p>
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
end Voltage_KnownACPower;
