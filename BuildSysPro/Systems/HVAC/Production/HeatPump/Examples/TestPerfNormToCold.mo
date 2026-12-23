within BuildSysPro.Systems.HVAC.Production.HeatPump.Examples;
model TestPerfNormToCold
extends Modelica.Icons.Example;
// protected

  BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed.HPgeneric heatPump1(
    heatPumpType="Air-Water",
    AWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP(),
    WWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R32_highPerfWWHP(),
    customHP=false,
    T_set_water_const=318.15,
    fileNameHotWater=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHotWater.txt"),
    airSetPointFromExterior=false,
    fixedSchedule=true,
    fileNameHeating=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHeating.txt"),
    hotWaterAuthorizedPeriods=true,
    fixedHotWaterSchedule=true,
    hotWaterPeriodStart_userDefined(displayUnit="h"),
    radiatorTempmin7degC=328.15,
    temperatureNoHeating=293.15,
    lowPeriod_start_userDefined(displayUnit="h"),
    T_set_amb_high_userDefined=353.15,
    T_set_amb_low_userDefined=343.15)
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

  Modelica.Blocks.Sources.RealExpression Text(y=7 + 273.15)
    annotation (Placement(transformation(extent={{-100,6},{-80,26}})));
  Modelica.Blocks.Sources.RealExpression Tneeds(y=45 + 273.15)
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));
  Modelica.Blocks.Sources.RealExpression Tmesuree(y=5 + 273.15)
    annotation (Placement(transformation(extent={{-100,-26},{-80,-6}})));
equation
  connect(heatPump1.T_ExtSource, Text.y)
    annotation (Line(points={{-62.5,20},{-76,20},{-76,16},{-79,16}}, color={0,0,127}));
  connect(heatPump1.T_Needs, Tneeds.y) annotation (Line(points={{-62.5,15},{-74,15},{-74,0},{-79,0}}, color={0,0,127}));
  connect(heatPump1.T_int_m, Tmesuree.y)
    annotation (Line(points={{-62.5,5},{-70,5},{-70,-16},{-79,-16}}, color={0,0,127}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}})),
    experiment(
      StopTime=2400,
      Tolerance=1e-05,
      __Dymola_Algorithm="Dassl"),
    experimentSetupOutput(events=false),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Simple model to test the generic heat pump. It can be used to evaluate for heat pump sizing at lower temperature than the nominal value. </p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF - ModeliConseil <br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>2022-12 H. BLervaque (<a href=\"mailto:hbe@modeliconseil.com\">hbe@modeliconseil.com</a>) : First implementation</p>
</html>"),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})));
end TestPerfNormToCold;
