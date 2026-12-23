within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions;
function DepositVelocityCeiling
  "Nondimensional rate of deposit for the model of Nazaroff (2000)"

  input Modelica.Units.SI.Temperature T
    "Temperature of the boundary layer of the wall";
  input Modelica.Units.SI.Density rhop "particular density kg/m3";
  input Modelica.Units.SI.Diameter d "diameter of the studied particle";
  input Modelica.Units.SI.Velocity u "speed of friction";

  output Modelica.Units.SI.Velocity v "rate of sedementation";

algorithm
  v :=
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation(
    rhop, d)/(exp(
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation(
    rhop, d)/
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation(
    T,
    rhop,
    d,
    u)) - 1);

  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>DepositVelocityCeiling computes the particle deposition velocity V<sub>dep</sub> [m/s] onto a downward-facing horizontal surface (ceiling), with the model of Lai and Nazaroff (2000). It is used for ceilings (<code>nature = -1</code> in <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</p>
<p>On a ceiling, gravity pulls the particles away from the surface: only the particles brought up by Brownian and turbulent diffusion, faster than they settle, reach the surface:</p>
<p align=\"center\">V<sub>dep</sub> = V<sub>sed</sub> / (exp(V<sub>sed</sub> / V<sub>d</sub>) - 1)</p>
<p>with V<sub>sed</sub> the settling velocity (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation\">Velocity_sedimentation</a>) and V<sub>d</sub> the deposition velocity by diffusion only (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation\">DepositVelocity_ss_sedimentation</a>).</p>
<ul>
<li>Small particles (below about 0.1 &mu;m): settling is negligible, and V<sub>dep</sub> &asymp; V<sub>d</sub>, almost the same as on a wall or a floor.</li>
<li>Large particles (about 1 &mu;m and more): settling wins over diffusion, and deposition on a ceiling becomes negligible, many orders of magnitude lower than on a floor.</li>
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
end DepositVelocityCeiling;
