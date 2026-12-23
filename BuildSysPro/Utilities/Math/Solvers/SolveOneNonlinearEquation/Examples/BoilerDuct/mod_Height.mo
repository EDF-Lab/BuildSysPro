within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.BoilerDuct;
model mod_Height "Determination of the height of a ventilation duct"
  extends Modelica.Icons.Example;
  parameter Integer meth= 1
    "Resolution method (1: Fixed point, 2: Newton, 3: Modelica solver, 4: Dichotomy)";
  parameter Real a=16.9e-5 "depends on the flue gas density";
  parameter Real L=0.05
    "roughness coefficient of the material from which the duct is made";
  parameter Real D=0.1732 "Diameter of the duct";
  parameter Real Z=1 "depends on the singularities of the duct (elbows, etc.)";
  Real H "height of the duct";
  Real H_exact=(D^5/a-Z*D)/L "exact height";
algorithm
  H :=f_Height(
    meth=meth,
    a=a,
    L=L,
    D=D,
    Z=Z);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end mod_Height;
