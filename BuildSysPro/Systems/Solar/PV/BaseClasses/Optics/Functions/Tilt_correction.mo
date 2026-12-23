within BuildSysPro.Systems.Solar.PV.BaseClasses.Optics.Functions;
function Tilt_correction
  extends
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Interfaces.f;
  input Real  sun_azimut "Sun azimut, orientation relative to the South (S=0°, E=-90°, W=90°, N=180°)",
  sun_elevation "Sun elevation relative to the horizontal (0° upward, 180° downward)",
  D "Pitch : distance between two rows of trackers (in meters)",
  H0 "Width of a tracker (in meters)",
  azimut "Azimut of the PV installation [deg]",
  tol "Tolerance on Newton's method";
protected
  constant Real d2r=Modelica.Constants.pi/180;
  Real incl;
algorithm
  incl:=u;
  y :=H0*sin(incl*d2r)+H0*cos(incl*d2r)*(tan(sun_elevation*d2r)/cos((sun_azimut-azimut)*d2r))-D*(tan(sun_elevation*d2r)/cos((sun_azimut-azimut)*d2r))+0.1;
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Function correcting the tilt of trackers to limit shadings</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Function describing the backtracking equation, i.e. the tilt avoiding shadings of a row on the others.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Model not validated yet</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Matthieu CHIODETTI, EDF (2019)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Tilt_correction;
