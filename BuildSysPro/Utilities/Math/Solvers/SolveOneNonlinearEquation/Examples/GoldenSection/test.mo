within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.GoldenSection;
model test
extends Modelica.Icons.Example;
  Real ax;
  Real bx;
  Real cx;
  Real tol;
  Real xmin;
  Real gold;
  Integer niter;

  function f
    extends SolveOneNonlinearEquation.Interfaces.f;
  algorithm
    y:=(u - 3)*(u - 3) - 25;
    //y:=log(u)*log(u);

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

algorithm
  ax:=0.1;
  bx:=100;
  cx:=5;
  tol:=1e-8;//100*Modelica.Constants.eps;
  (xmin,gold,niter) :=Algorithms.Golden(
    f=function f(),
    ax=ax,
    bx=bx,
    cx=cx,
    tol=tol);
  annotation (experiment(
      StopTime=10,
      Interval=1,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end test;
