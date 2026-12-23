within BuildSysPro.EnergyManagement.Examples;
model HEMS_JouleHeating_RT1989
  extends Modelica.Icons.Example;

public
  Real day = time/3600/24;
  BuildSysPro.BuildingStock.IndividualHousing.Mozart.MozartMultizone mozartMultizone(redeclare BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.Mozart1989to2000 paraMaisonRT) annotation(
    Placement(transformation(extent = {{-76, 70}, {-16, 10}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile Meteo annotation(
    Placement(transformation(extent = {{86, 10}, {66, 30}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor temperature_exterieure annotation(
    Placement(transformation(extent = {{4, -4}, {-4, 4}}, rotation = 0, origin = {48, 28})));
  BuildSysPro.EnergyManagement.HEMS.HEMSBus Gestion(n = 7, Anticipation = 0, File_Cons = Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/EnergyManagement/File_Cons_Test.txt")) annotation(
    Placement(transformation(extent = {{40, 56}, {90, 92}})));
  BuildSysPro.BoundaryConditions.Scenarios.RatesPlayer tarif(Niveau_Lecture = 1, table = Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/EnergyManagement/File_Tarif_Test.txt")) annotation(
    Placement(transformation(extent = {{88, -10}, {62, 6}})));
  Utilities.Analysis.DiscomfortLevelsBus inconfort_multizones(n = 7) annotation(
    Placement(transformation(extent = {{10.5, -11}, {-10.5, 11}}, rotation = 180, origin = {65.5, -45})));
  BuildSysPro.Systems.HVAC.Emission.ElectricHeater.JouleHeatingNoControlNZones chauffage(n = 7) annotation(
    Placement(transformation(extent = {{22.5, -22.5}, {-22.5, 22.5}}, rotation = 0, origin = {-41.5, -35.5})));
protected
  BuildSysPro.Utilities.Interfaces.ControlBus controlBus annotation(
    Placement(transformation(extent = {{0, -56}, {20, -36}})));
public
  parameter String pth = Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H1a.txt") "Path to the weather file";
  BuildSysPro.Utilities.Analysis.ConsByRatesLevels conso_PlagesTarif(n = 7) annotation(
    Placement(transformation(extent = {{56, -80}, {76, -60}})));
equation
//Connections to Mozart House
  connect(Meteo.G, mozartMultizone.G) annotation(
    Line(points = {{67, 18}, {10, 18}, {10, 72}, {-82, 72}, {-82, 15.4545}}, color = {0, 0, 127}, smooth = Smooth.None));
  connect(Meteo.T_dry, mozartMultizone.T_ext) annotation(
    Line(points = {{67, 23}, {10, 23}, {10, 74}, {-92, 74}, {-92, 40}, {-79, 40}}, color = {255, 0, 0}, smooth = Smooth.None));
//Temperature measurements
  connect(Meteo.T_dry, temperature_exterieure.port) annotation(
    Line(points = {{67, 23}, {52, 23}, {52, 28}}, color = {255, 0, 0}, smooth = Smooth.None));
//Internal gains
//Connections to the global Bus
//Temperatures
  connect(temperature_exterieure.T, controlBus.Text) annotation(
    Line(points = {{44, 28}, {10, 28}, {10, -46}}, color = {0, 0, 127}, smooth = Smooth.None));
//Tariff
  connect(controlBus, Gestion.controlBus) annotation(
    Line(points = {{10, -46}, {10, 74}, {40, 74}}, color = {255, 204, 51}, thickness = 0.5, smooth = Smooth.None));
  connect(controlBus, chauffage.controlBus) annotation(
    Line(points = {{10, -46}, {10, -46}, {10, 36}, {10, -35.5}, {-19, -35.5}}, color = {255, 204, 51}, thickness = 0.5));
  connect(mozartMultizone.T_int_kitchen, chauffage.P_zones[1]) annotation(
    Line(points = {{-42.4, 37.2727}, {-64, 37.2727}, {-64, -37.9107}}, color = {191, 0, 0}));
  connect(mozartMultizone.T_int_living, chauffage.P_zones[2]) annotation(
    Line(points = {{-52.6, 45.4545}, {-52.6, 18}, {-64, 18}, {-64, -37.1071}}, color = {191, 0, 0}));
  connect(mozartMultizone.T_int_room1, chauffage.P_zones[3]) annotation(
    Line(points = {{-34.6, 32.9091}, {-34.6, 52}, {-64, 52}, {-64, -36.3036}}, color = {191, 0, 0}));
  connect(mozartMultizone.T_int_room2, chauffage.P_zones[4]) annotation(
    Line(points = {{-25.6, 32.9091}, {-25.6, 50}, {-64, 50}, {-64, -35.5}}, color = {191, 0, 0}));
  connect(mozartMultizone.T_int_room3, chauffage.P_zones[5]) annotation(
    Line(points = {{-25.6, 47.0909}, {-28, 47.0909}, {-28, 36}, {-32, 36}, {-32, -10}, {-64, -10}, {-64, -34.6964}}, color = {191, 0, 0}));
  connect(mozartMultizone.T_int_entrance, chauffage.P_zones[6]) annotation(
    Line(points = {{-43, 46.5455}, {-43, 16}, {-46, 16}, {-46, -2}, {-62, -2}, {-62, -12}, {-62, -33.8929}, {-64, -33.8929}}, color = {191, 0, 0}));
  connect(mozartMultizone.T_int_bathroom, chauffage.P_zones[7]) annotation(
    Line(points = {{-35.2, 49.2727}, {-35.2, -6}, {-64, -6}, {-64, -33.0893}}, color = {191, 0, 0}));
  connect(inconfort_multizones.controlBus, controlBus) annotation(
    Line(points = {{65.5, -34}, {65.5, -30}, {10, -30}, {10, -46}}, color = {255, 204, 51}, thickness = 0.5));
  connect(tarif.controlBus, controlBus) annotation(
    Line(points = {{62, -2}, {40, -2}, {10, -2}, {10, -46}}, color = {255, 204, 51}, thickness = 0.5));
  connect(conso_PlagesTarif.controlBus, controlBus) annotation(
    Line(points = {{56, -70}, {10, -70}, {10, -46}}, color = {255, 204, 51}, thickness = 0.5));
  annotation(
    Diagram(coordinateSystem(preserveAspectRatio = false, extent = {{-100, -100}, {100, 100}}), graphics = {Rectangle(extent = {{-96, 84}, {-8, -66}}, lineColor = {0, 0, 255}, lineThickness = 0.5), Text(extent = {{-96, -58}, {-68, -66}}, lineColor = {0, 0, 255}, lineThickness = 0.5, fillColor = {0, 0, 255}, fillPattern = FillPattern.Solid, textString = "Building"), Rectangle(extent = {{42, -28}, {88, -96}}, lineColor = {93, 213, 0}, lineThickness = 0.5), Text(extent = {{56, -88}, {86, -96}}, lineColor = {93, 213, 0}, lineThickness = 0.5, fillColor = {0, 0, 255}, fillPattern = FillPattern.Solid, textString = "Indicators"), Rectangle(extent = {{34, 96}, {94, 44}}, lineColor = {255, 0, 0}, lineThickness = 0.5), Text(extent = {{34, 52}, {68, 44}}, lineColor = {255, 0, 0}, lineThickness = 0.5, fillColor = {0, 0, 255}, fillPattern = FillPattern.Solid, textString = "Controller"), Rectangle(extent = {{38, 36}, {92, -20}}, lineColor = {141, 0, 141}, lineThickness = 0.5), Text(extent = {{40, -12}, {90, -20}}, lineColor = {141, 0, 141}, lineThickness = 0.5, fillColor = {0, 0, 255}, fillPattern = FillPattern.Solid, textString = "External data")}),
    experiment(StopTime = 3.1536e+07, Interval = 60, StartTime = 0, Tolerance = 1e-06),
    __Dymola_experimentSetupOutput(events = false),
    Icon(coordinateSystem(preserveAspectRatio = false, extent = {{-100, -100}, {100, 100}}), graphics),
    Documentation(info = "<html>
<p><i><b>Example of usage of energy management models for a multi-zone building</b></i></p>
<p><u><b>Performed validations</b></u></p>
<p>Model validated by simulation - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end HEMS_JouleHeating_RT1989;
