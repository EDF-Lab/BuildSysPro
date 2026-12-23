within BuildSysPro.Building.AirFlow.HeatTransfer;
model WeatherModerationRatio
  parameter  Real Text_seuil_bas = 283.15 "Low temperature threshold [K]";
  parameter  Real Text_seuil_haut = 291.15 "High threshold temperature[K]";
  parameter  Real delta = -3 "Temperature difference: Tolerance";

  Modelica.Blocks.Interfaces.RealOutput ratio_moderation "Ratio of moderation" annotation (Placement(
        transformation(extent={{100,-10},{120,10}}), iconTransformation(extent={
            {100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.RealInput Text "Outside temperature [°C]"
    annotation (Placement(transformation(extent={{-140,20},{-100,60}}),
        iconTransformation(extent={{-140,20},{-100,60}})));
  Modelica.Blocks.Interfaces.RealInput Top "Operating temperature [°C]"
    annotation (Placement(transformation(extent={{-140,-16},{-100,24}}),
        iconTransformation(extent={{-140,-80},{-100,-40}})));
equation

  ratio_moderation =
    BuildSysPro.Utilities.Math.f_ratio_moderation(
            Text,
            Text_seuil_bas,
            Text_seuil_haut,
            Top - delta);

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,170}), Text(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,170},
          textString="R_mod")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(
      StopTime=864000,
      Interval=1,
      __Dymola_Algorithm="Dassl"),
    Documentation(info="<html>
<p><i><b> Moderation ratio</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
none
<p><u><b>Bibliography</b></u></p>
<p>MEDDE–METL, <i>Th‑BCE 2012 calculation method</i>, annex to the decree, instr. No. 2013/9, May 25, 2013, CSTB, <i>Chap. 7.12 C__BAT_management / regulation of the opening of the bays</i></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia, 07/2024</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Kods GRISSA, EDF (2021))<br>
--------------------------------------------------------------</b></p>
</html>"));
end WeatherModerationRatio;
