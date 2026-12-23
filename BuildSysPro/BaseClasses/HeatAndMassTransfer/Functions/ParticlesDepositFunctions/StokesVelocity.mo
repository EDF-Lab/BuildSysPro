within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions;
function StokesVelocity
  "Speed of gravitational sedementation of spheric particles for weak Reynolds"

  input Modelica.Units.SI.Density rho
    "difference between particular and air density";
  input Modelica.Units.SI.Diameter d "diameter of the studied particle";

  output Modelica.Units.SI.Velocity v "velocity of Stockes";
algorithm
  v :=
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc(
    d)*rho*d^2*Modelica.Constants.g_n/(18*Modelica.Media.Air.SimpleAir.eta_const);
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Gravitational settling velocity [m/s] of a spherical particle (Stokes law):</p>
<p align=\"center\">V = C<sub>c</sub> &middot; &Delta;&rho; &middot; d&sup2; &middot; g / (18 &middot; &mu;)</p>
<p>with &Delta;&rho; the density difference between the particle and the air (input <code>rho</code>), C<sub>c</sub> the Cunningham factor (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc\">Cc</a>) and &mu; the viscosity of air (constant of Modelica.Media.Air.SimpleAir). It is the same as <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation\">Velocity_sedimentation</a>, except that the density difference is given directly; the deposition functions of this package use <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.Velocity_sedimentation\">Velocity_sedimentation</a>.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>W. C. Hinds. Aerosol technology: properties, behavior, and measurement of airborne particles. 2nd edition, John Wiley &amp; Sons, 1999.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p><code>rho</code>: density difference particle - air [kg/m&sup3;]; <code>d</code>: particle diameter [m].</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Valid for small particle Reynolds numbers (Re &lt; 1).</li>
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
end StokesVelocity;
