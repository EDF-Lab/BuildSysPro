within BuildSysPro.Media;
record Pure_Air = BuildSysPro.Media.GenericAirType            "Moist air without any tracked pollutant"
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>Pure_Air</b> is a pre-configured air quality profile extending <a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>.</p>
<p>Moist air without any tracked pollutant (nb_pollutants = 0). To be used for thermal, hygrothermal and airflow studies where no pollutant is tracked.</p>
<p>No pollutant: Medium.nC = 0.</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the Pure_Air profile.</li>
</ul>
</html>"));
