within BuildSysPro.Systems.DHW.Examples;
model MozartSolarWaterHeater
extends Modelica.Icons.Example;
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-188,128},{-146,170}})));
  Solar.SolarWaterHeater                   cESIHeatPort
    annotation (Placement(transformation(extent={{-52,-54},{76,52}})));
  BoundaryConditions.Scenarios.ScenarioDHW Debit1(
    tableName1="data1",
    tableName2="data2",
    fileName2=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ECS_M324_2.prn"),
    fileName1=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ECS_M324_1.prn"),
    ChoixScenario=2,
    ConsoAn=36200) "Debit en L/h"
    annotation (Placement(transformation(extent={{-110,-38},{-90,-18}})));

  BoundaryConditions.Scenarios.StepFunctionMatPeriodic
    fctEscalierMatPeriodique1(
    periode=86400,
    table1=[0,0; 21600,1; 79200,2],
    table2=[0,1; 1,0; 2,1])
    annotation (Placement(transformation(extent={{-54,70},{-34,90}})));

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
    Tair=293.15,
    CaracPlanch(
      n=3,
      e={0.16,0.2,0.01},
      m={4,4,1},
      mat={BuildSysPro.Utilities.Data.Solids.ExpandedPolystyrene30(),
          BuildSysPro.Utilities.Data.Solids.Concrete(),
          BuildSysPro.Utilities.Data.Solids.FloorTile()}))
    annotation (Placement(transformation(extent={{-104,110},{16,190}})));
  Modelica.Blocks.Sources.RealExpression Treseau1(y=20) "Ambient temperature"
    annotation (Placement(transformation(extent={{8,-15},{-8,15}},
        rotation=180,
        origin={29,78})));
  BaseClasses.HeatTransfer.Sources.PrescribedTemperature prescribedTamb
    annotation (Placement(transformation(extent={{98,68},{118,88}}, rotation=0)));
  Modelica.Thermal.HeatTransfer.Celsius.ToKelvin toKelvinTamb
    annotation (Placement(transformation(extent={{56,68},{76,88}})));
  Modelica.Blocks.Sources.RealExpression Temps(y=time) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-84,76})));

equation
  connect(meteofile.T_dry, cESIHeatPort.T_ext) annotation (Line(
      points={{-148.1,155.3},{-120,155.3},{-120,38.22},{-31.52,38.22}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, cESIHeatPort.G) annotation (Line(
      points={{-148.1,144.8},{-148.1,23.5},{-31.52,23.5},{-31.52,25.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, cas1aAvecFlux1.T_ext) annotation (Line(
      points={{-148.1,155.3},{-114,155.3},{-114,186},{-76,186}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, cas1aAvecFlux1.G) annotation (Line(
      points={{-148.1,144.8},{-130.5,144.8},{-130.5,170},{-76,170}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(toKelvinTamb.Kelvin, prescribedTamb.T) annotation (Line(
      points={{77,78},{98,78}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Treseau1.y, toKelvinTamb.Celsius) annotation (Line(
      points={{37.8,78},{54,78}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Temps.y, fctEscalierMatPeriodique1.u) annotation (Line(
      points={{-73,76},{-64.5,76},{-64.5,80},{-56,80}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(cESIHeatPort.OnOff, fctEscalierMatPeriodique1.y[1]) annotation (Line(
      points={{5.6,46.7},{5.8,46.7},{5.8,80},{-33,80}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Debit1.Debit, cESIHeatPort.debit) annotation (Line(
      points={{-89.6,-28},{-56,-28},{-56,58},{24.8,58},{24.8,46.7}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(cESIHeatPort.T_int, prescribedTamb.port) annotation (Line(points={{
          54.24,46.7},{54.24,60},{128,60},{128,78},{118,78}}, color={191,0,0}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-200,
            -200},{200,200}})),
    experiment(StopTime=3.1536e+007, Interval=3600),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p>Assembly of a typical Mozart house with solar DHW system + auxiliary electric heater.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-01955-FR_Modelisation_OSMOSYS_assemblages_residentiel.pdf\">Filfli, S. (2011). <i>Modélisation sous OSMOSYS des assemblages de solutions techniques pour le secteur résidentiel</i>, H-E14-2011-01955-FR, EDF R&D.</a></p>
<p><u><b>Validations</b></u></p>
<p>Model validated - Hubert Blervaque, Sila Filfli, Hassan Bouia 07/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hubert BLERVAQUE, Sila FILFLI, Hassan BOUIA, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Hubert Blervaque - 06/2012: update of connections following the change of Tamb output to TLocalStockage of the DHW tank</p>
<p>Aurélie Kaemmerlen 04/2013: update of the periodic scenario using the Utilitaires.Scenario.FctEscalierMatPeriodique model introduced in the last update</p>
<p>Amy Lindsay 04/2014: update of the DHW flow rate scenario with what exists in the library (scenarioECS)</p>
</html>"));
end MozartSolarWaterHeater;
