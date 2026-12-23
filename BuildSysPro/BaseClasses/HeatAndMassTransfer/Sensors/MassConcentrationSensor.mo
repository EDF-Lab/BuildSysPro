within BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors;
model MassConcentrationSensor "Sensor for mass concentrations of trace and water vapor"

  extends Modelica.Icons.RoundSensor;

  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium
    "Medium model within the source"
    annotation (choicesAllMatching=true);

  Interfaces.portC_X_a port_C_X(redeclare package Medium = Medium) "IAQ Port"
    annotation (Placement(transformation(extent={{-10,-110},{10,-90}}), iconTransformation(extent={{-10,-110},{10,-90}})));

  Modelica.Blocks.Interfaces.RealOutput mC[Medium.nC]
    "Mass concentration of traces [kg/m3]"
    annotation (Placement(transformation(extent={{90,30},{110,50}}),
      iconTransformation(extent={{90,30},{110,50}})));
  Modelica.Blocks.Interfaces.RealOutput mX[Medium.nXi]
    "Mass concentration of water vapor [kg/m3]"
    annotation (Placement(transformation(extent={{90,-50},{110,-30}}),
      iconTransformation(extent={{90,-50},{110,-30}})));

equation

  // No flow of trace or water vapor through the sensor
  port_C_X.mC_flow[:] = fill(0, Medium.nC);
  port_C_X.mX_flow[:] = fill(0, Medium.nXi);

  // Extraction of mass concentrations
  mC[:]=port_C_X.mC[:];
  mX[:]=port_C_X.mX[:];

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Text(
          extent={{100,80},{60,60}},
          lineColor={0,0,0},
          textString="mC"),
        Text(
          extent={{100,-60},{60,-80}},
          lineColor={0,0,0},
          textString="mX")}),                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)),
              Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>MassConcentrationSensor reads the concentrations on an IAQ connector (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.port_C_X\">port_C_X</a>): <code>mC</code>, concentration of each pollutant [kg/m&sup3;], and <code>mX</code>, water vapour density [kg/m&sup3;]. It takes no flow (<code>mC_flow = 0</code>, <code>mX_flow = 0</code>), so it does not change the exchanges.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Redeclare <code>Medium</code> with the medium of the model. The outputs are in the order of the medium (gases first, then particles).</li>
<li>Connect <code>port_C_X</code> to <code>portC_X_a</code> of the room <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>. This port only exists if <code>use_C_flow_interaction = true</code> and the air profile has at least one pollutant; otherwise use <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor\">IAQSensor</a> on a fluid port.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Ideal sensor: it gives the value of the room air instantly, without the response delay of a real sensor..</li>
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
<li>2024, Hasan Sayegh: Initial implementation.</li>
</ul>
</html>"));
end MassConcentrationSensor;
