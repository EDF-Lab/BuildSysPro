within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model Planning
  parameter Real table[:, :] = [0, 273.15 + 19; 9, 273.15 + 19; 16, 273.15 + 19];
  parameter Real time_loop = 24 "hours";
  Modelica.Blocks.Interfaces.RealOutput setpoint "[K]" annotation (Placement(transformation(extent={{80,-12},{100,8}})));
  Modelica.Blocks.Tables.CombiTable1Ds   combiTimeTable1(
    tableOnFile=false,
    table=table,
    verboseRead=false,
    smoothness=Modelica.Blocks.Types.Smoothness.ConstantSegments,
    columns={2},
    extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint)
                     annotation (Placement(transformation(extent={{-14,-6},{6,14}},
                           rotation=0)));
public
  Modelica.Blocks.Sources.RealExpression Temps(y=mod(time/3600, time_loop))
    annotation (Placement(transformation(extent={{-86,-6},{-54,14}})));
equation
  connect(Temps.y, combiTimeTable1.u) annotation (Line(points={{-52.4,4},{-16,4}}, color={0,0,127}));
  connect(combiTimeTable1.y[1], setpoint) annotation (Line(points={{7,4},{74,4},{74,-2},{90,-2}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                Rectangle(
        extent={{-100,-100},{100,100}},
        lineColor={0,0,127},
        fillColor={255,255,255},
        fillPattern=FillPattern.Solid),
    Rectangle(lineColor={255,255,255},
      fillColor={255,215,136},
      fillPattern=FillPattern.Solid,
      extent={{-50,-60},{0,60}}),
    Line(points={{-50,-60},{-50,60},{50,60},{50,-60},{-50,-60},{-50,-30},{50,-30},{50,0},{-50,0},{-50,30},{50,30},{50,60},{0,60},{0,-61}}),
        Text(
          extent={{-54,92},{0,68}},
          textColor={28,108,200},
          textString="Hour"),
        Text(
          extent={{-2,92},{44,68}},
          textColor={28,108,200},
          textString="°K"),            Text(
        extent={{-144,142},{156,102}},
        textString="%name",
        textColor={0,0,255})}),                                  Diagram(coordinateSystem(preserveAspectRatio=false)));
end Planning;
