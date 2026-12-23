within BuildSysPro.BoundaryConditions.Scenarios;
model ScenarioGenericBox
  "Scenarios for occupation and electricity usages in buildings"

  parameter String pth=Modelica.Utilities.Files.loadResource("modelica://Resources/Donnees/Scenario")
    "Path to the scenario data file"
 annotation(Dialog(__Dymola_loadSelector(filter="Text files (*.txt);;Text files (*.prn);;Matlab files (*.mat)",
                             caption="Selecting the scenario file")));

  parameter Modelica.Units.SI.Area Surface "Useful floor area of the building";
  parameter Real ratioOccupation(unit="occ/m2") "Occupancy ratio";
  parameter Real ratioApportsOccupation(unit="W/m2")
    "Sensible heat gain ratio";
  parameter Real ratioEclairage(unit="W/m2")
    "Lighting power ratio";
  parameter Real ratioVentilation(unit="W/m2")
    "Fan power ratio";
  parameter Real ratioAuxiliaires(unit="W/m2")
    "Auxiliaries power ratio";
  parameter Real ratioBureautique(unit="W/m2")
    "Office equipment power ratio";
  parameter Real ratioDiversElectriques(unit="W/m2")
    "Miscellaneous electrical equipment power ratio";
  Modelica.Blocks.Tables.CombiTable1Ds combiTable1D(
    tableOnFile=true,
    tableName="data",
    fileName=pth,
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    columns={2,3,4,5,6,7,8})
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
public
  Modelica.Blocks.Sources.RealExpression Temps(y=mod(time, 31536000))
    annotation (Placement(transformation(extent={{-100,-10},{-68,10}})));
  Modelica.Blocks.Interfaces.RealOutput pOccupation
    "occupants heat gains W" annotation (Placement(transformation(
          extent={{66,64},{100,98}}), iconTransformation(extent={{80,76},{100,96}})));
  Modelica.Blocks.Interfaces.RealOutput pEclairage
    "lighting electrical power W" annotation (Placement(transformation(
          extent={{66,36},{100,70}}), iconTransformation(extent={{79,50},{99,70}})));
  Modelica.Blocks.Interfaces.RealOutput pVentilation
    "ventilation electrical power W" annotation (Placement(
        transformation(extent={{66,8},{100,42}}), iconTransformation(extent={{79,
            22},{99,42}})));
  Modelica.Blocks.Interfaces.RealOutput pAuxiliaires
    "auxiliaries electrical power W" annotation (Placement(
        transformation(extent={{66,-18},{100,16}}), iconTransformation(extent={{
            79,-6},{99,14}})));
  Modelica.Blocks.Interfaces.RealOutput pBureautique
    "office equipment electrical power W" annotation (Placement(transformation(
          extent={{67,-48},{101,-14}}), iconTransformation(extent={{80,-34},{100,
            -14}})));
  Modelica.Blocks.Interfaces.RealOutput pDiversElectrique
    "miscellaneous electrical equipment electrical power W" annotation (Placement(
        transformation(extent={{66,-76},{100,-42}}), iconTransformation(extent={
            {79,-60},{99,-40}})));
  Modelica.Blocks.Interfaces.RealOutput Tcons "setpoint temperature (K)"
    annotation (Placement(transformation(extent={{65,-100},{99,-66}}),
        iconTransformation(extent={{78,-88},{98,-68}})));
  Modelica.Blocks.Math.Gain xOcc(k=ratioOccupation*Surface*
        ratioApportsOccupation)
    annotation (Placement(transformation(extent={{8,74},{22,88}})));
  Modelica.Blocks.Math.Gain xEclairage(k=ratioEclairage*Surface)
    annotation (Placement(transformation(extent={{10,46},{24,60}})));
  Modelica.Blocks.Math.Gain xVentilation(k=ratioVentilation*Surface)
    annotation (Placement(transformation(extent={{10,18},{24,32}})));
  Modelica.Blocks.Math.Gain xAuxiliaires(k=ratioAuxiliaires*Surface)
    annotation (Placement(transformation(extent={{10,-8},{24,6}})));
  Modelica.Blocks.Math.Gain xBureautique(k=ratioBureautique*Surface)
    annotation (Placement(transformation(extent={{10,-38},{24,-24}})));
  Modelica.Blocks.Math.Gain xDiversElectriques(k=ratioDiversElectriques*
        Surface)
    annotation (Placement(transformation(extent={{10,-66},{24,-52}})));
  Modelica.Thermal.HeatTransfer.Celsius.ToKelvin toKelvinTseche
    annotation (Placement(transformation(extent={{4,-92},{24,-72}})));
