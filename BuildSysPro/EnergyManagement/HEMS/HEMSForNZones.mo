within BuildSysPro.EnergyManagement.HEMS;
model HEMSForNZones

  Modelica.Blocks.Interfaces.RealInput Tint[n] "Indoor temperature [K]"
    annotation (Placement(transformation(extent={{-112,60},{-92,80}})));
  Modelica.Blocks.Interfaces.RealInput Proch_cons[n] "Next setpoint [K]"
    annotation (Placement(transformation(extent={{-112,-2},{-92,18}})));
  Modelica.Blocks.Interfaces.RealInput Cons[n] "Setpoint [K]"
    annotation (Placement(transformation(extent={{-112,18},{-92,38}})));
  Modelica.Blocks.Interfaces.RealInput Heure_Proch_cons[n]
    "Time of next setpoint (s)"
    annotation (Placement(transformation(extent={{-112,-22},{-92,-2}})));
  Modelica.Blocks.Interfaces.RealInput T_ext "Outdoor temperature (°C)"
    annotation (Placement(transformation(
        extent={{-9,-9},{9,9}},
        rotation=-90,
        origin={-51,101})));
  Modelica.Blocks.Interfaces.RealInput Tarif
    annotation (Placement(transformation(extent={{-112,-54},{-92,-34}})));
  Modelica.Blocks.Interfaces.RealInput Proch_Tarif
    annotation (Placement(transformation(extent={{-112,-74},{-92,-54}})));
  Modelica.Blocks.Interfaces.RealInput Heure_proch_tarif
    annotation (Placement(transformation(extent={{-112,-94},{-92,-74}})));
  Modelica.Blocks.Interfaces.RealOutput Cons_eff[n]
    annotation (Placement(transformation(extent={{90,18},{110,38}}),
        iconTransformation(extent={{90,18},{110,38}})));
  Modelica.Blocks.Interfaces.RealOutput Commande[n]
    "Heating system command"
    annotation (Placement(transformation(extent={{90,-50},{110,-30}})));

public
  Modelica.Blocks.Interfaces.RealOutput Consigne[n]
    annotation (Placement(transformation(extent={{90,50},{110,70}})));
  BuildSysPro.EnergyManagement.HEMS.HEMSForOneZone module_Cmd_Unitaire[n](
    each Anticip_Cons=Anticip_Cons,
    each Anticip_Tarif=Anticip_Tarif,
    each Surch_PM=Surch_PM,
    each Reduit_PM=Reduit_PM,
    each Anticipation=Anticipation,
    each Reduit=Reduit,
    each Surchauffe=Surchauffe,
    each Duree_PM=Duree_PM)
    annotation (Placement(transformation(extent={{-50,-26},{32,34}})));

  parameter Integer n=3 "Number of heating zones";
  parameter Boolean Anticip_Cons=true "Anticipation on setpoint" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=true),choices(__Dymola_checkBox=true));
  parameter Boolean Anticip_Tarif=true "Anticipation on tariff" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=false),choices(__Dymola_checkBox=true));
  parameter Boolean Surch_PM=false "Overheating before mobile peak" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=true),choices(__Dymola_checkBox=true));
  parameter Boolean Reduit_PM=false "Reduced during mobile peak" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=false),choices(__Dymola_checkBox=true));
  parameter Boolean Pres_Limiteur=false "Presence of an energy limiter" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true),choices(__Dymola_checkBox=true));

  parameter Integer Anticipation "Restart anticipation mode" annotation(Dialog(group="Anticipation method choice",enable=(Anticip_Cons or Anticip_Tarif or Surch_PM)),choices(choice=0 "None",
choice=1 "Fixed",
choice=2 "Function of T_cons and T_int",
choice=3 "Function of T_cons, T_int and T_ext"));

  parameter Real Reduit=2 "Overheating value in °C" annotation(Dialog(group="Mobile peak management",enable=Reduit_PM));
  parameter Real Surchauffe=2 "Overheating value in °C" annotation(Dialog(group="Mobile peak management",enable=Surch_PM));
  parameter Real Duree_PM=2 "Duration (in hours) of the mobile peak" annotation(Dialog(group="Mobile peak management",enable=Surch_PM));

  parameter Real Point1[2]={-2,1}
    "First reference point for the limitation law [T_ext,Cmd_max]"
    annotation (Dialog(group="Energy limiter",enable=Pres_Limiteur));
  parameter Real Point2[2]={20,0.1}
    "Second reference point for the limitation law [T_ext,Cmd_max]"
    annotation (Dialog(group="Energy limiter",enable=Pres_Limiteur));
  BuildSysPro.EnergyManagement.Controls.EnergyLimiter limiteur_Energie(
    Point1=Point1,
    Point2=Point2,
    n=n) if Pres_Limiteur
    annotation (Placement(transformation(extent={{46,-52},{76,-22}})));
