within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples;
model OneRoomDoorIAQ
  extends Modelica.Icons.Example;

  replaceable record AirTypeRecord = BuildSysPro.Media.Pure_Air
    constrainedby BuildSysPro.Media.GenericAirType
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
    use_C_flow_interaction=true,
    use_mWat_flow_interaction=false,
    nPorts=2) annotation (Placement(transformation(extent={{-10,-8},{10,12}})));

  BuildingEnvelope.HeatAndMassTransfer.DoorIAQ door_IAQ_int(
    redeclare AirTypeRecord AirType,
    redeclare package Medium = Medium,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.BBCEffinergie.Door
      caracParoi,
    use_C_flow_interaction=false,
    two_sides_C_flow_interaction=false,
    ParoiInterne=true,
    LClo=20*1E-4)
    annotation (Placement(transformation(extent={{32,-44},{52,-24}})));
  AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn1(
    redeclare package Medium = Medium,
    p_start(displayUnit="Pa"),
    T_start=303.15,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_mX_flow=false,
    use_C_flow_interaction=true,
    use_mWat_flow_interaction=false,
    nPorts=3) annotation (Placement(transformation(extent={{74,-6},{94,14}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT volOut(
    redeclare package Medium = Medium,
    p(displayUnit="Pa"),
    T=303.15,
    nPorts=1) annotation (Placement(transformation(extent={{10,-10},{-10,10}},
          origin={151,46})));
  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_outlet1(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{113,-10},{133,10}})));
  Modelica.Blocks.Sources.Constant const1(k=1)
    annotation (Placement(transformation(extent={{46,-62},{38,-54}})));

protected
  constant AirTypeRecord AirType "Instance of the selected profile, used to declare the medium";

equation

  connect(door_IAQ_int.port_IAQ_int, volIn1.portC_X_a) annotation (Line(
      points={{50.8,-28.8},{50.8,6},{73.8,6},{73.8,7}},
      color={28,108,200},
      thickness=0.5));
  connect(door_IAQ_int.port_IAQ_ext, volIn.portC_X_a) annotation (Line(
      points={{33,-29.1},{-16,-29.1},{-16,5},{-10.2,5}},
      color={28,108,200},
      thickness=0.5));
  connect(volIn1.ports[1], ori_outlet1.port_a)
    annotation (Line(points={{82.6667,-6},{82.6667,-20},{100,-20},{100,0},{113,
          0}},                                             color={0,127,255}));
  connect(ori_outlet1.port_b, volOut.ports[1]) annotation (Line(points={{133,0},
          {140,0},{140,32},{136,32},{136,46},{141,46}}, color={0,127,255}));
  connect(door_IAQ_int.port_int_upper, volIn1.ports[2]) annotation (Line(points={{51.2,
          -38.8},{72,-38.8},{72,-20},{84,-20},{84,-6}},         color={0,127,255}));
  connect(door_IAQ_int.port_int_lower, volIn1.ports[3]) annotation (Line(points={{51.2,
          -43},{72,-43},{72,-20},{85.3333,-20},{85.3333,-6}},    color={0,127,255}));
  connect(door_IAQ_int.port_ext_upper, volIn.ports[1]) annotation (Line(points={{33.2,
          -39.4},{34,-39.4},{34,-40},{20,-40},{20,-20},{-1,-20},{-1,-8}},
                                                      color={0,127,255}));
  connect(door_IAQ_int.port_ext_lower, volIn.ports[2]) annotation (Line(points={{33,
          -43.2},{20,-43.2},{20,-20},{-2,-20},{-2,-8},{1,-8}},            color=
         {0,127,255}));
  connect(const1.y,door_IAQ_int. Opening) annotation (Line(points={{37.6,
          -58},{28,-58},{28,-26},{33,-26}},
                                      color={0,0,127}));
  connect(door_IAQ_int.T_int, volIn1.heatPort) annotation (Line(points={{51,
          -33.8},{70,-33.8},{70,3.09091},{74,3.09091}}, color={191,0,0}));
  connect(door_IAQ_int.T_ext, volIn.heatPort) annotation (Line(points={{33.2,
          -34},{-14,-34},{-14,1.09091},{-10,1.09091}}, color={191,0,0}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-60,-80},{
            160,80}}),
                    graphics={
        Rectangle(
          extent={{-40,40},{42,-40}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{42,40},{124,-40}},
          lineColor={135,135,135},
          lineThickness=1)}),
experiment(
      StopTime=2592000,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Test of the air and heat exchanges between two rooms through an open internal door.</p>
<ul>
<li>Two rooms of 62.5 m&sup3; each (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>), initially at 10 &deg;C (<code>volIn</code>) and 30 &deg;C (<code>volIn1</code>).</li>
<li>Internal door <code>door_IAQ_int</code> (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>, <code>ParoiInterne = true</code>, door composition BBC Effinergie, leakage area of the closed door <code>LClo</code> = 20 cm&sup2;), kept open (<code>Opening = 1</code>).</li>
<li><code>volIn1</code> is connected through the orifice <code>ori_outlet1</code> to the boundary <code>volOut</code>, which sets the pressure level of the two rooms.</li>
</ul>
<p>The temperature difference creates a two-way flow through the open door (warm air at the top, cold air at the bottom), and the temperatures of the two rooms get closer.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>To test the closed door, set <code>const1.k = 0</code>: the flow is then limited to the leakage area <code>LClo</code>.</li>
<li>The IAQ ports of the door are drawn but not active, because <code>door_IAQ_int.use_C_flow_interaction = false</code> by default. To test pollutant sorption and deposition on the door, set it to true and select an AirType that tracks polluants (the profile used by the door).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>No heating: the two rooms tend towards a common temperature.</li>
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
    Icon(coordinateSystem(extent={{-60,-80},{160,80}})));
end OneRoomDoorIAQ;
