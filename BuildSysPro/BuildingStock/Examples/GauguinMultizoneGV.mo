within BuildSysPro.BuildingStock.Examples;
model GauguinMultizoneGV "GV calculation of GauguinMultiZone"
  extends Modelica.Icons.Example;

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinMultizone gauguinMultizone(redeclare
      BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN.Gauguin1989to2000
                                                                                             paraMaisonRT, EmplacementAppartement=1)
    annotation (Placement(transformation(extent={{-32,-32},{30,38}})));
  Modelica.Blocks.Sources.RealExpression G[10](y=fill(0, 10))
    annotation (Placement(transformation(extent={{-100,34},{-80,54}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperature(T=292.15)
    annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=0,
        origin={70,50})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.FixedTemperature fixedTemperature2(T=293.15)
    annotation (Placement(transformation(extent={{80,-10},{60,10}})));
equation
  connect(G.y, gauguinMultizone.G)
    annotation (Line(
      points={{-79,44},{-58,44},{-58,31.5},{-37.58,31.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gauguinMultizone.T_int_common, fixedTemperature2.port)
    annotation (Line(
      points={{29.38,12.5},{40,12.5},{40,0},{60,0}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(fixedTemperature.port, gauguinMultizone.T_ext)
    annotation (Line(
      points={{60,50},{40,50},{40,25},{30,25}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_room3)
    annotation (Line(points={{60,0},{40,0},{40,22},{17.6,22}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_washroom)
    annotation (Line(points={{60,0},{40,0},{40,13},{17.6,13}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_entrance)
    annotation (Line(points={{60,0},{40,0},{40,4.5},{17.6,4.5}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_kitchen)
    annotation (Line(points={{60,0},{40,0},{40,-4},{17.6,-4}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_room2)
    annotation (Line(points={{60,0},{40,0},{40,42},{2.1,42},{2.1,21.5}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_bathroom)
    annotation (Line(points={{60,0},{40,0},{40,42},{2.1,42},{2.1,14.5}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_living)
    annotation (Line(points={{60,0},{40,0},{40,-34},{-6,-34},{-6,-10},{-7.2,-10},{-7.2,-6.5}}, color={191,0,0}));
  connect(fixedTemperature2.port, gauguinMultizone.T_int_room1)
    annotation (Line(points={{60,0},{40,0},{40,42},{-16,42},{-16,21},{-15.26,21}}, color={191,0,0}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),           Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Example of GV calculation (heat losses of a building for a 1°C difference between inside and outside) for the <code>MatisseMonozone</code> model (constant interior temperature, no internal gains, no solar gains).</p>
<p>The result can be read when the balance is reached, calculating the ratio between the power injected to the building heatport by the <code>FixedTemperature</code> model and the temperature gap between inside and outside.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hasan Sayegh 06/2022</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan SAYEGH, EDF (2022)<br>
--------------------------------------------------------------</b></p>
</html>"),
    experiment(StopTime = 864000, Tolerance = 0.0001, StartTime = 0, Interval = 3600),
    __OpenModelica_simulationFlags(s = "cvode"));
end GauguinMultizoneGV;
