within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples;
model OneRoomFloorOnSlabIAQ
  extends Modelica.Icons.Example;

  replaceable record AirTypeRecord = BuildSysPro.Media.Pure_Air
    constrainedby BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);
  package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);
  AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
    redeclare package Medium = Medium,
    p_start(displayUnit="bar") = 100000,
    T_start=283.15,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_mX_flow=false,
    use_C_flow_interaction=true,
    use_mWat_flow_interaction=false,
    nPorts=1) annotation (Placement(transformation(extent={{-6,6},{14,26}})));

  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_outlet(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{31,-10},{51,10}})));

  BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ FloorOnSlab_IAQ(
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.Before1974.AtticWall
      caracParoi,
    redeclare AirTypeRecord AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=false) annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={2,-38})));
  Modelica.Blocks.Sources.Constant const1(k=0)
    annotation (Placement(transformation(extent={{36,-34},{28,-26}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT bou1(
    redeclare package Medium = Medium,
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=1)
    annotation (Placement(transformation(extent={{88,28},{68,48}})));
  BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{136,46},{116,66}})));

protected
  constant AirTypeRecord AirType "Instance of the selected profile, used to declare the medium";

equation

  connect(ori_outlet.port_a, volIn.ports[1]) annotation (Line(points={{31,0},{4,
          0},{4,6}},                                                                        color={0,127,255}));
  connect(FloorOnSlab_IAQ.port_IAQ_int, volIn.portC_X_a) annotation (Line(
      points={{-1.8,-29},{-2,-29},{-2,-28},{-10,-28},{-10,19},{-6.2,19}},
      color={28,108,200},
      thickness=0.5));
  connect(FloorOnSlab_IAQ.T_int, volIn.heatPort) annotation (Line(points={{2,-29},{2,-24},{-6,-24},{-6,15.0909}}, color={191,0,0}));
  connect(const1.y, FloorOnSlab_IAQ.FluxAbsInt) annotation (Line(points={{27.6,-30},{6,-30},{6,-35},{7,-35}}, color={0,0,127}));
  connect(meteofileIAQ.T, bou1.T_in) annotation (Line(points={{127.8,47},{128,
          47},{128,42},{90,42}}, color={0,0,127}));
  connect(meteofileIAQ.X[1], bou1.Xi_in[1])
    annotation (Line(points={{134,46.75},{134,34},{90,34}}, color={0,0,127}));
  connect(ori_outlet.port_b, bou1.ports[1]) annotation (Line(points={{51,0},{62,
          0},{62,38},{68,38}}, color={0,127,255}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-60,-80},{
            140,80}}),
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
<p>Test of the heat exchange between one room and the ground through a floor on slab.</p>
<ul>
<li>Floor <code>FloorOnSlab_IAQ</code> (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a>) connected to the room air temperature, with no flux absorbed on its inner face (<code>const1.k = 0</code>).</li>
<li>The orifice <code>ori_outlet</code> connects the room to the boundary <code>bou1</code> (temperature and humidity of the weather file H2b) and sets the room pressure.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>The IAQ port of the floor is drawn but not active, because <code>FloorOnSlab_IAQ.use_C_flow_interaction = false</code> by default. To test pollutant sorption and particle deposition on the floor, set it to true and select a profile with pollutants in <code>AirType</code>.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The floor uses test values (default area <code>S</code>, attic wall composition), not a realistic floor.</li>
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
    Icon(coordinateSystem(extent={{-60,-80},{140,80}})));
end OneRoomFloorOnSlabIAQ;
