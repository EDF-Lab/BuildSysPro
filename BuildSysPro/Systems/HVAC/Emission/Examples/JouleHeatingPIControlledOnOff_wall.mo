within BuildSysPro.Systems.HVAC.Emission.Examples;
model JouleHeatingPIControlledOnOff_wall "Example to test the JouleHeatingPIControlledOnOff model"
  extends Modelica.Icons.Example;
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-100,20},{-80,40}})));
  Modelica.Blocks.Sources.RealExpression Consigne(y=20 + 273)
    annotation (Placement(transformation(extent={{-20,-30},{0,-10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor
    annotation (Placement(transformation(extent={{-18,-50},{2,-30}})));
  BuildSysPro.Systems.HVAC.Emission.ElectricHeater.JouleHeatingPIControlledOnOff jouleHeatingPIControlledOnOff(Pnom(
        displayUnit="W") = 1500, Period=60)
    annotation (Placement(transformation(extent={{14,-48},{34,-28}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow
    prescribedHeatFlow annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={58,-38})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall wall(
    ParoiInterne=true,
    S=40,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.Before1974.ExtWall
      caracParoi)
    annotation (Placement(transformation(extent={{-60,12},{-40,32}})));
  BuildSysPro.Building.AirFlow.HeatTransfer.AirNode airNode(V=50, Tair=293.15)
    annotation (Placement(transformation(extent={{-30,6},{-10,26}})));
  Modelica.Blocks.Continuous.Integrator Conso_Ref(k=1/3.6e6)
    annotation (Placement(transformation(extent={{50,30},{70,50}})));
  Modelica.Blocks.Continuous.Integrator Conso_OnOff(k=1/3.6e6)
    annotation (Placement(transformation(extent={{50,-90},{70,-70}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue
    annotation (Placement(transformation(extent={{80,30},{100,50}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue1
    annotation (Placement(transformation(extent={{80,-90},{100,-70}})));
equation
  connect(temperatureSensor.T, jouleHeatingPIControlledOnOff.T_int)
    annotation (Line(points={{2,-40},{13,-40}}, color={0,0,127}));
  connect(Consigne.y, jouleHeatingPIControlledOnOff.T_sp) annotation (Line(
        points={{1,-20},{8,-20},{8,-36},{13,-36}}, color={0,0,127}));
  connect(jouleHeatingPIControlledOnOff.Pelec, prescribedHeatFlow.Q_flow)
    annotation (Line(points={{35,-38},{48,-38}}, color={0,0,127}));
  connect(wall.T_int, airNode.port_a) annotation (Line(points={{-41,19},{-34,
          19},{-34,12},{-20,12}}, color={191,0,0}));
  connect(meteofile.T_dry, wall.T_ext) annotation (Line(points={{-81,33},{-68,
          33},{-68,19},{-59,19}}, color={191,0,0}));
  connect(airNode.port_a, temperatureSensor.port) annotation (Line(points={{
          -20,12},{-34,12},{-34,-40},{-18,-40}}, color={191,0,0}));
  connect(prescribedHeatFlow.port, airNode.port_a) annotation (Line(points={{
          68,-38},{74,-38},{74,12},{-20,12}}, color={191,0,0}));
  connect(jouleHeatingPIControlledOnOff.Pelec, Conso_Ref.u) annotation (Line(
        points={{35,-38},{40,-38},{40,40},{48,40}}, color={0,0,127}));
  connect(jouleHeatingPIControlledOnOff.Pelec_reel, Conso_OnOff.u)
    annotation (Line(points={{35,-44},{40,-44},{40,-80},{48,-80}}, color={0,0,
          127}));
  connect(Conso_Ref.y, realValue.numberPort)
    annotation (Line(points={{71,40},{78.5,40}}, color={0,0,127}));
  connect(Conso_OnOff.y, realValue1.numberPort)
    annotation (Line(points={{71,-80},{78.5,-80}}, color={0,0,127}));
  annotation (experiment(
      StopTime=1296000,
      Interval=1,
      __Dymola_Algorithm="Dassl"),
    __Dymola_experimentSetupOutput(events=false),
    __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<ul>
<li>PI control with Gain = 1 and Integration time = 900 s.</li>
<li>Unit heating considered via a 1st order filter of 60s.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Setpoint temperature and measured temperature must be with the same unit: °C or K</li>
<li>The power to be injected into the building is Pelec.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Model validated in its default operating conditions - Bernard Clémençon 06/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bernard CLEMENCON, EDF (2012)<br>
--------------------------------------------------------------</b></p>
</html>"));
end JouleHeatingPIControlledOnOff_wall;
