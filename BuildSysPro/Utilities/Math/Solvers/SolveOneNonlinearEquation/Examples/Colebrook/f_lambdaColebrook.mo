within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Colebrook;
function f_lambdaColebrook
  "Pressure loss coefficient calculation with the Colebrook equation: lambda=f(Re,ks)"
  input Real Re "Reynolds number";
  input Real ks "Specific roughness";
  input Integer meth
    "Solving method 1:Fixed point, 2:Newton, 3:Modelica solver, 4:Dichotomy";
  output Real lambda "Linear pressure loss coefficient";

  function f "f(lambda,Re,ks)=0 : Colebrook equation"
    input Real u
      "X=1/sqrt(lambda) with lambda Linear pressure loss coefficient";
    input Real Re;
    input Real ks;
    output Real y;
  //f:=1/sqrt(lambda) + 2*log10(2.51/(Re*sqrt(lambda)) + ks/3.7);
  algorithm
    y:=u + 2*log10(2.51*u/Re + ks/3.7);

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

  function g "f(lambda,Re,ks)=0 : Colebrook equation"
    input Real u
      "X=1/sqrt(lambda) with lambda Linear pressure loss coefficient";
    input Real Re;
    input Real ks;
    output Real y;
  //f:=1/sqrt(lambda) + 2*log10(2.51/(Re*sqrt(lambda)) + ks/3.7);
  algorithm
    y:=-2*log10(2.51*u/Re + ks/3.7);

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end g;

protected
  constant Real u_min=1;  // minimum lambda
  constant Real u_max=100;  // maximum lambda
  constant Real eps=1e-8;     // For the derivative
  constant Real tol=1e-8;     // Tolerance
  Real X;
algorithm

  if meth==1 then
    X :=Algorithms.FixedPoint(
      f=function g(Re=Re, ks=ks),
      u=7,
      tol=tol);
  elseif meth==2 then
    X :=Algorithms.Newton(
      f=function f(Re=Re, ks=ks),
      u=7,
      eps=eps,
      tol=tol);
  elseif meth==3 then
    X := Modelica.Math.Nonlinear.solveOneNonlinearEquation(
      f=function f(Re=Re, ks=ks),
      u_min=u_min,
      u_max=u_max,
      tolerance=tol);
  elseif meth==4 then
    X :=Algorithms.Dichotomy(
      f=function f(Re=Re, ks=ks),
      a=u_min,
      b=u_max,
      tol=tol);
  end if;
  lambda:=1/(X*X);

  annotation (experiment(
      StartTime=10000,
      StopTime=1e+007,
      Interval=100,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
1/sqrt(lambda) + 2*log10(2.51/(Re*sqrt(lambda)) + ks/3.7) = 0
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>"));
end f_lambdaColebrook;
