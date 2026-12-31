within BuildSysPro.Systems.HVAC.Emission.Examples;
model MozartRFBoilerTank
extends Modelica.Icons.Example;
  Modelica.Units.NonSI.Time_day day=time/24/3600;
  Modelica.Units.NonSI.Time_hour hour=time/3600;
  Modelica.Units.SI.Energy CONSO;

  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-200,100},{-160,140}})));
  BuildSysPro.Building.Zones.HeatTransfer.ZoneCrawlSpaceGlazed Int(
    Vair=252.15,
    hextv=25,
    hintv=7.7,
    Splaf=100.86,
    hplaf=10,
    hintplaf=10,
    Splanch=100.86,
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
    PlancherActif=2,
    hplanch=12,
    hintplanch=12,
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
    annotation (Placement(transformation(extent={{-20,0},{100,80}})));

  Modelica.Thermal.HeatTransfer.Components.ThermalConductor thermalConductor(
      G=20) annotation (Placement(transformation(extent={{34,100},{54,120}})));
  BuildSysPro.BoundaryConditions.Scenarios.ScenarioRT scenarioRT(
    TconsChaud=20,
    Nadeq=2,
    unite1=90,
    caloEclairage=1.4,
    caloUsageSpe=5.7,
    UtilApportThOcc=false,
    UtilApportThUsageSpe=false,
    UtilApportThEclairage=false)
    annotation (Placement(transformation(extent={{-200,40},{-160,80}})));
public
  Modelica.Blocks.Sources.BooleanTable booleanTable(startValue=true, table(
        each displayUnit="d") = {12096000,23673600})
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-174,-116})));
  Production.Boiler.Boiler boi(
    TInt(displayUnit="K"),
    Pnom(displayUnit="W") = 1000/0.3,
    PInt=1000,
    Veau=0.02)
    annotation (Placement(transformation(extent={{-124,-126},{-84,-86}})));
  Modelica.Blocks.Continuous.LimPID RegPC(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    yMin=0,
    Td=0,
    yMax=1,
    k=1/15,
    Ti(displayUnit="s") = 30)
    annotation (Placement(transformation(extent={{-50,-46},{-38,-34}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor annotation (Placement(transformation(extent={{-22,-88},{-34,
            -76}})));
  Distribution.ThreeWayValveTemperature vanne3VTemperature(m_flow=0.03)
    annotation (Placement(transformation(extent={{-6,-154},{44,-114}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temperatureSensor1
    annotation (Placement(transformation(extent={{-174,-72},{-166,-64}})));
  Modelica.Blocks.Continuous.LimPID PID2(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    Td=1,
    yMin=0,
    yMax=100,
    k=100/10,
    Ti(displayUnit="s") = 300)
    annotation (Placement(transformation(extent={{6,6},{-6,-6}},
        rotation=180,
        origin={-114,-66})));
  Modelica.Blocks.Tables.CombiTable1Dv LoiDEau(table=[253,318; 273,318; 283,308;
        293,308])
    annotation (Placement(transformation(extent={{-148,-76},{-132,-60}})));
  BuildSysPro.Systems.Distribution.StorageTankFloatingSection
    ballonSectionFlottante
    annotation (Placement(transformation(extent={{-62,-156},{-32,-120}})));
  Modelica.Blocks.Math.MultiSum Pep(nu=2, k={1,2.58})
    "Primary energy power (elec=2.58)"
    annotation (Placement(transformation(extent={{180,-20},{200,0}})));
equation

  der(CONSO)=Pep.y;

  connect(Int.T_ext, thermalConductor.port_a) annotation (Line(
      points={{8,76},{8,110},{34,110}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(thermalConductor.port_b, Int.T_int) annotation (Line(
      points={{54,110},{72,110},{72,19.2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Int.T_ext, meteofile.T_dry) annotation (Line(
      points={{8,76},{-34,76},{-34,126},{-162,126}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, Int.G) annotation (Line(
      points={{-162,116},{-42,116},{-42,60},{8,60}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(booleanTable.y,boi. SaisonChauffe) annotation (Line(
      points={{-163,-116},{-152,-116},{-152,-82},{-118,-82},{-118,-88}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(scenarioRT.TconsigneChaud,RegPC. u_s)
                                               annotation (Line(
      points={{-161.333,60},{-132,60},{-132,-40},{-51.2,-40}},
      color={0,0,127},
      pattern=LinePattern.Dash,
      smooth=Smooth.None));
  connect(temperatureSensor.T,RegPC. u_m)
                                         annotation (Line(
      points={{-34,-82},{-44,-82},{-44,-47.2}},
      color={0,0,127},
      pattern=LinePattern.Dash,
      smooth=Smooth.None));
  connect(RegPC.y,vanne3VTemperature. x) annotation (Line(
      points={{-37.4,-40},{19,-40},{19,-114.5}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(temperatureSensor1.T,LoiDEau. u[1]) annotation (Line(
      points={{-166,-68},{-149.6,-68}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(LoiDEau.y[1],PID2. u_s) annotation (Line(
      points={{-131.2,-68},{-126,-68},{-126,-66},{-121.2,-66}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(PID2.y,boi. PLR) annotation (Line(
      points={{-107.4,-66},{-104,-66},{-104,-88}},
      color={0,0,127},
      pattern=LinePattern.Dash,
      smooth=Smooth.None));
  connect(Int.T_ext, temperatureSensor1.port) annotation (Line(
      points={{8,76},{8,20},{-192,20},{-192,-68},{-174,-68}},
      color={191,0,0},
      pattern=LinePattern.Dash,
      smooth=Smooth.None));
  connect(Int.T_int, temperatureSensor.port) annotation (Line(
      points={{72,19.2},{72,-82},{-22,-82}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(boi.T_int, Int.T_int) annotation (Line(
      points={{-92,-90},{-12,-90},{-12,-82},{72,-82},{72,19.2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(boi.Pgaz, Pep.u[1]) annotation (Line(
      points={{-83.6,-100.8},{130,-100.8},{130,-6.5},{180,-6.5}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(boi.Pelec, Pep.u[2]) annotation (Line(
      points={{-83.6,-107.2},{132,-107.2},{132,-13.5},{180,-13.5}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(ballonSectionFlottante.PrimaireFroid, boi.WaterIn) annotation (Line(
      points={{-60.5,-147},{-136,-147},{-136,-114},{-124,-114}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(boi.WaterOut, ballonSectionFlottante.PrimaireChaud) annotation (Line(
      points={{-83.6,-114},{-76,-114},{-76,-129},{-60.5,-129}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ballonSectionFlottante.SecondaireChaud[1], PID2.u_m) annotation (Line(
      points={{-33.5,-129.9},{-28,-129.9},{-28,-96},{-66,-96},{-66,-78},{-114,-78},
          {-114,-73.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ballonSectionFlottante.SecondaireChaud, vanne3VTemperature.Port1)
    annotation (Line(
      points={{-33.5,-129},{-19.75,-129},{-19.75,-129},{-3.5,-129}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ballonSectionFlottante.SecondaireFroid, vanne3VTemperature.Port4)
    annotation (Line(
      points={{-33.5,-147},{-17.75,-147},{-17.75,-146.5},{-3.5,-146.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Int.WaterIn, vanne3VTemperature.Port2) annotation (Line(
      points={{0,0},{-16,0},{-16,-20},{62,-20},{62,-129},{41.5,-129}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(vanne3VTemperature.Port3, Int.WaterOut) annotation (Line(
      points={{41.5,-146.5},{108,-146.5},{108,0},{88,0}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-200,-180},{200,
            180}}),      graphics),
    experiment(
      StopTime=31000000,
      Interval=600,
      __Dymola_Algorithm="Cvode"),
    __Dymola_experimentSetupOutput,
    Documentation(revisions="<html>
<p>Benoît Charrier 05/2015 : Deletion of T &amp; m_flow connectors.</p>
</html>", info="<html>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end MozartRFBoilerTank;
