within BuildSysPro.BaseClasses.HeatAndMassTransfer.Examples;
model OneRoomThreeWalls
  "Model of one room with three walls to test air-wall interactions"
  extends Modelica.Icons.Example;

  replaceable parameter BuildSysPro.Media.Air_PM25 AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);
      package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
    redeclare package Medium = Medium,
    T_start=293.15,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_C_flow_interaction=true,
    use_mWat_flow_interaction=true,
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
    nPorts=1) annotation (Placement(transformation(extent={{-82,18},{-62,38}})));

  Components.AirWallInteractions airWallInteractions(
    AirType=AirType,
    redeclare package Medium = Medium,
    S=15) annotation (Placement(transformation(extent={{-50,-40},{-30,-20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperatureLINEAR(T=293.15)
    annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-71,-27})));
  Components.ReadExternalConcentration   readExternalConcentration(AirType=AirType)
    annotation (Placement(transformation(extent={{-120,10},{-100,30}})));
  Components.AirWallInteractions airWallInteractions1(
    AirType=AirType,
    redeclare package Medium = Medium,
    S=15) annotation (Placement(transformation(extent={{-50,-60},{-30,-40}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperatureLINEAR1(T=293.15)
    annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-71,-49})));
  Components.AirWallInteractions airWallInteractions2(
    AirType=AirType,
    redeclare package Medium = Medium,
    S=15) annotation (Placement(transformation(extent={{-52,-78},{-32,-58}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperatureLINEAR2(T=293.15)
    annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-73,-69})));
equation

  connect(ori_inlet.port_b, volIn.ports[1]) annotation (Line(points={{-31,0},{3,
          0},{3,6}},                                                                          color={0,127,255}));
  connect(ori_outlet.port_a, volIn.ports[2]) annotation (Line(points={{31,0},{5,
          0},{5,6}},                                                                        color={0,127,255}));
  connect(ori_outlet.port_b, volOut.ports[1])
    annotation (Line(points={{51,0},{56,0},{56,26},{61,26}},  color={0,127,255}));
  connect(boundary.ports[1], ori_inlet.port_a) annotation (Line(points={{-62,28},
          {-56,28},{-56,0},{-51,0}},                                                                        color={0,127,255}));
  connect(airWallInteractions.portC_b1, volIn.portC_X_a) annotation (
      Line(
      points={{-29,-30},{-20,-30},{-20,19},{-6.2,19}},
      color={28,108,200},
      thickness=1));
  connect(fixedTemperatureLINEAR.port, airWallInteractions.heatPort)
    annotation (Line(points={{-64,-27},{-64,-30},{-50.2,-30}}, color={
          191,0,0}));
  connect(fixedTemperatureLINEAR1.port, airWallInteractions1.heatPort)
    annotation (Line(points={{-64,-49},{-64,-50},{-50.2,-50}}, color={
          191,0,0}));
  connect(fixedTemperatureLINEAR2.port, airWallInteractions2.heatPort)
    annotation (Line(points={{-66,-69},{-66,-68},{-52.2,-68}}, color={
          191,0,0}));
  connect(airWallInteractions1.portC_b1, volIn.portC_X_a) annotation (
      Line(
      points={{-29,-50},{-20,-50},{-20,19},{-6.2,19}},
      color={28,108,200},
      thickness=0.5));
  connect(airWallInteractions2.portC_b1, volIn.portC_X_a) annotation (
      Line(
      points={{-31,-68},{-20,-68},{-20,19},{-6.2,19}},
      color={28,108,200},
      thickness=0.5));
  connect(readExternalConcentration.ExternalConcentrations, boundary.C_in)
    annotation (Line(points={{-99,20},{-84,20}},
        color={0,0,127}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-140,
            -80},{140,80}}),
                    graphics={
        Rectangle(
          extent={{-40,40},{42,-40}},
          lineColor={135,135,135},
          lineThickness=1)}),
experiment(
      StopTime=2592000,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Test of the particle deposition and resuspension on three walls, with outdoor air supply.</p>
<ul>
<li>One room of 62.5 m&sup3; (<code>volIn</code>, <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>), perfectly mixed, without heating.</li>
<li>Outdoor air is supplied at a constant 0.005 kg/s (about 15 m&sup3;/h) and 30 &deg;C (<code>boundary</code>) through the orifice <code>ori_inlet</code>, and leaves through <code>ori_outlet</code> to the boundary <code>volOut</code>. The outdoor PM2.5 concentration is read from a file (<code>readExternalConcentration</code>, <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ReadExternalConcentration\">ReadExternalConcentration</a>).</li>
<li>Three vertical concrete walls of 15 m&sup2; each (<code>airWallInteractions</code>, <code>airWallInteractions1</code>, <code>airWallInteractions2</code>, <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>) at a fixed temperature of 20 &deg;C.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>AirType</code> is <code>Air_PM25</code>. Simulation: 30 days, results every hour.</li>
<li>With the default values, the walls use a constant deposition velocity of 10<sup>-10</sup> m/s, i.e. practically no deposition. To see the deposition, set <code>use_constant_deposition_rate = false</code> in the three walls (velocity computed from the orientation, the friction velocity and the particle density), or give measured values in <code>VdepPM_constant</code>.</li>
<li>The three walls are vertical (<code>nature = 0</code>). To represent a floor, where deposition is higher, set <code>nature = 1</code> on one of them.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The room has no heat exchange: it heats up towards the temperature of the supplied air (30 &deg;C).</li>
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
end OneRoomThreeWalls;
