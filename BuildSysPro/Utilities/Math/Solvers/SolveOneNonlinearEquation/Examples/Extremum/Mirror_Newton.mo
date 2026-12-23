within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Extremum;
model Mirror_Newton
  "Optical path from a source S to an observation point O impacting a mirror at M"
  extends Modelica.Icons.Example;
  parameter Real SL=2;  // Projected L of S on the mirror
  parameter Real OK=2;  // Projected K of O on the mirror
  parameter Real LK=2;  // Distance from L to K
  Real LM;
  Real LM_exact;    // Distance from L to M such that the distance SM+MO is minimum
  Real SMO;
  Real SMO_exact;     // Minimum length of the optical path
  Real SMO_exact1;
  Integer niter;

  function chemin
    //extends SolveOneNonlinearEquation.Interfaces.f;
    input Real u; // distance LM
    input Real a;
    input Real b;
    input Real c;     // LK, OK, SL
    output Real y; // Length of the path as a function of x
  algorithm
    y:=sqrt(c*c+u*u)+sqrt((a-u)*(a-u)+b*b); // SM²+MO²

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end chemin;

  function der_chemin
    input Real u; // distance LM
    input Real a;
    input Real b;
    input Real c;     // LK, OK, SL
    output Real y; // Length of the path as a function of x
  algorithm
    y :=Algorithms.Derivate(
        f=function chemin(
          a=a,
          b=b,
          c=c),
        u=u,
        eps=1e-6);

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end der_chemin;

algorithm
  LM_exact:=LK*SL/(OK+SL);
  SMO_exact1:=sqrt(LK^2+(SL+OK)^2);
  SMO_exact:=chemin(
    u=LM_exact,
    a=LK,
    b=OK,
    c=SL);

  (LM,niter) :=Algorithms.Newton(
    f=function der_chemin(
      a=LK,
      b=OK,
      c=SL),
    u=0.5*LK,
    eps=1e-6,
    tol=1e-8);

    SMO:=chemin(
    u=LM,
    a=LK,
    b=OK,
    c=SL);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Mirror_Newton;
