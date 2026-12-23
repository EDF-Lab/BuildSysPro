within BuildSysPro.Systems.Solar.Examples;
model PVNOCTModel_FS390
extends Modelica.Icons.Example;
  PV.BasicModels.PVPanelNOCT pVmodeleNOCT(
    surface=23.76,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    eta_STC=0.125,
    mu_T=-0.25,
    T_NOCT=318.15)
    annotation (Placement(transformation(extent={{-14,-12},{12,12}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=2, pth=
        Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H3.txt"))
    annotation (Placement(transformation(extent={{-82,-8},{-62,12}})));
equation
  connect(meteofile.V, pVmodeleNOCT.Vit) annotation (Line(
      points={{-63,-3},{-22,-3},{-22,4.8},{-12.96,4.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, pVmodeleNOCT.T_ext) annotation (Line(
      points={{-63,5},{-38,5},{-38,20},{-3.86,20},{-3.86,8.4}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.G, pVmodeleNOCT.G) annotation (Line(
      points={{-63,0},{-11.92,0}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Documentation(info="<html>
<p><i><b>Example of use of the PVmodeleNOCT model for a CdTe technology</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>use of supplier data for First Solar FS 390 panels</p>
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
end PVNOCTModel_FS390;
