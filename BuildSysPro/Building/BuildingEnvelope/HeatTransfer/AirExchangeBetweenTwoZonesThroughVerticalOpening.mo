within BuildSysPro.Building.BuildingEnvelope.HeatTransfer;
model AirExchangeBetweenTwoZonesThroughVerticalOpening
  "Model of air energy exchange between zones through a vertical opening"
  parameter Real rho = 1.2 "Volumic mass in kg/m3";
  parameter Real Cp = 1005 "Specific heat capacity in J/(kg.K)";
  parameter Real h = 1 "Opening Height in m";
  parameter Real b = 1 "Opening width in m";
  parameter Real Cd = 0.65 "Discharge coefficient";
  Real Ta, Tb, Tm;
  Real qv;
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
      Placement(transformation(extent={{-120,-10},{-100,10}}),
        iconTransformation(extent={{-120,-10},{-100,10}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
      Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(
          extent={{100,-10},{120,10}})));
protected
  final parameter Real S = h*b "Surface in m2";
  constant Real g = 9.81;

equation
  Ta = port_a.T;
  Tb = port_b.T;
  Tm = (Ta+Tb)/2;

  qv = rho*Cd*S/3 * sqrt(g*h*abs(Ta-Tb)/Tm);

  port_a.Q_flow = qv*Cp*(Ta-Tb);
  port_a.Q_flow+port_b.Q_flow = 0.;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-80,80},{80,-80}},
          lineColor={255,255,255},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-158,-90},{142,-130}},
          textString="%name",
          lineColor={0,0,255}),
        Line(points={{92,0},{92,0}},   color={0,127,255}),
        Line(points={{-68,20},{68,20}}, color={191,0,0}),
        Line(points={{-68,-20},{68,-20}}, color={191,0,0}),
        Line(points={{-38,80},{-38,-80}}, color={0,127,255}),
        Line(points={{2,80},{2,-80}}, color={0,127,255}),
        Line(points={{42,80},{42,-80}}, color={0,127,255}),
        Line(points={{68,80},{68,-80}}, color={0,127,255}),
        Line(points={{-68,-20},{-48,-10}},
                                         color={191,0,0}),
        Line(points={{-68,-20},{-48,-30}},
                                         color={191,0,0}),
        Line(points={{48,10},{68,20}}, color={191,0,0}),
        Line(points={{48,30},{68,20}}, color={191,0,0}),
        Text(
          extent={{-40,100},{40,80}},
          textString="Gc"),
        Line(points={{-68,80},{-68,-80}},
                                        color={0,127,255})}), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model can be used to present the air flow through openings.</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/HeatExchanges.png\" /></p>
<p>In fact, the pressure difference between the interior and the exterior climate cause air flow through the leaks. A pressure difference can be generated on the one hand by wind pressure and/or by thermal draft.</p>  
<p>This is how air flows uncontrolled through leaks in the building envelope. </p>
<p>Thus, the flow is given by:
<p align=\"center\"><i>q</i><sub>v</sub> = <i>c</i><sub>d</sub> &middot; <i>h</i> &middot; <i>b</i> &middot; &frac13; &middot; &radic;[ <i>g</i> &middot; <i>h</i> &middot; (<i>T</i><sub>i</sub> - <i>T</i><sub>e</sub>) / <i>T</i><sub>e</sub> ]</p>
<pre>    
    Cd: discharge coefficient [-]
    h: opening hight [m]
    b: opening width [m]
    g: gravitational acceleration [-]
    Ti,Te: internal temperature and externel temperture of the air [K]</pre></p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Hassan Bouia, EDF (2022)<br>
--------------------------------------------------------------</b></p>
</html>"));
end AirExchangeBetweenTwoZonesThroughVerticalOpening;
