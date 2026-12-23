within BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces;
connector port_C_X

  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium
    "Medium in the component"
    annotation (Dialog(tab="General",group="General parameters"), choicesAllMatching = true);

  Modelica.Units.SI.MassConcentration mC[Medium.nC]
    "Mass concentration of trace kg/m3";
  Modelica.Units.SI.MassConcentration mX[Medium.nXi]
    "Mass concentration of moisture kg/m3";

  flow Medium.MassFlowRate mC_flow[Medium.nC]
    "Mass flow of the trace kg/s";
  flow Medium.MassFlowRate mX_flow[Medium.nXi]
    "Mass flow of vapor kg/s";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
              Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>port_C_X is the connector used to exchange pollutants and water vapour between the room air and the surfaces (walls, floor, door). It works like a heat port: it carries no air, only the masses exchanged with the surfaces. Air flows go through the fluid ports of the models.</p>
<ul>
<li>Potential variables (equal on all the connected ports): <code>mC[Medium.nC]</code>, concentration of each pollutant [kg/m&sup3;], and <code>mX[Medium.nXi]</code>, water vapour density [kg/m&sup3;].</li>
<li>Flow variables (their sum is zero at a connection, so mass is conserved): <code>mC_flow[Medium.nC]</code> and <code>mX_flow[Medium.nXi]</code> [kg/s]. As for all Modelica connectors, a flow is positive when it enters the component.</li>
</ul>
<p>The sizes are given by <code>Medium</code>: one value per pollutant of the air profile (gases first, then particles, in the order of <code>AirType.pollutants_list</code>), and one value for water vapour.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>This is the base connector: in models, use <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_a\">portC_X_a</a> or <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b\">portC_X_b</a> (same variables, different icon).</li>
<li><code>Medium</code> must be the same on all the connected ports.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li><code>mC</code> and <code>mX</code> are densities [kg/m&sup3;], not mass fractions [kg/kg] as in the fluid ports.</li>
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
end port_C_X;
