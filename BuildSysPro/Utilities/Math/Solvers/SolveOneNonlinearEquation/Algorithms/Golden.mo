within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms;
function Golden
  "Finding the minimum of a function f using the golden section method"
  input SolveOneNonlinearEquation.Interfaces.f f "Function";
  input Real ax "Starting point 1";
  input Real bx "Starting point 2";
  input Real cx=0.5*(ax+bx) "Intermediate starting point";
  input Real tol=1e-6 "Tolerance";
  output Real xmin "Value of x for which f is minimum";
  output Real gold "Value of the minimum of f";
  output Integer niter "Number of iterations";
protected
  constant Real R=0.61803399;
  constant Real C=1-R;
  Real f1;
  Real f2;
  Real x0;
  Real x1;
  Real x2;
  Real x3;

algorithm
      niter:=0;
      x0:=ax;
      x3:=cx;
      if (abs(cx-bx)>abs(bx-ax)) then
        x1:=bx;
        x2:=bx + C*(cx - bx);
      else
        x2:=bx;
        x1:=bx - C*(bx - ax);
      end if;
      f1:=f(x1);
      f2:=f(x2);
      while (abs(x3-x0)>tol*(abs(x1)+abs(x2))) loop
        niter:=niter + 1;
        if
          (f2<f1) then
          x0:=x1;
          x1:=x2;
          x2:=R*x1 + C*x3;
          f1:=f2;
          f2:=f(x2);
        else
          x3:=x2;
          x2:=x1;
          x1:=R*x2 + C*x0;
          f2:=f1;
          f1:=f(x1);
        end if;
      end while;
      if (f1<f2) then
        gold:=f1;
        xmin:=x1;
      else
        gold:=f2;
        xmin:=x2;
      end if;

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end Golden;
