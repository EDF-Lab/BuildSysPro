within BuildSysPro.Systems.Solar.PV.BasicModels;
model PVPanelNOCT
  "PV panel model, analytical temperature determination"

  // PV installation parameters

  parameter Modelica.Units.SI.Area surface=20 "PV panel area"
    annotation (Dialog(tab="PV Panels", group="PV installation"));
  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "tilt of the PV panel relative to the horizontal (0° upwards, 180° towards the ground)"
    annotation (Dialog(tab="PV Panels", group="PV installation"));
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PV panel - orientation relative to the South (S=0°, E=-90°, W=90°, N=180°)"
    annotation (Dialog(tab="PV Panels", group="PV installation"));

  // PV panel characteristics

  replaceable parameter BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    technoPV constrainedby BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    "choice of PV technology" annotation (
      choicesAllMatching=true, Dialog(
      compact=true,
      tab="PV Panels",
      group="PV panel characteristics"));
  parameter Real eta_STC=0.15
    "electrical efficiency under STC (1000W/m², 25°C) of the PV panel"
    annotation (Dialog(tab="PV Panels", group=
          "PV panel characteristics"));
  parameter Real mu_T=-0.5 "Temperature coefficient on the efficiency %/K"
                                                      annotation (Dialog(
        tab="PV Panels", group="PV panel characteristics"));
  parameter Modelica.Units.SI.Temperature T_NOCT=318.15
    "nominal operating cell temperature (NOCT)" annotation (Dialog(tab=
          "PV Panels", group="PV panel characteristics"));
  parameter Integer salete=0
    "0 - Clean panels, 1 - Slightly dirty panels, 2 - Moderately dirty panels, 3 - Very dirty panels"
    annotation (Dialog(
      compact=true,
      tab="PV Panels",
      group="PV panel characteristics"), choices(
      choice=0 "Clean panels",
      choice=1 "Slightly dirty panels",
      choice=2 "Moderately dirty panels",
      choice=3 "Very dirty panels",
      radioButtons=true));

  // Internal variables
  Real flux_transmis;
  Real Tcell;

  BoundaryConditions.Solar.Irradiation.FLUXsurf fLUXsurf(
    azimut=azimut,
    incl=incl,
    diffus_isotrope=1) annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-63,-17})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "Solar flux: {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Azimuth, Height}"
    annotation (Placement(transformation(extent={{-116,-16},{-84,16}}),
        iconTransformation(extent={{-100,-16},{-68,16}})));
  Modelica.Blocks.Interfaces.RealOutput Pelec "electrical power (W)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={90,0}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={90,-50})));
  BaseClasses.Optics.PVTransmissionFactors facteursTransmission(
    incl=incl,
    azimut=azimut,
    salete=salete)
    annotation (Placement(transformation(extent={{-72,-10},{-52,10}})));
  BaseClasses.Thermal.EfficiencyFunctionOfTemp rendementFctTemperature(eta_STC=
        eta_STC, mu_T=mu_T)
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
  Modelica.Blocks.Interfaces.RealInput Vit[2]
    "1- wind speed (m/s) 2- wind direction (relative to South, in °)"
    annotation (Placement(transformation(
        extent={{11,-11},{-11,11}},
        rotation=180,
        origin={-99,61}), iconTransformation(extent={{-8,-8},{8,8}}, origin=
           {-92,40})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "ambient temperature" annotation (Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-1,79}), iconTransformation(extent={{-32,60},{-12,80}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor
    annotation (Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-1,65})));
  Modelica.Blocks.Sources.RealExpression realExpression(y=Tcell)
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=180,
        origin={-12,-40})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedTemperature prescribedTemperature
    annotation (Placement(transformation(
        extent={{6,-6},{-6,6}},
        rotation=-90,
        origin={22,-22})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_cellule
    "cell temperature" annotation (Placement(transformation(extent={{
            16,-6},{28,6}}), iconTransformation(extent={{-10,-10},{10,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor1
    annotation (Placement(transformation(
        extent={{6,-6},{-6,6}},
        rotation=0,
        origin={-2,34})));
  Modelica.Blocks.Interfaces.RealOutput prod_kWh "electrical production (kWh)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={90,-20}),  iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={90,-80})));
equation
  flux_transmis =fLUXsurf.FluxIncExt[2]*facteursTransmission.FT_B + (fLUXsurf.FluxIncExt[
    1] - fLUXsurf.AzHSol[3])*facteursTransmission.FT_D + fLUXsurf.AzHSol[3]*
    facteursTransmission.FT_A;
  Tcell = temperatureSensor.T + (T_NOCT - 293.15)*flux_transmis*(11.11/(800
    *(2.56*Vit[1] + 8.55)))*(1 - (rendementFctTemperature.eta/technoPV.alpha_tau_n));
  Pelec = flux_transmis*surface*rendementFctTemperature.eta;
  der(prod_kWh)=Pelec/(3600*1000);

  connect(T_ext, temperatureSensor.port) annotation (Line(
      points={{-1,79},{-1,74.5},{-1,70},{-1,70}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(realExpression.y, prescribedTemperature.T) annotation (Line(
      points={{-1,-40},{22,-40},{22,-29.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedTemperature.port, T_cellule) annotation (Line(
      points={{22,-16},{22,0}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(T_cellule, temperatureSensor1.port) annotation (Line(
      points={{22,0},{22,34},{4,34}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(temperatureSensor1.T, rendementFctTemperature.T) annotation (Line(
      points={{-8,34},{-40,34},{-40,6.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(G, fLUXsurf.G) annotation (Line(
      points={{-100,0},{-94,0},{-94,-20},{-70.7,-20},{-70.7,-17}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(G, facteursTransmission.G) annotation (Line(
      points={{-100,0},{-70,0}},
      color={255,192,1},
      smooth=Smooth.None));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}), graphics={Rectangle(extent={{-60,20},{60,-20}},
            lineColor={0,0,255}),
        Text(
          extent={{86,-30},{100,-44}},
          lineColor={0,0,255},
          textString="Pelec"),
        Text(
          extent={{86,-62},{100,-76}},
          lineColor={0,0,255},
          textString="kWh")}),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}),  graphics={Rectangle(extent={{-20,12},{60,-12}},
            lineColor={0,0,255})}),
    Documentation(info="<html>
<p><i><b>PV panel model, analytical temperature determination</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>Model for calculating: module temperature, instantaneous electrical power and cumulative PV production</p>
<p><br>This model uses a simple equation to determine the temperature of photovoltaic cells: </p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/NOCT/T_NOCT.png\" alt=\"(T_cell-T_amb)/(T_NOCT-T_ambNOCT)=(I_T/I_NOCT)*(U_LNOCT/U_L)*(1-eta_T/(tau*alpha))\"/></p>
<p>The subscript NOCT means that these are parameters determined under normal operating conditions (Normal Operating Cell Temperature), i.e. with INOCT=800 W/m&sup2;, TambNOCT=20&deg;C, wind speed 1 m/s and without load. The temperature of the cells under such conditions (TNOCT) is vendor data (usually around 45&deg;C).</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/NOCT/tau_alpha.png\" alt=\"tau.alpha\"/> is the transmission-absorptance of the PV panel at normal incidence (usually around 0.9).</p>
<p>Finally, the heat loss coefficient here is chosen to be equal to: <img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/NOCT/hconv_vent.png\" alt=\"U_L=8.55+2.56*V\"/> where V is the wind speed.</p>
<p>The photovoltaic efficiency is calculated by RendementFctTemperature from BoiteAOutils.</p>
<p><u><b>Bibliography</b></u></p>
<p>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006, p. 760</p>
<p>Heat transfer during wind flow over rectangular bodies in the natural environment, F.L. Test, R.C. Lessmann and A. Johary, Journal of Heat Transfer Vol.103, pp.262-267, 1980</p>
<p><u><b>Instructions</b></u></p>
<p><b>Warning! </b>For PV technologies other than crystalline silicon, you still need to enter &quot;Silicium cristallin&quot; in the &quot;Techno PV&quot; part - this will not affect the calculation, but this field must be filled in.</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>This analytical model to determine the temperature of PV cells neglects some physical phenomena: capacitive effect of the PV panel (which stores heat), heat exchanges by radiation with the sky and the environment. It assumes a quasi-steady state at any instant, so any variation of the incident radiation on the PV panels will immediately affect the temperature (significant fluctuations). For large simulation time steps, e.g. 1 hour, this is not very critical. However, for smaller simulation steps, on the order of 10 minutes or below, a physical model should be used.</p>
<p><b>Warning! </b>For PV technologies other than crystalline silicon, this is the only PV panel model that can be used. Physical PV panel models are only applicable to crystalline silicon to date.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Amy Lindsay 03/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>11/2013 : changed diffuse model from HDKR to isotropic because it is more in line with data measured on site</p>
</html>"));
end PVPanelNOCT;