equation
for i in 1:n loop
  connect(T_ext, module_Cmd_Unitaire[i].T_ext) annotation (Line(points={{-51,101},
            {-51,80},{-32.9167,80},{-32.9167,34}},
                                       color={0,0,127}));
  connect(Tarif, module_Cmd_Unitaire[i].Tarif) annotation (Line(points={{-102,-44},
            {-86,-44},{-66,-44},{-66,-10.4},{-50,-10.4}},
        color={0,0,127}));
  connect(Proch_Tarif, module_Cmd_Unitaire[i].Proch_Tarif) annotation (Line(
        points={{-102,-64},{-102,-64},{-62,-64},{-62,-16.4},{-50,-16.4}},
        color={0,0,127}));
  connect(Heure_proch_tarif, module_Cmd_Unitaire[i].Heure_proch_tarif)
    annotation (Line(points={{-102,-84},{-102,-84},{-58,-84},{-58,-22.4},{-50,-22.4}},
        color={0,0,127}));
end for;

  connect(Tint, module_Cmd_Unitaire.T_int) annotation (Line(points={{-102,70},{-90,
          70},{-58,70},{-58,22},{-50,22}},                       color={0,0,127}));
  connect(Cons, module_Cmd_Unitaire.Cons) annotation (Line(points={{-102,28},{-62,
          28},{-62,10},{-50,10}},   color={0,0,127}));
  connect(Proch_cons, module_Cmd_Unitaire.Proch_cons) annotation (Line(points={{-102,8},
          {-66,8},{-66,4},{-50,4}},           color={0,0,127}));
  connect(Heure_Proch_cons, module_Cmd_Unitaire.Heure_proch_cons) annotation (
      Line(points={{-102,-12},{-66,-12},{-66,-2},{-50,-2}},     color={0,0,127}));

  connect(Cons, Consigne) annotation (Line(points={{-102,28},{-62,28},{-62,60},{
          100,60}}, color={0,0,127}));
  connect(module_Cmd_Unitaire.Consigne_Eff, Cons_eff) annotation (Line(points={{34.05,
          16},{70,16},{70,28},{100,28}},         color={0,0,127}));
  connect(limiteur_Energie.Cons_eff, module_Cmd_Unitaire.Consigne_Eff)
    annotation (Line(points={{55,-22},{55,16},{34.05,16}}, color={0,0,127}));
  connect(module_Cmd_Unitaire.Commande, limiteur_Energie.Commande_In)
    annotation (Line(points={{34.05,-8},{38,-8},{38,-37},{46,-37}}, color={0,0,127}));
  connect(limiteur_Energie.T_ext, T_ext) annotation (Line(points={{64,-22},{64,-22},
          {64,76},{64,80},{-51,80},{-51,101}}, color={0,0,127}));
  connect(limiteur_Energie.T_int, Tint) annotation (Line(points={{61,-52},{62,-52},
          {62,-56},{62,-60},{-74,-60},{-74,70},{-102,70}}, color={0,0,127}));
  if Pres_Limiteur then
  connect(limiteur_Energie.Commande_Out, Commande) annotation (Line(points={{77.5,
          -37},{82,-37},{82,-40},{100,-40}}, color={0,0,127}));
  else
  connect(module_Cmd_Unitaire.Commande, Commande) annotation (Line(points={{34.05,
          -8},{82,-8},{82,-40},{100,-40}}, color={0,0,127}));
  end if;
   annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),                Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-64,48},{72,-46}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Heating_Control")}),
    Documentation(info="<html>
<p><i><b>Energy manager for N thermal zones</b></i></p>
<p>This module acts as an energy manager for N thermal zones. It determines the setpoint and the command to apply to the heating system of each zone.</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The energy manager is based on the use of 4 control functions: restart anticipation on the setpoint, anticipation on the tariff, overheating before mobile peak and reduction during the mobile peak.</p>
<p>These functions are described separately in the corresponding models.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i>, H-E13-2014-07623-FR, EDF R&D.</a></p>
<p><u><b>User guide</b></u></p>
<p>The user must select the different functions he wishes to set up, as well as the associated parameters, in particular the restart anticipation method.</p>
<p>The \"Energy Limiter\" function is also configurable.</p>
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
end HEMSForNZones;
