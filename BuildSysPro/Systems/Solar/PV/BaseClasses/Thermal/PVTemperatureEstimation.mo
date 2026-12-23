within BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal;
model PVTemperatureEstimation
  "Detailed physical model of photovoltaic panel (thermal capacity)"

  // PV installation parameters

  parameter Modelica.Units.SI.Area surface=20 "PV panels surface"
    annotation (Dialog(tab="PV panels", group="The PV installation"));
  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the PV panel with respect to the horizontal (0° upwards, 180° towards the ground)"
    annotation (Dialog(tab="PV panels", group="The PV installation"));
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PV panel - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)"
    annotation (Dialog(tab="PV panels", group="The PV installation"));

  // PV panels characteristics

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    technoPV constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    "choice of PV technology" annotation (
      choicesAllMatching=true, Dialog(tab="PV panels", group=
          "PV panels characteristics"));
  parameter Integer salete=0
    "0 - Clean panels, 1 - Slightly dirty panels, 2 - Moderately dirty panels, 3 - Very dirty panels"
                                                                                                        annotation (Dialog(
      compact=true,
      tab="PV panels",
      group="PV panels characteristics"), choices(
      choice=0 "Clean panels",
      choice=1 "Slightly dirty panels",
      choice=2 "Moderately dirty panels",
      choice=3 "Very dirty panels",
      radioButtons=true));

  // Internal variables
  Real flux_transmis;
  Real flux_thermique;

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-95,61}), iconTransformation(extent={{10,60},{30,80}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "ambient temperature" annotation (Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-95,81}), iconTransformation(extent={{-32,60},{-12,80}})));
  Modelica.Blocks.Interfaces.RealInput Vit[2]
    "1- wind speed (m/s) 2- wind direction (relative to South, in °)"
    annotation (Placement(transformation(
        extent={{11,-11},{-11,11}},
        rotation=180,
        origin={-101,41}),iconTransformation(extent={{-8,-8},{8,8}},
          origin={-92,40})));
public
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "Solar flux: {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Azimuth, Height}"
    annotation (Placement(transformation(extent={{-116,-16},{-84,16}}),
        iconTransformation(extent={{-100,-16},{-68,16}})));
protected
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b T_ext2
    annotation (Placement(transformation(extent={{41,-73},{43,-71}})));
protected
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext1
    annotation (Placement(transformation(extent={{39,89},{41,91}})));
protected
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel1
    "Sky temperature"
    annotation (Placement(transformation(extent={{51,89},{53,91}})));
protected
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel2
    "Sky temperature"
    annotation (Placement(transformation(extent={{59,-73},{61,-71}})));

