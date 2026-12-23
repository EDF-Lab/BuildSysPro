within BuildSysPro.Systems.DHW.Examples;
model DHWSolarHybrid
extends Modelica.Icons.Example;
  .BuildSysPro.Systems.Solar.Hybrid.PV_T pV_T(redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV)
    annotation (Placement(transformation(extent={{-12,10},{10,30}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-82,10},{-62,30}})));
  Electric.DHWgeneric                eCSstratifieElec(
    echangeur=true,
    V=0.300,
    n_cold=3,
    nInj1=4,
    mitigeur=false,
    Pres=2400,
    kup=1e6,
    nSonde1=10,
    dT3=3,
    dT5=3,
    dT4=10,
    res_elec=true,
    injection_elec=false,
    nInj_haut=3,
    nInj_bas=1,
    nSonde3=2,
    nInj2=1,
    nSonde2=1,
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
    annotation (Placement(transformation(extent={{20,50},{40,70}})));

  Modelica.Blocks.Math.Gain gain(k=1/3600)
    annotation (Placement(transformation(extent={{50,52},{62,64}})));
  Modelica.Blocks.Sources.RealExpression Temps(y=time) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-90,-8})));
  BuildSysPro.BoundaryConditions.Scenarios.StepFunctionMatPeriodic
    fctEscalierMatPeriodique1(
    periode=86400,
    table1=[0,0; 21600,1; 72000,2; 79200,3],
    table2=[0,1; 1,0; 2,0.5; 3,1])
    annotation (Placement(transformation(extent={{-70,-18},{-50,2}})));
equation

  connect(meteofile.G, pV_T.FluxSolaire) annotation (Line(
      points={{-63,18},{-34,18},{-34,60},{-1,60},{-1,26}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, pV_T.T_ext) annotation (Line(
      points={{-63,23},{-42,23},{-42,40},{-5.4,40},{-5.4,28}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.T_sky, pV_T.T_ciel) annotation (Line(
      points={{-63,29},{-62,29},{-62,78},{3.62,78},{3.62,28}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(meteofile.V, pV_T.V) annotation (Line(
      points={{-63,15},{-22,15},{-22,28.1},{-10.35,28.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(eCSstratifieElec.Tsortie_echangeur, pV_T.WaterIn) annotation (Line(
      points={{-13.7,-37.5},{-18,-37.5},{-18,17.8},{-10.9,17.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(eCSstratifieElec.OnOff_echangeur, pV_T.OnOff_circulation_fluide)
    annotation (Line(
      points={{-13.7,-41.7},{-26,-41.7},{-26,22},{-12,22}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(pV_T.WaterOut[1], eCSstratifieElec.Tentree_echangeur) annotation (
      Line(
      points={{8.9,17.3},{28,17.3},{28,2},{-34,2},{-34,-33.3},{-13.7,-33.3}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(pV_T.WaterOut[2], eCSstratifieElec.debit_echangeur) annotation (Line(
      points={{8.9,18.3},{28,18.3},{28,2},{-34,2},{-34,-29.1},{-13.7,-29.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fixedTemperature.port, eCSstratifieElec.T_int) annotation (Line(
      points={{62,-42},{36,-42},{36,-54},{-5.3,-54},{-5.3,-45.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(fixedTemperature.port, pV_T.T_int) annotation (Line(
      points={{62,-42},{58,-42},{58,-40},{44,-40},{44,4},{-1,4},{-1,9}},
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
      points={{-79,-8},{-72,-8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fctEscalierMatPeriodique1.y[1], eCSstratifieElec.OnOff) annotation (
      Line(
      points={{-49,-8},{-32,-8},{-32,-14.4},{-13.7,-14.4}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics), Documentation(info="<html>
            <p><i><b>Use example of ECSgenerique with heat exchanger</b></i></p>
            <p><br><u><b>Assumptions and equations</b></u></p>
            <p>Use example of the ECSgenerique model with:</p>
            <p>- electric resistance connected to the grid</p>
            <p>- and heat exchanger whose hot water comes from PV-T panels (for more information, see the documentation for <a href=\"modelica://BuildSysPro.Systems.Solar.Hybrid.PV_T\">PV-T</a> panels).</p>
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
end DHWSolarHybrid;
