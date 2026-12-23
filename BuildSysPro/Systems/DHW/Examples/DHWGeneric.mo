within BuildSysPro.Systems.DHW.Examples;
model DHWGeneric
extends Modelica.Icons.Example;
  Electric.DHWgeneric
             eCSstratifieElec(
    V=0.300,
    mitigeur=false,
    Pres=2400,
    kup=1e6,
    dT3=3,
    dT5=3,
    dT4=10,
    res_elec=true,
    injection_elec=false,
    echangeur=false,
    n_cold=1,
    nc=4,
    nInj1=2,
    nSonde1=4,
    nInj_bas=1,
    nInj2=1,
    nSonde2=1,
    nInj_haut=1,
    nSonde3=1,
    T_sp2=328.15,
    T_sp3=343.15)
    annotation (Placement(transformation(extent={{-20,-48},{22,-6}})));
  BuildSysPro.BoundaryConditions.Weather.ColdWaterTempReader
    lecteurTempEauFroide(pth=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/eau_froide_H1a.txt"))
    annotation (Placement(transformation(extent={{-50,-84},{-30,-64}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperature(T=293.15)
    annotation (Placement(transformation(extent={{70,-46},{62,-38}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor
    annotation (Placement(transformation(extent={{-26,-78},{-18,-70}})));
  BuildSysPro.BoundaryConditions.Scenarios.ScenarioDHW scenarioECS(
    ChoixScenario=3,
    fileName1=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/ECS_M324_1.prn"),
    fileName2=Modelica.Utilities.Files.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Scenarios/ECS_M324_2.prn"))
    annotation (Placement(transformation(extent={{18,50},{38,70}})));

  Modelica.Blocks.Math.Gain gain(k=1/3600)
    annotation (Placement(transformation(extent={{50,52},{62,64}})));
  BuildSysPro.BoundaryConditions.Scenarios.StepFunctionMatPeriodic
    fctEscalierMatPeriodique1(
    periode=86400,
    table1=[0,0; 21600,1; 72000,2; 79200,3],
    table2=[0,1; 1,0; 2,0.5; 3,1])
    annotation (Placement(transformation(extent={{-72,4},{-52,24}})));
  Modelica.Blocks.Sources.RealExpression Temps(y=time) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-94,14})));
equation

  connect(fixedTemperature.port, eCSstratifieElec.T_int) annotation (Line(
      points={{62,-42},{36,-42},{36,-54},{-5.3,-54},{-5.3,-45.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(lecteurTempEauFroide.T_cold, temperatureSensor.port) annotation (Line(
      points={{-31,-74.2},{-28.5,-74.2},{-28.5,-74},{-26,-74}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(temperatureSensor.T, eCSstratifieElec.T_cold) annotation (Line(
      points={{-18,-74},{1,-74},{1,-45.9}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(scenarioECS.Debit, gain.u) annotation (Line(
      points={{38.4,60},{46,60},{46,58},{48.8,58}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.y, eCSstratifieElec.debit_mitige) annotation (Line(
      points={{62.6,58},{68,58},{68,-2},{-1.1,-2},{-1.1,-8.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Temps.y, fctEscalierMatPeriodique1.u) annotation (Line(
      points={{-83,14},{-74,14}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fctEscalierMatPeriodique1.y[1], eCSstratifieElec.OnOff) annotation (
      Line(
      points={{-51,14},{-30,14},{-30,-14.4},{-13.7,-14.4}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics), Documentation(info="<html>
<p><i><b>Example of using ECSgenerique in normal configuration</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>Example of use of the ECSgenerique model in normal configuration (electric resistance connected to the network).</p>
<p><u><b>Bibliography</b></u></p>
<p>nothing</p>
<p><u><b>Instructions for use</b></u></p>
<p>nothing</p>
<p><u><b>Known limitations of the model / Precautions for use</b></u></p>
<p>nothing</p>
<p><u><b>Validations carried out</b></u></p>
<p>Validated model - Amy Lindsay 03/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end DHWGeneric;
