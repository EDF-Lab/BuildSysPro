within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions;
function Kn "Knudsen Number"
  input Real dp "Particles diameter [m]";
  output Real Kn "Knudsen Number";
algorithm
  Kn := 2*0.065E-6/dp;
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Knudsen number of a particle of diameter <code>dp</code> [m]:</p><p align=\"center\">Kn = 2 &middot; &lambda; / d<sub>p</sub></p><p>with &lambda; = 0.065 &mu;m the mean free path of air molecules. It tells whether the air acts on the particle as a continuous fluid (Kn &lt;&lt; 1, large particles) or as separate molecules (Kn &gt;&gt; 1, ultrafine particles). It is used by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Cc\">Cc</a>.</p>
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
end Kn;
