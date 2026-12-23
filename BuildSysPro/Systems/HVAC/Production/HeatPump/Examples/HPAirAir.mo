within BuildSysPro.Systems.HVAC.Production.HeatPump.Examples;
model HPAirAir "Example of an air-to-air reversible heat pump"
  VariableSpeed.HPAirAir
              hP_AA(
    AAHPChoice=
        BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_midPerfAAHP(),
    customHP=true,
    COP_correction_heating=0.5,
    COP_correction_cooling=0.5,
    nbRoom=7,
    internalPowerRate={1/8,2/8,1/8,1/8,1/8,1/8,1/8},
    externalOnOff=false,
    heater=true,
    cooler=true,
    FixedIntHumidity=true)
    annotation (Placement(transformation(extent={{-42,-40},{26,12}})));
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
           HeatingRoom(table=[0,273.15 + 19; 9,273.15 + 19; 12,273.15 + 7; 14,
        273.15 + 7; 16,273.15 + 19],
      time_loop=24)
    annotation (Placement(transformation(extent={{84,-14},{64,6}})));
  Components.Planning
           HeatingSalon(table=[0,273.15 + 17; 6,273.15 + 22; 9,273.15 + 7; 16,
        273.15 + 22; 21,273.15 + 17],
                                time_loop=24)
    annotation (Placement(transformation(extent={{84,12},{64,32}})));

  BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=3, pth=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H1a.txt"))
    annotation (Placement(transformation(extent={{-100,60},{-80,80}})));
  Modelica.Blocks.Math.UnitConversions.To_kWh to_kWh
    annotation (Placement(transformation(extent={{4,-54},{14,-44}})));
  Components.Planning
           HeatingSalon1(table=[0,273.15 + 30; 12,273.15 + 15; 14,273.15 + 30],
      time_loop=24)
    annotation (Placement(transformation(extent={{86,-60},{66,-40}})));
  Components.Planning CoolingRoom(table=[0,273.15 + 30], time_loop=24)
    annotation (Placement(transformation(extent={{86,-88},{66,-68}})));
