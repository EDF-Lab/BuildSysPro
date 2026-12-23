within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function Derivate "derivative of a function f"
  extends SolveOneNonlinearEquation.Interfaces.f;
                               // (in,out)=(x,y)
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real eps "Relative elementary variation of x";
protected
  Real x, dx;
algorithm
  x:=u;
  dx:=if abs(x) <= Modelica.Constants.eps then eps else eps*abs(x);
  y:=(f(x + dx) - f(x))/dx;

  annotation (Documentation(info="<html>
<p>f'(x) = (f(x + dx) - f(x))/dx</p>
<p>with dx = eps if x=0, otherwise dx=eps*abs(x).</p>
<p>___</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>"));
end Derivate;
