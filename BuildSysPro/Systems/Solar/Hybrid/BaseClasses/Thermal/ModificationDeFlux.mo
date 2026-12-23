within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.Thermal;
model ModificationDeFlux "flux modification"

  Modelica.Units.SI.HeatFlowRate Q_flow "Heat flow rate from port_a -> port_b";

public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
     Placement(transformation(extent={{-100,-10},{-80,10}}, rotation=0)));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
     Placement(transformation(extent={{80,-10},{100,10}}, rotation=0)));
  Modelica.Blocks.Interfaces.RealInput facteur "Flow reduction factor"
                                               annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,100})));
equation
  port_a.T = port_b.T;
  port_a.Q_flow = Q_flow;
  port_b.Q_flow = -facteur*Q_flow;
  annotation (Documentation(info="<html>
<p><i><b>Flux modification</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p>Model that allows imposing a modification of a flux crossing a thermal dipole (multiplication by a factor)</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><br><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"),
Icon(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,100}}),
     graphics={
        Polygon(
          points={{-80,80},{-80,-80},{80,-40},{80,40},{-80,80}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-74,22},{-20,-24}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.CrossDiag,
          textString="FLUX"),
        Text(
          extent={{52,12},{76,-12}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.CrossDiag,
          textString="flux"),
        Line(
          points={{-2,26},{32,-2},{0,-32}},
          color={0,0,0},
          smooth=Smooth.None,
          thickness=0.5)}),
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,100}}),
            graphics));
end ModificationDeFlux;