equation
  connect(meteofile.T_dry, T_ext.port) annotation (Line(points={{-81,73},{-64,
          73},{-64,44},{-62,44}},                                                                     color={191,0,0}));
  connect(T_ext.T, hP_AA.T_ext) annotation (Line(points={{-53.6,44},{-46,44},{
          -46,0.625},{-40.1111,0.625}}, color={0,0,127}));
  connect(meteofile.T_dry, cas1aAvecFlux3.T_ext) annotation (Line(points={{-81,73},
          {-34,73},{-34,79},{-26.4,79}},                                                                              color={191,0,0}));
  connect(meteofile.G, cas1aAvecFlux3.G) annotation (Line(points={{-81,68},{-62,
          68},{-62,94.5455},{-28.8,94.5455}},                                                             color={0,0,127}));
  connect(hP_AA.Q_int[1], cas1aAvecFlux3.T_int_entrance) annotation (Line(
        points={{24.1111,-22.8214},{30,-22.8214},{30,-18},{88,-18},{88,54},{2.4,
          54},{2.4,74.8545}}, color={191,0,0}));
  connect(hP_AA.Q_int[2], cas1aAvecFlux3.T_int_living) annotation (Line(points=
          {{24.1111,-22.5893},{32,-22.5893},{32,-8},{60,-8},{60,52},{-5.28,52},
          {-5.28,75.5455}}, color={191,0,0}));
  connect(hP_AA.Q_int[3], cas1aAvecFlux3.T_int_kitchen) annotation (Line(points
        ={{24.1111,-22.3571},{28,-22.3571},{28,-28},{94,-28},{94,102},{2.88,102},
          {2.88,80.7273}}, color={191,0,0}));
  connect(hP_AA.Q_int[4], cas1aAvecFlux3.T_int_room1) annotation (Line(points={
          {24.1111,-22.125},{28,-22.125},{28,-32},{98,-32},{98,86},{26,86},{26,
          83.4909},{9.12,83.4909}}, color={191,0,0}));
  connect(hP_AA.Q_int[5], cas1aAvecFlux3.T_int_room2) annotation (Line(points={
          {24.1111,-21.8929},{28,-21.8929},{28,-30},{96,-30},{96,83.4909},{
          16.32,83.4909}}, color={191,0,0}));
  connect(hP_AA.Q_int[6], cas1aAvecFlux3.T_int_room3) annotation (Line(points={
          {24.1111,-21.6607},{30,-21.6607},{30,-24},{92,-24},{92,74.5091},{
          16.32,74.5091}}, color={191,0,0}));
  connect(hP_AA.Q_int[7], cas1aAvecFlux3.T_int_bathroom) annotation (Line(
        points={{24.1111,-21.4286},{90,-21.4286},{90,56},{8.64,56},{8.64,
          73.1273}}, color={191,0,0}));
  connect(HeatingSalon.setpoint, hP_AA.T_set_heating[1]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-6.57143},{24.1111,-6.57143}}, color={0,
          0,127}));
  connect(HeatingSalon.setpoint, hP_AA.T_set_heating[2]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-6.33929},{24.1111,-6.33929}}, color={0,
          0,127}));
  connect(HeatingSalon.setpoint, hP_AA.T_set_heating[3]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-6.10714},{24.1111,-6.10714}}, color={0,
          0,127}));
  connect(HeatingRoom.setpoint, hP_AA.T_set_heating[4]) annotation (Line(points
        ={{65,-4.2},{30,-4.2},{30,-5.875},{24.1111,-5.875}}, color={0,0,127}));
  connect(HeatingRoom.setpoint, hP_AA.T_set_heating[5]) annotation (Line(points
        ={{65,-4.2},{30,-4.2},{30,-5.64286},{24.1111,-5.64286}}, color={0,0,127}));
  connect(HeatingRoom.setpoint, hP_AA.T_set_heating[6]) annotation (Line(points
        ={{65,-4.2},{30,-4.2},{30,-5.41071},{24.1111,-5.41071}}, color={0,0,127}));
  connect(HeatingSalon.setpoint, hP_AA.T_set_heating[7]) annotation (Line(
        points={{65,21.8},{58,21.8},{58,-5.17857},{24.1111,-5.17857}}, color={0,
          0,127}));
  connect(hP_AA.E_elec, to_kWh.u) annotation (Line(points={{-2.33333,-38.375},{
          -2.33333,-42},{3,-42},{3,-49}}, color={0,0,127}));
  connect(HeatingSalon1.setpoint, hP_AA.T_set_cooling[2]) annotation (Line(
        points={{67,-50.2},{44,-50.2},{44,-12.8393},{24.1111,-12.8393}}, color=
          {0,0,127}));
  connect(CoolingRoom.setpoint, hP_AA.T_set_cooling[1]) annotation (Line(points
        ={{67,-78.2},{44,-78.2},{44,-13.0714},{24.1111,-13.0714}}, color={0,0,
          127}));
  connect(CoolingRoom.setpoint, hP_AA.T_set_cooling[3]) annotation (Line(points
        ={{67,-78.2},{44,-78.2},{44,-12.6071},{24.1111,-12.6071}}, color={0,0,
          127}));
  connect(CoolingRoom.setpoint, hP_AA.T_set_cooling[4]) annotation (Line(points
        ={{67,-78.2},{44,-78.2},{44,-12.375},{24.1111,-12.375}}, color={0,0,127}));
  connect(CoolingRoom.setpoint, hP_AA.T_set_cooling[5]) annotation (Line(points
        ={{67,-78.2},{44,-78.2},{44,-12.1429},{24.1111,-12.1429}}, color={0,0,
          127}));
  connect(CoolingRoom.setpoint, hP_AA.T_set_cooling[6]) annotation (Line(points
        ={{67,-78.2},{44,-78.2},{44,-11.9107},{24.1111,-11.9107}}, color={0,0,
          127}));
  connect(CoolingRoom.setpoint, hP_AA.T_set_cooling[7]) annotation (Line(points
        ={{67,-78.2},{44,-78.2},{44,-11.6786},{24.1111,-11.6786}}, color={0,0,
          127}));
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
<p><i><b>Example of an air-to-air reversible heat pump in a multi-zone building</b></i></p>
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
end HPAirAir;
