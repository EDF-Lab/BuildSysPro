within BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors;
model CXFlowSensor "Air components flow rate sensor"
  extends Modelica.Icons.RoundSensor;

     replaceable package Medium =
      Modelica.Media.Interfaces.PartialMedium                             "Medium in the component"
      annotation (Dialog(tab="General",group="General parameters"), choicesAllMatching = true);
      parameter Modelica.Units.SI.Volume fluidVolume "Volume";

   Modelica.Blocks.Interfaces.RealOutput mC_flow[Medium.nC]
     "Mass flow of traces from port_a to port_b as output signal" annotation (Placement(
         transformation(
         origin={-60,-110},
         extent={{-10,-10},{10,10}},
         rotation=270), iconTransformation(
         extent={{-10,-10},{10,10}},
         rotation=270,
         origin={-60,-110})));
  Modelica.Blocks.Interfaces.RealOutput mX_flow[Medium.nXi]
    "Mass flow of moisture from port_a to port_b as output signal" annotation (Placement(
        transformation(
        origin={60,-110},
        extent={{-10,-10},{10,10}},
        rotation=270), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={60,-110})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_a portC_X_a1(
      redeclare each package Medium = Medium)
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b portC_X_b1(
      redeclare each package Medium = Medium)
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));
equation
  portC_X_a1.mC[:] = portC_X_b1.mC[:];
  portC_X_a1.mC_flow[:] + portC_X_b1.mC_flow[:] = fill(0, Medium.nC);
   mC_flow[:] =portC_X_a1.mC_flow[:];

  portC_X_a1.mX[:] = portC_X_b1.mX[:];
  portC_X_a1.mX_flow[:] + portC_X_b1.mX_flow[:] = fill(0, Medium.nXi);
   mX_flow[:] =portC_X_a1.mX_flow[:];
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
            100,100}}), graphics={
        Line(points={{-70,0},{-90,0}}, color={191,0,0}),
        Line(points={{70,0},{90,0}}, color={191,0,0}),
        Line(points={{0,-70},{0,-100}},color={0,0,127}),
        Text(
          extent={{-150,120},{150,80}},
          textString="%name",
          textColor={0,0,255}),
        Text(
          extent={{-30,-10},{30,-70}},
          textColor={64,64,64},
          textString="W")}),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>CXFlowSensor measures the pollutant and water vapour flows passing through an IAQ connection, as <code>HeatFlowSensor</code> does for heat. It is placed in series between two IAQ ports: the concentrations are the same on both sides and the flows pass through unchanged.</p>
<ul>
<li><code>mC_flow[Medium.nC]</code>: flow of each pollutant [kg/s];</li>
<li><code>mX_flow[Medium.nXi]</code>: flow of water vapour [kg/s].</li>
</ul>
<p>The flows are positive from <code>portC_X_a1</code> to <code>portC_X_b1</code>.</p>
<p>In <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.PartialMixingVolume_C_X\">PartialMixingVolume_C_X</a>, it measures the total flow exchanged with the surfaces connected to the room, which is then added to the mass balance of the room air.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Redeclare <code>Medium</code> with the medium of the model.</li>
<li><code>fluidVolume</code> is not used in the equations: any value can be given.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Used in <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>.</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the CXFlowSensor model.</li>
</ul>
</html>"));
end CXFlowSensor;
