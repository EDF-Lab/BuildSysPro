within BuildSysPro.Building.AirFlow.Fluid;
model SimpleAirInlet "Simplified air inlet"
  extends BuildSysPro.BaseClasses.Fluid.Interfaces.TwoPortTransport;

  // Definition of nominal characteristics
  parameter Real dPnom=20 "Nominal pressure difference [Pa]";
  parameter Real Qnom=45 "Nominal volume flow rate [m3/h]";

  // Definition of the flow-pressure law parameters
  parameter Real k=1.2*(Qnom/3600)/BuildSysPro.Utilities.Math.f_Pow(dPnom,1e-2,n)
    "Coefficient of the flow law";
  parameter Real n=0.5 "Exponent of the flow-pressure law";

equation
  m_flow = k*BuildSysPro.Utilities.Math.f_Pow(dp,1e-2,n);

  annotation (Icon(graphics={
        Rectangle(
          extent={{0,80},{40,-80}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={175,175,175}),
        Rectangle(
          extent={{-100,20},{-40,-20}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Polygon(
          points={{-40,40},{-40,-40},{0,0},{-40,40}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          smooth=Smooth.None,
          fillColor={255,85,85}),
        Line(
          points={{40,0},{100,0}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Text(
          extent={{-94,-102},{106,-130}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,255},
          textString="Simple air inlet")}),
                                Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                        graphics),
    Documentation(info="<html>
<p>This air inlet model (dry or moist, regardless) models the general behavior of a self-regulating inlet. It can be used in the case of a self-regulating or hygro-adjustable A single-flow mechanical ventilation system, the incoming air flow not varying with humidity. This is governed by a simplified law linking the dry air flow rate to the difference in moist air pressure between outside and inside.</p>
<p>The flow/pressure law is of the power type: Qas = K.(dP)^n, with n commonly taken as 1/2 for an air inlet, and dP the total pressure difference (moist air) between outside (that read in the weather file) and inside. The model behaves like a hole.</p>
<p><a href=\"modelica://BuildSysPro/Resources/Images/Loi_Quadratique1.png\"/> </a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_pression_Entree_air_AutoHygroA.pdf\">Example of the flow/pressure law of a module 45 air inlet under a nominal dP of 20 Pa </a></p>
<p><a href=\"modelica://BuildSysPro.Building.AirFlow.Fluid.AutoRegulatedAirInlet\">Other self-regulating air inlet models exist.</a></p>
<p>K is determined in the model by Qnom = K.(dPnom)^n, the nominal dry air flow rate Qnom under a nominal total pressure difference (20 Pa in general) being chosen from a manufacturer's catalog, so as to respect the sizing rules of a single-flow CMV (see DTU 68.1: the sum of the modules of the installed air inlets added to the permeability of the dwelling must be greater than or equal to the maximum extracted flow rate).</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_entree_air_Auto_HygroA.pdf\">See here the equations used </a></p>
<p><b>Sizing principles for a self-regulating single-flow CMV:</b></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFauto_Dimensionnement_1.pdf\">1) calculate the regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFauto_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFauto_Dimensionnement_3.pdf\">3) choose the air inlets</a></p>
<p><b>Sizing principles for a hygro-adjustable A single-flow CMV</b> :</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_1.pdf\">1) calculate the regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygroA_Dimensionnement_3.pdf\">3) choose the air inlets</a></p>
<p><u>Use and limits of use</u> :</p>
<p>This air inlet must be indirectly connected (via an air zone for example) to a mechanical extraction which is the engine of the air flow:</p>
<p>- in Self-regulating: with the <a href=\"modelica://BuildSysPro.Building.AirFlow.Fluid.AutoRegulatedExtraction\">AutoRegulatedExtraction</a> model</p>
<p>- in Hygro-adjustable A: with the <a href=\"modelica://BuildSysPro.Building.AirFlow.Fluid.HygroRegulatedExtraction\">HygroRegulatedExtraction</a> model</p>
<p>Air flows are counted positively if the outside air enters inwards, port A being connected to the weather reader and port B to the air zone. They are counted negatively if the air goes out from the inside to the outside.</p>
<p>Note: in the case of a Hygro-adjustable B system, use the <a href=\"modelica://BuildSysPro.Building.AirFlow.Fluid.HygroBAirInlet\">HygroBAirInlet</a> model.</p>
<p>In its current version, this model does not take into account the height of the air inlets in relation to the extraction vent, the hydrostatic pressure difference being negligible compared to the depression generated by the CMV. Air inlets and extraction vents are therefore assumed to be at the same level. This model is therefore not suitable in the case of natural or hybrid ventilation for which the engine of the flow is then a hydrostatic pressure difference.</p>
<p><u>Origin of the model</u> :</p>
<p>Origin Clim2000: TF168 (hygro-adjustable moist air inlet, humidity family in T,P,HR) and TF152 (self-regulating air inlet, aeraulic family in T,P), TF152 taking into account the height of the vents from the ground, while TF168 does not.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : model modification to adapt to the new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Gilles Plessis 10/2015 : Replacement of the `BuildSysPro.BaseClasses.Media.OLD_THERMHYGAERO.f_Puiss` function with the `BuildSysPro.Utilities.Math.f_Pow` function</p>
<p>Benoît Charrier 06/2016 : Added the missing power on the `dPnom`</p>
</html>"));
end SimpleAirInlet;
