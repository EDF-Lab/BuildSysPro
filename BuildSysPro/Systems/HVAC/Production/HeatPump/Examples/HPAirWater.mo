within BuildSysPro.Systems.HVAC.Production.HeatPump.Examples;
model HPAirWater "Example of an air-to-water reversible heat pump with domestic hot water"
  VariableSpeed.HPAirWater
              hP_AW_multi(
    AWHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP(),
    customHP=false,
    nbRoom=7,
    internalPowerRate={1/8,2/8,1/8,1/8,1/8,1/8,1/8},
    externalOnOff=false,
    dhw=true,
    heater=true,
    cooler=false,
    FixedIntHumidity=true,
    hotWaterAuthorizedPeriods=false)
    annotation (Placement(transformation(extent={{-14,-42},{54,10}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_ext annotation (Placement(transformation(
        origin={-58,44},
        extent={{4,4},{-4,-4}},
        rotation=180)));
  BuildingStock.IndividualHousing.Mozart.MozartMultizone       cas1aAvecFlux3(
      redeclare
      BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.Mozart2012_STD
      paraMaisonRT, Tp=291.15)
    annotation (Placement(transformation(extent={{-24,60},{24,98}})));
  Components.Planning
           HeatingRoom(table=[0,273.15 + 19; 9,273.15 + 19; 16,273.15 + 19],
      time_loop=24)
    annotation (Placement(transformation(extent={{84,-14},{64,6}})));
  Components.Planning
           HeatingSalon(table=[0,273.15 + 17; 6,273.15 + 19; 9,273.15 + 15; 16,273.15
         + 19; 21,273.15 + 17], time_loop=24)
    annotation (Placement(transformation(extent={{84,12},{64,32}})));

  BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=3, pth=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H1a.txt"))
    annotation (Placement(transformation(extent={{-100,60},{-80,80}})));
  Modelica.Blocks.Math.UnitConversions.To_kWh to_kWh
    annotation (Placement(transformation(extent={{18,-56},{28,-46}})));
  BoundaryConditions.Scenarios.DrawOffScenario.DrawOff
    drawOffScenario(fileName=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/Profil_M.csv"))
    annotation (Placement(transformation(extent={{-58,-70},{-44,-54}})));
  Modelica.Blocks.Sources.RealExpression coldWaterTemperature1(y=
        stratifiedWaterTank.T_tank[stratifiedWaterTank.nCells])
    annotation (Placement(transformation(extent={{-90,-82},{-70,-64}})));
  Modelica.Blocks.Sources.RealExpression coldWaterTemperature(y=10 + 273.15)
    annotation (Placement(transformation(extent={{-92,-64},{-72,-44}})));
  Modelica.Blocks.Sources.BooleanExpression booleanExpression1(y=false)
    annotation (Placement(transformation(extent={{-22,-30},{-38,-14}})));
  DHW.HeatPump.Components.StratifiedWaterTank                stratifiedWaterTank(
    initialTemperature=35 + 273.15,
    UA=1.8,
    iHX_top=8,
    iHX_bottom=1,
    i_sensor=5)
    annotation (Placement(transformation(extent={{-50,-32},{-74,8}})));
  Modelica.Blocks.Math.Gain gain(k=-1)
    annotation (Placement(transformation(extent={{-8,-68},{-14,-62}})));
equation
  connect(meteofile.T_dry, T_ext.port) annotation (Line(points={{-81,73},{-64,
          73},{-64,44},{-62,44}},                                                                     color={191,0,0}));
  connect(T_ext.T, hP_AW_multi.T_ext) annotation (Line(points={{-53.6,44},{-18,
          44},{-18,-1.375},{-12.1111,-1.375}},
                               color={0,0,127}));
  connect(meteofile.T_dry, cas1aAvecFlux3.T_ext) annotation (Line(points={{-81,73},
          {-34,73},{-34,79},{-26.4,79}},                                                                              color={191,0,0}));
  connect(meteofile.G, cas1aAvecFlux3.G) annotation (Line(points={{-81,68},{-62,
          68},{-62,94.5455},{-28.8,94.5455}},                                                             color={0,0,127}));
  connect(hP_AW_multi.Q_int[1], cas1aAvecFlux3.T_int_entrance) annotation (Line(
        points={{52.1111,-24.8214},{88,-24.8214},{88,-20},{90,-20},{90,56},{2.4,
          56},{2.4,74.8545}},
        color={191,0,0}));
  connect(hP_AW_multi.Q_int[2], cas1aAvecFlux3.T_int_living) annotation (Line(
        points={{52.1111,-24.5893},{56,-24.5893},{56,-30},{58,-30},{58,-24},{90,
          -24},{90,56},{-5.28,56},{-5.28,75.5455}},
        color={191,0,0}));
  connect(hP_AW_multi.Q_int[3], cas1aAvecFlux3.T_int_kitchen) annotation (Line(
        points={{52.1111,-25.551},{56,-25.551},{56,-30},{96,-30},{96,104},{2.88,
          104},{2.88,80.7273}},
        color={191,0,0}));
  connect(hP_AW_multi.Q_int[4], cas1aAvecFlux3.T_int_room1) annotation (Line(
        points={{52.1111,-25.2857},{94,-25.2857},{94,102},{9.12,102},{9.12,
          83.4909}},
        color={191,0,0}));
  connect(hP_AW_multi.Q_int[5], cas1aAvecFlux3.T_int_room2) annotation (Line(
        points={{52.1111,-25.0204},{56,-25.0204},{56,-28},{92,-28},{92,83.4909},
          {16.32,83.4909}},
        color={191,0,0}));
  connect(hP_AW_multi.Q_int[6], cas1aAvecFlux3.T_int_room3) annotation (Line(
        points={{52.1111,-24.7551},{90,-24.7551},{90,74.5091},{16.32,74.5091}},
        color={191,0,0}));
  connect(hP_AW_multi.Q_int[7], cas1aAvecFlux3.T_int_bathroom) annotation (Line(
        points={{52.1111,-24.4898},{58,-24.4898},{58,-18},{88,-18},{88,56},{
          8.64,56},{8.64,73.1273}},
        color={191,0,0}));
  connect(HeatingSalon.setpoint, hP_AW_multi.T_set_heating[1]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-7.5102},{52.1111,-7.5102}}, color={0,0,
          127}));
  connect(HeatingSalon.setpoint, hP_AW_multi.T_set_heating[2]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-7.2449},{52.1111,-7.2449}}, color={0,0,
          127}));
  connect(HeatingSalon.setpoint, hP_AW_multi.T_set_heating[3]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-6.97959},{52.1111,-6.97959}},
                                                                     color={0,0,
          127}));
  connect(HeatingRoom.setpoint, hP_AW_multi.T_set_heating[4]) annotation (Line(
        points={{65,-4.2},{60,-6.71429},{52.1111,-6.71429}},         color={0,0,
          127}));
  connect(HeatingRoom.setpoint, hP_AW_multi.T_set_heating[5]) annotation (Line(
        points={{65,-4.2},{60,-6.44898},{52.1111,-6.44898}},       color={0,0,127}));
  connect(HeatingRoom.setpoint, hP_AW_multi.T_set_heating[6]) annotation (Line(
        points={{65,-4.2},{60,-7.41071},{52.1111,-7.41071}},         color={0,0,
          127}));
  connect(HeatingSalon.setpoint, hP_AW_multi.T_set_heating[7]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-7.17857},{52.1111,-7.17857}},
                                                                     color={0,0,
          127}));
  connect(hP_AW_multi.E_elec, to_kWh.u) annotation (Line(points={{10.1778,
          -37.125},{10.1778,-51},{17,-51}}, color={0,0,127}));
  connect(stratifiedWaterTank.T_in,coldWaterTemperature. y) annotation (Line(
        points={{-68.6667,-35.3333},{-68,-35.3333},{-68,-54},{-71,-54}},
        color={0,0,127}));
  connect(drawOffScenario.drawoff_flow_rate,stratifiedWaterTank. m_flow)
    annotation (Line(points={{-44,-62},{-40,-62},{-40,-44},{-55.3333,-44},{
          -55.3333,-35.3333}},          color={0,0,127}));
  connect(coldWaterTemperature.y,drawOffScenario. T_cold) annotation (Line(
        points={{-71,-54},{-64,-54},{-64,-57.2},{-58,-57.2}},       color={0,
          0,127}));
  connect(coldWaterTemperature1.y,drawOffScenario. T_hot)
    annotation (Line(points={{-69,-73},{-65.13,-73},{-65.13,-66.8},{-58,-66.8}},    color={0,0,127}));
  connect(stratifiedWaterTank.T_sensor, hP_AW_multi.T_DHW) annotation (Line(
        points={{-75.3333,-10.3333},{-84,-10.3333},{-84,22},{37,22},{37,5.125}},
        color={0,0,127}));
  connect(booleanExpression1.y, stratifiedWaterTank.onOffAuxiliary)
    annotation (Line(points={{-38.8,-22},{-47.3333,-22}}, color={255,0,255}));
  connect(gain.y, stratifiedWaterTank.heatInput) annotation (Line(points={{
          -14.3,-65},{-14.3,-8.66667},{-47.3333,-8.66667}}, color={0,0,127}));
  connect(gain.u, hP_AW_multi.Q_DHW) annotation (Line(points={{-7.4,-65},{
          52.1111,-65},{52.1111,-27.375}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(lineColor = {75,138,73},
                fillColor={255,255,255},
                fillPattern = FillPattern.Solid,
                extent={{-100,-100},{100,100}}),
        Polygon(lineColor = {0,0,255},
                fillColor = {75,138,73},
                pattern = LinePattern.None,
                fillPattern = FillPattern.Solid,
                points={{-36,60},{64,0},{-36,-60},{-36,60}})}),  Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(
      StopTime=86400,
      Interval=1800,
      Tolerance=0.001,
      __Dymola_Algorithm="Dassl"),
    __Dymola_experimentSetupOutput(events=false),
    Documentation(info="<html>
<p><i><b>Example of an air-to-water reversible heat pump system with domestic hot water</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model by simulation - Cl&eacute;ment FLINOIS 10/2026</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Cl&eacute;ment FLINOIS, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>",
        revisions="<html>
<p>Cl&eacute;ment FLINOIS 10/2026 : Model creation</p>
</html>"));
end HPAirWater;
