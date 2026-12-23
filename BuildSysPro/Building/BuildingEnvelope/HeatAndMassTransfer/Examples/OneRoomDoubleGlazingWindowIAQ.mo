within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples;
model OneRoomDoubleGlazingWindowIAQ
  extends Modelica.Icons.Example;

  replaceable parameter BuildSysPro.Media.Pure_Air AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);

    package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);
  AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
    redeclare package Medium = Medium,
    p_start(displayUnit="Pa"),
    T_start=283.15,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_mX_flow=false,
    use_C_flow_interaction=false,
    use_mWat_flow_interaction=false,
    nPorts=3) annotation (Placement(transformation(extent={{-6,6},{14,26}})));

  BuildingEnvelope.HeatAndMassTransfer.WindowIAQDoubleGlazing window_IAQ(
    useVolet=false,
    useEclairement=false,
    U=1,
    tau=0.5,
    g=0.6,
    GLOext=false,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{52,-24},{32,-4}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT bou(
    redeclare package Medium = Medium,
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=3)
    annotation (Placement(transformation(extent={{74,28},{54,48}})));
  BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{138,50},{118,70}})));
  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_outlet(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{33,-54},{53,-34}})));
  Modelica.Blocks.Sources.Constant const1(k=1)
    annotation (Placement(transformation(extent={{72,-20},{64,-12}})));
  Modelica.Blocks.Sources.Constant const2(k=0)
    annotation (Placement(transformation(extent={{72,-4},{64,4}})));
protected
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone fLUXzone
    annotation (Placement(transformation(extent={{70,8},{56,20}})));
equation

  connect(bou.ports[1], window_IAQ.port_ext_upper) annotation (Line(points={{54,36.6667},{46,36.6667},{46,0},{56,0},{56,-17.2},{50.8,-17.2}},
                                                                        color={
          0,127,255}));
  connect(bou.ports[2], window_IAQ.port_ext_lower) annotation (Line(points={{54,38},
          {46,38},{46,0},{56,0},{56,-20.6},{50.8,-20.6}},     color={0,127,255}));
  connect(window_IAQ.port_int_upper, volIn.ports[1])
    annotation (Line(points={{33,-17},{2.66667,-17},{2.66667,6}},
                                                      color={0,127,255}));
  connect(window_IAQ.port_int_lower, volIn.ports[2])
    annotation (Line(points={{33,-20.8},{4,-20.8},{4,6}}, color={0,127,255}));
  connect(window_IAQ.T_int, volIn.heatPort) annotation (Line(points={{33,-14},{
          -2,-14},{-2,2},{-10,2},{-10,15.0909},{-6,15.0909}}, color={191,0,0}));
  connect(meteofileIAQ.T_dry, window_IAQ.T_ext) annotation (Line(points={{119,63},
          {119,23.5},{51,23.5},{51,-14.2}}, color={191,0,0}));
  connect(meteofileIAQ.G, fLUXzone.G) annotation (Line(points={{119,58},{80,58},
          {80,14.3},{70.21,14.3}},                     color={0,0,127}));
  connect(fLUXzone.FluxIncExtSouth, window_IAQ.FluxIncExt) annotation (Line(
        points={{55.3,14.24},{44,14.24},{44,-4},{45,-4},{45,-9}},  color={255,
          192,1}));
  connect(window_IAQ.T_sky, meteofileIAQ.T_sky) annotation (Line(points={{51,-23},
          {70,-23},{70,-24},{90,-24},{90,68},{119,68},{119,69}}, color={191,0,0}));
  connect(window_IAQ.V, meteofileIAQ.V[1]) annotation (Line(points={{51,-10.4},
          {84.5,-10.4},{84.5,54.75},{119,54.75}},
                                               color={0,0,127}));
  connect(ori_outlet.port_a, volIn.ports[3])
    annotation (Line(points={{33,-44},{5.33333,-44},{5.33333,6}},
                                                      color={0,127,255}));
  connect(ori_outlet.port_b, bou.ports[3]) annotation (Line(points={{53,-44},{58,-44},{58,-20},{56,-20},{56,0},{46,0},{46,39.3333},{54,39.3333}},
        color={0,127,255}));
  connect(window_IAQ.ClosingVolet, const1.y) annotation (Line(points={{51,-7},{58,
          -7},{58,-16},{63.6,-16}}, color={0,0,127}));
  connect(meteofileIAQ.T, bou.T_in) annotation (Line(points={{129.8,51},{102.9,51},
          {102.9,42},{76,42}}, color={0,0,127}));
  connect(meteofileIAQ.X[1], bou.Xi_in[1]) annotation (Line(points={{136,50.75},
          {136,46},{82,46},{82,34},{76,34}},color={0,0,127}));
  connect(const2.y, window_IAQ.OpeningWindow) annotation (Line(points={{63.6,0},
          {58,0},{58,-2},{51,-2}}, color={0,0,127}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-60,-60},{140,80}}),
                    graphics={
        Rectangle(
          extent={{-40,40},{42,-40}},
          lineColor={135,135,135},
          lineThickness=1)}),
experiment(
      StopTime=604800,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Test of an operable double-glazed (manufacturer data: <code>U</code> = 1 W/(m&sup2;.K), <code>tau</code> = 0.5, <code>g</code> = 0.6) window between one room and the outdoor air.</p>
<ul>
<li>Window <code>window_IAQ</code> (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQDoubleGlazing\">WindowIAQDoubleGlazing</a>) on the south facade: outdoor temperature, wind speed and solar fluxes from the weather file H2b (through <code>fLUXzone</code>). The window is kept closed (<code>OpeningWindow = 0</code>).</li>
<li>Its outdoor ports are connected to the boundary <code>bou</code> (temperature and humidity of the weather file), its indoor ports to the room.</li>
<li>The orifice <code>ori_outlet</code> also connects the room to <code>bou</code> and sets the room pressure.</li>
</ul>
<p>With the window closed, the room exchanges heat with the outdoor air through the glazing. With the window open, outdoor air enters and room air leaves through the opening (natural ventilation).</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>To test the open window, set <code>const2.k = 1</code>.</li>
<li><code>ClosingVolet</code> is connected but not active, because <code>useVolet = false</code>. To test the shutter, set <code>window_IAQ.useVolet = true</code> (<code>const1.k = 1</code>: shutter closed).</li>
<li><code>AirType</code> is <code>Pure_Air</code> by default (no pollutant): the example tests air flows only. Another profile can be selected in <code>AirType</code> to follow pollutants.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>No heating and no wall: the room temperature only results from the window and the orifice.</li>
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
    Icon(coordinateSystem(extent={{-60,-60},{140,80}})));
end OneRoomDoubleGlazingWindowIAQ;
