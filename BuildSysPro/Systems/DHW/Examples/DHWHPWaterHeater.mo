within BuildSysPro.Systems.DHW.Examples;
model DHWHPWaterHeater
extends Modelica.Icons.Example;
  HeatPump.HPWaterHeater                bECS_Thermo
    annotation (Placement(transformation(extent={{40,-34},{60,-14}})));
  Modelica.Blocks.Sources.RealExpression Tamb(y=20) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,
        origin={50,26})));
  BuildSysPro.BoundaryConditions.Scenarios.ScenarioDHW scenarioECS(ConsoAn=
        36200/36287, ChoixScenario=2)
    annotation (Placement(transformation(extent={{-42,-40},{-22,-20}})));
  Modelica.Blocks.Sources.RealExpression Temps(y=time) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-86,56})));
  BoundaryConditions.Scenarios.StepFunctionMatPeriodic
    fctEscalierMatPeriodique1(
    periode=86400,
    table1=[0,0; 21600,1; 72000,2; 79200,3],
    table2=[0,1; 1,0; 2,0.5; 3,1])
    annotation (Placement(transformation(extent={{-62,46},{-42,66}})));
equation
  connect(Tamb.y, bECS_Thermo.T_int) annotation (Line(
      points={{50,15},{50,-12.6},{55.2,-12.6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(scenarioECS.Debit, bECS_Thermo.debit) annotation (Line(
      points={{-21.6,-30},{9.7,-30},{9.7,-32},{41,-32}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Temps.y, fctEscalierMatPeriodique1.u) annotation (Line(
      points={{-75,56},{-64,56}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fctEscalierMatPeriodique1.y[1], bECS_Thermo.OnOff) annotation (Line(
      points={{-41,56},{0,56},{0,-19},{41,-19}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,
            -100},{100,100}}), graphics),
                                Documentation(info="<html>
<p><h4>Use example of the DHW tank BECSThermo with the draw-off scenario M324.</h4></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>none</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Hassan Bouia 10/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Aurélie Kaemmerlen 04/2013: update of the periodic scenario using the Utilitaires.Scenario.FctEscalierMatPeriodique model introduced in the last update</p>
</html>"));
end DHWHPWaterHeater;
