within BuildSysPro.Systems.Solar.PV.ElectricModels;
model PVFieldWithInverter
  "Assembly of a photovoltaic field and an inverter"

//PV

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

//onduleur

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    paramond constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    "Choice of inverter model" annotation (
      choicesAllMatching=true, Dialog(
      tab="PV Inverter",
      group="inverter characteristics"));
 parameter Boolean BridageAC=false
   "AC power limitation at the inverter output"                                annotation(Dialog(tab="Clipping"));

  parameter Boolean tableauDeBridageSurFichier=false
    "= true, if the AC power limitation setpoint table is defined in a file"
    annotation(Dialog(tab="Clipping",enable=BridageAC));
  parameter Real tableauDeBridage[:, :] = [0, 1e20]
    "Limitation table: 1st column, time; 2nd column: the imposed AC power at the inverter output as a function of time"
       annotation(Dialog(tab="Clipping", enable = BridageAC and not tableauDeBridageSurFichier));
  parameter String nomTableau="NoName" "Table name in the file"
       annotation(Dialog(tab="Clipping", enable = BridageAC and tableauDeBridageSurFichier));
  parameter String nomFichier="NoName"
    "File containing the AC limitation setpoint table"
        annotation(Dialog(tab="Clipping", enable = BridageAC and tableauDeBridageSurFichier,
                          __Dymola_loadSelector(filter="Text files (*.txt);;Matlab files (*.mat)",
                          caption="Open the file with the AC limitation setpoints")));
  parameter Modelica.Blocks.Types.Smoothness smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments
    "Interpolation type of data in the table"
  annotation(Dialog(tab="Clipping", enable=BridageAC));
  parameter Modelica.Blocks.Types.Extrapolation extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint
    "Extrapolation outside the definition domain of the table"
  annotation(Dialog(tab="Clipping", enable=BridageAC));

  Modelica.Blocks.Interfaces.RealInput Vit[2]
    "1- wind speed 2- wind direction (relative to South, in °)"
    annotation (Placement(transformation(extent={{-120,-14},{-80,26}}),
        iconTransformation(extent={{-120,50},{-80,90}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "Solar flux: {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Azimuth, Height}"
    annotation (Placement(transformation(extent={{-120,-40},{-80,0}}),
        iconTransformation(extent={{-120,0},{-80,40}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "ambient temperature" annotation (Placement(transformation(extent={{-40,
            80},{-20,100}}), iconTransformation(extent={{-66,84},{-46,104}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(extent={{0,80},
            {20,100}}), iconTransformation(extent={{-28,84},{-8,104}})));
  Modelica.Blocks.Interfaces.RealOutput Impp_DC "Current at MPP (A)" annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-36,-70}),                         iconTransformation(
          extent={{14,60},{34,80}})));
  Modelica.Blocks.Interfaces.RealOutput Vmpp_DC "Voltage at MPP (V)" annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-54,-70}),                         iconTransformation(
          extent={{14,40},{34,60}})));
  Modelica.Blocks.Interfaces.RealOutput Pmpp_DC "Maximum MPP power (W)" annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-70,-70}),                         iconTransformation(
          extent={{14,20},{34,40}})));
  Modelica.Blocks.Interfaces.RealOutput Prod_mpp_DC_kWh
    "DC production at MPP in kWh"            annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-86,-70}),                         iconTransformation(
          extent={{62,-68},{82,-48}})));
  Modelica.Blocks.Interfaces.RealOutput Prod_DC_kWh
    "Actual DC production in kWh"           annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={44,-70}),                          iconTransformation(
          extent={{14,-88},{34,-68}})));
  Modelica.Blocks.Interfaces.RealOutput Prod_AC_kWh
    "Actual AC production in kWh"           annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={4,-70}),                           iconTransformation(
          extent={{14,0},{34,20}})));
  Modelica.Blocks.Interfaces.RealOutput P_AC "Actual AC power (W)"
                                             annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={22,-70}),                          iconTransformation(
          extent={{62,-48},{82,-28}})));
  Modelica.Blocks.Interfaces.RealOutput P_DC "Actual DC power (W)"
                                             annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={60,-70}),                          iconTransformation(
          extent={{14,-68},{34,-48}})));
  Modelica.Blocks.Interfaces.RealOutput I_DC "Actual DC current (A)"
                                             annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={88,-70}),                          iconTransformation(
          extent={{14,-28},{34,-8}})));
  Modelica.Blocks.Interfaces.RealOutput V_DC "Actual DC voltage (V)"
                                             annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={74,-70}),                          iconTransformation(
          extent={{14,-48},{34,-28}})));

  PVField champPV(
    param2diodes=param2diodes,
    N_modules_serie=N_modules_serie,
    N_chaines_modules_para=N_chaines_modules_para,
    technoPV=technoPV,
    incl=incl,
    azimut=azimut,
    salete=salete,
    tol=tol,
    eps=eps)
    annotation (Placement(transformation(extent={{-54,-10},{-34,10}})));
  PVInverter     onduleurPV(
    param2diodes=param2diodes,
    N_modules_serie=N_modules_serie,
    N_chaines_modules_para=N_chaines_modules_para,
    technoPV=technoPV,
    incl=incl,
    azimut=azimut,
    salete=salete,
    tol=tol,
    eps=eps,
    paramond=paramond,
    tableauDeBridageSurFichier=tableauDeBridageSurFichier,
    tableauDeBridage=if BridageAC then tableauDeBridage else [0, 1e20],
    nomTableau=nomTableau,
    nomFichier=nomFichier,
    smoothness=smoothness,
    extrapolation=extrapolation,
    BridageAC=BridageAC)
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
equation
  connect(champPV.Impp_DC, onduleurPV.Impp_DC) annotation (Line(
      points={{-35,6},{-10,6},{-10,2},{23,2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(champPV.Vmpp_DC, onduleurPV.Vmpp_DC) annotation (Line(
      points={{-35,2},{-24,2},{-24,-2},{23,-2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(champPV.Pmpp_DC, onduleurPV.Pmpp_DC) annotation (Line(
      points={{-35,-2},{-26,-2},{-26,-8},{23,-8},{23,-5.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Vit, champPV.Vit) annotation (Line(
      points={{-100,6},{-54,6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Vit, onduleurPV.Vit) annotation (Line(
      points={{-100,6},{-74,6},{-74,52},{6,52},{6,6},{20,6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(G, champPV.G) annotation (Line(
      points={{-100,-20},{-74,-20},{-74,0},{-54,0}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(G, onduleurPV.G) annotation (Line(
      points={{-100,-20},{0,-20},{0,0},{20,0}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(T_ext, champPV.T_ext) annotation (Line(
      points={{-30,90},{-32,90},{-32,26},{-51,26},{-51,11}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ciel, champPV.T_ciel) annotation (Line(
      points={{10,90},{10,22},{-47,22},{-47,11}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, onduleurPV.T_ext) annotation (Line(
      points={{-30,90},{-32,90},{-32,26},{23,26},{23,11}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ciel, onduleurPV.T_ciel) annotation (Line(
      points={{10,90},{10,22},{27,22},{27,11}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(champPV.Impp_DC, Impp_DC) annotation (Line(
      points={{-35,6},{-10,6},{-10,-46},{-36,-46},{-36,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(champPV.Vmpp_DC, Vmpp_DC) annotation (Line(
      points={{-35,2},{-24,2},{-24,-36},{-54,-36},{-54,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(champPV.Pmpp_DC, Pmpp_DC) annotation (Line(
      points={{-35,-2},{-26,-2},{-26,-28},{-70,-28},{-70,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(champPV.Prod_mpp_DC_kWh, Prod_mpp_DC_kWh) annotation (Line(
      points={{-35,-6},{-32,-6},{-32,-26},{-86,-26},{-86,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(onduleurPV.I_DC, I_DC) annotation (Line(
      points={{39,7},{88,7},{88,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(onduleurPV.P_DC, P_DC) annotation (Line(
      points={{39,3},{60,3},{60,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(onduleurPV.V_DC, V_DC) annotation (Line(
      points={{39,5},{74,5},{74,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(onduleurPV.Prod_DC_kWh, Prod_DC_kWh) annotation (Line(
      points={{39,1},{44,1},{44,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(onduleurPV.P_AC, P_AC) annotation (Line(
      points={{39,-4},{42,-4},{42,-52},{22,-52},{22,-70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(onduleurPV.Prod_AC_kWh, Prod_AC_kWh) annotation (Line(
      points={{39,-6},{40,-6},{40,-44},{4,-44},{4,-70}},
      color={0,0,127},
      smooth=Smooth.None));

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                                               graphics={
        Rectangle(
          extent={{-80,80},{-50,38}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-50,80},{-20,40}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,40},{-50,0}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-50,40},{-20,0}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,80},{10,40}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,40},{10,0}},
          lineColor={0,0,0},
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,-8},{10,-88}},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Text(
          extent={{-64,-30},{0,-62}},
          lineColor={0,0,0},
          textString="Inverter"),
        Rectangle(
          extent={{10,80},{36,0}},
          lineColor={0,0,0},
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{36,44},{80,32}},
          lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid,
          textString="MPP without 
inverter"),
        Rectangle(
          extent={{10,-8},{36,-88}},
          lineColor={0,0,0},
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{58,-28},{84,-68}},
          lineColor={0,0,0},
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{30,-44},{66,-52}},
          lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid,
          textString="DC/AC"),
        Text(
          extent={{42,-72},{86,-84}},
          lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid,
          textString="with inverter")}),
    Documentation(info="<html>
<p><i><b>Assembly of a photovoltaic field and an inverter</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Assembling the photovoltaic field and the inverter avoids having to re-enter a certain amount of information common to both models (in particular the characteristics of the photovoltaic installation, which are embedded in the inverter model, for the reasons explained in the documentation of the inverter model).</p>
<p>This model allows having as output both the electrical characteristics at the MPP (maximum power point) and the electrical characteristics in real operation (due to the presence of the inverter):</p>
<p>- MPP: voltage, current, power, production</p>
<p>- \"real\" DC: voltage, current, power, production</p>
<p>- \"real\" AC: power, production</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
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
end PVFieldWithInverter;
