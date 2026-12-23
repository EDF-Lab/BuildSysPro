within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.BoilerDuct;
function f_Diameter
  "Determination of the diameter of a ventilation duct: D = (a*(L*H + Z*D))^0.20"
  input Real a=16.9e-5 "depends on the flue gas density";
  input Real L=0.05
    "roughness coefficient of the material from which the duct is made";
  input Real H=15 "height of the duct";
  input Real Z=1 "depends on the singularities of the duct (elbows, etc.)";
  input Integer meth=1 "Resolution method";
  output Real Diam "Diameter";

  function f "f(lambda,Re,ks)=0 : Colebrook equation"
    extends SolveOneNonlinearEquation.Interfaces.f;
    input Real a;
    input Real L;
    input Real H;
    input Real Z;
  algorithm
    y:=u-(a*(L*H + Z*u))^0.20;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

  function g "f(lambda,Re,ks)=0 : Colebrook equation"
    extends SolveOneNonlinearEquation.Interfaces.f;
    input Real a;
    input Real L;
    input Real H;
    input Real Z;
  algorithm
    y:=(a*(L*H + Z*u))^0.20;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end g;

protected
  constant Real u_min=0;  // minimum lambda
  constant Real u_max=1;  // maximum lambda
  constant Real eps=1e-8;     // For the derivative
  constant Real tol=1e-8;     // Tolerance
  Real X;
algorithm

  if meth==1 then
    X :=Algorithms.FixedPoint(
      f=function g(
        a=a,
        L=L,
        H=H,
        Z=Z),
      u=0,
      tol=tol);
  elseif meth==2 then
    X :=Algorithms.Newton(
      f=function f(
        a=a,
        L=L,
        H=H,
        Z=Z),
      u=0,
      eps=eps,
      tol=tol);
  elseif meth==3 then
    X := Modelica.Math.Nonlinear.solveOneNonlinearEquation(
      f=function f(
      a=a,
      L=L,
      H=H,
      Z=Z),
      u_min=u_min,
      u_max=u_max,
      tolerance=tol);
  elseif meth==4 then
    X :=Algorithms.Dichotomy(
      f=function f(
        a=a,
        L=L,
        H=H,
        Z=Z),
      a=u_min,
      b=u_max,
      tol=tol);
  end if;
  Diam:=X;

  annotation (experiment(
      StartTime=10000,
      StopTime=1e+007,
      Interval=100,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end f_Diameter;
