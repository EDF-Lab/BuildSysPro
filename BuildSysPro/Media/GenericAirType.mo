within BuildSysPro.Media;
record GenericAirType
  //Gases
  constant String available_gases[:] = {"CO2","CO","Benzene","Formaldehyde","Ozone","NOx"};
  constant String gases_list[:] = {available_gases[i] for i in index_gases};
  constant Integer nb_gases = size(index_gases, 1);
  constant Integer index_gases[:] = fill(0,0);

  //Particles
  constant String available_particles[:] = {"PM1", "PM25","PM10"};
  constant String particles_list[:] = {available_particles[i] for i in index_particles};
  constant Integer nb_particles = size(index_particles, 1);
  constant Integer index_particles[:] = fill(0,0);

  //Mixture
  constant String pollutants_list[:] = cat(1,gases_list, particles_list);
  constant Integer nb_pollutants = size(pollutants_list, 1);
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>GenericAirType</b> is the base configuration record defining which gaseous species and particulate fractions are carried as trace substances by the air medium. It contains no equation, it only builds the list of species names passed to the medium.</p>
<p>Selecting only the species relevant to a study keeps the number of trace substances Medium.nC, and thus the number of mass balances to solve, to a minimum. </p>
<p><b>Available gases</b> (position in <code>available_gases</code>):</p>
<ol>
<li><code>CO2</code>: carbon dioxide, tracer of human occupancy and of ventilation efficiency.</li>
<li><code>CO</code>: carbon monoxide, combustion by-product (heating appliances, tobacco, attached garages).</li>
<li><code>Benzene</code>: VOC from traffic, combustion and tobacco.</li>
<li><code>Formaldehyde</code>: VOC emitted by wood-based panels, furniture, adhesives and resins.</li>
<li><code>Ozone</code>: mainly of outdoor origin; indoor sources include laser printers, ionisers and some air cleaners.</li>
<li><code>NOx</code>: nitrogen oxides from combustion (traffic, gas cooking). </li>
</ol>
<p><b>Available particulate fractions</b> (position in <code>available_particles</code>):</p>
<ol>
<li><code>PM1</code>: particles of aerodynamic diameter below 1 &mu;m.</li>
<li><code>PM25</code>: particles of aerodynamic diameter below 2.5 &mu;m (PM2.5).</li>
<li><code>PM10</code>: particles of aerodynamic diameter below 10 &mu;m.</li>
</ol>
<h4>Record contents</h4>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Element</h4></p></td>
<td><p align=\"center\"><h4>Type</h4></p></td>
<td><p align=\"center\"><h4>Description</h4></p></td>
</tr>
<tr>
<td><pre>index_gases[:]</pre></td>
<td><p>constant Integer[:]</p></td>
<td><p>Positions in <code>available_gases</code> of the active gases (default: none).</p></td>
</tr>
<tr>
<td><pre>index_particles[:]</pre></td>
<td><p>constant Integer[:]</p></td>
<td><p>Positions in <code>available_particles</code> of the active particulate fractions (default: none).</p></td>
</tr>
<tr>
<td><p><code>gases_list[:]</code>, <code>particles_list[:]</code></p></td>
<td><p>constant String[:]</p></td>
<td><p>Names of the active gases and particulate fractions.</p></td>
</tr>
<tr>
<td><p><code>nb_gases</code>, <code>nb_particles</code></p></td>
<td><p>constant Integer</p></td>
<td><p>Number of active gases and particulate fractions.</p></td>
</tr>
<tr>
<td><pre>pollutants_list[:]</pre></td>
<td><p>constant String[:]</p></td>
<td><p><code>cat(1, gases_list, particles_list)</code>: active gases first, then active particles.</p></td>
</tr>
<tr>
<td><pre>nb_pollutants</pre></td>
<td><p>constant Integer</p></td>
<td><p><code>nb_gases + nb_particles</code>.</p></td>
</tr>
</table>
<p><br><br><br><br><code>pollutants_list</code> is passed to the medium as <code>extraPropertiesNames:</code></p>
<pre>package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames = AirType.pollutants_list);</pre>
<p>It sets the number (<code>Medium.nC = nb_pollutants</code>) and order (<code>Medium.C[k]</code> = <code>pollutants_list[k]</code>) of the pollutants.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>WHO (2021). WHO global air quality guidelines: particulate matter (PM2.5 and PM10), ozone, nitrogen dioxide, sulfur dioxide and carbon monoxide. World Health Organization, Geneva.</li>
<li>ANSES: Valeurs guides de qualit&eacute; d&apos;air int&eacute;rieur (VGAI).</li>
<li>Wetter M., Zuo W., Nouidui T.S., Pang X. (2014). Modelica Buildings library. Journal of Building Performance Simulation, 7(4), 253-270 (basis of the IBPSA library). </li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p>Use one of the pre-defined profiles (<a href=\"modelica://BuildSysPro.Media.Pure_Air\">Pure_Air</a>, <a href=\"modelica://BuildSysPro.Media.Air_CO2\">Air_CO2</a>, <a href=\"modelica://BuildSysPro.Media.Air_PM25\">Air_PM25</a>, <a href=\"modelica://BuildSysPro.Media.Air_6Gazes_3Particles\">Air_6Gazes_3Particles</a>) or instantiate a custom record by providing <code>index_gases</code> and <code>index_particles</code>, for example:</p>
<pre>record Air_CO2_PM25 = BuildSysPro.Media.GenericAirType(index_gases = {1}, index_particles = {2});</pre>
<p><br>The same profile must be used by all connected components (rooms, walls, sources, sensors) so that their media are identical. </p>
<p><b>Index of a species in <b><code>Medium.C</code></b>: it is its position in <code>pollutants_list</code>, not its position in <code>available_gases</code> / <code>available_particles</code>. Gases come first, in the order given by <code>index_gases</code>, then particles: the j-th active particle is <code>C[nb_gases + j]</code>. In the example above, CO2 is <code>C[1]</code> and PM2.5 is <code>C[2]</code>. </p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none </p>
<p><u><b>Validations</b></u></p>
<p>Not applicable (configuration record). </p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2026)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Comprehensive technical documentation added following the BuildSysPro documentation standard.</li>
<li>2026, Hasan Sayegh: Initial implementation of the GenericAirType record.</li>
</ul>
</html>"));
end GenericAirType;
