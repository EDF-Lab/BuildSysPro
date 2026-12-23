within BuildSysPro.EnergyManagement.Controls;
model RestartOnCosts

  Modelica.Blocks.Interfaces.RealInput Duree_anticip
    annotation (Placement(transformation(extent={{-110,50},{-90,70}})));
  Modelica.Blocks.Interfaces.RealInput Heure_proch_cons
    annotation (Placement(transformation(extent={{-110,28},{-90,48}})));
  Modelica.Blocks.Interfaces.RealInput Tarif
    annotation (Placement(transformation(extent={{-110,-48},{-90,-28}})));
  Modelica.Blocks.Interfaces.RealInput Heure_proch_tarif
    annotation (Placement(transformation(extent={{-110,-70},{-90,-50}})));

  Modelica.Blocks.Interfaces.BooleanOutput Active(start=false)
    annotation (Placement(transformation(extent={{96,-10},{116,10}})));

Real Time_Rel_End(start=0)
    "Restart end time = Setpoint change time";

algorithm
  if Heure_proch_tarif<Heure_proch_cons
    and Heure_proch_cons<Heure_proch_tarif+Duree_anticip
    and Tarif<0.5 and (Heure_proch_tarif-Duree_anticip<time) and not
                                                                    (Active) then
    Active :=true;
    Time_Rel_End:=Heure_proch_tarif;
  end if;

  if time>Time_Rel_End and Active then
    Active:=false;
  end if;

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Documentation(info="<html>
            <p><i><b>Estimation of the restart anticipation on tariff</b></i></p>
            <p>This module allows defining the state of restart anticipation (active anticipation or not) calculated on the tariff.</p>
            <p><u><b>Assumptions and equations</b></u></p>
            <p>The restart anticipation on tariff allows reducing the customer's bill by anticipating upward tariff changes (transition from off-peak to peak hours). By shifting the restart from peak hours to off-peak hours, a significant part of the power demand is carried out during low tariff periods.</p>
            <p>The calculation methodology is as follows:</p>
            <ul>
            <li>At each time step, we observe the tariff. If it is an off-peak tariff (Tarif=0) then anticipation is authorized.</li>
            <li>We also compare the tariff change time to the setpoint change time. If the tariff changes just before the setpoint (the change occurs faster than the planned anticipation duration), then a restart is required.</li>
            <li>We compare the tariff change time to the time required for anticipation (input <i>Duree_anticip</i>). </li>
            <li>If we are in the interval [Heure_changement-Duree_Anticip; Heure_changement] and the tariff is suitable (point 1), then we activate the restart anticipation.</li>
            <li>As soon as the tariff change has been made, we deactivate the anticipation.</li>
            </ul>
            <p>The anticipation duration is calculated in the <a href=\"modelica://BuildSysPro.EnergyManagement.Controls.AnticipationPeriod\">AnticipationPeriod</a> block.</p>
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
end RestartOnCosts;
