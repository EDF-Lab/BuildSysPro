within BuildSysPro.Systems.Distribution.Examples;
model TesterJunctions
  BuildSysPro.Systems.Distribution.Junction2Input junction2Input
    annotation (Placement(transformation(extent={{-26,28},{36,84}})));
  BuildSysPro.Systems.Distribution.Junction1Input junction1Input
    annotation (Placement(transformation(extent={{30,-72},{88,-10}})));
  Modelica.Blocks.Sources.Constant const(k=55 + 273.15)
    annotation (Placement(transformation(extent={{-170,-32},{-140,-2}})));
  Modelica.Blocks.Sources.Constant const1(k=0.1)
    annotation (Placement(transformation(extent={{-160,-78},{-130,-48}})));
  Modelica.Blocks.Sources.Constant const2(k=55 + 273.15)
    annotation (Placement(transformation(extent={{-100,60},{-70,90}})));
  Modelica.Blocks.Sources.Constant const3(k=35 + 273.15)
    annotation (Placement(transformation(extent={{76,-8},{46,22}})));
equation
  connect(const2.y, junction2Input.WaterIn[1]) annotation (Line(points={{-68.5,75},
          {-40,75},{-40,54.74},{-26.62,54.74}}, color={0,0,127}));
  connect(const3.y, junction2Input.WaterIn1[1])
    annotation (Line(points={{44.5,7},{5,7},{5,26.18}}, color={0,0,127}));
  connect(const1.y, junction2Input.WaterIn1[2]) annotation (Line(points={{-128.5,
          -63},{-58,-63},{-58,18},{4,18},{4,22},{5,22},{5,27.58}}, color={0,0,127}));
  connect(const1.y, junction2Input.WaterIn[2]) annotation (Line(points={{-128.5,
          -63},{-58,-63},{-58,18},{-34,18},{-34,56.14},{-26.62,56.14}}, color={0,0,
          127}));
  connect(junction1Input.WaterIn[2], const1.y) annotation (Line(points={{29.42,-40.845},
          {-128.5,-40.845},{-128.5,-63}},        color={0,0,127}));
  connect(junction1Input.WaterIn[1], const.y) annotation (Line(points={{29.42,-42.395},
          {-16,-42.395},{-16,-17},{-138.5,-17}},        color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end TesterJunctions;
