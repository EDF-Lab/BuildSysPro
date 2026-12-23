within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions;
function Cc "Cunningham Coefficient"
  input Real dp "Particle diameter[m]";
  output Real Cc "Cunningham Coefficient";
algorithm
  Cc := 1 +
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Kn(
    dp)*(1.257 + 0.4*exp(-1.1/
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Kn(
    dp)));
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Cunningham slip correction factor of a particle of diameter <code>dp</code> [m]. When the particle is not much larger than the mean free path of air molecules, it slips between them and meets less drag than predicted by Stokes law; C<sub>c</sub> &ge; 1 corrects this drag:</p>
<p align=\"center\">C<sub>c</sub> = 1 + Kn &middot; (1.257 + 0.4 &middot; exp(-1.1 / Kn))</p>
<p>with Kn the Knudsen number (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Kn\">Kn</a>). For example, C<sub>c</sub> &asymp; 22 for 0.01 &mu;m, 2.9 for 0.1 &mu;m, 1.16 for 1 &mu;m, and close to 1 above 10 &mu;m.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>W. C. Hinds. Aerosol technology: properties, behavior, and measurement of airborne particles. 2nd edition, John Wiley &amp; Sons, 1999.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p><code>dp</code>: particle diameter [m].</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>The mean free path of air is fixed (0.065 &mu;m, air at about 20 &deg;C and 1 atm).</p>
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
end Cc;
