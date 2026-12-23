within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions;
function DepositVelocity_ss_sedimentation
  "Nondimensional rate of deposit for the model of Nazaroff (2000)"

  input Modelica.Units.SI.Temperature T
    "Temperature of the boundary layer of the wall";
  input Modelica.Units.SI.Density rhop "Particular density kg/m3";
  input Modelica.Units.SI.Diameter d "Diameeter of the studied particle";
  input Modelica.Units.SI.Velocity u "Friction velocity";

  output Modelica.Units.SI.Velocity v "Rate of sedementation";
protected
  Real Sc
    "Nondimensional variable: product of the kinetic viscosity and the inverse of the brownien diffusion";
  Real r "Intermediate variable";
  Real a "Intermediate variable";
  Real b "Intermediate variable";
  constant Modelica.Units.SI.KinematicViscosity nu=
    Modelica.Media.Air.SimpleAir.eta_const/1.2
    "Kinematic viscosity of air with air density 1.2 kg/m3)";

algorithm
  Sc := nu/
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Dpi_air_Td(
    max(200, T), d);
  r := d*u/(2*nu);

  a:=0.5*Modelica.Math.log((10.92*Sc^(-1/3) + 4.3)^3/(1/Sc + 0.0609)) + 1.73205*Modelica.Math.atan((8.6 - 10.92*Sc^(-1/3))/(1.73205*10.92*Sc^(-1/3)));
  b:=0.5*Modelica.Math.log((10.92*Sc^(-1/3) + r)^3/(1/Sc + 7.669*10^(-4)*r^3)) + 1.73205*Modelica.Math.atan((2*r - 10.92*Sc^(-1/3))/(1.73205*10.92*Sc^(-1/3)));

  v := u/(3.64*Sc^(2/3)*(a-b)+39);
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>DepositVelocity_ss_sedimentation computes the particle deposition velocity V<sub>d</sub> [m/s] due only to Brownian diffusion and turbulent diffusion across the boundary layer of the surface, without gravitational settling (<i>ss</i> = <i>sans s&eacute;dimentation</i>). It applies directly to vertical walls (<code>nature = 0</code> in <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>), and gives the diffusion part of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityFloor\">DepositVelocityFloor</a> and <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityCeiling\">DepositVelocityCeiling</a>.</p>
<p>It follows the model of Lai and Nazaroff (2000) for smooth surfaces:</p>
<ol>
<li>Schmidt number: Sc = &nu; / D, with &nu; the kinematic viscosity of air and D the Brownian diffusion coefficient of the particle (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Dpi_air_Td\">Dpi_air_Td</a>);</li>
<li>dimensionless particle radius: r<sup>+</sup> = d &middot; u<sup>*</sup> / (2 &nu;), with u<sup>*</sup> the friction velocity of the air along the surface;</li>
<li>the particle flux is integrated across the boundary layer, using the Brownian and turbulent diffusivities near the surface. The result is written analytically with two terms a and b, which depend on Sc and r<sup>+</sup> (see Lai and Nazaroff):</li>
</ol>
<p align=\"center\">V<sub>d</sub> = u<sup>*</sup> / (3.64 &middot; Sc<sup>2/3</sup> &middot; (a - b) + 39)</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>A. C. K. Lai, W. W. Nazaroff. Modeling indoor particle deposition from turbulent flow onto smooth surfaces. Journal of Aerosol Science, 31(4), p. 463-476, 2000.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p><code>T</code>: surface temperature [K]; <code>d</code>: particle diameter [m]; <code>u</code>: friction velocity [m/s]. <code>rhop</code> is not used (same inputs as the floor and ceiling functions).</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Smooth surfaces only (no roughness).</li>
<li>The kinematic viscosity of air is fixed (&nu; = 1.52e-5 m&sup2;/s, air at about 20 &deg;C).</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Kinematic viscosity of air &nu; = &mu;/1.2 with &mu; = Modelica.Media.Air.SimpleAir.eta_const (1.52e-5 m&sup2;/s, was 1.56e-5/1.2 = 1.3e-5 m&sup2;/s; deposition velocity about 10 &percnt; lower).</li>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation.</li>
</ul>
</html>"));
end DepositVelocity_ss_sedimentation;
