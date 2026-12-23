within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.PVmpp;
function f "Loi de comportement"
  extends SolveOneNonlinearEquation.Interfaces.f;
  input Real v;
  input Real T;
  input Real G;
protected
  constant Real k=Modelica.Constants.k;//1.3854e-23;
  constant Real q=1.6021e-19;
  constant Real alpha=1;
  constant Real beta=2*alpha;
  constant Real Eg=1.12;
  constant Real rs=0.00012;
  constant Real rsh=0.14745;
  constant Real cph=0.0054113;
  constant Real ctau=2e-6;
  constant Real cs=3337;
  constant Real cr=0.39488;
  Real j=u;
  Real VT;
  Real jph;
  Real js;
  Real jr;
  Real jD1;
  Real jD2;
  Real jrsh;
algorithm
  VT:=k*T/q;

  jph:=(cph + ctau*(T-298.15))*G;

  js:=cs*T*T*T*exp(-Eg/VT);

  jr:=cr*T^2.5*exp(-0.5*Eg/VT);

  jD1:=js*(exp((v + j*rs)/(alpha*VT)) - 1);
  jD2:=jr*(exp((v + j*rs)/(beta*VT)) - 1);
  jrsh:=(v + j*rs)/rsh;

  y:=j-(jph-jD1-jD2-jrsh);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end f;
