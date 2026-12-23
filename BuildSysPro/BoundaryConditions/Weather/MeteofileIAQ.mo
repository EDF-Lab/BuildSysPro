within BuildSysPro.BoundaryConditions.Weather;
model MeteofileIAQ

  extends BuildSysPro.BoundaryConditions.Weather.Meteofile;

  BaseClasses.HeatAndMassTransfer.Sensors.CLTPHr cL_TPHr
    annotation (Placement(transformation(extent={{56,-70},{18,-32}})));
  Modelica.Blocks.Interfaces.RealOutput T "Temperature [°K]"
                                          annotation (Placement(transformation(
          extent={{-18,-18},{18,18}},
        rotation=-90,
        origin={16,-118}),           iconTransformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-18,-90})));

  Modelica.Blocks.Interfaces.RealOutput X[2] "Vapor mass fraction [kg/kg]"
                                             annotation (Placement(
        transformation(extent={{-17,-17},{17,17}},
        rotation=-90,
        origin={-55,-117}),                       iconTransformation(extent={{-10,-10},
            {10,10}},
        rotation=-90,
        origin={-80,-90})));
  Modelica.Blocks.Interfaces.RealOutput Pv "Vapor pressure [Pa]"
                                           annotation (Placement(transformation(
          extent={{-19,-19},{19,19}},
        rotation=-90,
        origin={-21,-119}),          iconTransformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-50,-90})));

equation
  connect(Hygro, cL_TPHr.u) annotation (Line(points={{100,-92},{72,-92},{72,-43.4},
          {48.4,-43.4}}, color={0,0,127}));
  connect(cL_TPHr.T, T) annotation (Line(points={{27.5,-37.7},{28,-37.7},{28,-38},
          {16,-38},{16,-118}}, color={0,0,127}));
  connect(cL_TPHr.X, X) annotation (Line(points={{27.5,-43.4},{-18,-43.4},{-18,-44},
          {-54,-44},{-54,-117},{-55,-117}}, color={0,0,127}));
  connect(cL_TPHr.Pv, Pv) annotation (Line(points={{27.5,-49.1},{27.5,-48},{-21,
          -48},{-21,-119}}, color={0,0,127}));
  annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>MeteofileIAQ is the BuildSysPro weather reader <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a> with three additional outputs, needed to impose the outdoor air on air flow and IAQ models. The reading of the weather file, its format and the other outputs (<code>T_dry</code>, <code>T_dew</code>, <code>T_sky</code>, <code>G</code>, <code>V</code>, <code>Hygro</code>) are those of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>: see its documentation.</p>
<p>The added outputs are computed by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.CLTPHr\">CLTPHr</a> from <code>Hygro</code> (temperature, total pressure and relative humidity of the weather file):</p>
<ul>
<li><code>T</code>: outdoor dry-bulb temperature [K], as a signal (<code>T_dry</code> gives the same temperature as a heat port);</li>
<li><code>X[2]</code>: mass fractions of the outdoor air: <code>X[1]</code> water vapour [kg/kg], <code>X[2]</code> dry air;</li>
<li><code>Pv</code>: water vapour partial pressure [Pa].</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>See <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>.</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Set the weather file and its options as for <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a> (<code>pth</code>, <code>TypeMeteo</code>...).</li>
<li>To impose the outdoor air on a fluid boundary (<a href=\"modelica://BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT\">Boundary_pT</a>): set <code>use_T_in = true</code> and <code>use_Xi_in = true</code> in the boundary, then connect <code>T</code> to <code>T_in</code> and <code>X[1]</code> to <code>Xi_in[1]</code>.</li>
<li>The outdoor pollutant concentrations are not given by this model: set them in the boundary (parameter <code>C</code>, or input <code>C_in</code> with <code>use_C_in = true</code>).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li><code>X</code> and <code>Pv</code> are computed from the relative humidity column of the weather file, which must be between 0 and 1 (convention of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>).</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Examples of use: <a href=\"modelica://BuildSysPro.Building.Examples.HeatAndMassTransfer.AutoVentilation\">AutoVentilation</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomWindowIAQ\">OneRoomWindowIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomWallIAQ\">OneRoomWallIAQ</a>.</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the MeteofileIAQ model.</li>
</ul>
</html>"),Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end MeteofileIAQ;
