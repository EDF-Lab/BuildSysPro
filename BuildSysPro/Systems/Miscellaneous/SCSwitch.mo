within BuildSysPro.Systems.Miscellaneous;
model SCSwitch
  extends BuildSysPro.BaseClasses.HeatTransfer.Interfaces.Element1D;
  import      Modelica.Units.SI;

  parameter SI.ThermodynamicTemperature Tmin(displayUnit="degC")=
       295.15
    "Minimum temperature from which the exchanger is started";
  parameter Modelica.Units.NonSI.Time_day Debut=180
    "Day when the exchanger is started";
  parameter Modelica.Units.NonSI.Time_day Fin=270
    "Day when the exchanger is stopped";
  parameter Modelica.Units.NonSI.Time_hour Periode=3
    "Minimum operating time of the exchanger (h)";

  input Real t0=0 "Time in seconds at t=0";
  //parameter SI.Conversions.NonSIunits.Time_day d0=1 "Day of the year at t=0";
  //parameter SI.Conversions.NonSIunits.Time_hour h0=0 "Hour at t=0";

  Boolean ON "True if the exchanger is in operation";
  SI.ThermodynamicTemperature Tzone;
  Modelica.Units.NonSI.Time_day d;
  Modelica.Units.NonSI.Time_hour heure;
  Modelica.Blocks.Interfaces.RealInput u
    annotation (Placement(transformation(extent={{-118,32},{-82,68}}),
        iconTransformation(extent={{-100,26},{-80,46}})));
  Modelica.Blocks.Interfaces.RealOutput y
   annotation (Placement(transformation(extent={{80,36},{114,70}}),
        iconTransformation(extent={{80,24},{100,44}})));
  Modelica.Blocks.Interfaces.RealInput Tmesure "Measured temperature"
                                                annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={6,-50}), iconTransformation(
        extent={{-11,-11},{11,11}},
        rotation=90,
        origin={-3,-35})));
algorithm

// day of the year
  d :=BuildSysPro.Utilities.Time.Date(t0=t0, t=time);

// Hour of the day
  heure :=BuildSysPro.Utilities.Time.Hour(t0=t0, t=time);

  when sample(0, Periode*3600) then
    ON := d > Debut and d < Fin and Tmesure >= Tmin;
  end when;

equation
  Tzone = port_b.T;
  if ON then
    dT = 0;
    y = u;
  else
    Q_flow = 0;
    y = 0;
  end if;

  annotation (Diagram(coordinateSystem(preserveAspectRatio=true, extent=
           {{-80,-60},{80,60}}),
                      graphics), Icon(coordinateSystem(
          preserveAspectRatio=true, extent={{-80,-60},{80,60}}),
                                      graphics={
                                          Text(
          extent={{-82,80},{78,60}},
          lineColor={0,0,0},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          textString="%name"),
        Line(
          points={{-66,22},{-44,22},{-22,22}},
          color={0,0,0},
          smooth=Smooth.None),
        Ellipse(
          extent={{-22,24},{-18,20}},
          lineColor={0,0,0},
          lineThickness=0),
        Line(
          points={{-18,24},{12,34}},
          color={0,0,0},
          thickness=0,
          smooth=Smooth.None),
        Rectangle(
          extent={{-78,46},{-64,-16}},
          lineColor={0,0,0},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={135,135,135}),
        Line(
          points={{8,22},{44,22},{66,22}},
          color={0,0,0},
          smooth=Smooth.None),
        Rectangle(
          extent={{64,46},{78,-16}},
          lineColor={0,0,0},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={135,135,135}),             Rectangle(
          extent={{-78,54},{78,-24}},
          lineColor={0,0,0},
          lineThickness=0.2)}),
    Documentation(info="<html>
<p><i><b>Switch - All-or-nothing controller to cut the connection between inputs and outputs when below a setpoint temperature and within an authorized cooling period.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>Operation :</b> </p>
<p>At the end of each period defined by the &laquo; Periode &raquo; parameter, the controller checks the following two criteria: </p>
<p><ul>
<li>The day for which we are simulating is between &laquo; Debut &raquo; (included) and &laquo; Fin &raquo; (excluded). </li>
<li>The temperature Tmesure (real type input to be indicated in K) is greater than &laquo; Tmin &raquo;. If both criteria are true, then the system starts. Otherwise, it does not start or it stops. </li>
</ul></p>
<p>If the switch is <u>closed</u>, there is equality between the temperatures of the thermal ports and equality of the two real inputs/outputs</p>
<p>If the switch is <u>open</u>, no flow circulates between the two ports and the output y is forced to 0</p>
<p><h4>The parameters related to the controller are : </h4></p>
<p><ul>
<li>Tmin : Minimum temperature from which the exchanger is started </li>
<li>Debut : Day when the exchanger is started (counted in number of days elapsed since January 1st) </li>
<li>Fin : Day when the exchanger is stopped (counted in number of days elapsed since January 1st) </li>
<li>Periode : Minimum operating time of the exchanger  </li>
</ul></p>
<p><u><b>Bibliography</b></u></p>
<p>Internship report Pengfei Gong, Sky sensor - Building cooling solutions exploiting environmental resources, 2012</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model (Consistent dynamic behavior) - Pengfei Gong &amp; Aurélie Kaemmerlen 09/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Pengfei GONG, Aurélie KAEMMERLEN, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>"));
end SCSwitch;
