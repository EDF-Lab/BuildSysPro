within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Integration;
model Test_Integrate "Integrate sine between 0 and x=time"
  extends Modelica.Icons.Example;
  Real x;
  Real y;
  Real yexa;
  
  function sin_x
    extends SolveOneNonlinearEquation.Interfaces.f;
//    input Real x;
//    output Real y;
  algorithm
    y:=sin(u);

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end sin_x;
protected
  constant Real pi=Modelica.Constants.pi;
equation
  x = time;
  y=Algorithms.IntegrateSimpson(
    f=function sin_x(),
    a=0,
    u=x,
    n=1000);
  yexa=1-cos(x);
  annotation (experiment(
      StopTime=628,
      Interval=0.1,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Test_Integrate;
