within BuildSysPro.BaseClasses.HeatAndMassTransfer.Examples;
model OneRoomOneWall
  "Model of one room with one wall to test air-wall interactions"
  extends Modelica.Icons.Example;

  replaceable parameter BuildSysPro.Media.Air_CO2 AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);

    package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
    redeclare package Medium = Medium,
    p_start(displayUnit="Pa"),
    T_start=293.15,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_mX_flow=true,
    use_C_flow_interaction=true,
    use_mWat_flow_interaction=false,
    nPorts=2) annotation (Placement(transformation(extent={{-6,6},{14,26}})));

  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_outlet(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{31,-10},{51,10}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT volOut(
    redeclare package Medium = Medium,
    p(displayUnit="Pa"),
    T=293.15,
    nPorts=1) annotation (Placement(transformation(extent={{10,-10},{-10,10}},
          origin={71,26})));

  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_inlet(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{-51,-10},{-31,10}})));
  BuildSysPro.IBPSA.Fluid.Sources.MassFlowSource_T boundary(
    redeclare package Medium = Medium,
    use_m_flow_in=false,
    m_flow=0.005,
    T=303.15,
    use_C_in=true,
    nPorts=1) annotation (Placement(transformation(extent={{-80,18},{-60,38}})));

  Components.AirWallInteractions airWallInteractions(
    AirType=AirType,
    redeclare package Medium = Medium,
    S=15,
    nature=0)
    annotation (Placement(transformation(extent={{-50,-38},{-30,-18}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperatureLINEAR(T=293.15)
    annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-71,-27})));
  Components.ReadExternalConcentration readExternalConcentration(AirType=AirType)
    annotation (Placement(transformation(extent={{-120,10},{-100,30}})));
  BuildSysPro.BoundaryConditions.Scenarios.SemaineSched8IntervalsC
    semaine_sched_8_intervals_X(
    NbrH1=0.000115,
    time3=24 + 9,
    time4=24 + 12,
    NbrH2=0.00023,
    NbrH3=0,
    NbrH4=0,
    NbrH5=0,
    NbrH6=0,
    NbrH7=0,
    NbrH8=0) annotation (Placement(transformation(extent={{-32,28},{-24,36}})));
equation

  connect(ori_inlet.port_b, volIn.ports[1]) annotation (Line(points={{-31,0},{3,
          0},{3,6}},                                                                          color={0,127,255}));
  connect(ori_outlet.port_a, volIn.ports[2]) annotation (Line(points={{31,0},{5,
          0},{5,6}},                                                                        color={0,127,255}));
  connect(ori_outlet.port_b, volOut.ports[1])
    annotation (Line(points={{51,0},{56,0},{56,26},{61,26}},  color={0,127,255}));
  connect(boundary.ports[1], ori_inlet.port_a) annotation (Line(points={{-60,28},
          {-56,28},{-56,0},{-51,0}},                                                                        color={0,127,255}));
  connect(airWallInteractions.portC_b1, volIn.portC_X_a) annotation (
      Line(
      points={{-29,-28},{-20,-28},{-20,19},{-6.2,19}},
      color={28,108,200},
      thickness=1));
  connect(fixedTemperatureLINEAR.port, airWallInteractions.heatPort)
    annotation (Line(points={{-64,-27},{-64,-28},{-50.2,-28}}, color={
          191,0,0}));
  connect(readExternalConcentration.ExternalConcentrations, boundary.C_in)
    annotation (Line(points={{-99,20},{-82,20}},
                    color={0,0,127}));
  connect(semaine_sched_8_intervals_X.y, volIn.X_flow[1]) annotation (Line(
        points={{-23.6,32},{-8,32},{-8,21.4545}},              color={0,0,127}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-140,
            -80},{140,80}}),
                    graphics={
        Rectangle(
          extent={{-40,40},{42,-40}},
          lineColor={135,135,135},
          lineThickness=1)}),
experiment(
      StopTime=1209600,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Test of the gas sorption on one wall, with outdoor air supply and a water vapour source.</p>
<ul>
<li>One room of 62.5 m&sup3; (<code>volIn</code>, <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>), perfectly mixed, without heating.</li>
<li>Outdoor air is supplied at a constant 0.005 kg/s (about 15 m&sup3;/h) and 30 &deg;C (<code>boundary</code>) through the orifice <code>ori_inlet</code>, and leaves through <code>ori_outlet</code> to the boundary <code>volOut</code>. The outdoor CO<sub>2</sub> concentration is read from a file (<code>readExternalConcentration</code>, <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ReadExternalConcentration\">ReadExternalConcentration</a>).</li>
<li>One vertical concrete wall of 15 m&sup2; (<code>airWallInteractions</code>, <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>) at a fixed temperature of 20 &deg;C: it adsorbs and desorbs CO<sub>2</sub>.</li>
<li>Water vapour source in the room (<code>semaine_sched_8_intervals_X</code>, <a href=\"modelica://BuildSysPro.BoundaryConditions.Scenarios.SemaineSched8IntervalsC\">SemaineSched8IntervalsC</a>, connected to <code>volIn.X_flow</code>): 0.115 g/s (414 g/h) between 9 h and 12 h on day 1, and 0.23 g/s between 9 h and 12 h on day 2 (33 h to 36 h).</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>AirType</code> is <code>Air_CO2</code>. Another profile can be selected; the file of <code>readExternalConcentration</code> must then contain its pollutants.</li>
<li>The coefficients <code>ka</code> and <code>kd</code> of the wall are default values: give the values of the gas and the material for a real study.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The room has no heat exchange: it heats up towards the temperature of the supplied air (30 &deg;C). The wall temperature is only used for sorption.</li>
<li>The vapour of <code>X_flow</code> is added at room temperature, it should raise the humidity without changing the temperature. In the simulation, the temperature rises slightly (about +0.7 K at the end of the second injection). This comes from an IBPSA simplification (<code>simplify_mWat_flow = true</code>) and is negligible for usual vapour sources.</li>
<li>The second vapour injection brings the room above saturation (relative humidity above 100 &percnt;): the medium does not model condensation.</li>
<li>Moisture buffering by the wall is not tested (<code>volIn.use_mWat_flow_interaction = false</code>).</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the MixingVolumeCX model.</li>
</ul>
</html>"),
    Icon(coordinateSystem(extent={{-140,-80},{140,80}})));
end OneRoomOneWall;
