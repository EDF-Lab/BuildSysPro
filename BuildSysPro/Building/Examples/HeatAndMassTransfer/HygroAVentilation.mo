within BuildSysPro.Building.Examples.HeatAndMassTransfer;
model HygroAVentilation
  extends Modelica.Icons.Example;

  replaceable parameter BuildSysPro.Media.Pure_Air AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);

    package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);
  AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
    redeclare package Medium = Medium,
    p_start=101300,
    T_start=293.15,
    allowFlowReversal=false,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_C_flow_interaction=false,
    nPorts=2) annotation (Placement(transformation(extent={{-10,8},{10,28}})));

  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT volOut(
    redeclare package Medium = Medium,
    p(displayUnit="Pa") = 101300,
    T=293.15,
    nPorts=1) annotation (Placement(transformation(extent={{10,-10},{-10,10}},
          origin={69,20})));

  AirFlow.HeatAndMassTransfer.VentilationOutlet out(
    redeclare package Medium = Medium,
    show_T=false,
    outletType=2,
    Qforce=75,
    A=0.031416)
    annotation (Placement(transformation(extent={{29,-10},{49,10}})));
  AirFlow.HeatAndMassTransfer.VentilationInlet inl(redeclare package Medium =
        Medium, A=0.031416)
    annotation (Placement(transformation(extent={{-52,-10},{-32,10}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT bou(
    redeclare package Medium = Medium,
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=1)
    annotation (Placement(transformation(extent={{-78,10},{-58,30}})));
  BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{-98,36},{-78,56}})));

  Modelica.Blocks.Sources.Pulse pulse(period=3600)
    annotation (Placement(transformation(extent={{0,-24},{10,-14}})));
equation

  connect(out.port_b, volOut.ports[1]) annotation (Line(points={{49,0},{54,0},{
          54,20},{59,20}}, color={0,127,255}));
  connect(inl.port_b, volIn.ports[1]) annotation (Line(points={{-32,0},{0,0},{0,
          8},{-1,8}},         color={0,127,255}));
  connect(bou.ports[1],inl. port_a) annotation (Line(points={{-58,20},{-54,20},
          {-54,0},{-52,0}},              color={0,127,255}));
  connect(volIn.ports[2], out.port_a)
    annotation (Line(points={{1,8},{0,8},{0,0},{29,0}}, color={0,127,255}));
  connect(meteofileIAQ.T, bou.T_in) annotation (Line(points={{-89.8,37},{-92,37},
          {-92,24},{-80,24}},        color={0,0,127}));
  connect(meteofileIAQ.X[1], bou.Xi_in[1]) annotation (Line(points={{-96,36.75},
          {-96,16},{-80,16}},  color={0,0,127}));
  connect(pulse.y, out.boost) annotation (Line(points={{10.5,-19},{18,
          -19},{18,-6},{27,-6}}, color={0,0,127}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,-60},{80,
            60}}),  graphics={
        Rectangle(
          extent={{-42,40},{40,-40}},
          lineColor={135,135,135},
          lineThickness=1)}),
experiment(
      StopTime=2592000,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Test of a humidity-controlled Hygro A single-flow ventilation system in one room.</p>
<ul>
<li>Outdoor air (temperature and humidity of the weather file)  enters through the air inlet <code>inl</code> (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet\">VentilationInlet</a>): self-regulating, <code>inletType = 1</code>, module 30 m&sup3;/h.</li>
<li>Room air is extracted by the outlet <code>out</code> (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet\">VentilationOutlet</a>): hygro, <code>outletType = 2</code>, flow between 10 and 40 m&sup3;/h for a room humidity between 36 and 76 &percnt;. </li>
<li>The boost input of the outlet is driven by a pulse (boost 30 min every hour).</li>
</ul>
<p>The outlet flow follows the room humidity, and the self-regulating inlet lets in the same flow.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>AirType</code> is <code>Pure_Air</code> by default (no pollutant): the example tests air flows and humidity only. Another profile can be selected in <code>AirType</code> to follow pollutants.</li>
<li>The pulse has no effect with the default outlet values (<code>Qforce = 0</code>). To test the boost, set <code>out.Qforce</code> (e.g. 75 m&sup3;/h for a kitchen).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The room has no wall and no heating: this example only tests the ventilation components.</li>
<li>With the default values, the outlet can extract up to 40 m&sup3;/h while the inlet module is 30 m&sup3;/h: the inlet then works above its regulation range (&Delta;p &gt; 100 Pa).</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2026)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
</html>"),
    Icon(coordinateSystem(extent={{-100,-60},{80,60}})));
end HygroAVentilation;
