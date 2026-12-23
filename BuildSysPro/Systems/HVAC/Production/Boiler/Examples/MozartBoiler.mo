within BuildSysPro.Systems.HVAC.Production.Boiler.Examples;
model MozartBoiler
extends Modelica.Icons.Example;
  Modelica.Units.NonSI.Time_day day=time/24/3600;
  Modelica.Units.NonSI.Time_hour hour=time/3600;

  Modelica.Units.SI.Energy CONSOelec(start=0)
    "Electrical energy consumed by the system";
  Modelica.Units.SI.Energy CONSOgaz(start=0)
    "Fossil energy consumed by the system";
  Modelica.Units.SI.Energy CONSO "Primary energy consumed by the system";

//  Modelica.SIunits.Energy ChaleurFournie
//    "Actually supplied thermal energy";

public
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-202,28},{-162,68}})));

  BuildSysPro.Building.Zones.HeatTransfer.ZoneCrawlSpaceGlazed Int(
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
    annotation (Placement(transformation(extent={{-120,0},{0,80}})));

  Modelica.Blocks.Continuous.LimPID PID(
    yMin=0,
    yMax=1,
    k=0.5,
    controllerType=Modelica.Blocks.Types.SimpleController.PID,
    Ti(displayUnit="min") = 300,
    Td(displayUnit="min") = 60)
    annotation (Placement(transformation(extent={{-12,-34},{0,-46}})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor
    annotation (Placement(transformation(extent={{-4,-4},{4,4}},
        rotation=0,
        origin={-16,-24})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temperatureSensor1
    annotation (Placement(transformation(extent={{-58,116},{-50,124}})));
  BuildSysPro.BoundaryConditions.Scenarios.ScenarioRT scenarioRT annotation (
      Placement(transformation(
        extent={{19,-20},{-19,20}},
        rotation=180,
        origin={-171,-30})));
  Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true)
    annotation (Placement(transformation(extent={{6,44},{26,64}})));
  Boiler ChCond(
    V_flow(displayUnit="m3/s"),
    Pnom=1000/0.3,
    PInt=1000,
    TimeCirculateur=60)
    annotation (Placement(transformation(extent={{20,-10},{80,50}})));
  Modelica.Blocks.Continuous.LimPID PID1(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    Td=1,
    yMin=0,
    Ti(displayUnit="s") = 60,
    yMax=100,
    k=1.02/3.6*4200*8*0.3/1000)
    annotation (Placement(transformation(extent={{-10,10},{10,-10}},
        rotation=270,
        origin={50,98})));
  BuildSysPro.Systems.Distribution.StorageTankFloatingSection Decouplage(Vtot(
        displayUnit="l"))
    annotation (Placement(transformation(extent={{94,-28},{140,20}})));
  Emission.Radiator.HotWaterRadiatorRegulDistrib
                                     radiateurResHydro(
    N=20,
    Pnom=2000,
    DeltaTnom=20,
    DebitNom=2000/4200/15)
    annotation (Placement(transformation(extent={{38,-118},{-22,-58}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor thermalConductor(
      G=20) annotation (Placement(transformation(extent={{-58,88},{-46,100}})));
  Modelica.Blocks.Tables.CombiTable1Dv LoiDEau(table=[253,318; 273,318; 283,308;
        293,308])
    annotation (Placement(transformation(extent={{16,112},{32,128}})));
  Distribution.WaterCirculator circulateurEau(m_flow=0.032)
    annotation (Placement(transformation(extent={{100,-150},{120,-130}})));
equation

  der(CONSOgaz)=ChCond.Pgaz;
  der(CONSOelec)=ChCond.Pelec;
  CONSO=CONSOgaz+CONSOelec*2.58;

  //der(ChaleurFournie)=Pfour.y;

  connect(meteofile.T_dry, Int.T_ext) annotation (Line(
      points={{-164,54},{-141.4,54},{-141.4,76},{-92,76}},
      color={255,0,0},
      smooth=Smooth.None,
      pattern=LinePattern.DashDot));
  connect(meteofile.G, Int.G) annotation (Line(
      points={{-164,44},{-130,44},{-130,60},{-92,60}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.DashDot));
  connect(meteofile.T_dry, temperatureSensor1.port) annotation (Line(
      points={{-164,54},{-142,54},{-142,120},{-58,120}},
      color={255,0,0},
      smooth=Smooth.None,
      pattern=LinePattern.DashDot));
  connect(temperatureSensor.T, PID.u_m) annotation (Line(
      points={{-12,-24},{-6,-24},{-6,-32.8}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(scenarioRT.TconsigneChaud, PID.u_s) annotation (Line(
      points={{-153.267,-30},{-84,-30},{-84,-40},{-13.2,-40}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.DashDot));
  connect(booleanExpression.y, ChCond.SaisonChauffe) annotation (Line(
      points={{27,54},{28,54},{28,47},{29,47}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(Int.T_int, temperatureSensor.port) annotation (Line(
      points={{-28,19.2},{-28,-24},{-20,-24}},
      color={191,0,0},
      smooth=Smooth.None));

  connect(PID1.y, ChCond.PLR) annotation (Line(
      points={{50,87},{50,47}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(PID.y, radiateurResHydro.Regulation) annotation (Line(
      points={{0.6,-40},{35,-40},{35,-73}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(Int.T_int, radiateurResHydro.Conv) annotation (Line(
      points={{-28,19.2},{-28,-67},{-5.2,-67}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(radiateurResHydro.Rad, Int.T_int) annotation (Line(
      points={{12.8,-67},{12.8,-66.5},{-28,-66.5},{-28,19.2}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(Int.T_ext, thermalConductor.port_a) annotation (Line(
      points={{-92,76},{-92,94},{-58,94}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(thermalConductor.port_b, Int.T_int) annotation (Line(
      points={{-46,94},{-28,94},{-28,19.2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(ChCond.T_int, Int.T_int) annotation (Line(
      points={{68,44},{68,72},{-28,72},{-28,19.2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(temperatureSensor1.T, LoiDEau.u[1]) annotation (Line(
      points={{-50,120},{14.4,120}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.DashDot));
  connect(LoiDEau.y[1], PID1.u_s) annotation (Line(
      points={{32.8,120},{50,120},{50,110}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(Decouplage.PrimaireFroid, ChCond.WaterIn) annotation (Line(
      points={{96.3,-16},{8,-16},{8,8},{20,8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ChCond.WaterOut, Decouplage.PrimaireChaud) annotation (Line(
      points={{80.6,8},{96.3,8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Decouplage.SecondaireChaud, radiateurResHydro.WaterIn) annotation (
      Line(
      points={{137.7,8},{192,8},{192,-109},{35,-109}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Decouplage.SecondaireChaud[1], PID1.u_m) annotation (Line(
      points={{137.7,6.8},{148,6.8},{148,98},{62,98}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(radiateurResHydro.WaterOut, circulateurEau.WaterIn) annotation (Line(
      points={{-22.6,-109},{-40,-109},{-40,-140},{101,-140}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(circulateurEau.WaterOut, Decouplage.SecondaireFroid) annotation (Line(
      points={{119,-140},{160,-140},{160,-16},{137.7,-16}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-200,
            -200},{200,200}}),      graphics),
    experiment(
      StopTime=3.1536e+007,
      Interval=60,
      __Dymola_Algorithm="Cvode"),
    __Dymola_experimentSetupOutput(events=false),
    Documentation(info="<html>
<p><u><b>Description</b></u></p>
<p>This is an example of a dynamic boiler assembly with a building (single-family house) equipped with a water radiator.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>",
      revisions="<html>
<p>Benoît Charrier 05/2015 : Deletion of T &amp; m_flow connectors and addition of the missing water circulator.</p>
</html>"));
end MozartBoiler;
