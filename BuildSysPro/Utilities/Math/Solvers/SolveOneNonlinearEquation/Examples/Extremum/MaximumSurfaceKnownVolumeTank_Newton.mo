within BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Examples.Extremum;
model MaximumSurfaceKnownVolumeTank_Newton
  "Search for the maximum surface of a cylinder closed by two half-spheres knowing the volume"
  extends Modelica.Icons.Example;
  parameter Real V=0.200 "Tank volume";
  Real r;
  Real r_exact "radius and height of the tank";
  Real Smax "target surface";
  Integer niter "Number of iterations";
  function volume
    extends SolveOneNonlinearEquation.Interfaces.f;
    //input Real u;
    input Real h;
    //output Real V;
  protected
    constant Real pi=Modelica.Constants.pi;
    Real r;
    Real V;
  algorithm
    r:=u;
    V:=pi*r*r*(4*r/3+h);
    y:=V;

    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end volume;

  function surface "Surface as a function of r knowing the volume V"
    extends SolveOneNonlinearEquation.Interfaces.f;
    //input Real u;
    input Real V;
    //output Real y;
  protected
    constant Real pi=Modelica.Constants.pi;
    Real r;
    Real h;
    Real S;
  algorithm
    r:=u;
    
    h:=V/(pi*r*r) - 4*r/3;
    S:=2*pi*r*(2*r+h);
    
    y := S;

    y := 2*pi*u*(2*u+h);
    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end surface;

  function der_surface
    "Derivative of the surface as a function of r knowing the volume V"
    extends SolveOneNonlinearEquation.Interfaces.f;
    //input Real u;
    input Real V;
    //output Real dSdr;
  protected
    constant Real pi=Modelica.Constants.pi;
    Real r;
    Real h;
    Real dSdr;
  algorithm
    r:=u;
    h:=V/(pi*r*r) - 4*r/3;
    dSdr :=Algorithms.Derivate(
        f=function surface(V=V),
        u=u,
        eps=1e-6);
    
    y := dSdr;
    annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
  end der_surface;

algorithm
  r_exact:=(3*V/4/Modelica.Constants.pi)^(1/3);
  (r,niter) :=Algorithms.Newton(
    f=function der_surface(V=V),
    u=V^0.33,
    eps=1e-6,
    tol=1e-8);
   Smax:=surface(u=r, V=V);

  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end MaximumSurfaceKnownVolumeTank_Newton;
