within BuildSysPro.Media;
record Air_6Gazes_3Particles = BuildSysPro.Media.GenericAirType(
  index_gases = {1,2,3,4,5,6},
  index_particles = {1,2,3})
  "Moist air profile tracking 6 gases and 3 particulate pollutants"
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>Air_6Gazes_3Particles</b> is a pre-configured air quality profile extending <a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>.</p>
<p>Profile selecting all the gases (CO2, CO, benzene, formaldehyde, ozone, NOx) and all the particulate fractions (PM1, PM2.5, PM10) available in GenericAirType.</p>
<p>Pollutants carried by the medium (<code>Medium.nC = 9</code>):</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Index in Medium.C</h4></p></td>
<td><p align=\"center\"><h4>Species</h4></p></td>
<td><p align=\"center\"><h4>Type</h4></p></td>
</tr>
<tr>
<td><p><code>C[1]</code></p></td>
<td><p><code>CO2</code></p></td>
<td><p>gas</p></td>
</tr>
<tr>
<td><p><code>C[2]</code></p></td>
<td><p><code>CO</code></p></td>
<td><p>gas</p></td>
</tr>
<tr>
<td><p><code>C[3]</code></p></td>
<td><p><code>Benzene</code></p></td>
<td><p>gas</p></td>
</tr>
<tr>
<td><p><code>C[4]</code></p></td>
<td><p><code>Formaldehyde</code></p></td>
<td><p>gas</p></td>
</tr>
<tr>
<td><p><code>C[5]</code></p></td>
<td><p><code>Ozone</code></p></td>
<td><p>gas</p></td>
</tr>
<tr>
<td><p><code>C[6]</code></p></td>
<td><p><code>NOx</code></p></td>
<td><p>gas</p></td>
</tr>
<tr>
<td><p><code>C[7]</code></p></td>
<td><p><code>PM1</code></p></td>
<td><p>particles</p></td>
</tr>
<tr>
<td><p><code>C[8]</code></p></td>
<td><p><code>PM25</code></p></td>
<td><p>particles</p></td>
</tr>
<tr>
<td><p><code>C[9]</code></p></td>
<td><p><code>PM10</code></p></td>
<td><p>particles</p></td>
</tr>
</table>
<p><u><b>Bibliography</b></u></p>
<p>See <a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>.</p>
<p><u><b>Instructions for use</b></u></p>
<p>Select this profile as the <code>AirType</code> of the IAQ components (rooms, walls, sources, sensors). The same profile must be used by all connected components so that their media are identical.</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the Air_6Gazes_3Particles profile.</li>
</ul>
</html>"));
