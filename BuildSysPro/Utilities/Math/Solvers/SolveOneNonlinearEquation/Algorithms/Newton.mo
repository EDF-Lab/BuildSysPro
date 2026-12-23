within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function Newton "Calculation of the root of f(x)=0 by Newton's method"
  extends SolveOneNonlinearEquation.Interfaces.f;
                               // (in,out)=(x,y)
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real eps=1e-4 "For the approximate calculation of the derivative";
  input Real tol=1e-6 "Tolerance";
  output Integer niter "Number of iterations";
protected
  Real x;
  Real v;
algorithm
  x:=u;
  v :=f_Newton_FixedPoint(
    f=function f(),
    u=u,
    eps=eps);
  niter:=0;
  while abs(v-x)>tol and niter<100 loop
    niter:=niter + 1;
    x:=v;
    v :=f_Newton_FixedPoint(
      f=function f(),
      u=x,
      eps=eps);
  end while;
  y:=x;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Newton;
