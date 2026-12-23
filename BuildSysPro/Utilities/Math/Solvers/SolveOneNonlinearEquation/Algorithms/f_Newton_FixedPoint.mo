within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function f_Newton_FixedPoint
  "Transform f (f(x)=0) into N(x)=x-f(x)/f'(x) (N(x)=x for the fixed point method)"
  extends SolveOneNonlinearEquation.Interfaces.f;
                               // (in,out)=(x,y)
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real eps=1e-4 "For the approximate calculation of the derivative";
protected
  constant Real TINY=100*Modelica.Constants.eps;
  Real x=u, df;
algorithm
  df :=Derivate(
    f=f,
    u=x,
    eps=eps);
  df := max(abs(df),TINY)*(if df>0 then 1 else -1);
  y := x - f(u=x)/df;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end f_Newton_FixedPoint;
