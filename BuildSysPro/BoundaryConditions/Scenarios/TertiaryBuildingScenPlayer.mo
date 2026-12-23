within BuildSysPro.BoundaryConditions.Scenarios;
model TertiaryBuildingScenPlayer

   parameter String hourly_TconsFR_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_TconsFR.txt")
    "Path to the scenario file for setpoint temperature in cooling mode"
  annotation(Dialog(tab="Hourly scenarios",group="Setpoints",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the scen_TconsFR scenario file")));

   parameter String hourly_TconsCH_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_TconsCH.txt")
    "Path to the scenario file for setpoint temperature in heating mode"
  annotation(Dialog(tab="Hourly scenarios",group="Setpoints",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the scen_TconsCH scenario file")));

  parameter String hourly_Eclairage_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Eclairage.txt")
    "Path to the lighting scenario file"
  annotation(Dialog(tab="Hourly scenarios",group="Lighting",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the scen_Eclairage scenario file")));

    parameter String hourly_Occupation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Occupation.txt")
    "Path to the occupancy rate scenario file"
  annotation(Dialog(tab="Hourly scenarios",group="Occupancy",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the scen_Occupation scenario file")));

    parameter String hourly_Informatique_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Informatique.txt")
    "Path to the IT/computers scenario file"
  annotation(Dialog(tab="Hourly scenarios",group="IT",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the scen_Informatique scenario file")));

    parameter String hourly_Ventilation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/hourly_Ventilation.txt")
    "Path to the ventilation scenario file"
  annotation(Dialog(tab="Hourly scenarios",group="Ventilation",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the scen_Ventilation scenario file")));

     parameter String daily_Consigne_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Consigne.txt")
    "Path to the annual distribution of setpoint temperature scenarios"
  annotation(Dialog(tab="Annual scenario distribution",group="Setpoints",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the Scenario_Consigne scenario file")));

    parameter String daily_Eclairage_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Eclairage.txt")
    "Path to the annual distribution of lighting scenarios"
  annotation(Dialog(tab="Annual scenario distribution",group="Lighting",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the Scenario_Eclairage scenario file")));

     parameter String daily_Occupation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Occupation.txt")
    "Path to the annual distribution of occupancy rate scenarios"
  annotation(Dialog(tab="Annual scenario distribution",group="Occupancy",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the Scenario_Occupation scenario file")));

    parameter String daily_Informatique_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Informatique.txt")
    "Path to the annual distribution of IT/computers scenarios"
  annotation(Dialog(tab="Annual scenario distribution",group="IT",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the Scenario_Informatique scenario file")));

     parameter String daily_Ventilation_path=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/TertiaryBuildings/Nursery/daily_Ventilation.txt")
    "Path to the annual distribution of ventilation scenarios"
  annotation(Dialog(tab="Annual scenario distribution",group="Ventilation",__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                           caption="Opening of the Scenario_Ventilation scenario file")));

  Modelica.Blocks.Tables.CombiTable1Ds Scenario_Occupation(
    tableOnFile=true,
    tableName="data",
    columns={2},
    fileName=
        daily_Occupation_path)
    annotation (Placement(transformation(extent={{-40,-24},{-20,-4}})));
  Modelica.Blocks.Sources.RealExpression Jour(y=1 + integer(time/86400))
    annotation (Placement(transformation(extent={{-94,-10},{-58,10}})));
  Modelica.Blocks.Sources.RealExpression Heure(y=integer(mod(time/3600, 24)))
    annotation (Placement(transformation(extent={{-94,66},{-58,84}})));
  Modelica.Blocks.Tables.CombiTable2Ds Eclairage(
    tableOnFile=true,
    tableName="data",
    fileName=hourly_Eclairage_path)
    annotation (Placement(transformation(extent={{24,16},{44,36}})));
  Modelica.Blocks.Interfaces.RealOutput ScenEclairage
    annotation (Placement(transformation(extent={{80,10},{100,30}}),
        iconTransformation(extent={{80,10},{100,30}})));
  Modelica.Blocks.Tables.CombiTable2Ds Occupation(
    tableOnFile=true,
    tableName="data",
    fileName=hourly_Occupation_path)
    annotation (Placement(transformation(extent={{22,-18},{42,2}})));
  Modelica.Blocks.Tables.CombiTable2Ds Informatique(
    tableOnFile=true,
    tableName="data",
    fileName=hourly_Informatique_path)
    annotation (Placement(transformation(extent={{16,-62},{36,-42}})));
  Modelica.Blocks.Interfaces.RealOutput ScenOccupation
    annotation (Placement(transformation(extent={{76,-18},{96,2}}),
        iconTransformation(extent={{80,-18},{100,2}})));
  Modelica.Blocks.Interfaces.RealOutput ScenInformatique
    annotation (Placement(transformation(extent={{80,-46},{100,-26}}),
        iconTransformation(extent={{80,-46},{100,-26}})));
  Modelica.Blocks.Tables.CombiTable2Ds TconsigneCH(
    tableOnFile=true,
    tableName="data",
    fileName=hourly_TconsCH_path)
    annotation (Placement(transformation(extent={{20,62},{40,82}})));
  Modelica.Blocks.Interfaces.RealOutput ScenTconsigneCH
    annotation (Placement(transformation(extent={{80,62},{100,82}}),
        iconTransformation(extent={{80,56},{100,76}})));
  Modelica.Blocks.Tables.CombiTable2Ds TconsigneFR(
    tableOnFile=true,
    tableName="data",
    fileName=hourly_TconsFR_path)
    annotation (Placement(transformation(extent={{20,96},{40,116}})));
  Modelica.Blocks.Tables.CombiTable1Ds Scenario_Consigne(
    tableOnFile=true,
    tableName="data",
    columns={2},
    fileName=daily_Consigne_path)
    annotation (Placement(transformation(extent={{-40,46},{-20,66}})));
  Modelica.Blocks.Interfaces.RealOutput ScenTconsigneFR
    annotation (Placement(transformation(extent={{80,94},{100,114}}),
        iconTransformation(extent={{80,80},{100,100}})));
  Modelica.Blocks.Tables.CombiTable1Ds Scenario_Informatique(
    tableOnFile=true,
    tableName="data",
    columns={2},
    fileName=
        daily_Informatique_path)
    annotation (Placement(transformation(extent={{-40,-68},{-20,-48}})));
  Modelica.Blocks.Tables.CombiTable1Ds Scenario_Eclairage(
    tableOnFile=true,
    tableName="data",
    columns={2},
    fileName=
        daily_Eclairage_path)
    annotation (Placement(transformation(extent={{-38,10},{-18,30}})));
  Modelica.Blocks.Tables.CombiTable2Ds Ventil(
    tableOnFile=true,
    tableName="data",
    fileName=hourly_Ventilation_path)
    annotation (Placement(transformation(extent={{16,-96},{36,-76}})));
  Modelica.Blocks.Tables.CombiTable1Ds Scenario_Ventilation(
    tableOnFile=true,
    tableName="data",
    columns={2},
    fileName=daily_Ventilation_path)
    annotation (Placement(transformation(extent={{-42,-94},{-22,-74}})));
  Modelica.Blocks.Interfaces.RealOutput ScenVentilation annotation (
      Placement(transformation(extent={{80,-92},{100,-72}}),
        iconTransformation(extent={{80,-72},{100,-52}})));
equation
  connect(Jour.y, Scenario_Occupation.u) annotation (Line(
      points={{-56.2,0},{-52,0},{-52,-14},{-42,-14}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y, Eclairage.u1) annotation (Line(
      points={{-56.2,75},{0,75},{0,32},{22,32}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Eclairage.y, ScenEclairage) annotation (Line(
      points={{45,26},{68,26},{68,20},{90,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y,Informatique. u1) annotation (Line(
      points={{-56.2,75},{0,75},{0,-46},{14,-46}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Scenario_Occupation.y[1], Occupation.u2) annotation (Line(
      points={{-19,-14},{20,-14}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y, Occupation.u1) annotation (Line(
      points={{-56.2,75},{0,75},{0,-2},{20,-2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Occupation.y, ScenOccupation) annotation (Line(
      points={{43,-8},{86,-8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Informatique.y, ScenInformatique) annotation (Line(
      points={{37,-52},{64,-52},{64,-36},{90,-36}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y, TconsigneCH.u1)
                                 annotation (Line(
      points={{-56.2,75},{2,75},{2,78},{18,78}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(TconsigneCH.y, ScenTconsigneCH)
                                      annotation (Line(
      points={{41,72},{90,72}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Scenario_Consigne.u, Jour.y) annotation (Line(
      points={{-42,56},{-50,56},{-50,0},{-56.2,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y, TconsigneFR.u1) annotation (Line(
      points={{-56.2,75},{-56.2,112},{18,112}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(TconsigneFR.u2, Scenario_Consigne.y[1]) annotation (Line(
      points={{18,100},{0,100},{0,56},{-19,56}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(TconsigneFR.y, ScenTconsigneFR) annotation (Line(
      points={{41,106},{66,106},{66,104},{90,104}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Jour.y, Scenario_Eclairage.u) annotation (Line(
      points={{-56.2,0},{-50,0},{-50,20},{-40,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Scenario_Eclairage.y[1], Eclairage.u2) annotation (Line(
      points={{-17,20},{22,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Scenario_Informatique.y[1],Informatique. u2) annotation (Line(
      points={{-19,-58},{14,-58}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Jour.y, Scenario_Informatique.u) annotation (Line(
      points={{-56.2,0},{-52,0},{-52,-58},{-42,-58}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Scenario_Consigne.y[1], TconsigneCH.u2) annotation (Line(
      points={{-19,56},{0,56},{0,66},{18,66}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Scenario_Ventilation.y[1], Ventil.u2) annotation (Line(
      points={{-21,-84},{-4,-84},{-4,-92},{14,-92}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y, Ventil.u1) annotation (Line(
      points={{-56.2,75},{0,75},{0,-80},{14,-80}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Jour.y, Scenario_Ventilation.u) annotation (Line(
      points={{-56.2,0},{-52,0},{-52,-84},{-44,-84}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Ventil.y, ScenVentilation) annotation (Line(
      points={{37,-86},{64,-86},{64,-82},{90,-82}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-80},
            {100,100}}),graphics),
    experiment(
      StopTime=3.1524e+007,
      Interval=3600,
      __Dymola_Algorithm="Esdirk23a"),
    __Dymola_experimentSetupOutput,
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-80},{
            100,100}}), graphics={Rectangle(extent={{-100,100},{100,-80}},
            lineColor={0,0,0}), Text(
          extent={{-60,32},{52,-6}},
          lineColor={0,0,0},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="Scenario
player for
typical tertiary
buildings")}),
    Documentation(info="<html>
<h4>Scenario player usable for typical tertiary buildings.
</h4>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This player works with the following building types:</p>
<ul>
<li><a href=\"modelica://BuildSysPro.BuildingStock.TertiaryBuildings.Nursery.Nursery\"><code>Nursery</code></a></li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>To build a new study from one of the typical tertiary buildings listed above, connect this scenario player to the building, taking care to modify the paths of the read files to retrieve the files corresponding to the building type used.</p>
<p>By default, the player is configured to retrieve the scenario files of the <a href=\"modelica://BuildSysPro.BuildingStock.TertiaryBuildings.Nursery.Nursery\"><code>Nursery</code></a> building type.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Florian Pichard 07/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Florian PICHARD, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
end TertiaryBuildingScenPlayer;
