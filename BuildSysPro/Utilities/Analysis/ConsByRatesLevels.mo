within BuildSysPro.Utilities.Analysis;
model ConsByRatesLevels

    parameter Integer n=1 "Number of thermal zones";
protected
  Modelica.Blocks.Continuous.Integrator Conso_HC(k=1/3600000) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={42,-30})));
public
  BuildSysPro.Utilities.Interfaces.ControlBus controlBus
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}})));
protected
  Modelica.Blocks.Continuous.Integrator Conso_PM(k=1/3600000) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={42,30})));
protected
  Modelica.Blocks.Continuous.Integrator Conso_HP(k=1/3600000) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={42,0})));

  Modelica.Blocks.Interfaces.RealInput Tarif
    annotation (Placement(transformation(extent={{-90,-46},{-64,-20}})));

public
  Modelica.Blocks.Sources.RealExpression Puis_PM(y=if (Tarif > 5) then Puissance_tot.y else 0)
    annotation (Placement(transformation(extent={{-20,20},{0,40}})));
  Modelica.Blocks.Sources.RealExpression Puis_HP(y=if (Tarif > 0.5 and
        Tarif < 5) then Puissance_tot.y else 0)
    annotation (Placement(transformation(extent={{-20,-10},{0,10}})));
  Modelica.Blocks.Sources.RealExpression Puis_HC(y=if (Tarif < 0.5) then Puissance_tot.y else 0)
    annotation (Placement(transformation(extent={{-20,-40},{0,-20}})));
protected
  Modelica.Blocks.Interfaces.RealInput Pelec[n]
    annotation (Placement(transformation(extent={{-90,18},{-66,42}})));
public
  Modelica.Blocks.Sources.RealExpression Puissance_tot(y=sum(Pelec))
    annotation (Placement(transformation(extent={{-66,-10},{-46,10}})));
equation

  connect(Conso_PM.y, controlBus.Conso_PM) annotation (Line(
      points={{53,30},{64,30},{64,46},{-100,46},{-100,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Conso_HP.y, controlBus.Conso_HP) annotation (Line(
      points={{53,0},{64,0},{64,46},{-100,46},{-100,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Conso_HC.y, controlBus.Conso_HC) annotation (Line(
      points={{53,-30},{64,-30},{64,46},{-100,46},{-100,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Tarif, controlBus.Tarif) annotation (Line(
      points={{-77,-33},{-100,-33},{-100,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Puis_PM.y, Conso_PM.u) annotation (Line(
      points={{1,30},{30,30}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Puis_HC.y, Conso_HC.u) annotation (Line(
      points={{1,-30},{30,-30}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Puis_HP.y, Conso_HP.u) annotation (Line(
      points={{1,0},{30,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Pelec, controlBus.Pelec)
    annotation (Line(points={{-78,30},{-100,30},{-100,0}},
                                                         color={0,0,127}));
  connect(Puissance_tot.y, controlBus.Pelec_tot) annotation (Line(points=
          {{-45,0},{-40,0},{-40,-14},{-100,-14},{-100,0}}, color={0,0,127}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),                  Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-60,40},{86,-38}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Consumption 
HP, HC &amp; PM
Year")}),
    Documentation(info="<html>
<p><i><b>Consumption calculation module by tariff slot</b></i></p>
<p>This module calculates the total heating consumption according to the different tariff slots (HP, HC, PM)</p>
<p><u><b>Assumptions and equations</b></u></p>
<ul>
<li>Off-Peak Hours (HC) are defined by a tariff signal equal to 0</li>
<li>Peak Hours (HP) are defined by a tariff signal equal to 1</li>
<li>Mobile Peak Hours (PM) are defined by a tariff signal equal to 10</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>The consumption calculation is carried out for each tariff slot, via the integrator blocks <i>Conso_PM, Conso_HP</i> and <i>Conso_HC</i>.</li>
<li>At the input of these blocks, the value 0 is applied if the tariff slot does not correspond (value of <i>Tarif</i> different from the expected value) and the value <i>Puissance_tot</i> otherwise.</li>
</ul>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p><b>Warning!</b> The consumption calculation does not take into account the summer periods (periods outside the heating season).</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end ConsByRatesLevels;
