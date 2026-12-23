within BuildSysPro.BoundaryConditions.Scenarios;
model RatesPlayer

 Modelica.Blocks.Interfaces.RealOutput Tarif if Niveau_Lecture==0 annotation (Placement(
        transformation(extent={{12,-44},{32,-24}}),iconTransformation(extent={{50,-6},
            {62,6}})));
 BuildSysPro.Utilities.Interfaces.ControlBus controlBus if Niveau_Lecture == 1
    annotation (Placement(transformation(extent={{46,-14},{74,14}})));
protected
  Modelica.Blocks.Sources.RealExpression T(y=Tar) annotation (Placement(
        transformation(extent={{14,14},{26,26}}), iconTransformation(extent={{12,
            10},{32,30}})));
  Modelica.Blocks.Sources.RealExpression T_pt(y=Time_prochain_tarif)
    annotation (Placement(transformation(extent={{14,-26},{26,-14}}),
        iconTransformation(extent={{12,-30},{32,-10}})));
  Modelica.Blocks.Sources.RealExpression P_T(y=Prochain_Tarif) annotation (
      Placement(transformation(extent={{14,-6},{26,6}}), iconTransformation(
          extent={{12,-10},{32,10}})));

  Modelica.Blocks.Sources.RealExpression Time_boucle(y=integer(mod(time, 31536000)
        /1800))
    annotation (Placement(transformation(extent={{-58,18},{-18,38}})));

  Modelica.Blocks.Tables.CombiTable1Ds Read_file(
    tableOnFile=true,
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=table,
    tableName="data",
    columns=columns)
    annotation (Placement(transformation(extent={{-32,-10},{-12,10}})));

public
  parameter String table=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/EnergyManagement/File_Tarif_Test.txt") annotation(Dialog(__Dymola_loadSelector(filter="Text files (*.txt)")));
  parameter Integer Niveau_Lecture=1 annotation(choices(choice=0
        "Simple (Rates only)",choice=1
        "Complete (Rate, Next_Rate, and Change_Hour)"));
protected
  parameter Integer columns[:]=2:4;
  Real Tar;
  Real Prochain_Tarif;
  Real Time_prochain_tarif;

equation
   if time>Read_file.y[3]*1800+floor(time/31536000)*31536000 then
     Time_prochain_tarif= Read_file.y[3]*1800 + (floor(time/31536000) + 1)*31536000;
   else
   Time_prochain_tarif= Read_file.y[3]*1800 + floor(time/31536000)*31536000;
   end if;
  Tar=Read_file.y[1];
  Prochain_Tarif=Read_file.y[2];

  connect(Read_file.u, Time_boucle.y) annotation (Line(
      points={{-34,0},{-42,0},{-42,18},{-8,18},{-8,28},{-16,28}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(Read_file.y[1], Tarif) annotation (Line(
      points={{-11,0},{0,0},{0,-34},{22,-34}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(T.y, controlBus.Tarif) annotation (Line(points={{26.6,20},{60,
          20},{60,0}}, color={0,0,127}));
  connect(P_T.y, controlBus.Prochain_tarif) annotation (Line(points={{
          26.6,0},{43.3,0},{60,0}}, color={0,0,127}));
  connect(T_pt.y, controlBus.Heure_prochain_tarif) annotation (Line(
        points={{26.6,-20},{60,-20},{60,1.77636e-015}}, color={0,0,127}));
   annotation (                               Diagram(coordinateSystem(extent={{-60,-40},
            {60,40}}, preserveAspectRatio=false)),              Icon(
        coordinateSystem(extent={{-60,-40},{60,40}}, preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Reading module of a tariff file</b></i></p>
<p>This module reads a file containing tariff information related to a study</p>
<p><u><b>Hypothesis and equations</b></u></p>
<ul>
<li>This model requires the use of the Excel document <i>Fichier_Tarif.xls, </i>which allows the generation of a tariff file readable by Dymola in a relatively simple way.</li>
<li>It allows generating a complex tariff, with regular peak/off-peak periods (daily periodicity) as well as mobile peak phases on a few days of the year (equivalent to red days of the Tempo tariff)</li>
<li>There are two reading levels:</li>
<li>Simple, to read only the current rate</li>
<li>Complete, to also read the upcoming rate and the time of rate change</li>
<li>The outputs of this model are the current rate, the next rate, and the time of the upcoming rate change, depending on the chosen reading level</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>The read file must have an annual periodicity, with a 1/2 hour time step.</li>
<li>The complete reader is used to perform anticipations of heating restarting based on the tariff (for example, anticipating restart to avoid consumption during peak hours or peak times).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end RatesPlayer;
