within BuildSysPro.BuildingStock.Examples;
model MozartAeraulicMEV

  extends Modelica.Icons.Example;

  replaceable record AirTypeRec = BuildSysPro.Media.Pure_Air
    constrainedby BuildSysPro.Media.GenericAirType
    "Air type, chosen once for the whole assembly"
    annotation (choicesAllMatching=true, Dialog(group="Media"));
  parameter Boolean use_C_flow_interaction=false
  "Set to true with polluted air to enable air/wall interaction for traces, set to false with Pure Air"
  annotation(Evaluate=true, Dialog(group="Media"));

  // ---------- Choice of the ventilation system passed to the house
  parameter Integer ventilationSystem(
    max=3,
    min=1)=1
    "Ventilation system: 1 = Auto, 2 = Hygro A, 3 = Hygro B"
    annotation (Evaluate=false, Dialog(group="Ventilation system"),
      choices(choice=1 "Auto", choice=2 "Hygro A", choice=3 "Hygro B"));

  BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV
    mozartMultizoneVMC(
    ventilationSystem=ventilationSystem,
    GLOEXT=false,
    CLOintPlancher=true,
    use_traces_source_file=true,
    use_Vapor_source=true,
    redeclare AirTypeRec AirType,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.Mozart2020
      paraMaisonRT,
    useReduction=true,
    useReduction1=true,
    voilage1=0.95,
    use_C_flow_interaction=use_C_flow_interaction,
    Qb_hygroInlet=10)
    annotation (Placement(transformation(extent={{-20,-48},{62,32}})));
  BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{-124,0},{-104,20}})));

  BaseClasses.HeatAndMassTransfer.Components.ReadExternalConcentration
    ExternalConcentration(redeclare AirTypeRec AirType)
    "in mass fractions [kg/kg]"
    annotation (Placement(transformation(extent={{162,-74},{142,-54}})));
  Modelica.Blocks.Sources.RealExpression ouvert(y=0)
    "Window opening: 0 = closed, 1 = open"
    annotation (Placement(transformation(extent={{10,-92},{-10,-68}})));
  BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components.internalSourcesMozart
    internalSourcesMozart(redeclare AirTypeRec AirType, file=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/IAQ/measurements/polluants_internes3.txt"))
    annotation (Placement(transformation(extent={{114,-112},{94,-92}})));

  // ---------- Boost signals (0 = normal operation, 1 = boost)
  // Kitchen: cooking from 12:00 to 12:30 and from 19:00 to 19:30
  Modelica.Blocks.Sources.Pulse kitchen_12h(
    width=2.083,
    period=86400,
    startTime=43200) "Kitchen boost from 12:00 to 12:30"
    annotation (Placement(transformation(extent={{236,92},{216,112}})));
  Modelica.Blocks.Sources.Pulse kitchen_19h(
    width=2.083,
    period=86400,
    startTime=68400) "Kitchen boost from 19:00 to 19:30"
    annotation (Placement(transformation(extent={{238,54},{218,74}})));
  Modelica.Blocks.Math.Add boostKitchen
    annotation (Placement(transformation(extent={{192,74},{172,94}})));
  // Bathroom: no boost
  Modelica.Blocks.Sources.Constant boostBathroom(k=0) "No boost in the bathroom"
    annotation (Placement(transformation(extent={{192,30},{172,50}})));
  // WC: timed boost from 7:00 to 7:30 and from 18:00 to 18:30
  Modelica.Blocks.Sources.Pulse WC_7h(
    width=2.083,
    period=86400,
    startTime=25200) "WC boost from 7:00 to 7:30"
    annotation (Placement(transformation(extent={{236,0},{216,20}})));
  Modelica.Blocks.Sources.Pulse WC_18h(
    width=2.083,
    period=86400,
    startTime=64800) "WC boost from 18:00 to 18:30"
    annotation (Placement(transformation(extent={{236,-36},{216,-16}})));
  Modelica.Blocks.Math.Add boostWC
    annotation (Placement(transformation(extent={{192,-18},{172,2}})));

equation

  connect(meteofileIAQ.T_dry, mozartMultizoneVMC.T_ext) annotation (Line(
        points={{-105,13},{-32,13},{-32,1.84615},{-22.2778,1.84615}}, color={191,
          0,0}));
  connect(meteofileIAQ.G, mozartMultizoneVMC.G) annotation (Line(points={{-105,8},
          {-36,8},{-36,29.5385},{-24.5556,29.5385}},    color={0,0,127}));
  connect(meteofileIAQ.X, mozartMultizoneVMC.X_ext) annotation (Line(points={{-122,1},
          {-122,58},{70,58},{70,-14},{62,-14},{62,-12.9231},{58.8111,-12.9231}},
        color={0,0,127}));
  connect(ExternalConcentration.ExternalConcentrations, mozartMultizoneVMC.C_ext)
    annotation (Line(points={{141,-64},{66,-64},{66,-19.6923},{58.8111,-19.6923}},
      color={0,0,127}));

  // Windows
  connect(ouvert.y, mozartMultizoneVMC.FenetreSejourOuest) annotation (Line(
        points={{-11,-80},{-36,-80},{-36,5.84615},{2.55,5.84615}}, color={0,0,127}));
  connect(meteofileIAQ.V, mozartMultizoneVMC.V) annotation (Line(points={{-105,
          5},{-40,5},{-40,14.1538},{-24.5556,14.1538}}, color={0,0,127}));
  connect(ouvert.y, mozartMultizoneVMC.FenetreSejourSud) annotation (Line(
        points={{-11,-80},{-36,-80},{-36,1.53846},{2.55,1.53846}}, color={0,0,127}));
  connect(ouvert.y, mozartMultizoneVMC.FenetreCuisineNord) annotation (Line(
        points={{-11,-80},{-36,-80},{-36,6},{-34,6},{-34,16},{-38,16},{-38,44},{
          14.85,44},{14.85,16.9231}}, color={0,0,127}));
  connect(ouvert.y, mozartMultizoneVMC.FenetreR1Nord) annotation (Line(points={
          {-11,-80},{-36,-80},{-36,6},{-34,6},{-34,16},{-38,16},{-38,44},{12,44},
          {12,38},{25.3278,38},{25.3278,16.3077}}, color={0,0,127}));
  connect(ouvert.y, mozartMultizoneVMC.FenetreR2Est) annotation (Line(points={{
          -11,-80},{-36,-80},{-36,6},{-34,6},{-34,16},{-38,16},{-38,44},{12,44},
          {12,38},{39.45,38},{39.45,20.6154}}, color={0,0,127}));
  connect(ouvert.y, mozartMultizoneVMC.FenetreR3Est) annotation (Line(points={{
          -11,-80},{-36,-80},{-36,6},{-34,6},{-34,16},{-38,16},{-38,44},{12,44},
          {12,38},{66,38},{66,-18.7692},{38.9944,-18.7692}}, color={0,0,127}));
  connect(ouvert.y, mozartMultizoneVMC.FenetreR3Sud) annotation (Line(points={{
          -11,-80},{-36,-80},{-36,-56},{38.5389,-56},{38.5389,-29.8462}}, color
        ={0,0,127}));

  // Internal production
  connect(internalSourcesMozart.GasProduction, mozartMultizoneVMC.internal_prod_gas)
    annotation (Line(points={{93,-97},{86,-97},{86,-31.3846},{59.7222,-31.3846}},
        color={0,0,127}));
  connect(internalSourcesMozart.ParticleProduction, mozartMultizoneVMC.internal_prod_part)
    annotation (Line(points={{93,-102},{82,-102},{82,-38.1538},{59.7222,-38.1538}},
        color={0,0,127}));
  connect(internalSourcesMozart.VaporProduction, mozartMultizoneVMC.internal_prod_vap)
    annotation (Line(points={{93,-107},{78,-107},{78,-44.9231},{59.7222,-44.9231}},
      color={0,0,127}));

  // Boost signals
  connect(kitchen_12h.y, boostKitchen.u1) annotation (Line(points={{215,102},{202,
          102},{202,90},{194,90}}, color={0,0,127}));
  connect(kitchen_19h.y, boostKitchen.u2) annotation (Line(points={{217,64},{204,
          64},{204,78},{194,78}}, color={0,0,127}));
  connect(boostKitchen.y, mozartMultizoneVMC.boost[1]) annotation (Line(points={
          {171,84},{68,84},{68,12.5128},{57.9,12.5128}}, color={0,0,127}));
  connect(boostBathroom.y, mozartMultizoneVMC.boost[2]) annotation (Line(points
        ={{171,40},{72,40},{72,13.5385},{57.9,13.5385}}, color={0,0,127}));
  connect(WC_7h.y, boostWC.u1) annotation (Line(points={{215,10},{202,10},{202,-2},
          {194,-2}}, color={0,0,127}));
  connect(WC_18h.y, boostWC.u2) annotation (Line(points={{215,-26},{202,-26},{202,
          -14},{194,-14}}, color={0,0,127}));
  connect(boostWC.y, mozartMultizoneVMC.boost[3]) annotation (Line(points={{171,
          -8},{68,-8},{68,14.5641},{57.9,14.5641}}, color={0,0,127}));
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Example of the Mozart multizone house with a single-flow mechanical ventilation (<a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>), over one day.</p>
<ul>
<li>House: record <code>Mozart2020</code>, weather file H2b (<a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ\">MeteofileIAQ</a>).</li>
<li>Outdoor pollutant concentrations: <code>ExternalConcentration</code> (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ReadExternalConcentration\">ReadExternalConcentration</a>, default file).</li>
<li>Internal production of water vapour, gases and particles in each zone: <code>internalSourcesMozart</code> (<a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components.internalSourcesMozart\">internalSourcesMozart</a>), file <code>polluants_internes3.txt</code>.</li>
<li>All the windows are closed (<code>ouvert.y = 0</code>).</li>
<li>Boosts: kitchen from 12:00 to 12:30 and from 19:00 to 19:30; WC from 7:00 to 7:30 and from 18:00 to 18:30; no boost in the bathroom.</li>
<li>No heating: the zone temperatures change freely.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<p>The main choices are parameters of this example: right-click on an empty area of the diagram and choose <i>Parameters</i> (or edit them in the text view).</p>
<li><code>ventilationSystem</code>: 1 = Auto, 2 = Hygro A, 3 = Hygro B. It is passed to the house, which passes it to all the inlets and outlets.</li>
<li>Hygro B: the minimum flow of the hygro inlets is set to <code>Qb_hygroInlet</code> = 10 m&sup3;/h, instead of 5 m&sup3;/h (default, usual value of real products). The house has no envelope leaks, so all the extracted air must enter through the 5 inlets: with 5 m&sup3;/h, they let in about 25 m&sup3;/h at 20 Pa for about 45 m&sup3;/h extracted, the house goes down to about -65 Pa and the simulation fails.</li>
<li><code>AirTypeRec</code>: air profile, chosen once for the whole example. <code>Pure_Air</code> by default (humidity only). To follow pollutants, select another profile. A change of profile needs a new translation.</li>
<li><code>use_C_flow_interaction</code>: true to compute the exchanges of pollutants with the walls. Only with a profile that has pollutants; keep false with <code>Pure_Air</code>.</li>
<li>Windows: change <code>ouvert.y</code> (0 = closed, 1 = open). It opens or closes all the windows together.</li>
<li>Simulation: 1 day (StopTime = 86400 s), results every hour. Increase StopTime for longer studies.</li>
<li>Main results: see <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a> (<code>MozartMultizoneMEV.QAISensorLiving.phi</code>, <code>MozartMultizoneMEV.VFlowExtracted.y</code>, ...).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>No heating: in winter, the zones get cold and the relative humidity rises.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hiba AJIB, EDF (2026), based on MozartAeraulicAuto by Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2026, Hiba AJIB: MozartAeraulicAuto, MozartAeraulicHygroA and MozartAeraulicHygroB merged into one example using MozartMultizoneMEV (parameter ventilationSystem). Prescribed flows VFR_kitchen and VFR_SDB replaced by the boost signals.</li>
<li>2024, Hasan Sayegh: Initial implementation of the MozartAeraulicAuto model.</li>
</ul>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,-160},{240,120}})),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-180,-160},{240,
            120}})),
    experiment(
      StopTime=604800,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"));
end MozartAeraulicMEV;
