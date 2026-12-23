within BuildSysPro.BoundaryConditions.Solar.Utilities;
function HourAngle "Hour Angle (HA)"
  input Modelica.Units.SI.Time t0=0 "Time in seconds at t=0";
  input Modelica.Units.SI.Time t "Universal time in seconds";
  input Modelica.Units.NonSI.Angle_deg longitude "longitude in degrees";
  output Real AH "Hour Angle in radians: HA = 15*TSV*pi/180";
protected
  Real TSV=BuildSysPro.Utilities.Time.ApparentSolarTime(
      t0=t0,
      t=t,
      longitude=longitude);
algorithm
  AH:=(TSV-12)*Modelica.Constants.pi/12;
  annotation (Documentation(info="<html>
<p><i><b>Function returning Hour Angle at (t 0 + t) according to the True Solar Time</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p> Function returning Hour Angle at (t 0 + t) according to the True Solar Time:</p>
<p>AH = (TSV-12)*pi/12</p>

<p>The year is supposed to be not bisextile.</p>
<p><u><b>Bibliography</b></u></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated function - Hassan BOUIA 03/2013 </p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Hassan BOUIA, EDF (2013)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
<p>Hassan Bouia 03/2013 : Simplification of writing and adaptation to the new MeteoFile model</p>
</html>"));
end HourAngle;
