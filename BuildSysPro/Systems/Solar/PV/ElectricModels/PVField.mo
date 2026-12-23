within BuildSysPro.Systems.Solar.PV.ElectricModels;
model PVField
  "Physical model of photovoltaic field determining the DC electrical variables (I, V, P) at the maximum power point"

  //Electrical part

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    param2diodes constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    "choice of PV module technology" annotation (
       choicesAllMatching=true, Dialog(
       tab="PV Panels",
       group="electrical characteristics"));
  parameter Integer N_modules_serie=5 "Number of modules in series"
     annotation (Dialog(tab="PV Panels", group=
           "electrical characteristics"));
  parameter Integer N_chaines_modules_para=2
    "Number of parallel module strings" annotation (Dialog(tab=
          "PV Panels", group="electrical characteristics"));

  // Thermal part

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    technoPV constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    "choice of PV technology" annotation (
       choicesAllMatching=true, Dialog(
       tab="PV Panels",
       group="thermal characteristics"));

  // installation PV

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the PV panel with respect to the horizontal (0° upwards, 180° towards the ground)"
    annotation (Dialog(tab="PV Panels", group="PV installation"));
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PV panel - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)"
    annotation (Dialog(tab="PV Panels", group="PV installation"));
  parameter Integer salete=0
    "0 - Clean panels, 1 - Slightly dirty panels, 2 - Moderately dirty panels, 3 - Very dirty panels"   annotation (Dialog(
      tab="PV Panels",
      group="PV installation"), choices(
      choice=0 "Clean panels",
      choice=1 "Slightly dirty panels",
      choice=2 "Moderately dirty panels",
      choice=3 "Very dirty panels",
      radioButtons=true));

  // Nonlinear equations resolution

  parameter Real tol=10e-6 "tolerance in the MPPT voltage estimation" annotation (Dialog(tab="Nonlinear equations resolution"));
  parameter Real eps=10e-4 "for the approximate calculation of the derivative" annotation (Dialog(tab="Nonlinear equations resolution"));

// Model internal variables

