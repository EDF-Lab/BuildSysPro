within BuildSysPro.Media;
record Air_PM25 = BuildSysPro.Media.GenericAirType(
  index_particles = {2}) "Moist air profile tracking PM2.5 only"
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>Air_PM25</b> is a pre-configured air quality profile extending <a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>.</p>
<p>Air_PM25 defines a mono-particulate air medium tracking fine respirable particulate matter (PM2.5)) exclusively. Designed for health impact studies, air cleaner filtration efficiency, and urban particle penetration assessments.</p>
<p>Pollutants carried by the medium (<code>Medium.nC = 1</code>):</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Index in Medium.C</h4></p></td>
<td><p align=\"center\"><h4>Species</h4></p></td>
<td><p align=\"center\"><h4>Type</h4></p></td>
</tr>
<tr>
<td><pre>C[1]</td>
<td>PM25</pre></td>
<td><p>particles</p></td>
</tr>
</table>
<p><br><u><b>Bibliography</b></u></p>
<p>See <a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>.</p>
<p><u><b>Instructions for use</b></u></p>
<p>Select this profile as the <code>AirType</code> of the IAQ components (rooms, walls, sources, sensors). The same profile must be used by all connected components so that their media are identical.</p>
<p>PM2.5 is <code>C[1]</code> in this medium, not <code>C[2]</code> (its position in <code>available_particles</code>).</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Not applicable (configuration record).</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2026)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Comprehensive technical documentation added following the BuildSysProIAQ documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the Air_PM25 profile.</li>
</ul>
</html>"));
