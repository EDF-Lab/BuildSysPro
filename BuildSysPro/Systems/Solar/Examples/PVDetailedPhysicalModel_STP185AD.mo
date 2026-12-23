within BuildSysPro.Systems.Solar.Examples;
model PVDetailedPhysicalModel_STP185AD
extends Modelica.Icons.Example;
  PV.BasicModels.PVPanelDetailed pVmodelePhysiqueDetaille(
    surface=20.43,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    eta_STC=0.145,
    mu_T=-0.48)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=2, pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H3.txt"))
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
equation
  connect(meteofile.V, pVmodelePhysiqueDetaille.Vit) annotation (Line(
      points={{-61,-5},{-22,-5},{-22,4},{-9.2,4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, pVmodelePhysiqueDetaille.T_ext) annotation (Line(
      points={{-61,3},{-46,3},{-46,4},{-26,4},{-26,20},{-2.2,20},{-2.2,7}},
      color={255,0,0},
      smooth=Smooth.None));

  connect(meteofile.T_sky, pVmodelePhysiqueDetaille.T_ciel) annotation (
      Line(
      points={{-61,9},{-44,9},{-44,24},{2,24},{2,7}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, pVmodelePhysiqueDetaille.G) annotation (Line(
      points={{-61,-2},{-40,-2},{-40,0},{-8.4,0}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Documentation(info="<html>
<p><i><b>Example of use of the PVmodeleDetaille model for a crystalline silicon technology</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>use of supplier data for Suntech 185 AD panels</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 03/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"),
     Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}),        graphics));
end PVDetailedPhysicalModel_STP185AD;
