within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions;
function Velocity_sedimentation
  "Speed of gravitational sedementation of spheric particles for weak Reynolds<1"

  input Modelica.Units.SI.Density rhop "Particular density kg/m3";
  input Modelica.Units.SI.Diameter d "dDiameter of teh studied particle";

  output Modelica.Units.SI.Velocity v "Rate of sedementation";
algorithm
  v :=
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc(
    d)*(rhop - 1.2)*d^2*Modelica.Constants.g_n/(18*Modelica.Media.Air.SimpleAir.eta_const);
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Gravitational settling velocity [m/s] of a spherical particle of density <code>rhop</code> and diameter <code>d</code> (Stokes law, with the buoyancy of air):</p>
<p align=\"center\">V<sub>sed</sub> = C<sub>c</sub> &middot; (&rho;<sub>p</sub> - 1.2) &middot; d&sup2; &middot; g / (18 &middot; &mu;)</p>
<p>with C<sub>c</sub> the Cunningham factor (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc\">Cc</a>), 1.2 kg/m&sup3; the density of air and &mu; the viscosity of air (constant of Modelica.Media.Air.SimpleAir). It is used by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityFloor\">DepositVelocityFloor</a> and <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityCeiling\">DepositVelocityCeiling</a>.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>W. C. Hinds. Aerosol technology: properties, behavior, and measurement of airborne particles. 2nd edition, John Wiley &amp; Sons, 1999.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p><code>rhop</code>: particle density [kg/m&sup3;]; <code>d</code>: particle diameter [m].</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Valid for small particle Reynolds numbers (Re &lt; 1), i.e. for the indoor particle sizes (up to some tens of &mu;m).</li>
<li>The density and viscosity of air are fixed.</li>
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
end Velocity_sedimentation;
