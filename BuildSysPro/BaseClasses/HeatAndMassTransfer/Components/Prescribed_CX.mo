within BuildSysPro.BaseClasses.HeatAndMassTransfer.Components;
model Prescribed_CX

   //Medium
  //********************************************//
   replaceable package Medium =
      Modelica.Media.Interfaces.PartialMedium                           "Medium in the component"
       annotation (Dialog(tab="General",group="General parameters"), choicesAllMatching = true);

  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b port(
      redeclare each package Medium = Medium)
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));
   Modelica.Blocks.Interfaces.RealInput mC[Medium.nC] annotation (Placement(transformation(
           extent={{-140,-80},{-100,-40}}))); //[Medium.nC]
  Modelica.Blocks.Interfaces.RealInput mX[Medium.nXi] annotation (Placement(transformation(
          extent={{-140,40},{-100,80}})));//[Medium.nXi]
equation
  for i in 1:Medium.nC loop
    port.mC[i] =mC[i];
  end for;

   for i in 1:Medium.nXi loop
     port.mX[i] =mX[i];
   end for;
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Prescribed_CX imposes the pollutant concentrations <code>mC</code> and the water vapour density <code>mX</code> on an IAQ port (<code>port</code>): <code>port.mC = mC</code> and <code>port.mX = mX</code>. As a prescribed temperature does for heat, it imposes these values whatever the flows exchanged through the port, which are set by the connected component.</p>
<p>In <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.PartialMixingVolume_C_X\">PartialMixingVolume_C_X</a>, it gives the room concentrations to the surface models, through <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.CXFlowSensor\">CXFlowSensor</a>.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Redeclare <code>Medium</code> with the medium of the model.</li>
<li><code>mC</code>: concentration of each pollutant [kg/m&sup3;], in the order of the medium (<code>AirType.pollutants_list</code>). <code>mX</code>: water vapour density [kg/m&sup3;].</li>
<li>Connect <code>port</code> to the surface model, e.g. to test <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a> with imposed concentrations.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The inputs are densities [kg/m&sup3;], not mass fractions [kg/kg].</li>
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
<li>2024, Hasan Sayegh: Initial implementation of the Prescribed_CX model.</li>
</ul>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
            100,100}}), graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          pattern=LinePattern.None,
          fillColor={244,125,35},
          fillPattern=FillPattern.Sphere,
          lineColor={0,0,0}),
        Line(
          points={{-102,0},{64,0}},
          color={191,0,0},
          thickness=0.5),
        Text(
          extent={{24,-2},{-76,-102}},
          textColor={0,0,0},
          textString="X C"),
        Text(
          extent={{-150,150},{150,110}},
          textString="%name",
          textColor={0,0,255}),
        Polygon(
          points={{50,-20},{50,20},{90,0},{50,-20}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid)}));
end Prescribed_CX;
