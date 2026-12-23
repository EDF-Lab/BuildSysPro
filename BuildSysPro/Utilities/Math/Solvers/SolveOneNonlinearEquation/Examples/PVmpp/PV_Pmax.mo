within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.PVmpp;
model PV_Pmax "Calculation of the optimal operating point of PV modules"
  extends Modelica.Icons.Example;
  Real T "Outdoor temperature";
  Real G "Irradiance";
  Real jopt "Current intensity at optimal point";
  Real vopt "Voltage at optimal point";
  Real Popt "Maximum power obtained at optimal point";
  Real th=mod(time/3600,24) "Time in hours in [0 ; 24]";
protected
  constant Real tol=1e-6;
  Integer niter[2];

algorithm
  T:=273.15+10+5*cos(6.28/24*(th-12));
  G:=500*max(0,cos(6.28/24*(th-12)));

  //tol:=100*Modelica.Constants.eps;

  if G<1 then
    vopt:=0;
    jopt:=0;
    Popt:=0;
    niter:={0,0};
  else
    (vopt,niter[1]) :=Algorithms.Newton(
      f=function der_pow(T=T, G=G),
      u=1,
      eps=1e-3,
      tol=tol);

    (jopt,niter[2]) :=Algorithms.Newton(
      f=function f(
        v=vopt,
        T=T,
        G=G),
      u=0.2,
      eps=1e-3,
      tol=tol);

    Popt:=jopt*vopt;
  end if;

  annotation (experiment(
      StopTime=86400,
      Interval=60,
      __Dymola_Algorithm="Esdirk23a"),
      __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end PV_Pmax;
