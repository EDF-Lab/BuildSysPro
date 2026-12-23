within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.DewPointTemperature;
function f_DewPointTemperature_Newton
  "Dew point temperature as a function of saturation pressure"
  input Real Ps "Saturation pressure";
  output Real Trosee_K "Dew point temperature in K";

  function f "Saturation pressure as a function of temperature"
    input Real u;
    input Real Ps;
    output Real y;
  protected
    parameter Real Tmin=273.16;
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
  end f;

protected
  constant Real eps=1e-8; // For the derivative
  constant Real tol=1e-6; // Tolerance
algorithm
  Trosee_K :=Algorithms.Newton(
    f=function f(Ps=Ps),
    u=500,
    eps=eps,
    tol=tol);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end f_DewPointTemperature_Newton;
