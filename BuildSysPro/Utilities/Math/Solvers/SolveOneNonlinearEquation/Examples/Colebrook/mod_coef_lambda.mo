within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Colebrook;
model mod_coef_lambda
  "Pressure loss coefficient calculation with the Colebrook equation: lambda=f(Re,ks)"
  extends Modelica.Icons.Example;
  parameter Integer meth= 2
    "Solving method (1:Fixed point, 2:Newton, 3:Modelica solver, 4:Dichotomy)";
  parameter Real k=0.043 "Roughness in mm";
  Real lambda[n] "Linear pressure loss coefficients";
  Real Re "Reynolds number";

protected
  parameter Real Diam[:]={20,50,70,100,200,400,600};// Diameters in mm
  parameter Integer n=size(Diam,1); // Size of the Diam vector

algorithm
  // Reynolds number
  Re:=time;

  // Linear pressure loss coefficient
  for i in 1:n loop
    lambda[i] := f_lambdaColebrook(
      Re=Re,
      ks=k/Diam[i],
      meth=meth);
  end for;

  annotation (experiment(
      StartTime=10000,
      StopTime=1e+007,
      Interval=100,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end mod_coef_lambda;
