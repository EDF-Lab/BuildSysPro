within BuildSysPro.Systems.HVAC.Production.Boiler.Examples;
model MozartBoilerHourlyNoDistrib
extends Modelica.Icons.Example;
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-198,102},{-158,142}})));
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
      e={0.2,0.15,0.01},
      m={4,3,1},
      mat={BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlaf(
      n=2,
      e={0.25,0.01},
      m={5,1},
      mat={BuildSysPro.Utilities.Data.Solids.InsulationMaterialAndJoists(),
          BuildSysPro.Utilities.Data.Solids.PlasterBoard()}),
    CaracPlanch(
      n=3,
      e={0.16,0.2,0.01},
      m={4,4,1},
      mat={BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.FloorTile()}))
    annotation (Placement(transformation(extent={{-118,94},{-16,162}})));
  Emission.Radiator.HotWaterRadiatorRegul          RadiateurHorsReseau(Pnom=
        2000, DebitNom=0.04)
    annotation (Placement(transformation(extent={{28,-116},{-78,-26}})));
  BuildSysPro.Systems.HVAC.Production.Boiler.BoilerHourlyNoDistribution
    ChaudiereSansReseau(Pchaudnom100=4000)
    annotation (Placement(transformation(extent={{152,-74},{66,2}})));
  Modelica.Blocks.Continuous.LimPID PID(
    Ni=0.1,
    initType=Modelica.Blocks.Types.Init.SteadyState,
    controllerType=Modelica.Blocks.Types.SimpleController.P,
    k=1,
    Ti=1000,
    yMax=1,
    yMin=0) annotation (Placement(transformation(extent={{130,132},{150,152}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor
    temperatureSensor
    annotation (Placement(transformation(extent={{62,108},{80,126}})));
  Modelica.Blocks.Tables.CombiTable1Ds Table1(
    tableOnFile=true,
    columns={2},
    tableName="data2",
    fileName=
        Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ConsigneChauffageRT2012.txt"))
    "Table 1 (N rows and 2 columns with column 1: Time in hours, column 2 = 1:N)"
    annotation (Placement(transformation(extent={{94,132},{114,152}})));
  Modelica.Blocks.Sources.RealExpression Temps_s(y=time) "Time in hours"
    annotation (Placement(transformation(extent={{62,132},{82,152}})));
  Modelica.Blocks.Sources.BooleanTable booleanTable(startValue=true, table(
        each displayUnit="d") = {10368000,23328000})
    annotation (Placement(transformation(extent={{60,20},{80,40}})));
  Modelica.Blocks.Sources.RealExpression DebitEntreeEau(y=0)
    annotation (Placement(transformation(extent={{110,-102},{68,-78}})));
equation
  ChaudiereSansReseau.QaFournir=RadiateurHorsReseau.Ptot;

  connect(meteofile.T_dry, cas1aAvecFlux1.T_ext) annotation (Line(
      points={{-160,128},{-146,128},{-146,158.6},{-94.2,158.6}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, cas1aAvecFlux1.G) annotation (Line(
      points={{-160,118},{-162.5,118},{-162.5,145},{-94.2,145}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(temperatureSensor.port, cas1aAvecFlux1.T_int) annotation (Line(
      points={{62,117},{48,117},{48,110.32},{-39.8,110.32}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(temperatureSensor.T,PID. u_m) annotation (Line(
      points={{80,117},{140,117},{140,130}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Temps_s.y,Table1. u) annotation (Line(
      points={{83,142},{92,142}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Table1.y[1],PID. u_s) annotation (Line(
      points={{115,142},{128,142}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(booleanTable.y, ChaudiereSansReseau.OnOff)
                                           annotation (Line(
      points={{81,30},{110,30},{110,-9.4},{109,-9.4}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(cas1aAvecFlux1.T_int, RadiateurHorsReseau.Rad) annotation (Line(
      points={{-39.8,110.32},{-39.8,18.88},{-9.1,18.88},{-9.1,-39.5}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(cas1aAvecFlux1.T_int, RadiateurHorsReseau.Conv) annotation (Line(
      points={{-39.8,110.32},{-39.8,18.88},{-40.9,18.88},{-40.9,-39.5}},
      color={191,0,0},
      smooth=Smooth.None));

  connect(RadiateurHorsReseau.Regulation, PID.y) annotation (Line(
      points={{17.4,-39.5},{17.4,80},{160,80},{160,142},{151,142}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ChaudiereSansReseau.Tcons, RadiateurHorsReseau.WaterIn[1])
    annotation (Line(
      points={{65.14,-51.2},{44.57,-51.2},{44.57,-55.25},{22.7,-55.25}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(DebitEntreeEau.y, RadiateurHorsReseau.WaterIn[2]) annotation (Line(
      points={{65.9,-90},{56,-90},{56,-88},{46,-88},{46,-50.75},{22.7,-50.75}},
      color={0,0,127},
      smooth=Smooth.None));

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-200,
            -200},{200,200}}),      graphics),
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
end MozartBoilerHourlyNoDistrib;
