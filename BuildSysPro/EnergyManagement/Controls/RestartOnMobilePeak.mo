within BuildSysPro.EnergyManagement.Controls;
model RestartOnMobilePeak

  Modelica.Blocks.Interfaces.RealInput T_int
    annotation (Placement(transformation(extent={{-110,34},{-90,54}})));
  Modelica.Blocks.Interfaces.RealInput Proch_Tarif
    annotation (Placement(transformation(extent={{-110,-78},{-90,-58}})));
  Modelica.Blocks.Interfaces.RealInput Tarif
    annotation (Placement(transformation(extent={{-110,-58},{-90,-38}})));
  Modelica.Blocks.Interfaces.RealInput Heure_proch_tarif
    annotation (Placement(transformation(extent={{-110,-98},{-90,-78}})));
  Modelica.Blocks.Interfaces.RealInput Cons
    annotation (Placement(transformation(extent={{-110,10},{-90,30}})));
  Modelica.Blocks.Interfaces.RealInput Proch_cons
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  Modelica.Blocks.Interfaces.BooleanOutput Active(start=false)
    annotation (Placement(transformation(extent={{96,-10},{116,10}})));
  Modelica.Blocks.Interfaces.RealInput Alpha
    annotation (Placement(transformation(extent={{-110,54},{-90,74}})));

    Real Duree_Surch "Overheating duration before mobile peak";
    parameter Real Surchauffe = 2 "Overheating value";
    parameter Real Duree_PM=2 "Duration (in hours) of the mobile peak)";

  Modelica.Blocks.Interfaces.RealInput Heure_proch_cons
    annotation (Placement(transformation(extent={{-110,-30},{-90,-10}})));
  Modelica.Blocks.Interfaces.RealInput Duree_Anticip
    annotation (Placement(transformation(extent={{-110,74},{-90,94}})));

Real Time_Rel_End(start=0)
    "Restart end time = Setpoint change time";

algorithm
Duree_Surch :=max(0.1, Surchauffe*Alpha*3600);
if Heure_proch_tarif-Duree_Surch-Duree_Anticip<time
  and Proch_Tarif>9
  and ((Cons>Proch_cons and Heure_proch_tarif < Heure_proch_cons)
        or (Cons<Proch_cons
            and Heure_proch_cons <Heure_proch_tarif+Duree_Anticip+Duree_PM
            and Heure_proch_tarif<Heure_proch_cons+Duree_Surch))
  and not
         (Active) then
     Active :=true;
     Time_Rel_End:=Heure_proch_tarif;
end if;

if time>Time_Rel_End and Active then
Active :=false;
end if;

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Documentation(info="<html>
            <p><i><b>Estimation of the restart anticipation for mobile peak</b></i></p>
            <p>This module allows defining the state of restart anticipation in case of \"mobile peak\" tariff. In output, we obtain the state (active or not) of the anticipation on mobile peak.</p>
            <p><u><b>Assumptions and equations</b></u></p>
            <p>Mobile peak tariffs have an incentive objective of reducing consumption. To make the most of this incentive, one possibility is to overheat the building just before the peak, in order to increase the curtailment potential during this period.</p>
            <p>This module allows optimizing the overheating, by performing an automatic anticipation, so that the building is at the right temperature at the beginning of the peak.</p>
            <p><i>Duree_Surch</i> corresponds to the duration required to bridge the <i>Surchauffe</i> temperature gap</p>
            <p>The restart is activated under certain conditions:</p>
            <ul>
            <li>The next tariff is a mobile peak</li>
            <li>We are close enough to the tariff change (interval calculated from the estimated time to rise in temperature)</li>
            <li>The setpoint changes downwards and the peak occurs before this change</li>
            <li>Or the setpoint changes upwards (restart required) and the peak starts during the restart or just after the setpoint change (duration too short to do a complete overheating)</li>
            </ul>
            <p><u><b>Bibliography</b></u></p>
            <p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i>, H-E13-2014-07623-FR, EDF R&D.</a></p>
            <p><u><b>User guide</b></u></p>
            <p>None.</p>
            <p><u><b>Known model limitations / Precautions for use</b></u></p>
            <p>None.</p>
            <p><u><b>Validations performed</b></u></p>
            <p>Model validated by simulation - Frédéric Gastiger 11/2015</p>
            <p><b>--------------------------------------------------------------<br>
            Copyright &copy; EDF 2009 - 2026<br>
            BuildSysPro version 4.0.0<br>
            Author : Frédéric GASTIGER, EDF (2014)<br>
            --------------------------------------------------------------</b></p>
            </html>"));
end RestartOnMobilePeak;
