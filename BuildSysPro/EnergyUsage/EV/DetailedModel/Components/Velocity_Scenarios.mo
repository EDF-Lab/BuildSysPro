within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Velocity_Scenarios

  parameter Boolean scenario1=false "Scenario 50km/j" annotation(Dialog(enable=not (
          scenario2)));
  parameter Boolean scenario2=true  "Scenario 25km/j" annotation(Dialog(enable=not (
          scenario1)));

     Modelica.Blocks.Sources.CombiTimeTable combiTimeTable1(tableOnFile=true,
   smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/1_year_artemis_urban_.txt"),
    columns=2:3,
    tableName="velocity")  annotation(Dialog(compact=true,tab="scenario1"));

      Modelica.Blocks.Sources.CombiTimeTable combiTimeTable2(tableOnFile=true,
   smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/1_year_artemis_urban_scenario_2_.txt"),
    columns=2:3,
    tableName="velocity")  annotation(Dialog(compact=true,tab="scenario2"));
public
  Modelica.Blocks.Interfaces.RealOutput Velocity(unit="m/s") annotation (Placement(transformation(extent={{20,-10},
            {80,50}}),                                                                                          iconTransformation(extent={{40,-32},
            {70,-2}})));

  Modelica.Blocks.Interfaces.RealOutput SOM(unit="1") annotation (Placement(
        transformation(extent={{20,40},{75,95}}), iconTransformation(extent={{40,22},
            {70,52}})));
equation

   if scenario1 then
    connect(combiTimeTable1.y[1], Velocity);
    SOM = combiTimeTable1.y[2];
   elseif scenario2 then
    connect(combiTimeTable2.y[1], Velocity);
    SOM = 1*combiTimeTable2.y[2];
 end if;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-86,-78},{54,78}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/Driver_Behavior.png"),
          Text(
          extent={{-76,-64},{82,-100}},
          lineColor={28,108,200},
          textString="Velocity Scenario")}),                     Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Velocity scenario</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>in this block we can change the velocity scenarios in order to simulate different driving cycles.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations </b></u></p>
<p>not validated model </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Velocity_Scenarios;
