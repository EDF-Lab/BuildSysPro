within BuildSysPro.Systems.DHW.Examples;
model DHWHPWaterHeaterPoly
  extends Modelica.Icons.Example;
  HeatPump.HPWaterHeaterPoly_Stratified detailedHPWaterHeater_Stratified(
      manualOnOff=true)
    annotation (Placement(transformation(extent={{-8,-12},{10,12}})));
protected
  Modelica.Blocks.Sources.RealExpression inletWaterTemperature(y=10 + 273.15)
    annotation (Placement(transformation(extent={{-42,-50},{-22,-30}})));
protected
  BoundaryConditions.Weather.Meteofile             meteofile(
    Interpolation=Modelica.Blocks.Types.Smoothness.ContinuousDerivative,
    TypeMeteo=2,
    pth=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H3.txt"))
    annotation (Placement(transformation(extent={{-90,0},{-60,30}})));
public
  Modelica.Blocks.Sources.BooleanPulse HeuresCreuses(period=86400, width=
        33.3333)
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
equation
  connect(inletWaterTemperature.y, detailedHPWaterHeater_Stratified.T_in)
    annotation (Line(points={{-21,-40},{1,-40},{1,-14.2}}, color={0,0,127}));
  connect(meteofile.T_dry, detailedHPWaterHeater_Stratified.T_ext) annotation (
      Line(points={{-61.5,19.5},{-26,19.5},{-26,13},{-14.4,13}}, color={191,0,0}));
  connect(HeuresCreuses.y, detailedHPWaterHeater_Stratified.OnOff) annotation (
      Line(points={{-59,-20},{-26,-20},{-26,8},{-13.4,8}}, color={255,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=2592000),
    Documentation(info="<html>
<p>Use example of <a href=\"modelica://BuildSysPro.Systems.DHW.HeatPump.HPWaterHeaterPoly_Stratified\"><code>HPWaterHeaterPoly_Stratified</code></a> model.</p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kévin DEUTZ, EDF (2017)<br>
--------------------------------------------------------------</b></p>
</html>"));
end DHWHPWaterHeaterPoly;
