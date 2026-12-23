within BuildSysPro.EnergyUsage.Examples;
model SwimmingPoolH1a "Test of open air swimming pool model"
  extends Modelica.Icons.Example;

  SwimmingPool.SwimmingPool openAirSwimmingPool(
    fLUXsurf(diffus_isotrope=0),
    aevap=0.0423,
    bevap=0.0565,
    nevap=0.5,
    alphaCover=0.95,
    T=278.15) annotation (Placement(transformation(extent={{-14,-38},{46,28}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=2)
    annotation (Placement(transformation(extent={{-90,66},{-70,86}})));
  Modelica.Blocks.Sources.Pulse DayCoverOff(period(displayUnit="d") = 86400,
    startTime(displayUnit="h") = 36000,
    width=40)
    annotation (Placement(transformation(extent={{-96,0},{-84,12}})));
  Modelica.Blocks.Sources.Pulse OperatingPeriod(period(displayUnit="d")=
      31536000,
    width=100,
    startTime(displayUnit="d") = 0)
    annotation (Placement(transformation(extent={{-96,-34},{-84,-22}})));
  Modelica.Blocks.Sources.RealExpression coverOff(y=DayCoverOff.y*
        OperatingPeriod.y)
    annotation (Placement(transformation(extent={{-72,-4},{-52,16}})));
  SwimmingPool.Components.FiltrationPump filtrationPump(
    Pnom=1000,
    duration=43200,
    startTime=28800)
    annotation (Placement(transformation(extent={{42,-52},{62,-32}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor Text
    annotation (Placement(transformation(extent={{-94,-68},{-82,-56}})));
  Modelica.Blocks.Continuous.Filter filterText(f_cut=1/(3600*24*30))
    annotation (Placement(transformation(extent={{-72,-70},{-58,-56}})));
  Modelica.Blocks.Sources.RealExpression Tground2mCalc(y=0.8*filterText.y +
        0.2*288.15)
    annotation (Placement(transformation(extent={{-52,-72},{-32,-52}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Tground2m
    annotation (Placement(transformation(extent={{-20,-68},{-8,-56}})));
equation
  connect(meteofile.T_dry, openAirSwimmingPool.Tamb) annotation (Line(points={{
          -71,79},{12,79},{12,19.75},{14.5,19.75}}, color={191,0,0}));
  connect(coverOff.y, openAirSwimmingPool.CoverOff)
    annotation (Line(points={{-51,6},{-11,6},{-11,5.56}}, color={0,0,127}));
  connect(OperatingPeriod.y, filtrationPump.PoolOperatingPeriod) annotation (
      Line(points={{-83.4,-28},{-50,-28},{-50,-41},{42,-41}},color={0,0,127}));
  connect(meteofile.T_sky, openAirSwimmingPool.Tsky) annotation (Line(points={{-71,85},
          {-4.7,85},{-4.7,25.03}},       color={191,0,0}));
  connect(meteofile.Hygro[3], openAirSwimmingPool.pvamb) annotation (Line(
        points={{-71,68.6667},{-42,68.6667},{19.9,68.6667},{19.9,19.75}}, color=
         {0,0,127}));
  connect(meteofile.G, openAirSwimmingPool.G) annotation (Line(points={{-71,
          74},{-9.2,74},{-9.2,24.7}}, color={0,0,127}));
  connect(Text.T, filterText.u) annotation (Line(points={{-82,-62},{-73.4,-62},
          {-73.4,-63}}, color={0,0,127}));
  connect(meteofile.T_dry, Text.port) annotation (Line(points={{-71,79},{-100,
          79},{-100,-62},{-94,-62}}, color={191,0,0}));
  connect(Tground2mCalc.y, Tground2m.T) annotation (Line(points={{-31,-62},{
          -28,-62},{-21.2,-62}}, color={0,0,127}));
  connect(Tground2m.port, openAirSwimmingPool.Tground) annotation (Line(
        points={{-8,-62},{0.1,-62},{0.1,-35.69}}, color={191,0,0}));
  connect(openAirSwimmingPool.w, meteofile.V[1]) annotation (Line(points={{
          43.3,12.49},{43.3,70.5},{-71,70.5}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=3.1536e+007, Interval=600),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Vincent Magnaudeix 04/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end SwimmingPoolH1a;
