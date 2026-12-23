within BuildSysPro.Systems.Solar.Examples;
model Stand1_PVZEN_NoInverter
  extends Modelica.Icons.Example;
  PV.ElectricModels.PVField champPV(
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModuleSuntech185AD
      param2diodes,
    N_modules_serie=6,
    N_chaines_modules_para=2)
    annotation (Placement(transformation(extent={{-22,-6},{-2,14}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));

equation
  connect(meteofile.G, champPV.G) annotation (Line(
      points={{-81,-2},{-60,-2},{-60,4},{-22,4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.V, champPV.Vit) annotation (Line(
      points={{-81,-5},{-50,-5},{-50,10},{-22,10}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, champPV.T_ext) annotation (Line(
      points={{-81,3},{-68,3},{-68,26},{-19,26},{-19,15}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.T_sky, champPV.T_ciel) annotation (Line(
      points={{-81,9},{-80,9},{-80,38},{-15,38},{-15,15}},
      color={255,0,0},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{
            -100,-100},{100,100}}), graphics),
    __Dymola_experimentSetupOutput(events=false),
    Documentation(info="<html>
<p><i><b>Example of use of the single ChampPV model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 12/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end Stand1_PVZEN_NoInverter;