public
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXsurf fLUXsurf(
    azimut=azimut,
    incl=incl,
    diffus_isotrope=1) annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-75,-17})));
  BuildSysPro.Systems.Solar.PV.BaseClasses.Optics.PVTransmissionFactors
    facteursTransmission(
    incl=incl,
    azimut=azimut,
    salete=salete)
    annotation (Placement(transformation(extent={{-56,-10},{-36,10}})));

  BuildSysPro.BaseClasses.HeatTransfer.Components.ExtLWR gLOext1(
    incl=incl,
    eps=technoPV.eps_fg,
    S=surface) annotation (Placement(transformation(
        extent={{6,-6},{-6,6}},
        rotation=90,
        origin={48,66})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ExtConvection
    convection_modele1(
    S=surface,
    n=1,
    a=2.56,
    b=8.55) annotation (Placement(transformation(
        extent={{6,-6},{-6,6}},
        rotation=90,
        origin={30,66})));

  BuildSysPro.BaseClasses.HeatTransfer.Components.ExtLWR GLOext(
    incl=180 - incl,
    S=surface,
    eps=technoPV.eps_bg) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={56,-50})));

  Modelica.Blocks.Sources.RealExpression realExpression(y=
        flux_thermique);

  BuildSysPro.BaseClasses.HeatTransfer.Components.NonLinearConvective
    convectifNonLineaire(
    a=1.31,
    S=surface,
    n=1/3,
    b=0) annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=-90,
        origin={33,-51})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.HeatCapacitor heatCapacitor(C=
        technoPV.cp_surf*surface)
    annotation (Placement(transformation(extent={{28,-2},{48,18}})));

  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow2
    annotation (Placement(transformation(extent={{-2,-6},{12,8}})));
  Modelica.Blocks.Interfaces.RealOutput E "irradiance received by the cells"
    annotation (Placement(transformation(extent={{78,12},{98,32}})));
  Modelica.Blocks.Interfaces.RealOutput T "cells temperature"
    annotation (Placement(transformation(extent={{78,-10},{98,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor
    annotation (Placement(transformation(extent={{54,-8},{66,4}})));
  Modelica.Blocks.Interfaces.RealInput Pelec "Generated electric power"
                                 annotation (Placement(transformation(
        extent={{11,-11},{-11,11}},
        rotation=180,
        origin={-99,-39}),iconTransformation(extent={{-8,-8},{8,8}},
          origin={-92,-40})));
equation
  flux_transmis =fLUXsurf.FluxIncExt[2]*facteursTransmission.FT_B + (fLUXsurf.FluxIncExt[
    1] - fLUXsurf.AzHSol[3])*facteursTransmission.FT_D + fLUXsurf.AzHSol[3]*
    facteursTransmission.FT_A;
  flux_thermique = technoPV.alpha_tau_n*surface*flux_transmis - Pelec;
  E = flux_transmis;

  connect(gLOext1.T_sky, T_ciel1) annotation (Line(
      points={{51,71.4},{51,84},{52,84},{52,90}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(gLOext1.T_ext, T_ext1) annotation (Line(
      points={{46.2,71.4},{46,76},{46,80},{40,80},{40,90}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(convection_modele1.port_a, T_ext1) annotation (Line(
      points={{30,71.4},{30,80},{40,80},{40,90}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Vit[1], convection_modele1.v);
  connect(T_ext1, T_ext);
  connect(T_ciel1, T_ciel);

  connect(GLOext.T_ext, T_ext2) annotation (Line(
      points={{54.2,-55.4},{54,-64},{42,-64},{42,-72}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(GLOext.T_sky, T_ciel2) annotation (Line(
      points={{59,-55.4},{59,-66.7},{60,-66.7},{60,-72}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext2, T_ext);
  connect(T_ciel2, T_ciel);

  connect(prescribedHeatFlow2.Q_flow, realExpression.y);

  connect(convectifNonLineaire.port_b, T_ext2) annotation (Line(
      points={{33,-57.3},{33,-62},{42,-62},{42,-72}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(heatCapacitor.port, gLOext1.Ts_ext) annotation (Line(
      points={{39,-1},{39,42},{48,42},{48,60.6}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(prescribedHeatFlow2.port, heatCapacitor.port) annotation (
      Line(
      points={{12.7,0.02},{23.35,0.02},{23.35,-1},{39,-1}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(convectifNonLineaire.port_a, heatCapacitor.port) annotation (
      Line(
      points={{33,-44.7},{33,-20},{39,-20},{39,-1}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(heatCapacitor.port, GLOext.Ts_ext) annotation (Line(
      points={{39,-1},{39,-20},{56,-20},{56,-44.6}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(convection_modele1.port_b, heatCapacitor.port) annotation (
      Line(
      points={{30,60.6},{32,60.6},{32,42},{39,42},{39,-1}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(heatCapacitor.port, temperatureSensor.port) annotation (Line(
      points={{39,-1},{46.5,-1},{46.5,-2},{54,-2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(temperatureSensor.T, T) annotation (Line(
      points={{66,-2},{77,-2},{77,0},{88,0}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(G, fLUXsurf.G) annotation (Line(
      points={{-100,0},{-94,0},{-94,-16},{-82.7,-16},{-82.7,-17}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(G, facteursTransmission.G) annotation (Line(
      points={{-100,0},{-54,0}},
      color={255,192,1},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}), graphics), Icon(
        coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={Rectangle(extent={{-60,20},{60,-20}},
            lineColor={0,0,255})}),
    Documentation(info="<html>
<p><i><b>Detailed physical model of photovoltaic panel (thermal capacity)</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model allows estimating the temperature of the photovoltaic module from external weather conditions, and by subtracting the part of the incident flux that is converted into electricity.</p>
<p><br>This model has exactly the same characteristics as the model <a href=\"modelica://BuildSysPro.Systems.Solar.PV.BasicModels.PVPanelSimplified\"><code>PVPanelSimplified</code></a>, see the documentation of the latter model for more information regarding the consideration of thermal aspects.</p>
<p><u><b>Bibliography</b></u></p>
<p>A thermal model for photovoltaic systems, A.D. Jones and C.P. Underwood, Solar Energy Vol.70, pp.349-359, 2001</p>
<p>A thermal model for photovoltaic panels under varying atmospheric conditions, S. Armstrong and W.G. Hurley, Applied Thermal Engineering Vol.30, pp.1488-1495, 2010</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>This model has the advantage of being detailed at the level of physical reality while reducing calculation time (by grouping all layers of the PV panel into a single thermal capacity).</p>
<p><b>Warning! </b>To date, this model can only be used with precision for a crystalline silicon technology.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 11/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end PVTemperatureEstimation;
