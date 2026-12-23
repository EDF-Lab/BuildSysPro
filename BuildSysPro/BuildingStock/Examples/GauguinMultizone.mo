within BuildSysPro.BuildingStock.Examples;
model GauguinMultizone
  extends Modelica.Icons.Example;

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinMultizone gauguinMultizone(
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN.Gauguin2012_MTD
      paraMaisonRT,
    EmplacementAppartement=3,
    GLOEXT=false,
    CLOintPlancher=true,
    QVin=true,
    useVolet=false,
    useOuverture=false,
    useReduction=false)
    annotation (Placement(transformation(extent={{-26,-50},{28,28}})));
  Modelica.Blocks.Sources.Constant renouv_air(each k=50)  annotation (Placement(transformation(extent={{52,30},{44,38}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{54,-2},{44,8}})));
  Modelica.Blocks.Sources.BooleanConstant ouverture[1](each k=true)
                                                       annotation (Placement(transformation(extent={{-46,38},{-38,46}})));
  Modelica.Blocks.Sources.Constant fermeture[1](each k=0.5)
                                                          annotation (Placement(transformation(extent={{34,36},{26,44}})));
  BuildSysPro.Systems.Controls.PIDSingleOrDualMode pIDSingleOrDualMode[8](
      each cooling_mode=false, each use_power_integrators=true)
    annotation (Placement(transformation(extent={{42,-40},{52,-30}})));
equation

  connect(meteofile.T_sky, gauguinMultizone.T_sky)
    annotation (Line(points={{44.5,7.5},{34,7.5},{34,5.71429},{28,5.71429}},   color={191,0,0}));

  connect(renouv_air.y, gauguinMultizone.RenouvAir)
    annotation (Line(points={{43.6,34},{-46,34},{-46,-34},{-31.4,-34},{-31.4,-33.2857}},
                                                                                    color={0,0,127}));
  connect(meteofile.G, gauguinMultizone.G) annotation (Line(points={{44.5,2},{36,2},{36,34},{-46,34},{-46,20},{-30,20},
          {-30,20.7571},{-30.86,20.7571}},
                             color={0,0,127}));
  connect(meteofile.T_dry, gauguinMultizone.T_ext)
    annotation (Line(points={{44.5,4.5},{34,4.5},{34,13.5143},{28,13.5143}},   color={191,0,0}));
  connect(meteofile.V, gauguinMultizone.V)
    annotation (Line(points={{44.5,0.5},{36,0.5},{36,34},{-46,34},{-46,9.61429},{-30.86,9.61429}},   color={0,0,127}));
  connect(ouverture.y, gauguinMultizone.ouvertureSejour)
    annotation (Line(points={{-37.6,42},{-9.53,42},{-9.53,20.4786}},                    color={255,0,255}));
  connect(ouverture.y, gauguinMultizone.ouvertureCuisine)
    annotation (Line(points={{-37.6,42},{-3.05,42},{-3.05,20.4786}},                 color={255,0,255}));
  connect(ouverture.y, gauguinMultizone.ouvertureChambre1)
    annotation (Line(points={{-37.6,42},{3.43,42},{3.43,20.4786}},                color={255,0,255}));
  connect(ouverture.y, gauguinMultizone.ouvertureChambre3)
    annotation (Line(points={{-37.6,42},{10.99,42},{10.99,20.4786}},              color={255,0,255}));
  connect(ouverture.y, gauguinMultizone.ouvertureChambre2)
    annotation (Line(points={{-37.6,42},{18,42},{18,32},{18.01,32},{18.01,20.4786}}, color={255,0,255}));
  connect(fermeture.y, gauguinMultizone.fermetureChambre2)
    annotation (Line(points={{25.6,40},{20.71,40},{20.71,20.4786}}, color={0,0,127}));
  connect(fermeture.y, gauguinMultizone.fermetureChambre3)
    annotation (Line(points={{25.6,40},{13.69,40},{13.69,20.4786}}, color={0,0,127}));
  connect(fermeture.y, gauguinMultizone.fermetureChambre1)
    annotation (Line(points={{25.6,40},{6,40},{6,20.4786},{6.13,20.4786}}, color={0,0,127}));
  connect(fermeture.y, gauguinMultizone.fermetureCuisine)
    annotation (Line(points={{25.6,40},{-0.35,40},{-0.35,20.4786}}, color={0,0,127}));
  connect(fermeture.y, gauguinMultizone.fermetureSejour)
    annotation (Line(points={{25.6,40},{-6.83,40},{-6.83,20.4786}}, color={0,0,127}));
  connect(pIDSingleOrDualMode[1].T_room, gauguinMultizone.T_int_living)
    annotation (Line(points={{43,-35},{44,-35},{44,-36},{-40,-36},{-40,-21.5857},{-4.4,-21.5857}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[2].T_room, gauguinMultizone.T_int_kitchen)
    annotation (Line(points={{43,-35},{44,-35},{44,-36},{36,-36},{36,-18.8},{17.2,-18.8}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[3].T_room, gauguinMultizone.T_int_entrance)
    annotation (Line(points={{43,-35},{43,-36},{36,-36},{36,-9.3286},{17.2,-9.3286},{17.2,-9.32857}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[4].T_room, gauguinMultizone.T_int_bathroom)
    annotation (Line(points={{43,-35},{44,-35},{44,-36},{36,-36},{36,2},{24,2},{24,1.81429},{3.7,1.81429}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[5].T_room, gauguinMultizone.T_int_washroom)
    annotation (Line(points={{43,-35},{44,-35},{44,-36},{36,-36},{36,0},{30,0},{30,0.142857},{17.2,0.142857}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[6].T_room, gauguinMultizone.T_int_room1)
    annotation (Line(points={{43,-35},{43,-36},{-40,-36},{-40,36},{-11.42,36},{-11.42,9.05714}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[7].T_room, gauguinMultizone.T_int_room2)
    annotation (Line(points={{43,-35},{44,-35},{44,-36},{-40,-36},{-40,14},{3.7,14},{3.7,9.61429}}, color={191,0,0}));
  connect(pIDSingleOrDualMode[8].T_room, gauguinMultizone.T_int_room3) annotation (Line(points={{43,-35},{44,-35},{44,
          -36},{-40,-36},{-40,18},{16,18},{16,16},{17.2,16},{17.2,10.1714}},
                                                              color={191,0,0}));
  annotation (Diagram(coordinateSystem(extent={{-100,-100},{100,100}})),
                                                                     Icon(coordinateSystem(extent={{-100,-100},{100,120}}),
                                                                                                                        graphics={
          Text(
          extent={{14,-6},{86,-78}},
          textColor={255,255,255},
          textString="G")}),
  experiment(StopTime = 31536000, Tolerance = 0.0001, StartTime = 0, Interval = 3600),
              Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-60,-40},{60,60}})),
                                          Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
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
    Icon(coordinateSystem(extent={{-60,-40},{60,60}})),
  __OpenModelica_simulationFlags(s = "dassl"));
end GauguinMultizone;
