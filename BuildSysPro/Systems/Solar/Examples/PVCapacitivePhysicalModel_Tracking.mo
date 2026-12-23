within BuildSysPro.Systems.Solar.Examples;
model PVCapacitivePhysicalModel_Tracking
  "PV Model with tracking - Smartflower = tracking 2 axes"
extends Modelica.Icons.Example;
  PV.BasicModels.PVPanelSimplifiedTracking
    pVmodelePhysiqueCapacitif(
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    incl2=30,
    incl3=10,
    Integre=2,
    D=6,
    TrackingErrorIncl=00,
    mu_T=-0.4,
    convection_avant=2,
    surface=1,
    eta_inverter=1,
    eta_STC=0.18,
    H0=2,
    albedo=0.3,
    incl1=60,
    Backtracking=false,
    DiscreteTracking=false,
    diffuse_model=3,
    Incl=30,
    Azimut=90,
    TypeTracking=4)
    annotation (Placement(transformation(extent={{20,-2},{40,18}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile
                                               meteofile(
    Tempciel=false,
    HR=false,
    TypeMeteo=4,
    DonneesPerso(
      Est=true,
      h0=0,
      d0=1,
      CoupleFlux=1))
    annotation (Placement(transformation(extent={{-48,0},{-28,20}})));

equation
  connect(meteofile.V, pVmodelePhysiqueCapacitif.Vit) annotation (Line(
      points={{-29,5},{16,5},{16,12},{20.8,12}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(meteofile.G, pVmodelePhysiqueCapacitif.G) annotation (Line(
      points={{-29,8},{21.6,8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(pVmodelePhysiqueCapacitif.T_ext, meteofile.T_dry)
    annotation (Line(points={{27.8,15},{-29,15},{-29,13}},
                                                        color={191,0,0}));
  connect(meteofile.T_sky, pVmodelePhysiqueCapacitif.T_ciel)
    annotation (Line(points={{-29,19},{32,19},{32,15}},
                                                   color={191,0,0}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),                  Documentation(info="<html>
<p>Use example of the <code>PVPanelSimplifiedTracking</code> model for a crystalline silicon technology.</p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>Mutual shadings are not considered</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 03/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, Matthieu CHIODETTI EDF (2019)<br>
--------------------------------------------------------------</b></p>
</html>",
        revisions="<html>
</html>"),
    experiment(
      StartTime=1800,
      StopTime=31536000,
      Interval=3600,
      __Dymola_Algorithm="Cvode"),
    __Dymola_experimentSetupOutput(events=false));
end PVCapacitivePhysicalModel_Tracking;