equation
  connect(xOcc.y, pOccupation)
    annotation (Line(points={{22.7,81},{48,81},{83,81}}, color={0,0,127}));
  connect(combiTable1D.y[1], xOcc.u) annotation (Line(points={{-29,0},{-16,0},{
          -16,81},{6.6,81}},  color={0,0,127}));
  connect(combiTable1D.y[2], xEclairage.u) annotation (Line(points={{-29,0},{-6,
          0},{-6,53},{8.6,53}},    color={0,0,127}));
  connect(combiTable1D.y[3], xVentilation.u) annotation (Line(points={{-29,0},{
          -6,0},{-6,25},{8.6,25}},  color={0,0,127}));
  connect(combiTable1D.y[4], xAuxiliaires.u)
    annotation (Line(points={{-29,0},{8.6,0},{8.6,-1}}, color={0,0,127}));
  connect(combiTable1D.y[5], xBureautique.u) annotation (Line(points={{-29,0},{
          -8,0},{-8,-31},{8.6,-31}},  color={0,0,127}));
  connect(combiTable1D.y[6], xDiversElectriques.u) annotation (Line(points={{-29,0},
          {-8,0},{-8,-59},{8.6,-59}},        color={0,0,127}));
  connect(xDiversElectriques.y, pDiversElectrique) annotation (Line(points={{
          24.7,-59},{45.35,-59},{83,-59}}, color={0,0,127}));
  connect(xBureautique.y, pBureautique) annotation (Line(points={{24.7,-31},{
          47.35,-31},{84,-31}}, color={0,0,127}));
  connect(xAuxiliaires.y, pAuxiliaires) annotation (Line(points={{24.7,-1},{
          48.35,-1},{83,-1}}, color={0,0,127}));
  connect(xVentilation.y, pVentilation) annotation (Line(points={{24.7,25},{
          50.35,25},{83,25}}, color={0,0,127}));
  connect(xEclairage.y, pEclairage)
    annotation (Line(points={{24.7,53},{24.7,53},{83,53}}, color={0,0,127}));
  connect(toKelvinTseche.Kelvin, Tcons)
    annotation (Line(points={{25,-82},{82,-82},{82,-83}}, color={0,0,127}));
  connect(combiTable1D.y[7], toKelvinTseche.Celsius) annotation (Line(points={{-29,0},
          {-18,0},{-18,-82},{2,-82}},          color={0,0,127}));
  connect(Temps.y, combiTable1D.u)
    annotation (Line(points={{-66.4,0},{-60,0},{-52,0}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-54,100},{100,-100}},
          lineColor={85,170,255}),
                            Text(
          extent={{-44,48},{68,-48}},
          lineColor={85,170,255},
          lineThickness=1,
          textString="SCEN")}),
                              Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Data in the scenario file :</p>
<p><table cellspacing=\"2\" cellpadding=\"0\" border=\"1\"><tr>
<td><p>Time</p><p>(s)</p></td>
<td><p>Occupation</p><p>(between 0 and 1)</p></td>
<td><p>Lighting use</p><p>(between 0 and 1)</p></td>
<td><p>Ventilation use</p><p>(between 0 and 1)</p></td>
<td><p>Auxiliaries use</p><p>(between 0 and 1)</p></td>
<td><p>Office use</p><p>(between 0 and 1)</p></td>
<td><p>Various electric devices use</p><p>(between 0 and 1)</p></td>
<td><p>Setpoint temperature</p><p>(°C)</p></td>
<td><p>Hot water needs</p><p>(L at 40°C/m²)</p></td>
</tr>
</table></p>
<p>In addition to the scenario data file, it is necessary to fill the parameters (surface, ratio...).</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model  - Vincent Magnaudeix 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end ScenarioGenericBox;
