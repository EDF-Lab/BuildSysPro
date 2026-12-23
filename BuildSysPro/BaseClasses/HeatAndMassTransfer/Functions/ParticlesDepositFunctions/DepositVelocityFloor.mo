within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions;
function DepositVelocityFloor
  "Nondimensional rate of deposit for the model of Nazaroff (2000)"

  input Modelica.Units.SI.Temperature T
    "Temperature of the boundary layer of the wall";
  input Modelica.Units.SI.Density rhop "Particular density kg/m3";
  input Modelica.Units.SI.Diameter d "Diameter of the studied particle";
  input Modelica.Units.SI.Velocity u "friction velocity";

  output Modelica.Units.SI.Velocity v "Rate of sedementation";

algorithm
  v :=
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation(
    rhop, d)/(1 - exp(-
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation(
    rhop, d)/
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation(
    T,
    rhop,
    d,
    u)));

  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>DepositVelocityFloor computes the particle deposition velocity V<sub>dep</sub> [m/s] onto an upward-facing horizontal surface (floor), with the model of Lai and Nazaroff (2000). It is used for floors (<code>nature = 1</code> in <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</p>
<p>On a floor, gravity brings the particles onto the surface: gravitational settling adds to Brownian and turbulent diffusion:</p>
<p align=\"center\">V<sub>dep</sub> = V<sub>sed</sub> / (1 - exp(-V<sub>sed</sub> / V<sub>d</sub>))</p>
<p>with V<sub>sed</sub> the settling velocity (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation\">Velocity_sedimentation</a>) and V<sub>d</sub> the deposition velocity by diffusion only (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation\">DepositVelocity_ss_sedimentation</a>).</p>
<ul>
<li>Small particles (below about 0.1 &mu;m): settling is negligible, diffusion dominates, and V<sub>dep</sub> &asymp; V<sub>d</sub>.</li>
<li>Large particles (about 1 &mu;m and more): settling dominates, and V<sub>dep</sub> &asymp; V<sub>sed</sub>. This is why the floor collects most of the large particles.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>A. C. K. Lai, W. W. Nazaroff. Modeling indoor particle deposition from turbulent flow onto smooth surfaces. Journal of Aerosol Science, 31(4), p. 463-476, 2000.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p><code>T</code>: surface temperature [K]; <code>rhop</code>: particle density [kg/m&sup3;]; <code>d</code>: particle diameter [m]; <code>u</code>: friction velocity of the air along the surface [m/s].</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Smooth surfaces only (no roughness).</li>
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
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation.</li>
</ul>
</html>"));
end DepositVelocityFloor;
