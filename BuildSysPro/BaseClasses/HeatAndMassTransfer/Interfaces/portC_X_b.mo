within BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces;
connector portC_X_b
  extends BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.port_C_X
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
  annotation (Icon(graphics={Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          lineThickness=0.5), Rectangle(
          extent={{-80,80},{80,-80}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Sphere)}), Diagram(graphics={
                              Rectangle(
          extent={{-52,52},{50,-50}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Sphere)}),
              Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>portC_X_b is identical to <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.port_C_X\">port_C_X</a>: only the icon differs (filled grey square). The _a / _b names only follow the Modelica convention (as <code>HeatPort_a</code> / <code>HeatPort_b</code>): they have no physical meaning, and any two IAQ ports can be connected together, including two _a ports (e.g. the room and the inner face of a wall).</p>
<p>It is used for example for <code>portC_b1</code> of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>, <code>port</code> of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.Prescribed_CX\">Prescribed_CX</a>, <code>port_IAQ_ext</code> (outer face) of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a> and <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>, and the output port of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.CXFlowSensor\">CXFlowSensor</a>.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>See <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.port_C_X\">port_C_X</a>.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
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
end portC_X_b;
