within BuildSysPro.Building.Examples.HeatTransfer;
model R3C2_PIDFixed "Test of R3C2 model with PIDFixed"

  Building.Zones.HeatTransfer.R3C2 R3C2_1 annotation (Placement(transformation(extent={{0,0},{20,20}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-60,40},{-40,60}})));
  Modelica.Blocks.Sources.RealExpression Apports
    annotation (Placement(transformation(extent={{-60,2},{-40,24}})));
  BuildSysPro.Systems.Controls.PIDFixed
                                   PID(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    k=87.787,
    Ti=1/0.0030396)
    annotation (Placement(transformation(extent={{-2,-42},{20,-20}})));
equation
  connect(meteofile.T_dry, R3C2_1.T_ext) annotation (Line(points={{-41,53},{26,
          53},{26,10},{21,10}}, color={191,0,0}));
  connect(PID.T_room, R3C2_1.T_int) annotation (Line(points={{10.1,-21.1},{10.1,
          -12.5},{10,-12.5},{10,2}}, color={191,0,0}));
  connect(meteofile.G, R3C2_1.G) annotation (Line(points={{-41,48},{-26,48},{-26,
          4},{-2,4}}, color={0,0,127}));
  connect(Apports.y, R3C2_1.P_AI) annotation (Line(points={{-39,13},{-20,13},{-20,
          16},{-2.1,16}}, color={0,0,127}));
  connect(Apports.y, R3C2_1.P_Qch) annotation (Line(points={{-39,13},{-20,13},{-20,
          10},{-2,10}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia 01/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"),
    experiment(StopTime=3.1536e+007),
    __Dymola_experimentSetupOutput);
end R3C2_PIDFixed;
