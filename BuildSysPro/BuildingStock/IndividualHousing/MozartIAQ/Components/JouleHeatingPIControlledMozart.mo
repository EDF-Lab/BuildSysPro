within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components;
model JouleHeatingPIControlledMozart
  "les sept regulateur joule pour chaque pièce"

  JoulePIControlled Room2_jouleHeatingPIControlled(Pnom(displayUnit="W")=
         1000)
    annotation (Placement(transformation(extent={{-8,-42},{12,-22}})));
  JoulePIControlled Room1_jouleHeatingPIControlled(Pnom(displayUnit="W")=
         750)
    annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));
  JoulePIControlled Bathroom_jouleHeatingPIControlled(Pnom(displayUnit=
          "W") = 1500)
    annotation (Placement(transformation(extent={{-8,-14},{12,6}})));
  JoulePIControlled Entrance_jouleHeatingPIControlled(Pnom(displayUnit=
          "W") = 500)
    annotation (Placement(transformation(extent={{-8,16},{12,36}})));
  JoulePIControlled Kitchen_jouleHeatingPIControlled(Pnom(displayUnit="W")=
         750)
    annotation (Placement(transformation(extent={{-8,44},{12,64}})));
  JoulePIControlled Living_jouleHeatingPIControlled(Pnom(displayUnit="W")=
         2500)
    annotation (Placement(transformation(extent={{-8,72},{12,92}})));
  JoulePIControlled Room3_jouleHeatingPIControlled(Pnom(displayUnit="W")=
         1000)
    annotation (Placement(transformation(extent={{-8,-98},{12,-78}})));
  Modelica.Blocks.Interfaces.RealInput T_sp[7] annotation (Placement(
        transformation(extent={{-140,24},{-100,64}}), iconTransformation(extent=
           {{-140,24},{-100,64}})));
  Modelica.Blocks.Interfaces.RealInput T_int[7] annotation (Placement(
        transformation(extent={{-140,-62},{-100,-22}}), iconTransformation(
          extent={{-140,-76},{-100,-36}})));
  Modelica.Blocks.Interfaces.RealOutput y[7] annotation (Placement(
        transformation(extent={{100,-8},{120,12}}), iconTransformation(extent={{
            100,-8},{120,12}})));
