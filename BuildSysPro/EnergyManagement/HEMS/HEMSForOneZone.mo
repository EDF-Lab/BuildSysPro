within BuildSysPro.EnergyManagement.HEMS;
model HEMSForOneZone

  BuildSysPro.EnergyManagement.Controls.RestartOnTemp Rel_Cons(Active(fixed=true))
 if Anticip_Cons "Restart calculation block on T_ext"
    annotation (Placement(transformation(extent={{-40,40},{0,80}})));
  BuildSysPro.EnergyManagement.Controls.RestartOnCosts Rel_Tar(Active(fixed=true))
 if Anticip_Tarif "Restart calculation block on tariff"
    annotation (Placement(transformation(extent={{-40,-40},{0,0}})));
  BuildSysPro.EnergyManagement.Controls.RestartOnMobilePeak Rel_PM(
    Surchauffe=Surchauffe,
    Duree_PM=Duree_PM,
    Active(fixed=true)) if Surch_PM "Restart calculation block on mobile peak"
    annotation (Placement(transformation(extent={{-40,-94},{0,-54}})));
  Modelica.Blocks.Interfaces.RealInput T_int
    annotation (Placement(transformation(extent={{-150,50},{-130,70}})));
  Modelica.Blocks.Interfaces.RealInput Proch_Tarif
    annotation (Placement(transformation(extent={{-150,-78},{-130,-58}})));
  Modelica.Blocks.Interfaces.RealInput Tarif
    annotation (Placement(transformation(extent={{-150,-58},{-130,-38}})));
  Modelica.Blocks.Interfaces.RealInput Heure_proch_tarif
    annotation (Placement(transformation(extent={{-150,-98},{-130,-78}})));
  Modelica.Blocks.Interfaces.RealInput Cons
    annotation (Placement(transformation(extent={{-150,10},{-130,30}})));
  Modelica.Blocks.Interfaces.RealInput Proch_cons
    annotation (Placement(transformation(extent={{-150,-10},{-130,10}})));
  Modelica.Blocks.Interfaces.RealInput Heure_proch_cons
    annotation (Placement(transformation(extent={{-150,-30},{-130,-10}})));
  Modelica.Blocks.Interfaces.RealOutput Consigne_Eff
    annotation (Placement(transformation(extent={{96,30},{116,50}}),
        iconTransformation(extent={{96,30},{116,50}})));

  Modelica.Blocks.Continuous.LimPID PID(
    Ti=150,
    Td=0,
    yMax=1,
    yMin=0) annotation (Placement(transformation(extent={{66,0},{82,-16}})));
  Modelica.Blocks.Interfaces.RealOutput Commande
    "Heating system command" annotation (Placement(
        transformation(extent={{96,-50},{116,-30}}), iconTransformation(
          extent={{96,-50},{116,-30}})));
  BuildSysPro.EnergyManagement.Controls.EffectiveSetpointTemp calc_Cons_Eff(
    Surchauffe=Surchauffe,
    Anticip_Cons=Anticip_Cons,
    Anticip_Tarif=Anticip_Tarif,
    Surch_PM=Surch_PM,
    Reduit_PM=Reduit_PM,
    Reduit=Reduit) "Effective setpoint calculation block"
    annotation (Placement(transformation(extent={{14,-18},{48,2}})));
  Modelica.Blocks.Interfaces.RealInput T_ext
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-90,100})));
  BuildSysPro.EnergyManagement.Controls.AnticipationPeriod duree_Anticip_AutoLearn(Anticipation=Anticipation)
    annotation (Placement(transformation(extent={{-100,26},{-80,46}})));

  parameter Boolean Anticip_Cons=true "Anticipation on setpoint" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=true),choices(__Dymola_checkBox=true));
  parameter Boolean Anticip_Tarif=true "Anticipation on tariff" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=false),choices(__Dymola_checkBox=true));
  parameter Boolean Surch_PM=false "Overheating before mobile peak" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=true),choices(__Dymola_checkBox=true));
  parameter Boolean Reduit_PM=false "Reduced during mobile peak" annotation(Dialog(group="Function selection",__Dymola_descriptionLabel=true,__Dymola_joinNext=false),choices(__Dymola_checkBox=true));

  parameter Integer Anticipation "Restart anticipation mode" annotation(Dialog(group="Anticipation method choice",enable=(Anticip_Cons or Anticip_Tarif or Surch_PM)),choices(choice=0 "None",
choice=1 "Fixed",
choice=2 "Function of T_cons and T_int",
choice=3 "Function of T_cons, T_int and T_ext"));

  parameter Real Reduit=2 "Overheating value in °C" annotation(Dialog(group="Mobile peak management",enable=Reduit_PM));
  parameter Real Surchauffe=2 "Overheating value in °C" annotation(Dialog(group="Mobile peak management",enable=Surch_PM));
  parameter Real Duree_PM=2 "Duration (in hours) of the mobile peak" annotation(Dialog(group="Mobile peak management",enable=Surch_PM));

