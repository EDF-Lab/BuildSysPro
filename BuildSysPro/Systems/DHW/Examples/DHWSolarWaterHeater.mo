within BuildSysPro.Systems.DHW.Examples;
model DHWSolarWaterHeater
extends Modelica.Icons.Example;
  Modelica.Units.NonSI.Time_hour hour=time/3600;
  Modelica.Units.SI.Energy Conso;

  BuildSysPro.BoundaryConditions.Scenarios.ScenarioDHW scenarioECS(
    ConsoAn=36200/36287,
    fileName1="./M324_1.prn",
    fileName2="./ECS_M324_2.prn",
    ChoixScenario=2)
    annotation (Placement(transformation(extent={{-40,40},{-20,60}})));
  Solar.SolarWaterHeater                   ballonECSCapteurSolaire(type_T_cold=
        false)
    annotation (Placement(transformation(extent={{-20,-98},{80,2}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-100,-12},{-80,8}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperature(T=293.15)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={30,80})));
  Modelica.Blocks.Sources.RealExpression Temps(y=time) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-62,30})));
  BoundaryConditions.Scenarios.StepFunctionMatPeriodic
    fctEscalierMatPeriodique1(
    periode=86400,
    table1=[0,0; 21600,1; 72000,2; 79200,3],
    table2=[0,1; 1,0; 2,0.5; 3,1])
    annotation (Placement(transformation(extent={{-38,20},{-18,40}})));
equation
  der(Conso)=ballonECSCapteurSolaire.Pelec;

  connect(scenarioECS.Debit, ballonECSCapteurSolaire.debit)
    annotation (Line(
      points={{-19.6,50},{40,50},{40,-3}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.G, ballonECSCapteurSolaire.G) annotation (Line(
      points={{-81,-4},{-60,-4},{-60,-24},{-4,-24},{-4,-23}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(meteofile.T_dry, ballonECSCapteurSolaire.T_ext) annotation (Line(
      points={{-81,1},{-44,1},{-44,-11},{-4,-11}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(fixedTemperature.port, ballonECSCapteurSolaire.T_int) annotation (
      Line(
      points={{40,80},{63,80},{63,-3}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(fctEscalierMatPeriodique1.y[1], ballonECSCapteurSolaire.OnOff)
    annotation (Line(
      points={{-17,30},{25,30},{25,-3}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Temps.y, fctEscalierMatPeriodique1.u) annotation (Line(
      points={{-51,30},{-40,30}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,
            -100},{100,100}})), Documentation(info="<html>
            <p><h4>Use example of the DHW tank BECSThermo with the draw-off scenario M324.</h4></p>
            <p>Model validated - Hubert Blervaque 06/2011</p>
            <p><u><b>Description</b></u></p>
            <p>Example of DHW production using an electric tank coupled to a solar collector</p>
            <p><u><b>Model</b></u></p>
            <p>This model requires weather data and a draw-off scenario which indicates the flow rate subtracted from the tank (in kg/h)</p>
            <p><b>--------------------------------------------------------------<br>
            Copyright &copy; EDF 2009 - 2026<br>
            BuildSysPro version 4.0.0<br>
            Author : Hubert BLERVAQUE, EDF (2011)<br>
            --------------------------------------------------------------</b></p></html>", revisions="<html>
            <p>Aurélie Kaemmerlen 04/2013: update of the periodic scenario using the Utilitaires.Scenario.FctEscalierMatPeriodique model introduced in the last update</p>
            </html>"));
end DHWSolarWaterHeater;
