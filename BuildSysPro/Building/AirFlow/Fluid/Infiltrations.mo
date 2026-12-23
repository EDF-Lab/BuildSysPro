within BuildSysPro.Building.AirFlow.Fluid;
model Infiltrations
  "calculation of the air flow rate through the leakage defects of a wall"
  extends BuildSysPro.BaseClasses.Fluid.Interfaces.TwoPortTransport;

  parameter Real Permea=0.6 "Permeability of the dwelling Q4Pa_Surf [m3/h/(m2)]";
  parameter Real Surfaces_Deperditives=0
    "Sum of the heat loss surfaces excluding the lower floor [m2]";
  parameter Real dPnom=4 "Nominal pressure difference [Pa]";
  parameter Real Qnom=Permea*Surfaces_Deperditives
    "Nominal flow rate of leaks under dPnom [m3/h]";

  // Definition of the flow-pressure law parameters
  parameter Real k=1.2*(Qnom/3600/BuildSysPro.Utilities.Math.f_Pow(dPnom,1e-2,n))
    "Flow law coefficient";
  parameter Real n=2/3 "Exponent n of the flow-pressure law";

equation
  m_flow = k*BuildSysPro.Utilities.Math.f_Pow(dp,1e-2,n);

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}),
                   graphics={
        Text(
          extent={{-94,-88},{106,-116}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,255},
          textString="Infiltrations"),
        Rectangle(
          extent={{-20,80},{20,-80}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={175,175,175}),
        Ellipse(
          extent={{4,58},{0,64}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{14,68},{10,74}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{-10,46},{-14,52}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{16,46},{12,52}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{0,30},{-4,36}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{12,8},{8,14}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{-8,6},{-12,12}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{4,-14},{0,-8}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{4,-44},{0,-38}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{14,-34},{10,-28}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{-10,-56},{-14,-50}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{16,-56},{12,-50}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Ellipse(
          extent={{0,-72},{-4,-66}},
          lineColor={0,0,255},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={170,255,255}),
        Line(
          points={{-98,0},{-20,0}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{20,0},{98,0}},
          color={0,0,255},
          smooth=Smooth.None)}),Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                        graphics),
    Documentation(info="<html>
<p>This infiltration model is a simple air inlet modeling the behavior of a leak through leakage defects. This is governed by a simplified law relating the dry air flow rate to the difference in humid air pressure between outside and inside.</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Infiltrations_Mozart.pdf\">The flow/pressure law is of power type: </a>Qas = K.(dP)^n, with n commonly taken as 2/3 for a crack, and dP the difference in total pressure (humid air) between outside (read from the weather file) and inside.</p>
<p>K is determined in the model by Qnom = K.(dPnom)^n, the nominal dry air flow rate Qnom under a nominal total pressure difference (4 Pa if we consider the dwelling permeability indicator Q4Pa_surf, 50 Pa if we consider the n50 indicator instead). In this model, K is therefore aggregated for the entire dwelling (specific defect typologies are not modeled), which eliminates this parameter in the equations.</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_entree_air_Auto_HygroA.pdf\">See here the equations used </a></p>
<p><u>Usage and limits of use</u>:</p>
<p>In its current version, this model is adapted to the Q4Pa_surf indicator (in m3/h/m2), which is the dwelling permeability under 4 Pa. The user must enter the value of this indicator as well as the sum of heat loss surfaces excluding the lower floor (in m2). The model computes the aggregated leakage flow rate of the dwelling Qnom (in m3/h) under 4 Pa by taking the product of the two entered parameters. The actual flow rate Qas under dP is then computed via the simple air inlet model for which n=2/3.</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Q4Pa_surf.pdf\">See here the RT values of Q4Pa_surf </a></p>
<p>The infiltration model must be connected to an air zone on one side (via its thermo-hygro-aeraulic port), and to outdoor conditions on the other (weather reader). Note: this weather reader must output wind speed and direction.</p>
<p>Air flows are counted positively if outdoor air enters inside, port A being connected to the weather reader and port B to the air zone. They are counted negatively if air exits from inside to outside: the infiltration then behaves as an exfiltration causing additional heating needs that add to those due to VMC extraction.</p>
<p>In its current version, this model does not involve the height of infiltrations, the hydrostatic pressure difference being negligible compared to the depression generated by the mechanical ventilation. Infiltrations, air inlets, and extraction grilles are therefore assumed to be at the same level. This model is therefore not suitable for natural or hybrid ventilation where the driving force of the flow is a hydrostatic pressure difference.</p>
<p><u>Model origin</u>:</p>
<p>CLIM2000, custom model TF213 (humid air infiltration) used in the ANR MinInfiL project (Minimizing Air Infiltration in Dwellings)</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : modification of the model to adapt to new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Benoît Charrier 05/2016 : Replacement of function <code>BuildSysPro.BaseClasses.Media.OLD_THERMHYGAERO.f_Puiss</code> by function <code>BuildSysPro.Utilities.Math.f_Pow</code></p>
<p>Benoît Charrier 06/2016 : Added missing power on <code>dPnom</code></p>
</html>"));
end Infiltrations;
