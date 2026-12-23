within BuildSysPro.BuildingStock.Examples;
model MozartIAQGV "GV calculation of MozartMonozone"
  extends Modelica.Icons.Example;
  replaceable record AirTypeRec = BuildSysPro.Media.Pure_Air
  constrainedby BuildSysPro.Media.GenericAirType
  "Air type, chosen once for the whole assembly"
    annotation (choicesAllMatching=true, Dialog(group="Media"));
  parameter Boolean use_C_flow_interaction=false
  "Set to true with polluted air to enable air/wall interaction for traces, set to false with Pure Air"
  annotation(Evaluate=true, Dialog(group="Media"));

  BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{28,20},{8,40}})));
  BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMonozone
    mozartMonozone(
    Q_extract=249.6*0.08,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.Mozart2020
      paraMaisonRT,
    redeclare AirTypeRec AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    renoPlafond=false,
    renoPlancher=false,
    renoFenetre=false,
    renoMurExt=false,
    GLOEXT=false,
    CLOintPlancher=true,
    useVolet=false,
    useOuverture=true,
    useReduction=false,
    useVoletPF=false,
    useOuverturePF=false,
    useReduction1=false)
    annotation (Placement(transformation(extent={{-10,-10},{10,12}})));
  Modelica.Blocks.Sources.Constant WindowOpening(k=0) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-30})));

equation
  connect(meteofileIAQ.T, mozartMonozone.T_external) annotation (Line(points={{
          19.8,21},{19.8,-3.8},{12,-3.8}}, color={0,0,127}));
  connect(meteofileIAQ.X[1], mozartMonozone.x_ext) annotation (Line(points={{26,
          20.75},{26,-7.8},{12,-7.8}}, color={0,0,127}));
  connect(meteofileIAQ.T_dry, mozartMonozone.T_ext) annotation (Line(points={{9,
          33},{-24,33},{-24,1},{-11,1}}, color={191,0,0}));
  connect(meteofileIAQ.V, mozartMonozone.V) annotation (Line(points={{9,25},{-22,
          25},{-22,4},{-12,4}}, color={0,0,127}));
  connect(meteofileIAQ.G, mozartMonozone.G) annotation (Line(points={{9,28},{-20,
          28},{-20,10},{-12,10},{-12,9}}, color={0,0,127}));
  connect(WindowOpening.y, mozartMonozone.Opening_door) annotation (Line(points
        ={{0,-19},{0,-14},{-7.8,-14},{-7.8,-11}}, color={0,0,127}));
  connect(WindowOpening.y, mozartMonozone.Opening_internal_doors) annotation (
      Line(points={{0,-19},{0,-14},{-5.8,-14},{-5.8,-11}}, color={0,0,127}));
  connect(WindowOpening.y, mozartMonozone.Opening_window_north) annotation (
      Line(points={{0,-19},{0,-14},{2.2,-14},{2.2,-11}}, color={0,0,127}));
  connect(WindowOpening.y, mozartMonozone.Opening_window_south) annotation (
      Line(points={{0,-19},{0,-14},{4.2,-14},{4.2,-11}}, color={0,0,127}));
  connect(WindowOpening.y, mozartMonozone.Opening_window_east) annotation (Line(
        points={{0,-19},{0,-14},{6.2,-14},{6.2,-11}}, color={0,0,127}));
  connect(WindowOpening.y, mozartMonozone.Opening_window_west) annotation (Line(
        points={{0,-19},{0,-14},{8.2,-14},{8.2,-11}}, color={0,0,127}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-80,-80},
            {80,80}})),                   Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Calculation of the GV of the house <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMonozone\">MozartMonozone</a>: the heat loss of the building for 1 K of difference between indoor and outdoor temperatures [W/K].</p>
<ul>
<li>House: record <code>Mozart2020</code>, no renovation, weather file H2b (<a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ\">MeteofileIAQ</a>).</li>
<li>All the doors and windows are closed (<code>WindowOpening.k = 0</code>).</li>
<li>Ventilation: <code>Q_extract</code> = 249.6 &times; 0.08 &asymp; 20 m&sup3;/h.</li>
<li>Air profile <code>Pure_Air</code>.</li>
</ul><p>GV = &Phi; / (T<sub>int</sub> &minus; T<sub>ext</sub>), where &Phi; is the heating power needed to keep the indoor temperature T<sub>int</sub> constant, and T<sub>ext</sub> the outdoor temperature.</p>

<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Impose the indoor temperature by connecting a fixed temperature (e.g. <code>FixedTemperature</code> at 20 &deg;C) to <code>mozartMonozone.T_int</code>. &Phi; is then the heat flow through this port.</li>
<li>Read GV when the balance is reached (simulation of 30 days).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The solar radiation of the weather file is connected (<code>G</code>), so the solar gains are included: read GV at night, or disconnect <code>G</code>.</li>
<li>The outdoor temperature follows the weather file: GV is only exact when the temperatures are stable.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>BuildSysPro version validated (A. Lindsay, 04/2014).</p>

<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2026, Hiba AJIB: ventilation flow given by the parameter Q_extract of MozartMonozone (m3/h) instead of the Ventilation block connected to forced_flow_rate (m3/s).</li>
<li>2024, Hasan Sayegh: Initial implementation of the MozartIAQGV model.</li>
</ul>
</html>"),
    experiment(StopTime=2592000, __Dymola_Algorithm="Dassl"),
    Icon(coordinateSystem(extent={{-80,-80},{80,80}})));
end MozartIAQGV;