equation
  connect(T_sp[1], Living_jouleHeatingPIControlled.T_sp) annotation (Line(
        points={{-120,26.8571},{-84,26.8571},{-84,48},{-84,86},{-84,84},
          {-9,84}},
        color={0,0,127}));
  connect(T_sp[2], Kitchen_jouleHeatingPIControlled.T_sp) annotation (Line(
        points={{-120,32.5714},{-86,32.5714},{-86,56},{-86,56},{-86,56},
          {-9,56}},
        color={0,0,127}));
  connect(T_sp[3], Bathroom_jouleHeatingPIControlled.T_sp) annotation (Line(
        points={{-120,44},{-104,44},{-104,40},{-90,40},{-90,-2},{-9,-2}}, color=
         {0,0,127}));
  connect(T_sp[4], Room1_jouleHeatingPIControlled.T_sp) annotation (Line(points={{-120,
          55.4286},{-90,55.4286},{-90,-58},{-11,-58}},       color={0,0,127}));
  connect(T_sp[5], Room2_jouleHeatingPIControlled.T_sp) annotation (Line(points={{-120,
          49.7143},{-98,49.7143},{-98,40},{-90,40},{-90,-30},{-9,-30}},
        color={0,0,127}));
  connect(T_sp[6], Room3_jouleHeatingPIControlled.T_sp) annotation (Line(points={{-120,
          61.1429},{-90,61.1429},{-90,-86},{-9,-86}},       color={0,0,127}));
  connect(T_sp[7], Entrance_jouleHeatingPIControlled.T_sp) annotation (Line(
        points={{-120,38.2857},{-120,38.2857},{-120,22},{-120,28},{-9,
          28}},
        color={0,0,127}));
  connect(T_int[1], Living_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-59.1429},{-70,-59.1429},{-70,80},{-9,80}}, color={0,127,0}));
  connect(T_int[2], Kitchen_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-53.4286},{-98,-53.4286},{-98,-40},{-62,-40},{-62,
          52},{-9,52}},
                color={0,127,0}));
  connect(T_int[3], Bathroom_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-42},{-46,-42},{-46,-6},{-9,-6}}, color={0,127,0}));
  connect(T_int[4], Room1_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-30.5714},{-42,-30.5714},{-42,-62},{-11,-62}}, color={0,127,
          0}));
  connect(T_int[5], Room2_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-36.2857},{-36,-36.2857},{-36,-34},{-9,-34}}, color={0,127,
          0}));
  connect(T_int[6], Room3_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-24.8571},{-84,-24.8571},{-84,-90},{-9,-90}}, color={0,127,
          0}));
  connect(T_int[7], Entrance_jouleHeatingPIControlled.T_int) annotation (Line(
        points={{-120,-47.7143},{-56,-47.7143},{-56,24},{-9,24}}, color={0,127,0}));
  connect(Living_jouleHeatingPIControlled.Pelec, y[1]) annotation (Line(points={{13,82},
          {46,82},{46,82},{46,82},{86,82},{86,-6.57143},{110,-6.57143}},
        color={0,0,127}));
  connect(Kitchen_jouleHeatingPIControlled.Pelec, y[2]) annotation (Line(points={{13,54},
          {86,54},{86,-3.71429},{110,-3.71429}},         color={0,0,127}));
  connect(Bathroom_jouleHeatingPIControlled.Pelec, y[3])
    annotation (Line(points={{13,-4},{110,-4},{110,2}}, color={0,0,127}));
  connect(Room1_jouleHeatingPIControlled.Pelec, y[4]) annotation (Line(points={{11,-60},
          {86,-60},{86,7.71429},{110,7.71429}},         color={0,0,127}));
  connect(Room2_jouleHeatingPIControlled.Pelec, y[5]) annotation (Line(points={{13,-32},
          {46,-32},{46,-30},{110,-30},{110,4.85714}},         color={0,0,127}));
  connect(Room3_jouleHeatingPIControlled.Pelec, y[6]) annotation (Line(points={{13,-88},
          {86,-88},{86,4},{86,10.5714},{110,10.5714}},         color={0,0,127}));
  connect(Entrance_jouleHeatingPIControlled.Pelec, y[7]) annotation (Line(
        points={{13,26},{46,26},{46,28},{86,28},{86,-0.857143},{110,-0.857143}},
        color={0,0,127}));
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>JouleHeatingPIControlledMozart is the electric heating of the 7 zones of the multizone Mozart house: one electric convector with PI control (<a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components.JoulePIControlled\">JoulePIControlled</a>) per room, sized to its heating load:</p>
<ul>
<li>Living room: 2500 W</li>
<li>Bathroom: 1500 W</li>
<li>Bedrooms 2 and 3: 1000 W each</li>
<li>Kitchen and bedroom 1: 750 W each</li>
<li>Entrance: 500 W</li>
</ul><p>It takes the temperature setpoints <code>T_sp[7]</code> and the indoor temperatures <code>T_int[7]</code>, and gives the electric powers <code>y[7]</code> [W].</p>

<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Order of the 7 inputs and outputs: [1] Living, [2] Kitchen, [3] Bathroom, [4] Room1, [5] Room2, [6] Room3, [7] Entrance (same order as <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components.internalSourcesMozart\">internalSourcesMozart</a>).</li>
<li><code>T_sp</code> and <code>T_int</code> must have the same unit (&deg;C or K).</li>
<li><code>y</code> is a power, not a heat port: connect each <code>y[i]</code> to a <code>PrescribedHeatFlow</code> on the heat port of the zone (<code>T_int_living</code>, ...).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The nominal powers are fixed in the model (not parameters).</li>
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
<li>2026, Jérôme Ferrari: Room order of <code>T_sp</code>, <code>T_int</code> and <code>y</code> changed to 1 Living, 2 Kitchen, 3 Bathroom, 4 Room1, 5 Room2, 6 Room3, 7 Entrance, as in <code>internalSourcesMozart</code> and the house.</li>
<li>2026, Hiba Ajib: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the JouleHeatingPIControlledMozart model.</li>
</ul>
</html>"),
  Icon(graphics={Bitmap(extent={{-98,98},{98,-98}}, fileName=
              "modelica://BuildSysPro/Resources/Images/convecteur.gif")}), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end JouleHeatingPIControlledMozart;
