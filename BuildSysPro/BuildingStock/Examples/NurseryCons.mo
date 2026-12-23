within BuildSysPro.BuildingStock.Examples;
model NurseryCons "Energy consumption of a nursery"
  extends Modelica.Icons.Example;

  Real ConsoCH=creche.ConsoChauffage.It if creche.UseScenario;
  Real ConsoEcl=creche.ConsoEclairage.It if creche.UseScenario;
  Real ConsoVentil=creche.ConsoVentil.It if creche.UseScenario;
  Real ConsoInfo=creche.ConsoInformatique.It if creche.UseScenario;

  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-102,84},{-80,108}})));

  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor Tint
    annotation (Placement(transformation(
        origin={86,36},
        extent={{10,-10},{-10,10}},
        rotation=180)));
  Modelica.Blocks.Math.UnitConversions.To_degC Tcons_ch
    annotation (Placement(transformation(extent={{-20,6},{-4,22}})));
  Modelica.Blocks.Math.UnitConversions.To_degC Tcons_fr
    annotation (Placement(transformation(extent={{-20,28},{-4,44}})));
  BoundaryConditions.Scenarios.TertiaryBuildingScenPlayer
                                                     lecteurScenario_Bureaux_para(
    hourly_TconsFR_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_TconsFR.txt"),
    hourly_TconsCH_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_TconsCH.txt"),
    hourly_Eclairage_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Eclairage.txt"),
    hourly_Occupation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Occupation.txt"),
    hourly_Informatique_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Informatique.txt"),
    hourly_Ventilation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Ventilation.txt"),
    daily_Consigne_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Consigne.txt"),
    daily_Eclairage_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Eclairage.txt"),
    daily_Occupation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Occupation.txt"),
    daily_Informatique_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Informatique.txt"),
    daily_Ventilation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Ventilation.txt"))
    annotation (Placement(transformation(extent={{-78,48},{-58,66}})));

  TertiaryBuildings.Nursery.Nursery
                             creche(
    UseScenario=true, redeclare
      Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataNURSERY.RT2005
      paraCreche)
    annotation (Placement(transformation(extent={{14,56},{76,96}})));
equation

  connect(lecteurScenario_Bureaux_para.ScenTconsigneFR, Tcons_fr.u)
    annotation (Line(
      points={{-59,65},{-40,65},{-40,36},{-21.6,36}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecteurScenario_Bureaux_para.ScenTconsigneCH, Tcons_ch.u)
    annotation (Line(
      points={{-59,62.6},{-42,62.6},{-42,14},{-21.6,14}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.G, creche.fluxSol) annotation (Line(
      points={{-81.1,93.6},{-31.55,93.6},{-31.55,88.9412},{26.648,88.9412}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_sky,creche.T_sky)  annotation (Line(
      points={{-81.1,106.8},{37.56,106.8},{37.56,90.3529}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(meteofile.T_dry, creche.T_ext) annotation (Line(
      points={{-81.1,99.6},{9.45,99.6},{9.45,57.8824},{36.568,57.8824}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(lecteurScenario_Bureaux_para.ScenEclairage, creche.ScenApportTHEcl)
    annotation (Line(
      points={{-59,58},{-16,58},{-16,76.7059},{31.112,76.7059}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecteurScenario_Bureaux_para.ScenOccupation, creche.ScenApportTHocc)
    annotation (Line(
      points={{-59,55.2},{-11.5,55.2},{-11.5,71.2941},{31.112,71.2941}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecteurScenario_Bureaux_para.ScenInformatique, creche.ScenApportTHInfo)
    annotation (Line(
      points={{-59,52.4},{-7.5,52.4},{-7.5,66.3529},{31.112,66.3529}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecteurScenario_Bureaux_para.ScenVentilation, creche.ScenVentilation)
    annotation (Line(
      points={{-59,49.8},{-3.5,49.8},{-3.5,61.4118},{31.112,61.4118}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(creche.T_int, Tint.port) annotation (Line(
      points={{44.504,61.8824},{44.504,36},{76,36}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(lecteurScenario_Bureaux_para.ScenTconsigneCH, creche.ScenTconsigneCH)
    annotation (Line(points={{-59,62.6},{-20,62.6},{-20,81.8824},{31.112,81.8824}},
        color={0,0,127}));
  annotation (experiment(
      StopTime=3.1536e+007,
      Interval=3600,
      Tolerance=0.0001,
      __Dymola_Algorithm="Cvode"),
      __Dymola_experimentSetupOutput(events=false),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,0},
            {100,140}})),
             Documentation(info="<html>
<p>Model to calculate the consumptions (heatting/cooling) of a nursery.</p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Scenarios are to be selected apart from the tertiary building model chosen. Heatpump rated power, maximum number of occupants, maximum air change rate, and internal gains from lighting and specific electricity are stored in <a href=\"BuildSysPro.BuildingStock.Utilities.Records.ScenarioData.TertiaryBuildings\"><code>ScenarioData</code></a> records.<p>
<p><u><b>Bibliography</b></u></p>
<p>Tertiary buildings from Papter.</p>
<p><u><b>Instructions for use</b></u></p>
<p>Choose the tertiary building model to study (office building, commercial building, seniors residence, nursery) and the associated scenario in the building parameters.</p>
<p>Connect to a <a href=\"BuildSysPro.BoundaryConditions.Weather.Meteofile\"><code>MeteoFile</code></a> model and select a meteo file.</p>
<p>Connect to a <a href=\"BuildSysPro.BoundaryConditions.Scenarios.TertiaryBuildingScenPlayer\"><code>TertiaryBuildingScenPlayer</code></a> model and select the scenarios to use.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Florian Pichard 07/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Florian PICHARD, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>

</html>"),
  __OpenModelica_simulationFlags(s = "cvode"));
end NurseryCons;
