within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.PVmpp;
function pow "Power"
  extends SolveOneNonlinearEquation.Interfaces.f;
  input Real T "Outdoor temperature";
  input Real G "Irradiance";
protected
  Real j "Current intensity";
  Real v "Voltage";
  Integer niter "Number of iterations";
algorithm
  v:=u;

  (j,niter) :=Algorithms.Newton(
    f=function f(
      v=v,
      T=T,
      G=G),
    u=0.1,
    eps=1e-3,
    tol=1e-6);
  y:=j*v;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end pow;
