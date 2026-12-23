within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function Dichotomy "Calculation of the root of f(x)=0 by dichotomy"
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real a "Lower bound";
  input Real b "Upper bound"; // Necessary condition f(a)*f(b) < 0
  input Real tol "tolerance";
  output Real s "solution";
  output Integer niter "Number of iterations";
protected
  Real u;
  Real v;
  Real w;
  Real fa;
  Real fb;
  Real fc;
algorithm
  u:=a;
  v:=b;
  fa:=f(u);
  fb:=f(v);
  niter:=0;
  assert(fa*fb<0,"f(a) and f(b) must have opposite signs");
  while abs(v-u)>tol loop
    niter:=niter + 1;
    w:=0.5*(u + v);
    fc:=f(w);
    if fa*fc<0 then
      v:=w;
      fb:=fc;
    else
      u:=w;
      fa:=fc;
    end if;
  end while;
  s:=w;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Dichotomy;
