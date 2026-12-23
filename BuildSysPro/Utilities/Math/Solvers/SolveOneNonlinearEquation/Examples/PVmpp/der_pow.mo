within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.PVmpp;
function der_pow "Power"
  extends SolveOneNonlinearEquation.Interfaces.f;
  input Real T "Outdoor temperature";
  input Real G "Irradiance";
algorithm
  y :=Algorithms.Derivate(
    f=function pow(T=T, G=G),
    u=u,
    eps=1e-4);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end der_pow;
