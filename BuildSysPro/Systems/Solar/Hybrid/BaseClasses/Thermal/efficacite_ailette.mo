within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.Thermal;
model efficacite_ailette "fin efficiency"

  //Model parameters

  parameter Modelica.Units.SI.Area surface=1 "exchange surface";
  parameter Modelica.Units.SI.ThermalConductivity k=400
    "conductivity of the fin";
  parameter Modelica.Units.SI.Length delta=0.0002 "thickness of the fin";
  parameter Modelica.Units.SI.Length longueur=0.1 "fin length";

protected
  Real m;

public
  Modelica.Blocks.Interfaces.RealInput Q
    "heat losses (to the outside and through the insulator)"
    annotation (Placement(transformation(extent={{-120,0},{-80,40}}),
        iconTransformation(extent={{-80,0},{-40,40}})));
  Modelica.Blocks.Interfaces.RealInput y
    "temperature difference with the outside temperature"
    annotation (Placement(transformation(extent={{-120,-40},{-80,0}}),
        iconTransformation(extent={{-80,-40},{-40,0}})));
  Modelica.Blocks.Interfaces.RealOutput eff "fin efficiency"
    annotation (Placement(transformation(extent={{90,-10},{110,10}}),
        iconTransformation(extent={{60,-10},{80,10}})));

equation
  m= if noEvent( y>0 or y<0) then (if noEvent(Q>0) then (if noEvent(abs(Q)/(surface*abs(y)*k*delta)<100) then sqrt(abs(Q)/(surface*abs(y)*k*delta)) else 10) else 0) else       Modelica.Constants.inf;
  eff= if noEvent(m>0)  then tanh(m*longueur)/(m*longueur) else 1;
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                               graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Polygon(
          points={{-40,60},{-40,-60},{-20,-40},{-20,80},{-40,60}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={218,73,36},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-34,10},{28,0}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-34,10},{28,10},{36,12},{-24,12},{-34,10}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{28,0},{28,10},{36,12},{36,2},{28,0}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
          Text(
          extent={{-26,34},{28,-22}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="eta_ailette")}),
    Documentation(info="<html>
<p><i><b>Fin efficiency</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p>According to the energy balance made on the fin, the efficiency of a standard straight and rectangular fin is:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/efficacite_ailette.png\" alt=\"F=tanh(m*longueur)/(m*longueur)\"/></p>
<p>with</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/m_efficacite_ailette.png\" alt=\"m=sqrt(U_L/(k*delta))\"/></p>
<p><i>U</i><sub>L</sub> is the coefficient describing heat losses to the outside</p>
<p>k is the thermal conductivity of the fin</p>
<p>&delta; is the thickness of the fin</p>
<p>longueur is the length of the fin</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p><br>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006, p. 257</p>
<p><br><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end efficacite_ailette;
