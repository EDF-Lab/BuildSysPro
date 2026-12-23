within BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell;
model CanadianWell "Canadian Well"
  parameter Integer nc = 2 "Number of ducts"
   annotation (Dialog(group="Well characteristics"));
  parameter Real D = 0.25 "Diameter of the ducts in meters"
   annotation (Dialog(group="Well characteristics"));
  parameter Real L = 25.0 "Length of a duct in meters"
   annotation (Dialog(group="Well characteristics"));
  // parameter Real z = 2.0 "Depth in meters"
  //  annotation (Dialog(group="Well characteristics"));
  // Air characteristics
  parameter Real rho_a=1.2 "Air density in kg/m3"
   annotation (Dialog(group="Average air properties"));
  parameter Real Cp_a=1005.0 "Specific heat capacity of air in J/(kg.K)"
   annotation (Dialog(group="Average air properties"));
  parameter Real lambda_a=0.025 "Thermal conductivity of air in W/(K.m)"
   annotation (Dialog(group="Average air properties"));
  parameter Real mu_a=1.85e-5 "Dynamical viscosity of air in m/s2"
   annotation (Dialog(group="Average air properties"));
  Real P_insufflee;

  final parameter Real
       S = Modelica.Constants.pi*D*D/4;
  Real Qv = (Qm/nc)/rho_a                              "Volumetric flow rate in a duct in m3/s";
  Real U = Qv/S                                        "Air velocity in a duct";
  Real Re = rho_a*U*D/mu_a                             "Reynolds number";
  Real Pr = mu_a*Cp_a/lambda_a                         "Prandtl number";
  Real Nu = 0.023 * Pr^(1./3) * Re^(4./5)              "Nusselt number valid if Re>2200";
  Real h = Nu*lambda_a/D                               "Convective heat transfer coefficient air/ground in W/(K.m2)";
  Real L0 = rho_a*Qv*Cp_a/(h*Modelica.Constants.pi*D)  "Penetration length in m";

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a Text
    "Outside temperature" annotation (Placement(transformation(
          extent={{-80,30},{-60,50}}),    iconTransformation(extent={{-80,30},{-60,
            50}})));
  Modelica.Blocks.Interfaces.RealInput Qm "Mass flow rate in kg/s" annotation (
     Placement(transformation(extent={{-134,54},{-94,94}}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={-120,0})));
  Modelica.Blocks.Interfaces.RealInput TsolK "Ground temperature in K"
    annotation (Placement(transformation(extent={{-134,28},{-94,68}}),
        iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-100})));

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a Tout
    "Air temperature at the outlet of the well in" annotation (Placement(transformation(
          extent={{96,20},{116,40}}), iconTransformation(extent={{60,70},{80,90}})));
  Modelica.Blocks.Interfaces.RealOutput P_insufflee_heating
    annotation (Placement(transformation(extent={{100,-26},{120,-6}})));
  Modelica.Blocks.Interfaces.RealOutput P_insufflee_cooling
    annotation (Placement(transformation(extent={{100,-82},{120,-62}})));
equation
  // Ask Hassan
  Tout.T = TsolK + (Text.T - TsolK)*exp(-L/L0);
  Text.Q_flow = 0;
  P_insufflee = rho_a*Cp_a*Qv*(Tout.T - Text.T);
  P_insufflee_heating = if P_insufflee > 0 then P_insufflee else 0;
  P_insufflee_cooling = if P_insufflee < 0 then P_insufflee else 0;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-80,20},{-60,-20}},
          lineColor={28,108,200},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={244,125,35}),
        Ellipse(
          extent={{-60,18},{-80,22}},
          lineColor={28,108,200},
          fillColor={170,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,-20},{80,-40}},
          lineColor={28,108,200},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={85,170,255}),
        Polygon(
          points={{-80,-40},{-60,-20},{-80,-20},{-80,-40}},
          lineColor={28,108,200},
          fillPattern=FillPattern.Forward,
          fillColor={85,170,255}),
        Polygon(
          points={{-10,-10},{10,10},{-10,10},{-10,-10}},
          lineColor={28,108,200},
          fillPattern=FillPattern.Forward,
          fillColor={85,170,255},
          origin={70,-30},
          rotation=180),
        Rectangle(
          extent={{60,60},{80,-20}},
          lineColor={28,108,200},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={244,125,35}),
        Ellipse(
          extent={{80,58},{60,62}},
          lineColor={28,108,200},
          fillColor={255,170,170},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,-60},{80,-80}},
          lineColor={28,108,200},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={85,170,255}),
        Line(points={{-80,-40},{-80,-60}}, color={28,108,200}),
        Line(points={{80,-40},{80,-60}}, color={28,108,200}),
        Polygon(
          points={{-80,-60},{-60,-40},{-80,-40},{-80,-60}},
          lineColor={28,108,200},
          fillPattern=FillPattern.Forward,
          fillColor={85,170,255}),
        Polygon(
          points={{-10,-10},{10,10},{-10,10},{-10,-10}},
          lineColor={28,108,200},
          fillPattern=FillPattern.Forward,
          fillColor={85,170,255},
          origin={-70,-50},
          rotation=180),
        Polygon(
          points={{-10,-10},{10,10},{-10,10},{-10,-10}},
          lineColor={28,108,200},
          fillPattern=FillPattern.Forward,
          fillColor={85,170,255},
          origin={70,-50},
          rotation=180),
        Polygon(
          points={{60,-60},{80,-40},{60,-40},{60,-60}},
          lineColor={28,108,200},
          fillPattern=FillPattern.Forward,
          fillColor={85,170,255})}), Diagram(coordinateSystem(
          preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model is detailed in <a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">6125-2406-2026-38361</a> (part 3, section 3.2).</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">Vial, R. (2022). <i>Modélisation thermique dynamique des systèmes dédiés au confort d'été en résidentiel</i>, 6125-2406-2026-38361-FR, EDF R&D.</a></p>
<p>For more details, see part 3.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>To achieve a satisfactory level of physical realism, this model should be coupled with that of the ground to enable the modeling of thermal exchanges between the air and the ground. Currently, these models are completely separate, and they do not truly interact in the physical sense, with one only using the output data of the other. Temperature changes in the ground are expected due to these exchanges, and these modifications alone justify the development of the model to reach a sensitivity closer to reality.</p>
<p><u><b>Validations</b></u></p>
<p>Non validated model - Rudy VIAL </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA NACIB, EDF (2024)<br>
--------------------------------------------------------------</b></p>
</html>
"));
end CanadianWell;
