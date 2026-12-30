within BuildSysPro.Systems.HVAC.Production.Boiler.Examples;
model MozartBoilerHourlyDistrib
extends Modelica.Icons.Example;
  Modelica.Units.NonSI.Time_day day=time/24/3600;
  Modelica.Units.SI.Energy CONSO;

  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-200,140},{-160,180}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor
    temperatureSensor
    annotation (Placement(transformation(extent={{42,150},{60,168}})));
  Emission.Radiator.HotWaterRadiatorRegulDistrib
                                     radiateurSurReseau(Pnom=2000, DebitNom=
        0.04) annotation (Placement(transformation(extent={{36,16},{-64,116}})));
  BuildSysPro.Systems.Distribution.PumpElecCons pompe
    annotation (Placement(transformation(extent={{158,8},{118,48}})));
  BuildSysPro.Systems.Distribution.DistributionPipe conduitesDeDistribution
    annotation (Placement(transformation(extent={{96,10},{56,50}})));
  BuildSysPro.Systems.Distribution.DistributionPipe conduitesDeDistribution1(L=
        20) annotation (Placement(transformation(extent={{-80,14},{-120,54}})));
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
    Tair=293.15,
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
    annotation (Placement(transformation(extent={{-108,140},{-18,200}})));
  BuildSysPro.Systems.HVAC.Production.Boiler.BoilerHourlyDistribution
    chaudiereSurReseau(Pchaudnom100=4000)
    annotation (Placement(transformation(extent={{-60,-96},{60,4}})));
  Modelica.Blocks.Sources.BooleanTable booleanTable(startValue=true, table(
        each displayUnit="d") = {10368000,23328000})
    annotation (Placement(transformation(extent={{-140,-80},{-120,-60}})));
  Modelica.Blocks.Math.MultiSum PuissanceTotale(nu=2)
    annotation (Placement(transformation(extent={{160,-58},{180,-38}})));
  Modelica.Blocks.Tables.CombiTable1Ds Table1(
    tableOnFile=true,
    columns={2},
    tableName="data2",
    fileName=
        Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ConsigneChauffageRT2012.txt"))
    "Table 1 (N rows and 2 columns with column 1: Time in hours, column 2 = 1:N)"
    annotation (Placement(transformation(extent={{74,174},{94,194}})));
  Modelica.Blocks.Sources.RealExpression Temps_s(y=time) "Time in hours"
    annotation (Placement(transformation(extent={{42,174},{62,194}})));
  Modelica.Blocks.Continuous.LimPID PID(
    Ni=0.1,
    initType=Modelica.Blocks.Types.Init.SteadyState,
    controllerType=Modelica.Blocks.Types.SimpleController.P,
    k=1,
    Ti=1000,
    yMax=1,
    yMin=0) annotation (Placement(transformation(extent={{110,174},{130,194}})));
equation
  der(CONSO)=PuissanceTotale.y;

  connect(temperatureSensor.port, cas1aAvecFlux1.T_int) annotation (Line(
      points={{42,159},{28,159},{28,154.4},{-39,154.4}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(conduitesDeDistribution.WaterIn, pompe.WaterOut) annotation (Line(
      points={{94,28},{108,28},{108,30},{120,30}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, cas1aAvecFlux1.T_ext) annotation (Line(
      points={{-162,166},{-148,166},{-148,197},{-87,197}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, cas1aAvecFlux1.G) annotation (Line(
      points={{-162,156},{-164.5,156},{-164.5,185},{-87,185}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(cas1aAvecFlux1.T_int, conduitesDeDistribution1.T_int) annotation (
      Line(
      points={{-39,154.4},{-39,44.8},{-100,44.8},{-100,48}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(cas1aAvecFlux1.T_int, conduitesDeDistribution.T_int) annotation (Line(
      points={{-39,154.4},{-39,45.8},{76,45.8},{76,44}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(cas1aAvecFlux1.T_int, radiateurSurReseau.Conv) annotation (Line(
      points={{-39,154.4},{-39,103.8},{-36,103.8},{-36,101}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(cas1aAvecFlux1.T_int, radiateurSurReseau.Rad) annotation (Line(
      points={{-39,154.4},{-39,124.8},{-6,124.8},{-6,101}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(chaudiereSurReseau.WaterOut, pompe.WaterIn) annotation (Line(
      points={{61.2,-61},{165.6,-61},{165.6,30},{156,30}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(conduitesDeDistribution1.WaterOut, chaudiereSurReseau.WaterIn)
    annotation (Line(
      points={{-118,32},{-142,32},{-142,-61},{-61.2,-61}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(booleanTable.y, chaudiereSurReseau.OnOff) annotation (Line(
      points={{-119,-70},{-90,-70},{-90,-10},{1.2,-10}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(pompe.Pelec, PuissanceTotale.u[1]) annotation (Line(
      points={{138,10},{138,-44.5},{160,-44.5}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(chaudiereSurReseau.Pconsommee, PuissanceTotale.u[2]) annotation (Line(
      points={{60.6,-32.5},{97.6,-32.5},{97.6,-51.5},{160,-51.5}},
      color={0,0,255},
      smooth=Smooth.None,
      pattern=LinePattern.Dot));
  connect(Temps_s.y,Table1. u) annotation (Line(
      points={{63,184},{72,184}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Table1.y[1], PID.u_s) annotation (Line(
      points={{95,184},{101.5,184},{101.5,184},{108,184}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(temperatureSensor.T, PID.u_m) annotation (Line(
      points={{60,159},{120,159},{120,172}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(radiateurSurReseau.WaterIn, conduitesDeDistribution.WaterOut)
    annotation (Line(
      points={{31,31},{46,31},{46,28},{58,28}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(radiateurSurReseau.WaterOut, conduitesDeDistribution1.WaterIn)
    annotation (Line(
      points={{-65,31},{-73.5,31},{-73.5,32},{-82,32}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(PID.y, radiateurSurReseau.Regulation) annotation (Line(
      points={{131,184},{138,184},{138,91},{31,91}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-200,
            -200},{200,200}}),      graphics),
    experiment(StopTime=3.1536e+007, Interval=1200),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
    <p><u><b>Bibliography</b></u></p>
    <p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-01955-FR_Modelisation_OSMOSYS_assemblages_residentiel.pdf\">Filfli, S. (2011). <i>Modélisation sous OSMOSYS des assemblages de solutions techniques pour le secteur résidentiel</i>, H-E14-2011-01955-FR, EDF R&D.</a></p>
    <p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D (boiler).</a></p>
    <p><u><b>Validations</b></u></p>
    <p>Model validated - Hubert Blervaque, Sila Filfli 07/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hubert BLERVAQUE, Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benoît Charrier 05/2015 : Deletion of T &amp; m_flow connectors.</p>
</html>"));
end MozartBoilerHourlyDistrib;
