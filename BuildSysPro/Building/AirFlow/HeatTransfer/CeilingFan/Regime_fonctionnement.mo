within BuildSysPro.Building.AirFlow.HeatTransfer.CeilingFan;
model Regime_fonctionnement
  Modelica.Blocks.Tables.CombiTable1Ds frac_plus(
    table=[-100,0; 25,0; 26,0.2; 27,0.2; 28,0.6; 29,0.6; 30,1; 100,1],
    columns=1:2,
    smoothness=Modelica.Blocks.Types.Smoothness.ConstantSegments)
    annotation (Placement(transformation(extent={{40,20},{60,40}})));
  Modelica.Blocks.Tables.CombiTable1Ds frac_moins(
    table=[-100,0; 25,0.2; 26,0.2; 27,0.6; 28,0.6; 29,1; 30,1; 100,1],
    columns=1:2,
    smoothness=Modelica.Blocks.Types.Smoothness.ConstantSegments)
    annotation (Placement(transformation(extent={{40,-40},{60,-20}})));
  Modelica.Blocks.Discrete.UnitDelay Tm1h(samplePeriod=3600)
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
  Modelica.Blocks.Interfaces.RealInput u
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.RealOutput y
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Discrete.UnitDelay Tm2h(samplePeriod=3600)
    annotation (Placement(transformation(extent={{-20,-10},{0,10}})));
  Modelica.Blocks.Sources.RealExpression hour(y=mod(time/3600, 24))
    annotation (Placement(transformation(extent={{-4,60},{16,80}})));
  Modelica.Blocks.Interfaces.RealInput on_off annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={16,120})));
protected
    Real y_plus;
    Real y_moins;
equation
  y_plus = frac_plus.y[2];
  y_moins = frac_moins.y[2];

  if Tm1h.y > Tm2h.y then
    if y_plus > 0 and (hour.y >= 22 or hour.y <= 5) then
      y = 0.2*on_off;
    else
      y = y_plus;
    end if;
  else
    if y_moins > 0 and (hour.y >= 22 or hour.y <= 5) then
      y = 0.2*on_off;
    else
      y = y_moins;
    end if;
  end if;

  connect(u, Tm1h.u)
    annotation (Line(points={{-120,0},{-82,0}}, color={0,0,127}));
  connect(Tm1h.y, Tm2h.u)
    annotation (Line(points={{-59,0},{-22,0}}, color={0,0,127}));
  connect(Tm1h.y, frac_plus.u) annotation (Line(points={{-59,0},{-40,0},{-40,
          30},{38,30}}, color={0,0,127}));
  connect(Tm1h.y, frac_moins.u) annotation (Line(points={{-59,0},{-40,0},{-40,
          -30},{38,-30}}, color={0,0,127}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-140,-60},{
            140,100}}),                               graphics={Rectangle(
            extent={{-100,100},{100,-100}}, lineColor={28,108,200}), Line(
          points={{-60,-40},{-40,-40},{-40,-20},{-20,-20},{-20,0},{0,0},{0,20},{
              40,20}},
          color={28,108,200},
          thickness=0.5)}),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-140,-60},
            {140,100}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model is detailed in <a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">6125-2406-2026-38361</a> (part 4, section 4.5).</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">Vial, R. (2022). <i>Modélisation thermique dynamique des systèmes dédiés au confort d'été en résidentiel</i>, 6125-2406-2026-38361-FR, EDF R&D.</a></p>
<p>For more details, see part 4.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p> None.</p>
<p><u><b>Validations</b></u></p>
<p>Non validated model - Rudy VIAL </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA NACIB, EDF (2024)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Regime_fonctionnement;
