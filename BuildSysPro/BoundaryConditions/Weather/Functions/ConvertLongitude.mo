within BuildSysPro.BoundaryConditions.Weather.Functions;
function ConvertLongitude "Longitude conversion for astronomical functions"

  input Boolean Est=true
    "East=true: input longitude given in °East; if not, in °Ouest";
  input Real LongIn "Input longitude of the given place";
  output Real LongOut "Longitude of the place converted into an output";

algorithm
  //The longitude is already inversed if it is given in °Ouest
  LongOut:=if Est then LongIn else -LongIn;
  // The longitude is replaced in the interval [-180° ; 180°[
  LongOut:=LongOut - 360*integer(LongOut/360 + 0.5);

  annotation (Documentation(info="<html>
<p><i><b>Function converting the longitude for astronomical application</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The conversion is performed as:</p>
<ul>
<li> <code>LongOut</code>&gt;0 in the East</li>
<li> <code>LongOut</code>&lt;0 in the West</li>
<li> <code>|LongOut|</code> &lt;180° </li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated function - Aurélie Kaemmerlen 09/2010 </p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Aurélie KAEMMERLEN, EDF (2010)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
<p>Aurélie Kaemmerlen 06/2012 : correction of the function because the result was erroneous when entering a longitude >180&deg; in &deg;West and a longitude <-180&deg; in &deg;East</p>
<p>Hassan Bouia 03/2013 : simplification of formulas</p>
</html>"));
end ConvertLongitude;
