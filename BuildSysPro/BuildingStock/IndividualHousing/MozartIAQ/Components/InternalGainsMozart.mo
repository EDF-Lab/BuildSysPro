within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components;
model InternalGainsMozart
  "Internal gains of each room of the house"

  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Ch3apports_internes
    annotation (Placement(transformation(extent={{-18,-36},{-6,-24}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Ch2apports_internes
    annotation (Placement(transformation(extent={{-18,-22},{-6,-10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Ch1apports_internes
    annotation (Placement(transformation(extent={{-18,-8},{-6,4}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Kitchenapports_internes
    annotation (Placement(transformation(extent={{-18,44},{-6,56}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow LivingRoomapports_internes
    annotation (Placement(transformation(extent={{-18,60},{-6,72}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Bathroomapports_internes
    annotation (Placement(transformation(extent={{-18,10},{-6,22}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Entranceapports_internes
    annotation (Placement(transformation(extent={{-18,26},{-6,38}})));
  Modelica.Blocks.Interfaces.RealInput LivingRoom annotation (Placement(
        transformation(extent={{-140,56},{-100,96}}), iconTransformation(
          extent={{-118,78},{-100,96}})));
  Modelica.Blocks.Interfaces.RealInput Kitchen annotation (Placement(
        transformation(extent={{-140,26},{-100,66}}), iconTransformation(
          extent={{-118,48},{-100,66}})));
  Modelica.Blocks.Interfaces.RealInput Entrance annotation (Placement(
        transformation(extent={{-140,-8},{-100,32}}), iconTransformation(
          extent={{-118,18},{-100,36}})));
  Modelica.Blocks.Interfaces.RealInput Bathroom annotation (Placement(
        transformation(extent={{-140,-36},{-100,4}}), iconTransformation(
          extent={{-118,-12},{-100,6}})));
  Modelica.Blocks.Interfaces.RealInput Room1 annotation (Placement(
        transformation(extent={{-140,-64},{-100,-24}}), iconTransformation(
          extent={{-118,-42},{-100,-24}})));
  Modelica.Blocks.Interfaces.RealInput Room2 annotation (Placement(
        transformation(extent={{-140,-94},{-100,-54}}), iconTransformation(
          extent={{-118,-72},{-100,-54}})));
  Modelica.Blocks.Interfaces.RealInput Room3 annotation (Placement(
        transformation(extent={{-140,-122},{-100,-82}}), iconTransformation(
          extent={{-118,-100},{-100,-82}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Livingroom
    annotation (Placement(transformation(extent={{100,78},{120,98}}),
        iconTransformation(extent={{100,78},{120,98}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Kitchen_q
    annotation (Placement(transformation(extent={{100,50},{120,70}}),
        iconTransformation(extent={{100,50},{120,70}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Entrance_q
    annotation (Placement(transformation(extent={{94,10},{114,30}}),
        iconTransformation(extent={{100,22},{120,42}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Bathroom_q
    annotation (Placement(transformation(extent={{94,-20},{114,0}}),
        iconTransformation(extent={{100,-6},{120,14}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Ch1_q
    annotation (Placement(transformation(extent={{94,-42},{114,-22}}),
        iconTransformation(extent={{100,-34},{120,-14}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Ch2_q
    annotation (Placement(transformation(extent={{94,-74},{114,-54}}),
        iconTransformation(extent={{100,-66},{120,-46}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Ch3_q
    annotation (Placement(transformation(extent={{94,-96},{114,-76}}),
        iconTransformation(extent={{100,-98},{120,-78}})));
  Modelica.Blocks.Math.Gain prorata_surfaceLivingRoom(k=1.2*2*36.5/90)
                                                                 annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-61,73})));
  Modelica.Blocks.Math.Gain prorata_surfaceKitchen(k=1.2*2*9.5175/90)
                                                                annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-63,49})));
  Modelica.Blocks.Math.Gain prorata_surfaceEntrance(k=1.2*2*14.31/90)
                                                                annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-63,21})));
  Modelica.Blocks.Math.Gain prorata_surfaceBathroom(k=1.2*2*7.155/90)
                                                                annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-61,-7})));
  Modelica.Blocks.Math.Gain prorata_surfaceRoom1(k=1.2*2*10.935/90)
                                                              annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-61,-33})));
  Modelica.Blocks.Math.Gain prorata_surfaceRoom2(k=1.2*2*11.375/90)
                                                              annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-61,-53})));
  Modelica.Blocks.Math.Gain prorata_surfaceRoom3(k=1.2*2*10.125/90)
                                                              annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-65,-93})));
equation
  connect(LivingRoomapports_internes.port, Livingroom) annotation (Line(
        points={{-6,66},{0,66},{0,88},{110,88}}, color={191,0,0}));
  connect(Kitchenapports_internes.port, Kitchen_q)
    annotation (Line(points={{-6,50},{110,50},{110,60}}, color={191,0,0}));
  connect(Entranceapports_internes.port, Entrance_q) annotation (Line(points=
          {{-6,32},{24,32},{24,26},{104,26},{104,20}}, color={191,0,0}));
  connect(Bathroomapports_internes.port, Bathroom_q) annotation (Line(points=
          {{-6,16},{22,16},{22,2},{104,2},{104,-10}}, color={191,0,0}));
  connect(Ch1apports_internes.port, Ch1_q) annotation (Line(points={{-6,-2},{
          34,-2},{34,-24},{104,-24},{104,-32}}, color={191,0,0}));
  connect(Ch2apports_internes.port, Ch2_q) annotation (Line(points={{-6,-16},
          {2,-16},{2,-24},{2,-44},{104,-44},{104,-64}}, color={191,0,0}));
  connect(Ch3apports_internes.port, Ch3_q) annotation (Line(points={{-6,-30},
          {-6,-30},{-6,-36},{-6,-86},{104,-86}}, color={191,0,0}));
  connect(LivingRoom, prorata_surfaceLivingRoom.u) annotation (Line(points={{
          -120,76},{-94,76},{-94,73},{-67,73}}, color={0,0,127}));
  connect(LivingRoomapports_internes.Q_flow, prorata_surfaceLivingRoom.y)
    annotation (Line(points={{-18,66},{-36,66},{-36,73},{-55.5,73}}, color={0,
          0,127}));
  connect(Kitchen, prorata_surfaceKitchen.u) annotation (Line(points={{-120,
          46},{-94,46},{-94,49},{-69,49}}, color={0,0,127}));
  connect(Kitchenapports_internes.Q_flow, prorata_surfaceKitchen.y)
    annotation (Line(points={{-18,50},{-38,50},{-38,49},{-57.5,49}}, color={0,
          0,127}));
  connect(prorata_surfaceEntrance.y, Entranceapports_internes.Q_flow)
    annotation (Line(points={{-57.5,21},{-52,21},{-52,20},{-48,20},{-48,32},{
          -18,32}}, color={0,0,127}));
  connect(Entrance, prorata_surfaceEntrance.u) annotation (Line(points={{-120,
          12},{-102,12},{-102,20},{-82,20},{-70,20},{-70,21},{-69,21}}, color=
         {0,0,127}));
  connect(Bathroom, prorata_surfaceBathroom.u) annotation (Line(points={{-120,
          -16},{-94,-16},{-94,-7},{-67,-7}}, color={0,0,127}));
  connect(Bathroomapports_internes.Q_flow, prorata_surfaceBathroom.y)
    annotation (Line(points={{-18,16},{-36,16},{-36,-7},{-55.5,-7}}, color={0,
          0,127}));
  connect(Room1, prorata_surfaceRoom1.u) annotation (Line(points={{-120,-44},
          {-94,-44},{-94,-33},{-67,-33}}, color={0,0,127}));
  connect(Room2, prorata_surfaceRoom2.u) annotation (Line(points={{-120,-74},
          {-86,-74},{-86,-53},{-67,-53}}, color={0,0,127}));
  connect(prorata_surfaceRoom1.y, Ch1apports_internes.Q_flow) annotation (
      Line(points={{-55.5,-33},{-32,-33},{-32,-2},{-18,-2}}, color={0,0,127}));
  connect(prorata_surfaceRoom2.y, Ch2apports_internes.Q_flow) annotation (
      Line(points={{-55.5,-53},{-30,-53},{-30,-16},{-18,-16}}, color={0,0,127}));
  connect(prorata_surfaceRoom3.u, Room3) annotation (Line(points={{-71,-93},{
          -71,-99.5},{-120,-99.5},{-120,-102}}, color={0,0,127}));
  connect(prorata_surfaceRoom3.y, Ch3apports_internes.Q_flow) annotation (
      Line(points={{-59.5,-93},{-44,-93},{-44,-94},{-28,-94},{-28,-30},{-18,
          -30}},           color={0,0,127}));
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>InternalGainsMozart sends internal heat gains to the 7 zones of the multizone Mozart house. Each input is multiplied by a coefficient proportional to the floor area S of the room, and injected as a heat flow into the heat port of the room:</p>
<p>Q<sub>room</sub> = k<sub>room</sub> &middot; u<sub>room</sub>, &nbsp; with k<sub>room</sub> = 1.2 &times; 2 &times; S<sub>room</sub> / 90</p>
<ul>
<li>Living room: S = 36.5 m&sup2;</li>
<li>Kitchen: 9.52 m&sup2;</li>
<li>Entrance: 14.31 m&sup2;</li>
<li>Bathroom: 7.16 m&sup2;</li>
<li>Bedroom 1: 10.94 m&sup2;</li>
<li>Bedroom 2: 11.38 m&sup2;</li>
<li>Bedroom 3: 10.13 m&sup2;</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Inputs <code>LivingRoom</code>, <code>Kitchen</code>, <code>Entrance</code>, <code>Bathroom</code>, <code>Room1</code>, <code>Room2</code>, <code>Room3</code>: gain profile of each room.</li>
<li>Outputs (heat ports) <code>Livingroom</code>, <code>Kitchen_q</code>, <code>Entrance_q</code>, <code>Bathroom_q</code>, <code>Ch1_q</code>, <code>Ch2_q</code>, <code>Ch3_q</code>: connect them to the heat ports of the zones of <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a> (<code>T_int_living</code>, <code>T_int_kitchen</code>, ...).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The coefficients are fixed in the model (not parameters).</li>
<li>The gains are injected into the air of each zone (convective gains only).</li>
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
<li>2024, Hasan Sayegh: Initial implementation of the InternalGainsMozart model.</li>
</ul>
</html>"),
  Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={
        Line(
          points={{-60,-20},{40,-20}},
          color={191,0,0},
          thickness=0.5),
        Line(points={{-60,20},{40,20}},
                                      color={191,0,0}),
        Line(
          points={{-80,0},{-60,-20}},
          color={191,0,0},
          thickness=0.5),
        Line(
          points={{-80,0},{-60,20}},
          color={191,0,0},
          thickness=0.5),
        Polygon(
          points={{40,0},{40,40},{70,20},{40,0}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{40,-40},{40,0},{70,-20},{40,-40}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{70,40},{90,-40}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Text(extent={{-140,110},{140,50}}, textString="%name")}),
      Diagram(coordinateSystem(preserveAspectRatio=false)));
end InternalGainsMozart;
