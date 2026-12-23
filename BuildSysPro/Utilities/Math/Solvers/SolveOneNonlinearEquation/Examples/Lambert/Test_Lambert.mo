within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Lambert;
model Test_Lambert "Test of the Lambert function"
  extends Modelica.Icons.Example;
  Real x;
  Real y;
equation
  x = f_Lambert(y=time);
  y=x*exp(x)-time;
  annotation (experiment(
      StopTime=100,
      Interval=0.01,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2013)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Test_Lambert;
