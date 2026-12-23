within BuildSysPro.EnergyManagement.HEMS;
model HEMSBus

public
  BuildSysPro.Utilities.Interfaces.ControlBus controlBus annotation (Placement(
        transformation(extent={{-104,-36},{-54,14}}), iconTransformation(extent=
           {{-94,-14},{-66,14}})));

  BuildSysPro.EnergyManagement.HEMS.HEMSForNZones module_Cmd_NZones(
    n=n,
    Anticip_Cons=Anticip_Cons,
    Anticip_Tarif=Anticip_Tarif,
    Surch_PM=Surch_PM,
    Reduit_PM=Reduit_PM,
    Pres_Limiteur=Pres_Limiteur,
    Anticipation=Anticipation,
    Reduit=Reduit,
    Surchauffe=Surchauffe,
    Duree_PM=Duree_PM,
    Point1=Point1,
    Point2=Point2)
    annotation (Placement(transformation(extent={{16,-24},{86,46}})));

  BuildSysPro.BoundaryConditions.Scenarios.SetpointTempPlayer
    lecture_consignes(
    n=n,
    table=File_Cons,
    Niveau_Lecture=1)
    annotation (Placement(transformation(extent={{-52,0},{-6,28}})));

  parameter String File_Cons=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/EnergyManagement/File_Cons_Test.txt")
    "File containing the setpoints to be applied in each room"                          annotation(Dialog(__Dymola_loadSelector(filter="Text files (*.txt)")));
  parameter Integer n=1 "Number of heating zones";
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

equation
  connect(module_Cmd_NZones.T_ext, controlBus.Text) annotation (Line(
      points={{33.15,46.35},{33.15,56},{-79,56},{-79,-11}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(module_Cmd_NZones.Tarif, controlBus.Tarif) annotation (Line(
      points={{15.3,-4.4},{-79,-4.4},{-79,-11}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(module_Cmd_NZones.Proch_Tarif, controlBus.Prochain_tarif) annotation (
     Line(
      points={{15.3,-11.4},{-79,-11.4},{-79,-11}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecture_consignes.Consigne, module_Cmd_NZones.Cons) annotation (Line(
      points={{-4.46667,21},{-4,21},{-4,20.8},{15.3,20.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecture_consignes.Prochaine_consigne, module_Cmd_NZones.Proch_cons)
    annotation (Line(
      points={{-4.46667,14},{-8,14},{-8,13.8},{15.3,13.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(lecture_consignes.Time_prochaine_consigne, module_Cmd_NZones.Heure_Proch_cons)
    annotation (Line(
      points={{-4.46667,7},{-2,7},{-2,6.8},{15.3,6.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(module_Cmd_NZones.Tint, controlBus.Tint) annotation (Line(points={{15.3,
          35.5},{-79,35.5},{-79,-11}},  color={0,0,127}));
  connect(module_Cmd_NZones.Consigne, controlBus.Consigne) annotation (Line(
        points={{86,32},{100,32},{100,-36},{-79,-36},{-79,-11}}, color={0,0,
          127}));
  connect(module_Cmd_NZones.Cons_eff, controlBus.Consigne_eff) annotation (
      Line(points={{86,20.8},{96,20.8},{96,-32},{-79,-32},{-79,-11}}, color=
         {0,0,127}));
  connect(module_Cmd_NZones.Commande, controlBus.Commande) annotation (Line(
        points={{86,-3},{92,-3},{92,-28},{-79,-28},{-79,-11}}, color={0,0,
          127}));
  connect(module_Cmd_NZones.Heure_proch_tarif, controlBus.Heure_prochain_tarif)
    annotation (Line(points={{15.3,-18.4},{-79,-18.4},{-79,-11}}, color={
          0,0,127}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-80,-60},{100,60}})),
                                 Icon(coordinateSystem(extent={{-80,-60},{
            100,60}},
                   preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Energy manager for N thermal zones with integrated setpoint reader and bus connections</b></i></p>
<p>This module acts as an energy manager for N thermal zones. It determines the setpoint and the command to apply to the heating system of each zone. For clarity and simplicity, the connections are made via a bus.</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The energy manager is based on the use of 4 control functions: restart anticipation on the setpoint, anticipation on the tariff, overheating before mobile peak and reduction during the mobile peak.</p>
<p>These functions are described separately in the corresponding models.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i>, H-E13-2014-07623-FR, EDF R&D.</a></p>
<p><u><b>User guide</b></u></p>
<p>The user must select the different functions he wishes to set up, as well as the associated parameters, in particular the restart anticipation method.</p>
<p>The \"Energy Limiter\" function is also configurable.</p>
<p>The user must also select the file containing the setpoint temperatures to be applied in each room.</p>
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
end HEMSBus;