equation
  if Anticip_Cons then
    connect(Rel_Cons.Active, calc_Cons_Eff.Rel_Cons) annotation (Line(points={{1.2,60},
            {8,60},{8,-0.333333},{14,-0.333333}},   color={255,0,255}));
  else calc_Cons_Eff.Rel_Cons = false;
  end if;
  if Anticip_Tarif then
    connect(Rel_Tar.Active, calc_Cons_Eff.Rel_Tar) annotation (Line(points={{1.2,-20},
            {6,-20},{6,-5.33333},{14,-5.33333}},
                                               color={255,0,255}));
  else calc_Cons_Eff.Rel_Tar = false;
  end if;
  if Surch_PM then
    connect(Rel_PM.Active, calc_Cons_Eff.Rel_PM) annotation (Line(points={{1.2,-74},
            {10,-74},{10,-10.3333},{14,-10.3333}},
                                                 color={255,0,255}));
  else calc_Cons_Eff.Rel_PM = false;
  end if;

  connect(calc_Cons_Eff.Consigne_eff, PID.u_s) annotation (Line(
      points={{48.34,-8},{64.4,-8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(calc_Cons_Eff.Consigne_eff, Consigne_Eff)
                                                annotation (Line(
      points={{48.34,-8},{56,-8},{56,40},{106,40}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(duree_Anticip_AutoLearn.Tint, T_int) annotation (Line(points={{-100,41},
          {-112,41},{-112,60},{-140,60}}, color={0,0,127}));
  connect(duree_Anticip_AutoLearn.T_ext, T_ext)
    annotation (Line(points={{-90,46},{-90,100}},          color={0,0,127}));
  connect(duree_Anticip_AutoLearn.Cons, Cons) annotation (Line(points={{-100,36},
          {-100,36},{-106,36},{-106,20},{-140,20}}, color={0,0,127}));
  connect(Proch_cons, duree_Anticip_AutoLearn.Proch_Cons) annotation (Line(
        points={{-140,0},{-110,0},{-110,31},{-100,31}}, color={0,0,127}));
  connect(duree_Anticip_AutoLearn.Duree_Anticip, Rel_Cons.Duree_anticip)
    annotation (Line(points={{-79,36},{-76,36},{-76,73.2},{-40,73.2}}, color={0,
          0,127}));
  connect(Heure_proch_cons, Rel_Cons.Heure_proch_cons) annotation (Line(points={
          {-140,-20},{-74,-20},{-74,66},{-40,66}}, color={0,0,127}));
  connect(duree_Anticip_AutoLearn.Duree_Anticip, Rel_Tar.Duree_anticip)
    annotation (Line(points={{-79,36},{-44,36},{-44,-8},{-40,-8}}, color={0,0,127}));
  connect(Heure_proch_cons, Rel_Tar.Heure_proch_cons) annotation (Line(points={{
          -140,-20},{-140,-20},{-72,-20},{-72,-12.4},{-40,-12.4}}, color={0,0,127}));
  connect(Rel_Tar.Tarif, Tarif) annotation (Line(points={{-40,-27.6},{-70,-27.6},
          {-70,-48},{-140,-48}}, color={0,0,127}));
  connect(Rel_Tar.Heure_proch_tarif, Heure_proch_tarif) annotation (Line(points=
         {{-40,-32},{-40,-32},{-68,-32},{-68,-88},{-140,-88}}, color={0,0,127}));
  connect(duree_Anticip_AutoLearn.Duree_Anticip, Rel_PM.Duree_Anticip)
    annotation (Line(points={{-79,36},{-46,36},{-46,-57.2},{-40,-57.2}}, color={
          0,0,127}));
  connect(duree_Anticip_AutoLearn.K_alpha, Rel_PM.Alpha) annotation (Line(
        points={{-79,31},{-48,31},{-48,-61.2},{-40,-61.2}}, color={0,0,127}));
  connect(T_int, Rel_PM.T_int) annotation (Line(points={{-140,60},{-52,60},{-52,
          -65.2},{-40,-65.2}}, color={0,0,127}));
  connect(Cons, Rel_PM.Cons) annotation (Line(points={{-140,20},{-106,20},{-106,
          -70},{-40,-70}}, color={0,0,127}));
  connect(Proch_cons, Rel_PM.Proch_cons) annotation (Line(points={{-140,0},{-110,
          0},{-110,-74},{-40,-74}}, color={0,0,127}));
  connect(Heure_proch_cons, Rel_PM.Heure_proch_cons) annotation (Line(points={{-140,
          -20},{-114,-20},{-114,-78},{-40,-78}}, color={0,0,127}));
  connect(Tarif, Rel_PM.Tarif) annotation (Line(points={{-140,-48},{-118,-48},{-118,
          -83.6},{-40,-83.6}}, color={0,0,127}));
  connect(Heure_proch_tarif, Rel_PM.Heure_proch_tarif) annotation (Line(points={
          {-140,-88},{-140,-88},{-68,-88},{-68,-91.6},{-40,-91.6}}, color={0,0,127}));
  connect(Proch_Tarif, Rel_PM.Proch_Tarif) annotation (Line(points={{-140,-68},{
          -124,-68},{-124,-86},{-52,-86},{-52,-87.6},{-40,-87.6}}, color={0,0,127}));
  connect(Cons, calc_Cons_Eff.Cons) annotation (Line(points={{-140,20},{-106,20},
          {25.56,20},{25.56,2}}, color={0,0,127}));
  connect(Proch_cons, calc_Cons_Eff.Proch_cons) annotation (Line(points={{-140,0},
          {-114,0},{-110,0},{-110,10},{36.1,10},{36.1,2}}, color={0,0,127}));
  connect(calc_Cons_Eff.Tarif, Tarif)
    annotation (Line(points={{31,-18},{31,-48},{-140,-48}}, color={0,0,127}));

  connect(T_int, PID.u_m) annotation (Line(points={{-140,60},{-96,60},{-52,60},{
          -52,36},{74,36},{74,1.6}},   color={0,0,127}));

   connect(PID.y, Commande) annotation (Line(
      points={{82.8,-8},{90,-8},{90,-40},{106,-40}},
      color={0,0,127},
      smooth=Smooth.None));

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-140,
            -100},{100,100}})),           Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-140,-100},{100,100}}),
        graphics),
    Documentation(info="<html>
<p><i><b>Energy manager for a thermal zone</b></i></p>
<p>This module acts as an energy manager for a thermal zone. It determines the setpoint and the command to apply to the heating system of this zone.</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The energy manager is based on the use of 4 control functions: restart anticipation on the setpoint, anticipation on the tariff, overheating before mobile peak and reduction during the mobile peak.</p>
<p>These functions are described separately in the corresponding models.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i>, H-E13-2014-07623-FR, EDF R&D.</a></p>
<p><u><b>User guide</b></u></p>
<p>The user must select the different functions he wishes to set up, as well as the associated parameters, in particular the restart anticipation method.</p>
<p>The \"Energy Limiter\" function is included at the upper level, for a multi-zone energy manager (<a href=\"modelica://BuildSysPro.EnergyManagement.HEMS.HEMSForNZones\">HEMSForNZones</a>).</p>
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
end HEMSForOneZone;
