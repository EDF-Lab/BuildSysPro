within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.DewPointTemperature;
model mod_Tdew
  extends Modelica.Icons.Example;
  Real Ps "Saturation pressure";
  Real Trosee_K "Dew point temperature in K";
  Real Trosee_C=Trosee_K-273.15 "Dew point temperature in °C";

protected
  constant Real u_min=273.16;// Minimum temperature
  constant Real u_max=647.3; // Maximum temperature
  constant Real tol=1e-6; // Tolerance
algorithm

  // Saturation pressure
  Ps:=612 + time;  // time going from 0 to 1e5

  // Temperature in K such that Ps = Psat(Tk)
  Trosee_K := f_DewPointTemperature_SolverModelica(Ps);
  //Trosee_K := SolveOneNonlinearEquation.Exemples.Temp_rosee.f_TemperatureDeRosee_Newton(Ps);

  annotation (experiment(
      StopTime=100000,
      Interval=100,
      __Dymola_Algorithm="Esdirk23a"), __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end mod_Tdew;