Real E=pVmodeleCapacitif.E;
Real T=pVmodeleCapacitif.T;

  BaseClasses.Thermal.PVTemperatureEstimation pVmodeleCapacitif(
    surface=param2diodes.Scell*param2diodes.Np*param2diodes.Ns*N_modules_serie*
        N_chaines_modules_para,
    incl=incl,
    azimut=azimut,
    salete=salete,
    technoPV=technoPV)
    annotation (Placement(transformation(extent={{-62,-14},{-34,14}})));
  Modelica.Blocks.Interfaces.RealInput Vit[2]
    "1- wind speed 2- wind direction (relative to South, in °)"
    annotation (Placement(transformation(extent={{-120,0},{-80,40}}),
        iconTransformation(extent={{-120,40},{-80,80}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "Solar flux: {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Azimuth, Height}"
    annotation (Placement(transformation(extent={{-120,-24},{-80,16}}),
        iconTransformation(extent={{-120,-20},{-80,20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "ambient temperature" annotation (Placement(transformation(extent={{-72,
            26},{-52,46}}), iconTransformation(extent={{-80,100},{-60,120}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(extent={{-44,26},
            {-24,46}}), iconTransformation(extent={{-40,100},{-20,120}})));
  Modelica.Blocks.Interfaces.RealOutput Impp_DC "current at MPP (A)" annotation (Placement(
        transformation(extent={{30,30},{50,50}}),  iconTransformation(
          extent={{80,50},{100,70}})));
  Modelica.Blocks.Interfaces.RealOutput Vmpp_DC "voltage at MPP (V)" annotation (Placement(
        transformation(extent={{30,10},{50,30}}),  iconTransformation(
          extent={{80,10},{100,30}})));
  Modelica.Blocks.Interfaces.RealOutput Pmpp_DC "maximum MPP power (W)" annotation (Placement(
        transformation(extent={{30,-10},{50,10}}), iconTransformation(
          extent={{80,-30},{100,-10}})));

  Modelica.Blocks.Interfaces.RealOutput Prod_mpp_DC_kWh "Production in kWh"
                                             annotation (Placement(
        transformation(extent={{30,-30},{50,-10}}),iconTransformation(
          extent={{80,-70},{100,-50}})));

algorithm
  if E<1 then
    Vmpp_DC:=0;
    Impp_DC:=0;
  else
    Vmpp_DC :=N_modules_serie*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Dichotomy(
      f=function Functions.PowerDerivative(
        T=T,
        E=E,
        param2diodes=param2diodes,
        eps=eps,
        tol=tol),
      a=0,
      b=1.5*param2diodes.Voc,
      tol=tol);
    Impp_DC :=N_chaines_modules_para*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
      f=function Functions.Current(
        V=Vmpp_DC/N_modules_serie,
        T=T,
        E=E,
        param2diodes=param2diodes),
      u=1.5*param2diodes.Isc,
      eps=eps,
      tol=tol);
  end if;

  Pmpp_DC:=Impp_DC*Vmpp_DC;

  pVmodeleCapacitif.Pelec:=Pmpp_DC;

equation

  connect(Vit, pVmodeleCapacitif.Vit) annotation (Line(
      points={{-100,20},{-70,20},{-70,5.6},{-60.88,5.6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_ext, pVmodeleCapacitif.T_ext) annotation (Line(
      points={{-62,36},{-62,23},{-51.08,23},{-51.08,9.8}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ciel, pVmodeleCapacitif.T_ciel) annotation (Line(
      points={{-34,36},{-34,23},{-45.2,23},{-45.2,9.8}},
      color={191,0,0},
      smooth=Smooth.None));

der( Prod_mpp_DC_kWh)=Pmpp_DC/(3600*1000);
  connect(G, pVmodeleCapacitif.G) annotation (Line(
      points={{-100,-4},{-83,-4},{-83,0},{-59.76,0}},
      color={255,192,1},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-80,80},{-20,0}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,80},{40,0}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{40,80},{100,0}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,0},{-20,-80}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,0},{40,-80}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{40,0},{100,-80}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{24,-14},{76,-24}},
          lineColor={255,255,255},
          textString="MPP DC Power"),
        Text(
          extent={{40,-56},{78,-64}},
          lineColor={255,255,255},
          textString="kWh MPP DC"),
        Text(
          extent={{34,64},{76,56}},
          lineColor={255,255,255},
          textString="MPP DC Current"),
        Text(
          extent={{36,26},{78,16}},
          lineColor={255,255,255},
          textString="MPP DC Voltage")}),
    Documentation(info="<html>
<p><i><b>Physical model of photovoltaic field determining the DC electrical variables (I, V, P) at the maximum power point</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model can be used alone or in combination with a <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.PVInverter\"><code>PVInverter</code></a> as part of a <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.PVFieldWithInverter\"><code>PVFieldWithInverter</code></a>.</p>
<p>This model allows calculating from weather data and characteristics of the photovoltaic installation, the current, voltage and power on the direct current (DC) side <u>at the maximum power point (MPP)</u>.</p>
<p>This model takes into account both thermal and electrical aspects of the panels.</p>
<p>It connects modules in series and module strings in parallel.</p>
<p>It assumes that all the modules in the installation are subjected to exactly the same lighting and temperature conditions, and that they have the same electrical characteristics (2-diode parameters): no shading, no electrical or thermal mismatch.</p>
<p>From the irradiance and temperature of the modules, the DC voltage at the MPP (maximum power point) for <u>a module</u> is obtained by finding the voltage that cancels the derivative of the DC power. Then, the corresponding current Idc_panneau is found using the <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.Current\"><code>Current</code></a> function.</p>
<p>For <u>the complete installation</u>:</p>
<p>Idc = Idc_panneau x nb_strings_modules_parallel</p>
<p>Vdc = Vdc_panneau x nb_modules_serie_per_string</p>
<p>Pdc = Vdc x Idc</p>
<p><u><b>Bibliography</b></u></p>
<p>A thermal model for photovoltaic systems, A.D. Jones and C.P. Underwood, Solar Energy Vol.70, pp.349-359, 2001</p>
<p>A thermal model for photovoltaic panels under varying atmospheric conditions, S. Armstrong and W.G. Hurley, Applied Thermal Engineering Vol.30, pp.1488-1495, 2010</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2012-02022-FR_Modelisation_d_une_centrale_photovoltaique.pdf\">Braisaz, B., & Dupeyrat, P. (2012). <i>Modélisation d'une centrale photovoltaïque</i>, H-E16-2012-02022-FR, EDF R&D, pp. 24-26 and 35-36.</a></p>
<p>A cell-to-module-to-array detailed model for photovoltaic panels, H. Tian, F. Mancilla-David, K. Ellis, E. Muljadi and P. Jenkins, Solar Energy Vol.86, 2012, pp. 2695-2706</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2013-00785-FR_Modele_de_centrale_photovoltaique_sous_Dymola.pdf\">Braisaz, B., Lindsay, A., & Dupeyrat, P. (2014). <i>Modèle de centrale photovoltaïque sous Dymola (Version 1)</i>, H-E16-2013-00785-FR, EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p><b>Warning! </b>To date, this model can only be used for crystalline silicon technology in theory, for the thermal part. However, it can also be used for other technologies, with some errors in estimating module temperature.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 12/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end PVField;
