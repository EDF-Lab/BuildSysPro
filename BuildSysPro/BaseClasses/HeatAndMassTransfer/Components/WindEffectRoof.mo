within BuildSysPro.BaseClasses.HeatAndMassTransfer.Components;
model WindEffectRoof
  "Pressure portion considering the wind effect on the roof"

  parameter Modelica.Units.SI.Length ZFAIT=2.5
    "Bildiong hight";
  parameter Modelica.Units.SI.Length ZMET=10
    "Weather pylone hight";
  parameter Real NCL=0.2
    "exponent of boundary layer";
  parameter Real KV=1
    "Coefficient of obstruction";

  Modelica.Units.SI.Velocity VitV(start=0) "Wind speed";
  Real DirV(start=0) "Direction du vent (°)";
  Modelica.Units.SI.Velocity VitF(start=0) "Ridge speed";

    Modelica.Blocks.Interfaces.RealOutput PWindEffect
    annotation (Placement(transformation(extent={{94,-14},{122,14}}),
        iconTransformation(extent={{92,-10},{112,10}})));

  Modelica.Blocks.Interfaces.RealInput v[2]
    "1: VitV (m/s) ; 2: DirV (provenance 0° - North, 90° - East, 180° - South, 270° - West)"
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}}),
        iconTransformation(extent={{-102,-14},{-74,14}})));

equation

    VitV=v[1];
    DirV=v[2];
    VitF= VitV*KV*((ZFAIT/ZMET)^NCL);

PWindEffect=0.5*(-0.5)*1.2*VitF*VitF;

  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>WindEffectRoof accounts for the effect of the wind on the roof. It evaluates the wind pressure P<sub>wind</sub> [Pa] on the roof, accounting for the wind speed and the terrain roughness. It is usually used through <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.WindEffectFacade\">WindEffectFacade</a>, which gathers the 4 facades and the roof of a building.</p>
<p><b>How it is computed:</b></p>
<ol>
<li>Wind speed at the height of the building: V<sub>F</sub> = V &middot; <code>KV</code> &middot; (<code>ZFAIT</code> / <code>ZMET</code>)<sup><code>NCL</code></sup>, where V is the speed measured at the weather station.</li>
<li>Pressure coefficient: C<sub>p</sub> = -0.5. The roof is always in suction, whatever the wind direction.</li>
<li>Wind pressure: P<sub>wind</sub> = &frac12; &middot; C<sub>p</sub> &middot; &rho; &middot; V<sub>F</sub>&sup2;, with &rho; = 1.2 kg/m&sup3;.</li>
</ol>
<p>The output <code>PWindEffect</code> is P<sub>wind</sub> only (negative, or zero without wind): add the atmospheric pressure to get the outdoor pressure on the roof.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>v</code>: wind speed [m/s] and direction, e.g. output <code>V</code> of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>. Only the speed is used.</li>
<li>Site: <code>ZFAIT</code> = height of the building (default 2.5 m), <code>ZMET</code> = height of the weather station anemometer (default 10 m), <code>NCL</code> = exponent of the wind profile, which depends on the terrain around the building (typical values: 0.14 open country, 0.22 suburbs, 0.33 city centre; default 0.2), <code>KV</code> = obstruction coefficient, which multiplies the wind speed (1 = open site, &lt; 1 = building sheltered by obstacles).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>C<sub>p</sub> = -0.5 is fixed: the wind direction and the shape of the roof (flat, pitched) are not taken into account.</li>
<li>The C<sub>p</sub> value is intended for low-rise buildings (up to about 15 m).</li>
<li>&rho; = 1.2 kg/m&sup3; is fixed (it does not depend on the outdoor temperature).</li>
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
</html>"),
  Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-2,64},{54,12}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,26},{70,-26}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-8},{54,-60}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-60,10},{-60,-12},{20,-42},{20,40},{-60,10}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-100,-80},{100,-80}},
          color={28,108,200},
          thickness=1)}),                                        Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end WindEffectRoof;
