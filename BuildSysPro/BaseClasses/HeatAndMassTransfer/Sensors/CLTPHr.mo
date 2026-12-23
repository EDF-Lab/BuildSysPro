within BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors;
block CLTPHr

  Modelica.Blocks.Interfaces.RealInput u[3] annotation (Placement(transformation(
          extent={{-80,20},{-40,60}}), iconTransformation(extent={{-80,20},{-40,
            60}})));
  Modelica.Blocks.Interfaces.RealOutput T "Temperature [°K]"
                                          annotation (Placement(transformation(
          extent={{40,60},{60,80}}), iconTransformation(extent={{40,60},{60,80}})));
  Modelica.Blocks.Interfaces.RealOutput X[2] "Vapor mass fraction [kg/kg]"
                                             annotation (Placement(
        transformation(extent={{44,-2},{64,18}}), iconTransformation(extent={{40,
            30},{60,50}})));
  Modelica.Blocks.Interfaces.RealOutput Pv "Vapor pressure [Pa]"
                                           annotation (Placement(transformation(
          extent={{40,28},{60,48}}), iconTransformation(extent={{40,0},{60,20}})));

protected
  Real Tin=u[1];
  Real P=u[2];
  Real Hr=u[3];

equation
  T=Tin;
  Pv=Hr*BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T);
  X[1]=0.622*Pv/(P-Pv);
  X[2]=1.0-X[1];

      annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>CLTPHr is a conversion block that translates temperature, total pressure and relative humidity (from a weather file or measurements) into moist air variables: the vapour pressure Pv and the mass fractions X. Weather files give the relative humidity HR (between 0 and 1), while the IBPSA fluid boundaries need the mass fraction of water vapour X [kg/kg].</p>
<p><br>With u = {T, P, HR}:</p>
<ol>
<li>T = u[1] (passed through).</li>
<li>Pv = HR &middot; Psat(T), with the BuildSysPro saturation pressure function <code>Psat(T)</code>.</li>
<li>X[1] = 0.622 &middot; Pv / (P &minus; Pv) (water vapour) and X[2] = 1 &minus; X[1] (dry air).</li>
</ol>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>ASHRAE Handbook &ndash; Fundamentals, chapter Psychrometrics.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>It is used inside <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ\">MeteofileIAQ</a>, which gives its outputs <code>T</code>, <code>X</code> and <code>Pv</code>: it is usually not needed directly.</li>
<li><code>u[1]</code>: temperature [K], <code>u[2]</code>: total pressure [Pa], <code>u[3]</code>: relative humidity between 0 and 1 (not in &percnt;).</li>
<li><code>X</code> is in the order of the IBPSA air medium (water, then dry air): it can be connected to <code>X_in</code> of an outdoor boundary such as <a href=\"modelica://BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT\">Boundary_pT</a>.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The formula of X[1] gives kg of water per kg of dry air, used here as kg per kg of moist air. The difference is below 2 &percnt; of X[1] for usual conditions, which is negligible for building studies.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Example of use: <a href=\"modelica://BuildSysPro.Building.Examples.HeatAndMassTransfer.AutoVentilation\">AutoVentilation</a> (through <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ\">MeteofileIAQ</a>).</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the CLTPHr block.</li>
</ul>
</html>"),Icon(graphics={
        Rectangle(
          extent={{-20,80},{20,-20}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Ellipse(
          extent={{40,-80},{-40,0}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Line(
          points={{10,40},{30,40}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{10,20},{30,20}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{10,60},{30,60}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None)}));
end CLTPHr;
