within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.BoilerDuct;
function f_Height "Determination of the height of a ventilation duct"
  input Real a=16.9e-5 "depends on the flue gas density";
  input Real L=0.05
    "roughness coefficient of the material from which the duct is made";
  input Real D=0.20 "Diameter";
  input Real Z=1 "depends on the singularities of the duct (elbows, etc.)";
  input Integer meth=1 "Resolution method";
  output Real H "height of the duct";

  function f "f(lambda,Re,ks)=0 : Colebrook equation"
    extends SolveOneNonlinearEquation.Interfaces.f;
    input Real a;
    input Real L;
    input Real D;
    input Real Z;
  algorithm
    y:=D-(a*(L*u + Z*D))^0.20;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

protected
  constant Real u_min=0;  // minimum lambda
  constant Real u_max=1;  // maximum lambda
  constant Real eps=1e-8;     // For the derivative
  constant Real tol=1e-8;     // Tolerance
algorithm

  if meth==1 then
    H :=Algorithms.Newton(
      f=function f(
        a=a,
        L=L,
        D=D,
        Z=Z),
      u=0,
      eps=eps,
      tol=tol);
  elseif meth==3 then
    H := Modelica.Math.Nonlinear.solveOneNonlinearEquation(
      f=function f(
      a=a,
      L=L,
      D=D,
      Z=Z),
      u_min=u_min,
      u_max=u_max,
      tolerance=tol);
  elseif meth==4 then
    H :=Algorithms.Dichotomy(
      f=function f(
        a=a,
        L=L,
        D=D,
        Z=Z),
      a=u_min,
      b=u_max,
      tol=tol);
  end if;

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
end f_Height;
