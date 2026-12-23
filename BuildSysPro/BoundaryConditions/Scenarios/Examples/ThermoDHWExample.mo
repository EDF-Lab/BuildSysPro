within BuildSysPro.BoundaryConditions.Scenarios.Examples;
model ThermoDHWExample
extends Modelica.Icons.Example;
  Systems.DHW.HeatPump.HPWaterHeater bECS_Thermo
    annotation (Placement(transformation(extent={{42,-14},{62,6}})));
  Modelica.Blocks.Sources.RealExpression Tamb(y=20) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,
        origin={52,30})));
  BuildSysPro.BoundaryConditions.Scenarios.StepFunctionMat scenAICVF(
    tableOnFile1=true,
    tableOnFile2=true,
    tableName2="data2",
    tableName1="data1",
    fileName1=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ECS_AICVF_1.prn"),
    fileName2=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/ECS_AICVF_2.prn"))
    annotation (Placement(transformation(extent={{-40,-20},{-20,0}})));

  Modelica.Blocks.Sources.RealExpression Temps(y=time) "Ambient temperature"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-70,-10})));
  Modelica.Blocks.Math.Gain ConsoEauAnnuelle(k=42000)
    "Annual consumption in L"
    annotation (Placement(transformation(extent={{0,-20},{20,0}})));
  Modelica.Blocks.Sources.RealExpression Heure(y=mod(time/3600, 24))
    "Ambient temperature"
    annotation (Placement(transformation(extent={{-20,-10},{20,10}},
        rotation=0,
        origin={-60,30})));
  BuildSysPro.BoundaryConditions.Scenarios.StepFunctionSimpleXY
    fctEscalierPeriodique1(
    X={0,6,20,22,24},
    Y={1,0,0.5,1,1},
    periode=24) annotation (Placement(transformation(extent={{0,20},{20,40}})));
equation
  connect(Tamb.y, bECS_Thermo.T_int) annotation (Line(
      points={{52,19},{52,7.4},{57.2,7.4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Temps.y, scenAICVF.u) annotation (Line(
      points={{-59,-10},{-42,-10}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(scenAICVF.y[1], ConsoEauAnnuelle.u) annotation (Line(
      points={{-19,-10},{-2,-10}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ConsoEauAnnuelle.y, bECS_Thermo.debit) annotation (Line(
      points={{21,-10},{32,-10},{32,-12},{43,-12}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Heure.y, fctEscalierPeriodique1.x) annotation (Line(
      points={{-38,30},{-2,30}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fctEscalierPeriodique1.y, bECS_Thermo.OnOff) annotation (Line(
      points={{21,30},{34,30},{34,1},{43,1}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={
        Ellipse(
          extent={{4,-64},{-64,-44}},
          lineColor={0,0,255},
          startAngle=0,
          endAngle=360),
        Line(
          points={{-30,-24},{-30,-44}},
          color={0,0,255},
          smooth=Smooth.None),
        Text(
          extent={{-96,-52},{34,-56}},
          lineColor={0,0,255},
          textString="AICVF draw-off scenario"),
        Ellipse(
          extent={{86,-34},{20,-22}},
          lineColor={0,0,255},
          startAngle=0,
          endAngle=360),
        Text(
          extent={{-12,-26},{118,-30}},
          lineColor={0,0,255},
          textString="Thermo DHW cylinder"),
        Line(
          points={{52,-14},{52,-22}},
          color={0,0,255},
          smooth=Smooth.None)}),Documentation(info="<html>
<p><h4>Example of application of step scenarios:</h4></p>
<p><h4>Modeling of a thermo DHW cylinder</h4></p>
<p><u><b>Hypotheses and equations</b></u></p>
<p>This example uses two models of step scenarios:</p>
<p> - A simple daily periodic scenario controlling the fraction of maximum power to inject into the tank when the auxiliary electric heating starts operating.</p>
<p> - An annual draw-off scenario recommended by AICVF, read from files.</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known model limits / Usage precautions</b></u></p>
<p> Take care to enter the data files with the correct path</p>

<p><u><b>Validations performed by Hassan BOUIA (07/2012)</b></u></p>
<p>Validated model - Hassan Bouia 07/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>"),
    experiment(StopTime=864000, Interval=60),
    __Dymola_experimentSetupOutput);
end ThermoDHWExample;
