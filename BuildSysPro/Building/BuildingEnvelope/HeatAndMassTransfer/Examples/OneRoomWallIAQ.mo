within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples;
model OneRoomWallIAQ
  extends Modelica.Icons.Example;

  replaceable record AirTypeRecord = BuildSysPro.Media.Air_CO2
    constrainedby BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);
  package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);

  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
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
    nPorts=1) annotation (Placement(transformation(extent={{-6,6},{14,26}})));

  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_outlet(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{31,-10},{51,10}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ wall_IAQ(
    redeclare AirTypeRecord AirType,
    ParoiInterne=false,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.Before1974.AtticWall
      caracParoi,
    use_C_flow_interaction=false,
    two_sides_C_flow_interaction=false,
    redeclare package Medium = Medium,
    Vrs=1.0e-10*fill(1, AirType.nb_particles))
    annotation (Placement(transformation(extent={{54,-40},{34,-20}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT bou(
    redeclare package Medium = Medium,
    C=fill(1e-5, Medium.nC),
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=1)
    annotation (Placement(transformation(extent={{82,26},{62,46}})));
  BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{130,44},{110,64}})));
protected
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone fLUXzone
    annotation (Placement(transformation(extent={{76,8},{62,20}})));
  constant AirTypeRecord AirType "Instance of the selected profile, used to declare the medium";

equation

  connect(ori_outlet.port_a, volIn.ports[1]) annotation (Line(points={{31,0},{4,
          0},{4,6}},                                                                        color={0,127,255}));
  connect(wall_IAQ.port_IAQ_int, volIn.portC_X_a) annotation (Line(
      points={{33.4,-30},{-10,-30},{-10,19},{-6.2,19}},
      color={28,108,200},
      thickness=0.5));
  connect(wall_IAQ.T_int, volIn.heatPort) annotation (Line(points={{35,-33},{
          -10,-33},{-10,16},{-8,16},{-8,15.0909},{-6,15.0909}},                                                                    color={191,0,0}));
  connect(meteofileIAQ.G, fLUXzone.G) annotation (Line(points={{111,52},{98,
          52},{98,14.3},{76.21,14.3}},                 color={0,0,127}));
  connect(bou.ports[1], ori_outlet.port_b) annotation (Line(points={{62,36},
          {56,36},{56,0},{51,0}},
                              color={0,127,255}));
  connect(fLUXzone.FluxIncExtNorth, wall_IAQ.FluxIncExt) annotation (Line(points={{61.3,
          16.52},{54,16.52},{54,-16},{46,-16},{46,-20},{47,-20},{47,-21}},                                                                               color={255,192,1}));
  connect(meteofileIAQ.T, bou.T_in) annotation (Line(points={{121.8,45},{
          122,45},{122,40},{84,40}},
                                color={0,0,127}));
  connect(meteofileIAQ.X[1], bou.Xi_in[1]) annotation (Line(points={{128,44.75},
          {128,32},{84,32}},                   color={0,0,127}));
  connect(meteofileIAQ.T_dry, wall_IAQ.T_ext) annotation (Line(points={{111,57},
          {102,57},{102,-33},{53,-33}}, color={191,0,0}));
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
<p>Test of an external wall with pollutant interactions on its inner face.</p>
<ul>
<li>External wall <code>wall_IAQ</code> (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <code>ParoiInterne = false</code>, attic wall composition) on the north facade: outdoor temperature and solar fluxes from the weather file H2b.</li>
<li>Sorption and deposition are active on the inner face only (<code>use_C_flow_interaction = true</code>, <code>two_sides_C_flow_interaction = false</code>), with a resuspension rate <code>Vrs</code> = 1e-10 for every particle fraction.</li>
<li>The orifice <code>ori_outlet</code> connects the room to the boundary <code>bou</code> (temperature and humidity of the weather file, concentration 1e-5 for every pollutant) and sets the room pressure.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Select a profile with pollutants in <code>AirType</code> (e.g. <code>Air_6Gazes_3Particles</code>) to test pollutant transport. With the default <code>Pure_Air</code>, only the heat exchange through the wall is tested.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The wall computes the moisture it absorbs or releases, but the room does not take it into account (<code>volIn.use_mWat_flow_interaction = false</code>): the room humidity is not affected by the wall. Set it to <code>true</code> to include this exchange</li>
<li>The wall uses test values (default area <code>S</code>, attic wall composition).</li>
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
end OneRoomWallIAQ;
