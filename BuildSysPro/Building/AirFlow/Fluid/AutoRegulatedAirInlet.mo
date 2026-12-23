within BuildSysPro.Building.AirFlow.Fluid;
model AutoRegulatedAirInlet "Auto-regulated air inlet"
  extends BuildSysPro.BaseClasses.Fluid.Interfaces.TwoPortTransport;

  // Definition of nominal characteristics
  parameter Real Qinf = 6 "Lower nominal flow rate of the air inlet [m3/h]";
  parameter Real Qsup = 45
    "Upper nominal flow rate of the air inlet [m3/h]";
  parameter Modelica.Units.SI.Pressure dPinf=4
    "Lower nominal depression of the air inlet";
  parameter Modelica.Units.SI.Pressure dPsup=10
    "Upper nominal depression of the air inlet";

  // Definition of the flow-pressure law parameters
  Real k(start=1) "Flow law coefficient";
  parameter Real n=0.5 "Exponent of the flow-pressure law";

equation
  // k calculation
  k=1.2/3600*max(Qinf,min(Qsup,Qinf+(Qsup-Qinf)/(dPsup-dPinf)*dp));
  m_flow = k*BuildSysPro.Utilities.Math.f_Pow(
    dp,
    1e-2,
    n);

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
          textString="In_auto")}),
                                Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                        graphics),
    Documentation(info="<html>
<p>This air inlet model (whether dry or humid, it does not matter) models the behavior of an auto-regulated air inlet. It is used in the case of a single-flow mechanical ventilation system, auto-regulated or humidity-regulated A, the incoming air flow rate not varying with humidity. This is governed by a simplified law relating the dry air flow rate to the difference in humid air pressure between outside and inside.</p>
<p>This law differs from the SimpleAirInlet model. It is always of power type: Qas = K.(dP)^0.5, with dP the difference in total pressure between outside (read from the weather file) and inside, but only applies on either side of 2 limits in dP (dPinf, dPsup), such that dP &lt; dPinf and dP &gt; dPsup. It is <u>linear</u> between dPinf and dPsup. The user enters the lower limits (Qinf, dPinf) and upper limits (Qsup, dPsup) from the manufacturer catalog, in order to respect the sizing rules of a single-flow mechanical ventilation (see DTU 68.1: the sum of the modules of the installed air inlets added to the dwelling permeability must be greater than or equal to the maximum extracted flow rate).</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_pression_Entree_air_AutoHygroA_SIREN.pdf\">This law is derived from the SIREN model </a></p>
<p>In this example, we chose dPinf = 4 Pa and dPsup = 10 Pa with Qinf = 6 m3/h and Qsup = 45 m3/h.</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_entree_air_Auto_HygroA_SIREN.pdf\">See here the equations used </a></p>
<p><h4>Sizing principles of an auto-regulated single-flow mechanical ventilation:</h4></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFauto_Dimensionnement_1.pdf\">1) calculate regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFauto_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFauto_Dimensionnement_3.pdf\">3) choose air inlets</a></p>
<p><b>Sizing principles of a humidity-regulated A single-flow mechanical ventilation</b>:</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_1.pdf\">1) calculate regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygroA_Dimensionnement_3.pdf\">3) choose air inlets</a></p>
<p><u>Usage and limits of use</u>:</p>
<p>This air inlet must be connected indirectly (via an air zone for example) to a mechanical extraction which is the driving force of the air flow:</p>
<p>- in Auto-regulated: with the ExtractionAutoreglable model</p>
<p>- in Humidity-regulated A: with the ExtractionHygroreglable model</p>
<p>Air flows are counted positively if outdoor air enters inside, port A being connected to the weather reader and port B to the air zone. They are counted negatively if air exits from inside to outside.</p>
<p>Note: in the case of a Humidity-regulated B system, use the EntreeAirHygroB model.</p>
<p>In its current version, this model does not involve the height of air inlets relative to the extraction grille, the hydrostatic pressure difference being negligible compared to the depression generated by the mechanical ventilation. Air inlets and extraction grilles are therefore assumed to be at the same level. This model is therefore not suitable for natural or hybrid ventilation where the driving force of the flow is a hydrostatic pressure difference.</p>
<p><u>Model origin</u>:</p>
<p>Origin SIREN (CSTB)</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : modification of the model to adapt to new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Benoît Charrier 05/2016 : Replacement of function <code>BuildSysPro.BaseClasses.Media.OLD_THERMHYGAERO.f_Puiss</code> by function <code>BuildSysPro.Utilities.Math.f_Pow</code></p>
</html>"));
end AutoRegulatedAirInlet;
