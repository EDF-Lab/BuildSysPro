within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Extremum;
model Mirror_Golden
  "Optical path from a source S to an observation point O impacting a mirror at M"
  extends Modelica.Icons.Example;
  parameter Real SL=2 "L projected from S on the mirror";
  parameter Real OK=2 "K projected from O on the mirror";
  parameter Real LK=2 "Distance from L to K";
  Real LM;
  Real LM_exact "Distance from L to M such that the SM+MO distance is minimum";
  Real SMO;
  Real SMO_exact "Minimum length of the optical path";
  Integer niter "Number of iterations";
  Real gold "Value of the minimum path";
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

algorithm
  LM_exact:=LK*SL/(OK+SL);
  SMO_exact:=chemin(
    u=LM_exact,
    a=LK,
    b=OK,
    c=SL);

  (LM,gold,niter) :=Algorithms.Golden(
    f=function chemin(
      a=LK,
      b=OK,
      c=SL),
    ax=0,
    bx=LK,
    cx=0.5*LK,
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
end Mirror_Golden;
