within BuildSysPro.Systems.Solar.Examples;
model Stand1_PVZEN_Inverter_ControlledPower
  extends Modelica.Icons.Example;
  PV.ElectricModels.PVFieldWithInverter assemblageChampPVetOnduleur(
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModuleSuntech185AD
      param2diodes,
    N_modules_serie=6,
    N_chaines_modules_para=2,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter_SB2000HFexp
      paramond,
    tableauDeBridageSurFichier=false,
    nomTableau="NoName",
    nomFichier="NoName",
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    tableauDeBridage=[0,1000],
    BridageAC=true)
    annotation (Placement(transformation(extent={{-10,-56},{88,20}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));

equation
  connect(meteofile.T_dry, assemblageChampPVetOnduleur.T_ext) annotation (Line(
      points={{-81,3},{-48,3},{-48,32},{11.56,32},{11.56,17.72}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.T_sky, assemblageChampPVetOnduleur.T_ciel) annotation (
      Line(
      points={{-81,9},{-56,9},{-56,52},{30.18,52},{30.18,17.72}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, assemblageChampPVetOnduleur.G) annotation (Line(
      points={{-81,-2},{-50,-2},{-50,-10.4},{-10,-10.4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.V, assemblageChampPVetOnduleur.Vit) annotation (Line(
      points={{-81,-5},{-32,-5},{-32,8.6},{-10,8.6}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics), __Dymola_experimentSetupOutput(
        events=false),
    Documentation(info="<html>
<p><i><b>Example of use of the AssemblageChampPVetOnduleur model with AC power limitation</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>In the &quot;Bridage&quot; tab of the parameters, you must indicate BridageAC=true and fill in an AC limitation table.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 12/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end Stand1_PVZEN_Inverter_ControlledPower;
