within BuildSysPro.EnergyUsage.SwimmingPool.Components;
model FiltrationPump "Filtration pump model"

  parameter Modelica.Units.SI.Time duration(displayUnit="h") = 12*3600
    "Operation duration of the pump";
  parameter Modelica.Units.SI.Time startTime(displayUnit="h") = 8*3600
    "Start time of the pump during the operating period";
  parameter Modelica.Units.SI.Power Pnom=1000
    "Nominal electric power of the pump";

  Modelica.Blocks.Sources.RealExpression PPump(y=Pnom*PumpOperatingPeriod.y*
        PoolOperatingPeriod) "Pump power [W]" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-22,42})));
  BuildSysPro.Utilities.Analysis.TimeIntegral intPower
    "Electrical pump consumption [kWh]"
    annotation (Placement(transformation(extent={{6,34},{22,50}})));
  Modelica.Blocks.Sources.Pulse PumpOperatingPeriod(
    period(displayUnit="d") = 86400,
    offset=0,
    width=duration/(24*3600)*100,
    startTime(displayUnit="h") = startTime) "Operating hours of the pump"
    annotation (Placement(transformation(extent={{-90,66},{-78,78}})));
  Modelica.Blocks.Interfaces.RealInput PoolOperatingPeriod
    "1 if the swimming pool is in service, else 0"
    annotation (Placement(transformation(extent={{-120,-10},{-80,30}})));
  Modelica.Blocks.Interfaces.RealOutput P "Pump power [W]" annotation (Placement(
        transformation(extent={{86,32},{106,52}}), iconTransformation(extent={{86,
            32},{106,52}})));
  Modelica.Blocks.Interfaces.RealOutput C "Pump consumption [kWh]" annotation (
      Placement(transformation(extent={{86,-70},{106,-50}}), iconTransformation(
          extent={{86,-70},{106,-50}})));
  Modelica.Blocks.Sources.RealExpression consumption(y=intPower.It/1000) "kWh"
          annotation (Placement(transformation(extent={{36,-68},{56,-48}})));
equation
  connect(PPump.y, intPower.u)
    annotation (Line(points={{-11,42},{4.4,42}}, color={0,0,127}));
  connect(P, P) annotation (Line(points={{96,42},{93,42},{96,42}},
        color={0,0,127}));
  connect(intPower.Integral, P) annotation (Line(points={{23.6,46.8},{60,46.8},
          {60,42},{96,42}}, color={0,0,127}));
  connect(consumption.y, C)
    annotation (Line(points={{57,-58},{96,-58},{96,-60}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-4,76},{98,-88}},
          lineColor={95,95,95},
          fillColor={255,255,170},
          fillPattern=FillPattern.CrossDiag),
        Line(
          points={{-100,56},{-4,56}},
          color={0,128,255},
          thickness=1),
        Line(
          points={{-72,-80},{-4,-80}},
          color={0,128,255},
          thickness=1),
        Ellipse(
          extent={{-18,72},{-52,42}},
          lineColor={0,128,255},
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-44,70},{-18,58},{-44,44},{-44,70}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-72,-80},{-72,40}},
          color={0,128,255},
          thickness=1),
        Line(
          points={{-100,40},{-72,40}},
          color={0,128,255},
          thickness=1)}),                   Diagram(coordinateSystem(
          preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Vincent Magnaudeix 04/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end FiltrationPump;
