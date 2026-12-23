within BuildSysPro.Building.AirFlow.Fluid;
model HygroRegulatedExtraction
  "Hygro-regulated air extraction with controlled forced flow"
  extends BuildSysPro.BaseClasses.Fluid.Interfaces.TwoPortTransport;

  redeclare package Medium = Modelica.Media.Air.MoistAir;
  // Definition of the flow-pressure law parameters
  parameter Real Hrb= 36 "Low level relative humidity [%]";
  parameter Real Hrh= 76 "High level relative humidity [%]";
  parameter Real Qb = 20 "Low threshold volume flow rate [m3/h]";
  parameter Real Qh = 60 "High threshold volume flow rate [m3/h]";
  parameter Real Qforce = 135 "Forced volume flow rate [m3/h] if command=1";

  // Definition of nominal characteristics
  parameter Modelica.Units.SI.Pressure dPnom=20 "Nominal pressure difference";

  // Definition of the flow-pressure law parameters
  parameter Real n=0.5 "Exponent of the flow-pressure law";

protected
  Medium.ThermodynamicState state1 "Thermodynamic state";
  Real Hr1;

public
  Modelica.Blocks.Interfaces.RealInput Qcom_force
    "=0:Normal mode; 1: Forced mode"                                               annotation (Placement(transformation(
          extent={{-40,70},{0,110}}),  iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={0,100})));
equation
  // Calculation of m_flow
  state1= Medium.setState_phX(port_a.p,port_a.h,port_a.Xi);
  Hr1=100*Medium.relativeHumidity_pTX(port_a.p,state1.T,port_a.Xi);
  if (Qcom_force > 0.5) then
    m_flow = 1.2*Qforce/3600;
  else
    m_flow=1.2/3600*max(Qb,min(Qh,Qb+(Qh-Qb)/(Hrh-Hrb)*(Hr1-Hrb)));
  end if;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}),
                   graphics={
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
          textString="Out_Hygro")}),
                                Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                        graphics),
    Documentation(info="<html>
<p>This moist air extraction model provides a simplified representation of the behavior of a hygro-regulated extraction vent. It is used in the case of a hygro-adjustable single-flow mechanical ventilation system, the extracted air volume flow rate Qcom varying with humidity. The latter is assumed to be large enough to neglect pressure drops; it is assumed constant regardless of the pressure difference. In normal mode, it is between a low threshold Qb corresponding to a low humidity Hrb and a high threshold Qh corresponding to a high humidity Hrh, with a linear function between these 2 values. The extraction flow rate can also be forced to a value Qforce, regardless of humidity. An external command Qcom_force determines whether the mode is normal (0) or forced (1). Qb, Qh and Qforce must be given in m3/h.</p>
<p><b>Sizing principles for a hygro-adjustable A single-flow CMV</b> :</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_1.pdf\">1) calculate the regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygroA_Dimensionnement_3.pdf\">3) choose the air inlets</a></p>
<p><b>Sizing principles for a hygro-adjustable B single-flow CMV</b> :</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_1.pdf\">1) calculate the regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygroB_Dimensionnement_3.pdf\">3) choose the air inlets</a></p>
<p><br><u>Use and limits of use</u> :</p>
<p>This extraction must be indirectly connected (via an air zone for example) to an air inlet (SimpleAirInlet, AutoRegulatedAirInlet or HygroBAirInlet):</p>
<p>Hygro A : SimpleAirInlet or AutoRegulatedAirInlet</p>
<p>Hygro B : HygroBAirInlet</p>
<p>The air flow is counted positively if the air is extracted from the inside to the outside (not intended to operate in the reverse direction, unless Qcom is negative).</p>
<p>Note: in the case of a self-regulating system, use the AutoRegulatedExtraction model.</p>
<p>In its current version, this model does not take into account the height of the air inlets in relation to the extraction vent, the hydrostatic pressure difference being negligible compared to the depression generated by the CMV. Air inlets and extraction vents are therefore assumed to be at the same level. This model is therefore not suitable in the case of natural or hybrid ventilation for which the engine of the flow is then a hydrostatic pressure difference.</p>
<p><u>Origin of the model</u> :</p>
<p>CLIM2000 (TF166)</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : model modification to adapt to the new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Benoît Charrier 06/2016 : Redeclaration of the Medium package as `PartialCondensingGases` to adapt to the generalization of the Medium package used by default in fluid ports.</p>
<p>Stéphanie Froidurot 01/2021 : Correction of Medium redeclaration</p>
</html>"));
end HygroRegulatedExtraction;
