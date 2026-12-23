within BuildSysPro.Building.AirFlow.Fluid;
model HygroBAirInlet "Hygro B air inlet"
  extends BuildSysPro.BaseClasses.Fluid.Interfaces.TwoPortTransport;

  redeclare package Medium = Modelica.Media.Air.MoistAir;
  // Definition of the flow-pressure law parameters
  parameter Real Hrb=46 "Low level relative humidity [%]";
  parameter Real Hrh=61 "High level relative humidity [%]";
  parameter Real Qb=6 "Low threshold volume flow rate [m3/h]";
  parameter Real Qh=45 "High threshold volume flow rate [m3/h]";

  // Definition of nominal characteristics
  parameter Modelica.Units.SI.Pressure dPnom=20 "Nominal pressure difference";

  // Definition of the flow-pressure law parameters
  Real k(start=1) "Coefficient of the flow law";
  parameter Real n=0.5 "Exponent of the flow-pressure law";

protected
  Medium.ThermodynamicState state2 "Thermodynamic state";
  Real Hr2;

equation
  // Calculation of k
  state2= Medium.setState_phX(port_b.p,port_b.h,port_b.Xi);
  Hr2=100*Medium.relativeHumidity_pTX(port_b.p,state2.T,port_b.Xi);
  k=1.2/3600*max(Qb,min(Qh,Qb+(Qh-Qb)/(Hrh-Hrb)*(Hr2-Hrb)));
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
          textString="In_HygroB")}),
                                Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                        graphics),
    Documentation(info="<html>
<p>This (moist) air inlet model is used in the case of a hygro-adjustable B single-flow mechanical ventilation system, the incoming air flow rate varying with humidity, <a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Qas_Entree_air_hygroB.pdf\">between a low and a high threshold. </a>This is governed by a simplified law linking the dry air flow rate to the difference in moist air pressure between outside and inside. The air flow rate is variable (for example between 6 and 45 m3/h) under a given pressure difference (for example under a nominal dP of 20 Pa), in the tested relative humidity range (for example between 46 and 61&#37;).</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_pression_Entree_air_HygroB_Qas_f_Dp_.pdf\">The flow/pressure law is of the power type: </a>Qas = K.(dP)^n, with n commonly taken as 1/2 for an air inlet, and dP the total pressure difference between outside (that read in the weather file) and inside. K is determined in the model by Qnom = K.(dPnom)^n (nominal flow rate under a nominal pressure difference).</p>
<p>The nominal dry air inlet flow rate, Qnom under dPnom, is between Qb (low nominal flow rate) for Hrb (low relative humidity), and Qh (high nominal flow rate) for Hrh (high relative humidity), with a linear function for Qnom between these 2 values. Qnom is bounded at Qb for RH < Hrb and at Qh for RH > Hrh (RH being the indoor relative humidity of the air zone).</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Loi_debit_entree_air_HygroB.pdf\">See here the equations used </a></p>
<p>Note that this model differs slightly from the SIREN model (simplification of the term &radic;(&rho; / &rho;<sub>0</sub>), we assume &rho;<sub>0</sub> = &rho;)</p>
<p><b>Sizing principles for a hygro-adjustable B single-flow CMV</b> :</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_1.pdf\">1) calculate the regulatory extraction flow rates</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygro_Dimensionnement_2.pdf\">2) choose the extraction kit</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/VMC_SFhygroB_Dimensionnement_3.pdf\">3) choose the air inlets</a></p>
<p><u>Use and limits of use</u> :</p>
<p>This air inlet must be indirectly connected (via an air zone for example) to a mechanical extraction which is the engine of the air flow: HygroRegulatedExtraction</p>
<p>Air flows are counted positively if the outside air enters inwards, port A being connected to the weather reader and port B to the air zone. They are counted negatively if the air goes out from the inside to the outside.</p>
<p>Note: in the case of a Self-regulating or Hygro-adjustable A system, use the SimpleAirInlet or AutoRegulatedAirInlet model.</p>
<p>In its current version, this model does not take into account the height of the air inlets in relation to the extraction vent, the hydrostatic pressure difference being negligible compared to the depression generated by the CMV. Air inlets and extraction vents are therefore assumed to be at the same level. This model is therefore not suitable in the case of natural or hybrid ventilation for which the engine of the flow is then a hydrostatic pressure difference.</p>
<p><u>Origin of the model</u> :</p>
<p>Origin Clim2000: TF81 (hygro-adjustable moist air inlet, humidity family in T,P,HR) and personal TF206 from the ANR Mininfil project.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : model modification to adapt to the new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Benoît Charrier 05/2016 : Replacement of the `BuildSysPro.BaseClasses.Media.OLD_THERMHYGAERO.f_Puiss` function with the `BuildSysPro.Utilities.Math.f_Pow` function</p>
<p>Benoît Charrier 06/2016 : Redeclaration of the Medium package as `PartialCondensingGases` to adapt to the generalization of the Medium package used by default in fluid ports.</p>
<p>Stéphanie Froidurot 01/2021 : Correction of Medium redeclaration</p>
</html>"));
end HygroBAirInlet;
