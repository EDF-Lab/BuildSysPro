within BuildSysPro.BaseClasses.HeatAndMassTransfer.Examples;
model WindEffect
  extends Modelica.Icons.Example;

  replaceable parameter BuildSysPro.Media.Pure_Air AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true);

    package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX volIn(
    redeclare package Medium = Medium,
    p_start=101300,
    T_start=293.15,
    V=2.5*5*5*1,
    m_flow_nominal=0.005,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_C_flow=false,
    use_C_flow_interaction=false,
    nPorts=2) annotation (Placement(transformation(extent={{-10,8},{10,28}})));

  BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ meteofileIAQ(pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H2b.txt"))
    annotation (Placement(transformation(extent={{-120,80},{-100,100}})));

  BuildSysPro.BoundaryConditions.Weather.WindEffectFacade windEffectFacade(
    CPMETH=0,
    PLNB=90,
    PLONG=6,
    PLARG=4) annotation (Placement(transformation(extent={{-92,58},{-76,72}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT BoundaryEast(
    redeclare package Medium = Medium,
    use_p_in=true,
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=1)
    annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT BoundaryRoof(
    redeclare package Medium = Medium,
    use_p_in=true,
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=1) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={0,72})));
  BuildSysPro.IBPSA.Airflow.Multizone.Orifice InfeltrationEast(redeclare
      package Medium = Medium, A=0.001) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-42,-28})));
  BuildSysPro.IBPSA.Airflow.Multizone.Orifice InfeltrationRoof(redeclare
      package Medium = Medium, A=0.001) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,42})));
equation

  connect(meteofileIAQ.V, windEffectFacade.v) annotation (Line(points={{-101,85},
          {-96,85},{-96,65},{-90.88,65}}, color={0,0,127}));
  connect(meteofileIAQ.Hygro[2], windEffectFacade.P) annotation (Line(points={{
          -101,82},{-102,82},{-102,60.1},{-90.88,60.1}}, color={0,0,127}));
  connect(meteofileIAQ.T, BoundaryRoof.T_in) annotation (Line(points={{-111.8,
          81},{-111.8,52},{-18,52},{-18,96},{4,96},{4,84}}, color={0,0,127}));
  connect(meteofileIAQ.X[1], BoundaryRoof.Xi_in[1]) annotation (Line(points={{
          -118,80.75},{-118,52},{-18,52},{-18,96},{-4,96},{-4,84}}, color={0,0,
          127}));
  connect(meteofileIAQ.T, BoundaryEast.T_in) annotation (Line(points={{-111.8,
          81},{-111.8,34},{-90,34},{-90,-26},{-82,-26}}, color={0,0,127}));
  connect(meteofileIAQ.X[1], BoundaryEast.Xi_in[1]) annotation (Line(points={{
          -118,80.75},{-118,26},{-90,26},{-90,-34},{-82,-34}}, color={0,0,127}));
  connect(windEffectFacade.East, BoundaryEast.p_in) annotation (Line(points={{
          -75.52,69.9},{-72,69.9},{-72,52},{-90,52},{-90,-22},{-82,-22}}, color
        ={0,0,127}));
  connect(windEffectFacade.Roof, BoundaryRoof.p_in) annotation (Line(points={{
          -84,71.58},{-84,96},{8,96},{8,84}}, color={0,0,127}));
  connect(BoundaryEast.ports[1], InfeltrationEast.port_a) annotation (Line(
        points={{-60,-30},{-56,-30},{-56,-28},{-52,-28}}, color={0,127,255}));
  connect(InfeltrationEast.port_b, volIn.ports[1])
    annotation (Line(points={{-32,-28},{-1,-28},{-1,8}}, color={0,127,255}));
  connect(BoundaryRoof.ports[1], InfeltrationRoof.port_b)
    annotation (Line(points={{0,62},{0,52}}, color={0,127,255}));
  connect(InfeltrationRoof.port_a, volIn.ports[2])
    annotation (Line(points={{0,32},{0,8},{1,8}}, color={0,127,255}));
   annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-120,-60},{80,
            100}}), graphics={
        Rectangle(
          extent={{-42,40},{40,-40}},
          lineColor={135,135,135},
          lineThickness=1)}),
experiment(
      StopTime=604800,
      Interval=3600,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Test of the air infiltration driven by the wind in one room.</p>
<ul>
<li>One room of 62.5 m&sup3; (<code>volIn</code>, <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>), perfectly mixed. The room is adiabatic (its heat port is not connected): its temperature and humidity only change with the incoming outdoor air.</li>
<li>Weather file H2b (RT2012), read by <code>meteofileIAQ</code> (<a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.MeteofileIAQ\">MeteofileIAQ</a>): wind speed and direction, atmospheric pressure, outdoor temperature and humidity.</li>
<li><code>windEffectFacade</code> (<a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.WindEffectFacade\">WindEffectFacade</a>) computes the outdoor pressure on the facades and on the roof, with the Swami and Chandra method (<code>CPMETH = 0</code>) for a building of 6 m &times; 4 m whose length is oriented East-West (<code>PLNB = 90</code>).</li>
<li>Two outdoor boundaries, on the East facade (<code>BoundaryEast</code>) and on the roof (<code>BoundaryRoof</code>), with this pressure and the outdoor temperature and humidity.</li>
<li>Two leaks of 10 cm&sup2; (<code>InfeltrationEast</code>, <code>InfeltrationRoof</code>, IBPSA <a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.Orifice\">Orifice</a>) connect them to the room.</li>
</ul>
<p>The pressure difference between the East facade and the roof drives air through the room: it enters on the side with the higher pressure and leaves through the other one.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>AirType</code> is <code>Pure_Air</code> (no pollutant): the example tests air flows and humidity only.</li>
<li>To compare the methods for the pressure coefficients, change <code>windEffectFacade.CPMETH</code> (0: Swami and Chandra, 1: RT2000, 2: Liddament); see <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.WindEffectFacade\">WindEffectFacade</a>.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
none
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
    Icon(coordinateSystem(extent={{-120,-60},{80,100}})));
end WindEffect;
