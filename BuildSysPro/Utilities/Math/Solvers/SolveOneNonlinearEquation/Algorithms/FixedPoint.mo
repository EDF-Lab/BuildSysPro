within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function FixedPoint
  "Calculation of the root of f(x)=x by the fixed point method"
  extends SolveOneNonlinearEquation.Interfaces.f;// (in,out)=(x,y)
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real tol=1e-6 "tolerance";
  output Integer niter "Number of iterations";
protected
  Real x;
  Real fx;
algorithm
  x:=u;
  fx:=f(x);
  niter:=0;
  while abs(fx-x)>tol and niter<100 loop
    niter:=niter + 1;
    x:=fx;
    fx:=f(x);
  end while;
  y:=x;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end FixedPoint;
