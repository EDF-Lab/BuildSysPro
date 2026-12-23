within BuildSysPro.BoundaryConditions.Scenarios;
model SetpointTempPlayer

  Modelica.Blocks.Interfaces.RealOutput Consigne[n]
    annotation (Placement(transformation(extent={{54,10},{74,30}}),
        iconTransformation(extent={{54,10},{74,30}})));
  Modelica.Blocks.Interfaces.RealOutput Time_prochaine_consigne[n] if Niveau_Lecture==1
                                                            annotation (
      Placement(transformation(extent={{54,-30},{74,-10}}),iconTransformation(
          extent={{54,-30},{74,-10}})));
  Modelica.Blocks.Interfaces.RealOutput Prochaine_consigne[n] if Niveau_Lecture==1
                                                       annotation (Placement(
        transformation(extent={{54,-10},{74,10}}),  iconTransformation(extent={{54,-10},
            {74,10}})));

protected
  Modelica.Blocks.Sources.RealExpression Time_boucle(y=integer(mod(time, 604800)
        /300))
    annotation (Placement(transformation(extent={{-15,-8},{15,8}},
        rotation=0,
        origin={-43,0})));

  Modelica.Blocks.Tables.CombiTable1Ds Read_file(
    tableOnFile=true,
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=table,
    tableName="data",
    columns=columns)
    annotation (Placement(transformation(extent={{-18,-10},{2,10}})));
public
  parameter Integer n=1 "Number of thermal zones";
  parameter String table=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/EnergyManagement/File_Cons_Test.txt") annotation(Dialog(__Dymola_loadSelector(filter="Text files (*.txt)")));
  parameter Integer Niveau_Lecture=1 annotation(choices(choice=0
        "Simple (Only setpoint)", choice=1
        "Complete (Setpoint, Next setpoint, and Change time)"));

protected
  parameter Integer columns[:]=if Niveau_Lecture==0 then 2:(1+n) else 2:(1+3*n);
  Real Proch_cons[n];
  Real Time_proch_cons[n];

  Modelica.Blocks.Sources.RealExpression P_c[n](y=Proch_cons) annotation (
      Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=0,
        origin={18,0})));
  Modelica.Blocks.Sources.RealExpression T_pc[n](y=Time_proch_cons) annotation (
     Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=0,
        origin={18,-20})));

algorithm
  if Niveau_Lecture==0 then
    for i in 1:n loop
      Consigne[i]:=Read_file.y[i] + 273.15;
    end for;
  else
    for i in 1:n loop
  Consigne[i] :=Read_file.y[1 + 3*(i - 1)] + 273.15;
  Proch_cons[i] :=Read_file.y[2 + 3*(i - 1)] + 273.15;
  if time<Read_file.y[3 + 3*(i - 1)]*300 + floor(time/604800)*604800 then
  Time_proch_cons[i] :=Read_file.y[3 + 3*(i - 1)]*300 + floor(time/604800)
      *604800;
  else
  Time_proch_cons[i] :=Read_file.y[3 + 3*(i - 1)]*300 + (floor(time/604800)+1)
      *604800;
  end if;
    end for;
  end if;

equation

  connect(Read_file.u, Time_boucle.y) annotation (Line(
      points={{-20,0},{-26.5,0}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(P_c.y, Prochaine_consigne)
    annotation (Line(points={{22.4,0},{36,0},{64,0}}, color={0,0,127}));
  connect(T_pc.y, Time_prochaine_consigne)
    annotation (Line(points={{22.4,-20},{64,-20}}, color={0,0,127}));
  annotation (                               Diagram(coordinateSystem(extent={{-60,-40},
            {60,40}}, preserveAspectRatio=false)),              Icon(
        coordinateSystem(extent={{-60,-40},{60,40}}, preserveAspectRatio=false),
        graphics),
    Documentation(info="<html>
<p><i><b>Setpoints file reading module</b></i></p>
<p>This module allows reading a file containing temperature setpoint schedules (for heating, for example)</p>
<p><u><b>Hypotheses and equations</b></u></p>
<ul>
<li>This model requires the use of the Excel document <i>Fichier_Cons.xls, </i>which allows generating a file readable by Dymola in a relatively simple way.</li>
<li>It can generate up to 20 different schedules, which are read from a single file</li>
<li>Schedules are weekly-periodic, and vary with a time step of up to 5 minutes.</li>
<li>The outputs of this model are the current setpoint, the next setpoint, and the upcoming change time, or only the current setpoint.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>The read file must have a weekly periodicity, with a 5-minute time step.</li>
<li>To facilitate assembly, it is recommended to provide one schedule per thermal zone, even if it means providing the same schedule to several thermal zones.</li>
<li>The parameter <i>Niveau_Lecture</i> allows choosing the type of output data: for the <i>Simple</i> level, only the current setpoint is calculated, while for the <i>Complete</i> level, the model also calculates the upcoming setpoint and the change time.</li>
</ul>
<p><u><b>Known model limits / Usage precautions</b></u></p>
<p><u><b>Validations performed</b></u></p>
<p>Validated model - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end SetpointTempPlayer;
