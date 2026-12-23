within BuildSysPro.EnergyManagement.Controls;
model EffectiveSetpointTemp

  parameter Boolean Anticip_Cons=true "Anticipation on setpoint" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=true),choices(__Dymola_checkBox=true));
  parameter Boolean Anticip_Tarif=true "Anticipation on tariff" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=false),choices(__Dymola_checkBox=true));
  parameter Boolean Surch_PM=false "Overheating before mobile peak" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=true),choices(__Dymola_checkBox=true));
  parameter Boolean Reduit_PM=false "Reduced during mobile peak" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=false),choices(__Dymola_checkBox=true));

  parameter Real Reduit=2 "Value of the overheating in °C" annotation(Dialog(group="Mobile peak management",enable=Reduit_PM));
  parameter Real Surchauffe=2 "Value of the overheating in °C" annotation(Dialog(group="Mobile peak management",enable=Surch_PM));

  Modelica.Blocks.Interfaces.BooleanInput Rel_Cons(start=false)
    "Restart on setpoint"
    annotation (Placement(transformation(extent={{-110,36},{-90,56}})));
  Modelica.Blocks.Interfaces.BooleanInput Rel_Tar(start=false)
    "Restart on tariff"
    annotation (Placement(transformation(extent={{-110,6},{-90,26}})));
  Modelica.Blocks.Interfaces.BooleanInput Rel_PM(start=false)
    "Restart on mobile peak"
    annotation (Placement(transformation(extent={{-110,-24},{-90,-4}})));

  Modelica.Blocks.Interfaces.RealInput Tarif "Current tariff range"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-60})));
  Modelica.Blocks.Interfaces.RealOutput Consigne_eff "Effective setpoint"
    annotation (Placement(transformation(extent={{92,-10},{112,10}})));
  Modelica.Blocks.Interfaces.RealInput Cons "Programmed setpoint"
    annotation (Placement(transformation(extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-32,60})));
  Modelica.Blocks.Interfaces.RealInput Proch_cons
    "Next programmed setpoint"
    annotation (Placement(transformation(extent={{10,-10},{-10,10}},
        rotation=90,
        origin={30,60})));
algorithm
   if Reduit_PM and Tarif>9 then //Reduced at peak if activated and if PM tariff
     Consigne_eff:=Cons-Reduit;
   elseif Surch_PM and Rel_PM then //Overheating before PM if activated and authorized
     Consigne_eff:=max(Proch_cons,Cons)+Surchauffe;
   elseif ((Anticip_Cons and Rel_Cons) or (Anticip_Tarif and Rel_Tar)) and Cons<Proch_cons then
     Consigne_eff:=Proch_cons;
   else Consigne_eff:=Cons;
   end if;

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -60},{100,60}})),             Icon(coordinateSystem(extent={{-100,-60},
            {100,60}})),
    Documentation(info="<html>
<p><i><b>Calculation of the setpoint applied to the heating system (effective setpoint)</span></b></i></p>
<p>This module allows calculating the setpoint actually applied to the heating, depending on:</span></p>
<ul>
<li>the setpoint programmed by the customer, and more generally their heating schedule</span></li>
<li>information relating to the anticipation of the restart</span></li>
<li>tariff information</span></li>
</ul>
<p>This module is to be assembled with the different control function blocks.</span></p>
<p><u><b>Assumptions and equations</span></b></u></p>
<p>To optimize the heating of a building, it is useful to anticipate the heating restart as well as possible, to obtain the best compromise between energy savings and comfort. To do this, it is therefore necessary to modify the setpoint programmed by the customer, and to apply a new setpoint to the heating system. This is the objective of this module.</span></p>
<p>Three types of actions can be performed:</span></p>
<ul>
<li>Anticipation on the setpoint temperature</span></li>
<li>Anticipation on the tariff</span></li>
<li>Actions on peak hours.</span></li>
</ul>
<p>In the latter case, there are several possibilities: operate a temperature reduction during peak hours, overheat the building just before, or combine these two actions. </span></p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i>, H-E13-2014-07623-FR, EDF R&D.</a></p>
<p><u><b>User guide</span></b></u></p>
<p>The user can select the optimization actions he wishes to set up (anticipation on setpoint, on tariff, overheating before mobile peak, reduction during peak).</span></p>
<p><u><b>Known model limitations / Precautions for use</span></b></u></p>
<p>None.</p>
<p><u><b>Validations performed</span></b></u></p>
<p>Model validated by simulation - Frédéric Gastiger 11/2015</span></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end EffectiveSetpointTemp;
