within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function IntegrateSimpson "Integrate a function on [a, b]"
  extends SolveOneNonlinearEquation.Interfaces.f;
                               // (in,out)=(x,y)
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real a "Lower bound";
  //input Real b "Upper bound";
  input Integer n "Number of intervals";
protected
  Real h=(u-a)/n;
  Real xi;
  //Real xi,yi,k0,k1,k2,k3;
algorithm
  y:=0;
  for i in 1:n loop
    xi:=a + i*h;
    y:=y + h*(f(xi-h)+4*f(xi-0.5*h)+f(xi))/6;
  end for;

  annotation (Documentation(info="<html>
<p>f'(x) = (f(x + dx) - f(x))/dx</p>
<p>with dx = eps if x=0, otherwise dx=eps*abs(x).</p>
<p>___</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: EDF<br>
--------------------------------------------------------------</b></p></html>"));
end IntegrateSimpson;
