within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions;
function Psat_T
  "Calculation of the saturation pressure of the water vapor starting from T (Thermohygro expression)"
  input Modelica.Units.SI.Temperature T;
  output Modelica.Units.SI.AbsolutePressure Psat(displayUnit="Pa")
    "Pressure of saturated vapor";
protected
  parameter Modelica.Units.SI.Temperature Tmin=233.14 "Minimal temperature";
  parameter Modelica.Units.SI.Temperature Tmax=647.3 "Maximal temperature";
  parameter Modelica.Units.SI.Temperature tk=min(Tmax, max(Tmin, T))
    "Temperature ???";
 Real a "Constant a";
 Real b "Constant b";
 Real c "Constant c";
 Real d "Constant d";
algorithm
 if tk<=273.15 then
      a :=-6086.67457;
      b :=0.258146988;
      c :=0;
      d :=27.2497986;
 elseif (tk <= 333.15) then
      a :=-6722.94637;
      b :=-4.77551358;
      c :=0;
      d :=57.8181266;
 else  a :=-7797.09834;
       b :=-11.2831932;
       c :=0.00993664096;
       d :=95.5324251;
 end if;
 Psat:=exp(a/tk + b*log(tk) + c*tk + d);
  annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Saturation pressure of water vapour [Pa] as a function of the temperature <code>T</code> [K]:</p>
<p align=\"center\">P<sub>sat</sub> = exp(a / T + b &middot; ln(T) + c &middot; T + d)</p>
<p>with one set of coefficients (a, b, c, d) for each range: below 0 &deg;C (over ice), from 0 to 60 &deg;C, and above 60 &deg;C. The temperature is limited to [233.14 K, 647.3 K]. It is used by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a> (moisture buffering).</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p><code>T</code>: temperature [K].</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Compared with the Buck formula: difference below 0.2 &percnt; between -20 &deg;C and 80 &deg;C.</p>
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
end Psat_T;
