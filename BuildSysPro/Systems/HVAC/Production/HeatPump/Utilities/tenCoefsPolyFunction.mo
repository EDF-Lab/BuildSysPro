within BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities;
function tenCoefsPolyFunction
  "Function evaluating a third polynomial c[1] + c[2]*u + c[3]*u2+c[4]*u1^2 according to 10 coefs method by AHRI standard 540 + humidity coefs for RR HP in cooling mode"
  extends Modelica.Icons.Function;
  input Real  c[:] "Polynomial coefficients";
  input Real  u1 "First abscissa value";
  input Real  u2 "Second abscissa value";
  input Real  u3 "third abscissa value";
  output Real y "= c[1] + c[2]*u1 + c[3]*u2+c[4]*u1^2";
algorithm
  y:=c[1] + c[2]*u1 + c[3]*u2 + c[4]*u1^2+c[5]*u1*u2+c[6]*u2^2+c[7]*u1^3+c[8]*u2*u1^2+c[9]*u2^2*u1+c[10]*u2^3+c[11]*u3;

end tenCoefsPolyFunction;
