within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.GoldenSection;
model test1
  extends Modelica.Icons.Example;
  Real ax;
  Real bx;
  Real cx;
  Real tol;
  Real xmin;
  Real gold;
  Integer niter;
  Real a;
  Real b;
  Real th=time/3600;

  function f
    extends SolveOneNonlinearEquation.Interfaces.f;
    input Real a;
    input Real b;
  algorithm
    y:=cos(a*u+b);
    y:=y*y;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

equation
  a= 2*Modelica.Constants.pi/24;
  b= 0;
  ax= 12*integer(th/12);
  bx= ax+12;
  cx= ax+0.9*(bx-ax);
  tol= 100*Modelica.Constants.eps;
  (xmin,gold,niter) =Algorithms.Golden(
    f=function f(a=a, b=b),
    ax=ax,
    bx=bx,
    cx=cx,
    tol=tol);
  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end test1;
