within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions;
function Dpi_air_Td
  "Calculation of the vector of particles coefficient of diffusion"
  input Modelica.Units.SI.Temperature T "Temperature";
  input Modelica.Units.SI.Diameter d "Diameter of the particl";
  output Modelica.Units.SI.DiffusionCoefficient Dpi_air
    "Coefficient of diffusion of the particle in air at the temperature T";
algorithm
  Dpi_air := 1.3806488E-23*T*
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc(
    d)/(3*Modelica.Constants.pi*Modelica.Media.Air.SimpleAir.eta_const*d);
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Brownian diffusion coefficient D [m&sup2;/s] of a particle of diameter <code>d</code> in air at temperature <code>T</code> (Stokes-Einstein relation):</p>
<p align=\"center\">D = k<sub>B</sub> &middot; T &middot; C<sub>c</sub> / (3 &middot; &pi; &middot; &mu; &middot; d)</p>
<p>with k<sub>B</sub> = 1.3806488&middot;10<sup>-23</sup> J/K the Boltzmann constant, C<sub>c</sub> the Cunningham factor (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc\">Cc</a>) and &mu; = 1.8&middot;10<sup>-5</sup> Pa&middot;s the dynamic viscosity of air. Brownian diffusion is the main deposition mechanism for ultrafine particles. D is used in <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation\">DepositVelocity_ss_sedimentation</a>.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>W. C. Hinds. Aerosol technology: properties, behavior, and measurement of airborne particles. 2nd edition, John Wiley &amp; Sons, 1999.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p><code>T</code>: temperature [K]; <code>d</code>: particle diameter [m].</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>The viscosity of air is fixed (it does not depend on the temperature). The mean free path of air is fixed (0.065 &mu;m, air at about 20 &deg;C and 1 atm).</p>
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
end Dpi_air_Td;
