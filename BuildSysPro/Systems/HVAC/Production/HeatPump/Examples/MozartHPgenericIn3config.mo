within BuildSysPro.Systems.HVAC.Production.HeatPump.Examples;
model MozartHPgenericIn3config
extends Modelica.Icons.Example;
// protected
  BuildSysPro.Building.Zones.HeatTransfer.ZoneCrawlSpaceGlazed cas1aAvecFlux1(
    Vair=252.15,
    hextv=25,
    hintv=7.7,
    Splaf=100.86,
    hplaf=10,
    hintplaf=10,
    Splanch=100.86,
    hplanch=5.88,
    hintplanch=5.88,
    albedo=0.2,
    alpha=0.6,
    S2nv=18.5,
    S3nv=26.75,
    S4nv=16.5,
    S1v=5,
    S2v=2,
    S3v=4,
    S4v=4,
    U=1.43,
    tau=0.544,
    S1nv=25.75,
    bCombles=0.1,
    bVS=0.1,
    Tair=291.15,
    Tp=291.15,
    CaracParoiVert(
      n=3,
      m={4,3,1},
      e={0.2,0.15,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlaf(
      n=2,
      m={5,1},
      e={0.25,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.InsulationMaterialAndJoists(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlanch(
      n=3,
      m={4,4,1},
      e={0.16,0.2,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.FloorTile()}))
    annotation (Placement(transformation(extent={{66,40},{126,80}})));

public
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor                                       annotation (Placement(
        transformation(
        origin={152,50},
        extent={{4,-4},{-4,4}},
        rotation=180)));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux
    annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=0,
        origin={134,28})));
protected
  BuildSysPro.BoundaryConditions.Scenarios.ScenarioRT scenarioRT(pth=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ScenarioRT2012.txt"))
    annotation (Placement(transformation(extent={{200,-38},{174,-10}})));
protected
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=3,
  pth=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H1a.txt"))
    annotation (Placement(transformation(extent={{46,80},{66,100}})));
protected
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile1(TypeMeteo=3, pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H1a.txt"))
    annotation (Placement(transformation(extent={{-220,80},{-200,100}})));
protected
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile2(TypeMeteo=3, pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H1a.txt"))
    annotation (Placement(transformation(extent={{-98,80},{-78,100}})));
public
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow
    annotation (Placement(transformation(extent={{110,22},{122,34}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor Text
                                                            annotation (Placement(
        transformation(
        origin={128,92},
        extent={{4,4},{-4,-4}},
        rotation=180)));
  BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed.HPgeneric heatPump(
    heatPumpType="Air-Water",
    AWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP(),
    WWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R32_highPerfWWHP(),
    customHP=true,
    waterSetPointFromExterior=true,
    waterLoop=false,
    heatCurve=true,
    T_water_outCooling=288.15,
    hotWaterEnabled=true,
    fileNameHotWater=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHotWater.txt"),
    airSetPointFromExterior=true,
    fileNameHeating=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHeating.txt"),
    hotWaterAuthorizedPeriods=true,
    fixedHotWaterSchedule=true,
    hotWaterPeriodStart_userDefined(displayUnit="h"),
    radiatorTempmin7degC=328.15,
    temperatureNoHeating=293.15,
    lowPeriod_start_userDefined(displayUnit="h"))
    annotation (Placement(transformation(extent={{154,-14},{126,14}})));

  Modelica.Blocks.Sources.RealExpression realExpression(y=45 + 273.15)
    annotation (Placement(transformation(extent={{126,-48},{146,-28}})));
  BuildSysPro.Systems.DHW.HeatPump.Components.StratifiedWaterTank
                                                             stratifiedWaterTank(
      initialTemperature=35 + 273.15,
    UA=1.8,
    iHX_top=8,
    iHX_bottom=1,
    i_sensor=5)
    annotation (Placement(transformation(extent={{86,-38},{62,2}})));
  Modelica.Blocks.Sources.RealExpression coldWaterTemperature(y=10 + 273.15)
    annotation (Placement(transformation(extent={{44,-70},{64,-50}})));
  Modelica.Blocks.Sources.BooleanExpression booleanExpression1(y=false)
    annotation (Placement(transformation(extent={{114,-36},{98,-20}})));
  Modelica.Blocks.Math.Gain gain(k=-1)
    annotation (Placement(transformation(extent={{102,-18},{96,-12}})));
  BuildSysPro.BoundaryConditions.Scenarios.DrawOffScenario.DrawOff
    drawOffScenario(fileName=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/Profil_M.csv"))
    annotation (Placement(transformation(extent={{78,-76},{92,-60}})));
  Modelica.Blocks.Sources.RealExpression coldWaterTemperature1(y=
        stratifiedWaterTank.T_tank[stratifiedWaterTank.nCells])
    annotation (Placement(transformation(extent={{46,-88},{66,-70}})));
  BuildSysPro.Building.Zones.HeatTransfer.ZoneCrawlSpaceGlazed cas1aAvecFlux2(
    Vair=252.15,
    hextv=25,
    hintv=7.7,
    Splaf=100.86,
    hplaf=10,
    hintplaf=10,
    Splanch=100.86,
    hplanch=5.88,
    hintplanch=5.88,
    albedo=0.2,
    alpha=0.6,
    S2nv=18.5,
    S3nv=26.75,
    S4nv=16.5,
    S1v=5,
    S2v=2,
    S3v=4,
    S4v=4,
    U=1.43,
    tau=0.544,
    S1nv=25.75,
    bCombles=0.1,
    bVS=0.1,
    Tair=291.15,
    Tp=291.15,
    CaracParoiVert(
      n=3,
      m={4,3,1},
      e={0.2,0.15,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlaf(
      n=2,
      m={5,1},
      e={0.25,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.InsulationMaterialAndJoists(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlanch(
      n=3,
      m={4,4,1},
      e={0.16,0.2,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.FloorTile()}))
    annotation (Placement(transformation(extent={{-202,40},{-142,80}})));
public
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor1                                      annotation (Placement(
        transformation(
        origin={-142,50},
        extent={{4,-4},{-4,4}},
        rotation=180)));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux1
    annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=0,
        origin={-164,26})));
public
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow1
    annotation (Placement(transformation(extent={{-186,20},{-174,32}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor Text1
                                                            annotation (Placement(
        transformation(
        origin={-164,92},
        extent={{4,4},{-4,-4}},
        rotation=180)));
  BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed.HPgeneric heatPump1(
    heatPumpType="Air-Air",
    AAHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAAHP(),
    AWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP(),
    WWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R32_highPerfWWHP(),
    customHP=true,
    Pq_nom=3000,
    fileNameHotWater=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHotWater.txt"),
    FixedHumidity=false,
    airSetPointFromExterior=false,
    fileNameHeating=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHeating.txt"),
    hotWaterPeriodStart_userDefined(displayUnit="h"),
    radiatorTempmin7degC=328.15,
    temperatureNoHeating=293.15,
    lowPeriod_start_userDefined(displayUnit="h"))
    annotation (Placement(transformation(extent={{-136,-24},{-164,4}})));

  Modelica.Blocks.Sources.RealExpression indoorHR(y=50)
    annotation (Placement(transformation(extent={{-104,-16},{-122,-4}})));
  BuildSysPro.Building.Zones.HeatTransfer.ZoneCrawlSpaceGlazed cas1aAvecFlux3(
    Vair=252.15,
    hextv=25,
    hintv=7.7,
    Splaf=100.86,
    hplaf=10,
    hintplaf=10,
    Splanch=100.86,
    hplanch=5.88,
    hintplanch=5.88,
    albedo=0.2,
    alpha=0.6,
    S2nv=18.5,
    S3nv=26.75,
    S4nv=16.5,
    S1v=5,
    S2v=2,
    S3v=4,
    S4v=4,
    U=1.43,
    tau=0.544,
    S1nv=25.75,
    bCombles=0.1,
    bVS=0.1,
    Tair=291.15,
    Tp=291.15,
    CaracParoiVert(
      n=3,
      m={4,3,1},
      e={0.2,0.15,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlaf(
      n=2,
      m={5,1},
      e={0.25,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.InsulationMaterialAndJoists(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlanch(
      n=3,
      m={4,4,1},
      e={0.16,0.2,0.01},
      mat={BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.FloorTile()}))
    annotation (Placement(transformation(extent={{-80,40},{-20,80}})));
public
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor2                                      annotation (Placement(
        transformation(
        origin={-4,50},
        extent={{4,-4},{-4,4}},
        rotation=180)));
public
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow2
    annotation (Placement(transformation(extent={{-36,0},{-46,-10}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor Text2
                                                            annotation (Placement(
        transformation(
        origin={-28,92},
        extent={{4,4},{-4,-4}},
        rotation=180)));
  BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed.HPgeneric heatPump2(
    heatPumpType="Water-Water",
    AWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP(),
    WWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R32_highPerfWWHP(),
    customHP=true,
    Pq_nom=4000,
    waterLoop=true,
    heatCurve=true,
    T_water_outCooling=288.15,
    hotWaterEnabled=false,
    fileNameHotWater=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHotWater.txt"),
    airSetPointFromExterior=false,
    fileNameHeating=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/HPgeneric_planningHeating.txt"),
    hotWaterPeriodStart_userDefined(displayUnit="h"),
    radiatorTempmin7degC=328.15,
    temperatureNoHeating=293.15,
    lowPeriod_start_userDefined(displayUnit="h"))
    annotation (Placement(transformation(extent={{0,-24},{-28,4}})));

  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(C=80*
        0.04*2400*1050, T(start=298.15))
    annotation (Placement(transformation(extent={{-64,-4},{-44,16}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor thermalConductor(G=
        2000) annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={-74,18})));
equation
  connect(cas1aAvecFlux1.T_int, temperatureSensor.port) annotation (Line(
      points={{112,49.6},{148,50}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux.port_a, prescribedHeatFlow.port) annotation (Line(
      points={{130,28},{122,28}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Text.port, cas1aAvecFlux1.T_ext) annotation (Line(
      points={{124,92},{80,92},{80,78}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(stratifiedWaterTank.T_in, coldWaterTemperature.y) annotation (Line(
        points={{67.3333,-41.3333},{68,-41.3333},{68,-60},{65,-60}},
        color={0,0,127}));
  connect(booleanExpression1.y, stratifiedWaterTank.onOffAuxiliary)
    annotation (Line(points={{97.2,-28},{88.6667,-28}},
        color={255,0,255}));
  connect(coldWaterTemperature.y, drawOffScenario.T_cold) annotation (Line(
        points={{65,-60},{72,-60},{72,-63.2},{78,-63.2}},           color={0,
          0,127}));
  connect(drawOffScenario.drawoff_flow_rate, stratifiedWaterTank.m_flow)
    annotation (Line(points={{92,-68},{96,-68},{96,-50},{80.6667,-50},{80.6667,
          -41.3333}},                   color={0,0,127}));
  connect(meteofile.T_dry, cas1aAvecFlux1.T_ext) annotation (Line(points={{65,93},
          {80,93},{80,78}},                        color={191,0,0}));
  connect(meteofile.G, cas1aAvecFlux1.G) annotation (Line(points={{65,88},{80,
          88},{80,70}},               color={0,0,127}));
  connect(Text.T, heatPump.T_ExtSource) annotation (Line(points={{132.4,92},{
          180,92},{180,14},{155.75,14}},
                                    color={0,0,127}));
  connect(temperatureSensor.T, heatPump.T_Needs) annotation (Line(points={{156.4,
          50},{166,50},{166,10.5},{155.75,10.5}},
                                            color={0,0,127}));
  connect(heatPump.Qth_cond_tot_tank, gain.u) annotation (Line(points={{125.125,8.75},{125.125,10},{106,10},{106,-15},{
          102.6,-15}},                                   color={0,0,127}));
  connect(heatPump.Qth_cond_tot_house_sens, prescribedHeatFlow.Q_flow)
    annotation (Line(points={{125.125,5.25},{102,5.25},{102,28},{110,28}},
                    color={0,0,127}));
  connect(heatPump.T_water_out_sp_external, realExpression.y) annotation (Line(
        points={{155.75,-14},{162,-14},{162,-38},{147,-38}},        color={0,0,127}));
  connect(heatPump.T_ext, heatPump.T_ExtSource) annotation (Line(points={{155.75,
          -3.5},{168,-3.5},{168,14},{155.75,14}}, color={0,0,127}));
  connect(scenarioRT.TconsigneRef, heatPump.T_int_sp_external_cooling)
    annotation (Line(points={{174.867,-27.5},{166,-27.5},{166,-10},{155.75,-10},
          {155.75,-10.5}},
                   color={0,0,127}));
  connect(stratifiedWaterTank.T_sensor, heatPump.T_DHW_storage) annotation (
      Line(points={{60.6667,-16.3333},{48,-16.3333},{48,16},{162,16},{162,7},{
          155.75,7}},           color={0,0,127}));
  connect(heatPump.T_int_m, temperatureSensor.T) annotation (Line(points={{155.75,3.5},{156,3.5},{156,4},{166,4},{166,
          50},{156.4,50}},                          color={0,0,127}));
  connect(mesureFlux.port_b, cas1aAvecFlux1.T_int)
    annotation (Line(points={{138,28},{138,49.6},{112,49.6}},
                                                         color={191,0,0}));
  connect(gain.y, stratifiedWaterTank.heatInput)
    annotation (Line(points={{95.7,-15},{95.7,-14},{88.6667,-14},{88.6667,
          -14.6667}},                                     color={0,0,127}));
  connect(scenarioRT.TconsigneChaud, heatPump.T_int_sp_external_heating)
    annotation (Line(points={{174.867,-24},{170,-24},{170,-7},{155.75,-7}},color={0,0,127}));
  connect(coldWaterTemperature1.y, drawOffScenario.T_hot)
    annotation (Line(points={{67,-79},{70.87,-79},{70.87,-72.8},{78,-72.8}},        color={0,0,127}));
  connect(mesureFlux1.port_a, prescribedHeatFlow1.port) annotation (Line(
      points={{-168,26},{-174,26}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Text1.port, cas1aAvecFlux2.T_ext) annotation (Line(
      points={{-168,92},{-188,92},{-188,78}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(meteofile1.T_dry, cas1aAvecFlux2.T_ext)
    annotation (Line(points={{-201,93},{-188,93},{-188,78}}, color={191,0,0}));
  connect(meteofile1.G, cas1aAvecFlux2.G) annotation (Line(points={{-201,88},{
          -194,88},{-194,70},{-188,70}}, color={0,0,127}));
  connect(Text1.T, heatPump1.T_ExtSource) annotation (Line(points={{-159.6,92},
          {-110,92},{-110,4},{-134.25,4}}, color={0,0,127}));
  connect(heatPump1.Qth_cond_tot_house_sens, prescribedHeatFlow1.Q_flow)
    annotation (Line(points={{-164.875,-4.75},{-202,-4.75},{-202,26},{-186,26}},
        color={0,0,127}));
  connect(cas1aAvecFlux3.T_int, temperatureSensor2.port) annotation (Line(
      points={{-34,49.6},{-8,50}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Text2.port, cas1aAvecFlux3.T_ext) annotation (Line(
      points={{-32,92},{-66,92},{-66,78}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(meteofile2.T_dry, cas1aAvecFlux3.T_ext)
    annotation (Line(points={{-79,93},{-66,93},{-66,78}}, color={191,0,0}));
  connect(meteofile2.G, cas1aAvecFlux3.G) annotation (Line(points={{-79,88},{
          -72,88},{-72,70},{-66,70}}, color={0,0,127}));
  connect(Text2.T, heatPump2.T_ExtSource) annotation (Line(points={{-23.6,92},{
          26,92},{26,4},{1.75,4}}, color={0,0,127}));
  connect(temperatureSensor2.T, heatPump2.T_Needs) annotation (Line(points={{
          0.4,50},{10,50},{10,0.5},{1.75,0.5}}, color={0,0,127}));
  connect(heatPump2.Qth_cond_tot_house_sens, prescribedHeatFlow2.Q_flow)
    annotation (Line(points={{-28.875,-4.75},{-36,-5}}, color={0,0,127}));
  connect(heatPump2.T_ext, heatPump2.T_ExtSource) annotation (Line(points={{
          1.75,-13.5},{8,-13.5},{8,4},{1.75,4}}, color={0,0,127}));
  connect(heatPump2.T_int_m, temperatureSensor2.T) annotation (Line(points={{
          1.75,-6.5},{10,-6.5},{10,50},{0.4,50}}, color={0,0,127}));
  connect(cas1aAvecFlux2.T_int, temperatureSensor1.port)
    annotation (Line(points={{-156,49.6},{-146,50}}, color={191,0,0}));
  connect(cas1aAvecFlux2.T_int, mesureFlux1.port_b) annotation (Line(points={{
          -156,49.6},{-160,49.6},{-160,50},{-146,50},{-146,26},{-160,26}},
        color={191,0,0}));
  connect(temperatureSensor1.T, heatPump1.T_Needs) annotation (Line(points={{
          -137.6,50},{-124,50},{-124,0.5},{-134.25,0.5}}, color={0,0,127}));
  connect(temperatureSensor1.T, heatPump1.T_int_m) annotation (Line(points={{
          -137.6,50},{-124,50},{-124,-6.5},{-134.25,-6.5}}, color={0,0,127}));
  connect(indoorHR.y, heatPump1.h_rel_indoor) annotation (Line(points={{-122.9,-10},{-134.25,-10}}, color={0,0,127}));
  connect(heatCapacitor.port, prescribedHeatFlow2.port)
    annotation (Line(points={{-54,-4},{-46,-5}}, color={191,0,0}));
  connect(heatCapacitor.port, thermalConductor.port_a)
    annotation (Line(points={{-54,-4},{-74,-4},{-74,8}}, color={191,0,0}));
  connect(thermalConductor.port_b, cas1aAvecFlux3.T_int) annotation (Line(
        points={{-74,28},{-74,34},{-14,34},{-14,49.6},{-34,49.6}}, color={191,0,
          0}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-220,
            -100},{200,100}}), graphics={
        Line(
          points={{40,100},{40,-100}},
          color={0,127,0},
          thickness=0.5),
        Line(
          points={{-100,100},{-100,-100}},
          color={0,127,0},
          thickness=0.5),
        Text(
          extent={{-200,-40},{-120,-100}},
          textColor={0,127,0},
          textString="Air/air heat pump"),
        Text(
          extent={{-80,-40},{20,-100}},
          textColor={0,127,0},
          textString="Water/water heat pump
with a water loop 
provided heating floor"),
        Text(
          extent={{90,-40},{200,-100}},
          textColor={0,127,0},
          textString="Air/water heat pump
without water loop
respecting RT2012 setpoint
for Heating+Cooling+DHW")}),
    experiment(
      StopTime=31536000,
      Interval=30,
      Tolerance=1e-05),
    experimentSetupOutput(events=false),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Assembly to highlight the different modes of configurations of the HPgeneric model</p>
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
<p>2022-12 H. BLervaque (<a href='mailto:hbe@modeliconseil.com'>hbe@modeliconseil.com</a>) : First implementation</p>
</html>"),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})));
end MozartHPgenericIn3config;
