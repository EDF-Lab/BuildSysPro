within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.DewPointTemperature;
function f_DewPointTemperature_SolverModelica
  "Dew point temperature as a function of saturation pressure"
  input Real Ps "Saturation pressure";
  output Real Trosee_K "Dew point temperature in K";

  function f "Saturation pressure as a function of temperature"
    input Real u;
    input Real Ps;
    output Real y;
  protected
    parameter Real Tmin=253.16;
    parameter Real Tmax=647.3;
    parameter Real tk=min(Tmax,max(Tmin,u));
    Real a;
    Real b;
    Real c;
    Real d;
  algorithm
    if tk<=273.15 then
          a :=-6086.67457;
          b :=0.258146988;
          c :=0;
          d :=27.2497986;
    elseif (tk <= 333.15) then
          a :=-6722.94637;
          b :=-4.77551358;
          c :=0;
          d :=57.8181266;
    else  a :=-7797.09834;
          b :=-11.2831932;
          c :=0.00993664096;
          d :=95.5324251;
    end if;
    y:=exp(a/tk + b*log(tk) + c*tk + d)-Ps;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

protected
  constant Real u_min=253.16;// Minimum temperature
  constant Real u_max=647.3; // Maximum temperature
  constant Real tol=1e-6; // Tolerance
algorithm
  Trosee_K := Modelica.Math.Nonlinear.solveOneNonlinearEquation(
    f=function f(Ps=Ps),
    u_min=u_min,
    u_max=u_max,
    tolerance=tol);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end f_DewPointTemperature_SolverModelica;
