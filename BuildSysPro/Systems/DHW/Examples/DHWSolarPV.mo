within BuildSysPro.Systems.DHW.Examples;
model DHWSolarPV
extends Modelica.Icons.Example;
  Electric.DHWgeneric eCSstratifieElec(
    V=0.300,
    mitigeur=false,
    Pres=2400,
    kup=1e6,
    dT3=3,
    dT5=3,
    dT4=10,
    res_elec=true,
    echangeur=false,
    n_cold=1,
    nInj1=3,
    nSonde1=6,
    injection_elec=true,
    nInj2=3,
    nSonde2=6,
    T_sp2=358.15,
    nInj_haut=1,
    nSonde3=1,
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
    annotation (Placement(transformation(extent={{20,50},{40,70}})));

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
  BuildSysPro.Systems.Solar.PV.BasicModels.PVPanelSimplified
    pVmodelePhysiqueCapacitif(
    surface=24,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    eta_STC=0.153,
    mu_T=-0.49)
    annotation (Placement(transformation(extent={{-76,-30},{-56,-10}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-116,-28},{-96,-8}})));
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
      points={{40.4,60},{46,60},{46,58},{48.8,58}},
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
  connect(meteofile.G, pVmodelePhysiqueCapacitif.G) annotation (Line(
      points={{-97,-20},{-74.4,-20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.V, pVmodelePhysiqueCapacitif.Vit) annotation (Line(
      points={{-97,-23},{-88,-23},{-88,-16},{-75.2,-16}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, pVmodelePhysiqueCapacitif.T_ext) annotation (Line(
      points={{-97,-15},{-82,-15},{-82,-4},{-68.2,-4},{-68.2,-13}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.T_sky, pVmodelePhysiqueCapacitif.T_ciel) annotation (Line(
      points={{-97,-9},{-88,-9},{-88,0},{-60,0},{-60,-13},{-64,-13}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(pVmodelePhysiqueCapacitif.Pelec, eCSstratifieElec.P_injection)
    annotation (Line(
      points={{-57,-25},{-36.5,-25},{-36.5,-22.8},{-13.7,-22.8}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics), Documentation(info="<html>
            <p><i><b>Use example of ECSgenerique with direct injection of electricity</b></i></p>
            <p><u><b>Assumptions and equations</b></u></p>
            <p>Use example of the ECSgenerique model with:</p>
            <p>- the electric resistance connected to the grid</p>
            <p>- and direct injection of electricity (from PV source)</p>
            <p><u><b>Bibliography</b></u></p>
            <p>none</p>
            <p><u><b>Instructions for use</b></u></p>
            <p>none</p>
            <p><u><b>Known limits of the model / Precautions for use</b></u></p>
            <p>none</p>
            <p><u><b>Validations performed</b></u></p>
            <p>Model validated - Amy Lindsay 03/2014</p>
            <p><b>--------------------------------------------------------------<br>
            Copyright &copy; EDF 2009 - 2026<br>
            BuildSysPro version 4.0.0<br>
            Author : Amy LINDSAY, EDF (2014)<br>
            --------------------------------------------------------------</b></p></html>"));
end DHWSolarPV;
