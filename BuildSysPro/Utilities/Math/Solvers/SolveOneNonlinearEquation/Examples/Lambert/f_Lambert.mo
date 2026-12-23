within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Lambert;
function f_Lambert "Inverse of function y = x*exp(x) on IR+"
  input Real y "Value for which to find the inverse";
  output Real x;
  function f "Function x |-> x*exp(x)-k"
    input Real u;
    input Real k "Constant parameter for the function";
    output Real y "Residual of the function, should be zero at solution";
  algorithm
    y := u * exp(u) - k;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2013)<br>
--------------------------------------------------------------</b></p>
</html>"));
  end f;

algorithm
  x := Algorithms.Newton(
    f = function f(k = y),
    eps = 1e-8,
    tol = 1e-10,
    u = 10);

  annotation (Documentation(info="<html>
<p><b>Lambert function: inverse function of x |-> x.exp(x) defined on IR+ </b></p>
<p><u><b>(This function is used in the PV power calculation)</b></u></p>
<p>Hassan Bouia 03/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end f_Lambert;
