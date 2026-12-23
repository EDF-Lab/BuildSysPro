within BuildSysPro.Building.AirFlow.HeatTransfer;
block BayOpeningRatio
  Real Cpr= if saison==2 then 0.3 else 1;
  parameter Real Pocc = 0.5 "Proportion of bays in the occupied group for which an occupant can act manually";
  WeatherModerationRatio
    Mod_ext_man
    annotation (Placement(transformation(extent={{-36,48},{4,88}})));
  Modelica.Blocks.Interfaces.IntegerInput saison "The season specific to the group on day j, in integer form:
0: cooling season;
3: mid-season;
2: heating season with cooling prohibited;
1: heating season with cooling allowed." annotation (Placement(transformation(extent={{-20,-20},
            {20,20}},
        rotation=-90,
        origin={14,160}),
                        iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={40,160})));
  Modelica.Blocks.Interfaces.IntegerInput iocc "Occupancy indicator" annotation (Placement(transformation(extent={{21,-21},
            {-21,21}},
        rotation=90,
        origin={-103,161}),   iconTransformation(
        extent={{-21,-21},{21,21}},
        rotation=-90,
        origin={-97,161})));
  Modelica.Blocks.Interfaces.RealInput Text "Outside temperature [K]" annotation (Placement(transformation(extent={{-184,60},
            {-142,102}}),     iconTransformation(extent={{-184,60},{-142,
            102}})));
  Modelica.Blocks.Interfaces.RealInput Top "Operative temperature [K]" annotation (Placement(transformation(extent={{-182,2},
            {-140,44}}),        iconTransformation(
        extent={{-21,-21},{21,21}},
        rotation=90,
        origin={-59,-121})));
  Modelica.Blocks.Interfaces.RealInput Tcons "Setpoint temperature [K]" annotation (Placement(transformation(extent={{-182,
            -84},{-140,-42}}), iconTransformation(extent={{-182,-84},{
            -140,-42}})));
  Modelica.Blocks.Interfaces.RealOutput Rouv "Surface opening ratio of the bay at time h. The value 1 corresponds to the maximum opening allowed by the bay" annotation (Placement(transformation(extent={{120,12},
            {164,56}})));

  Modelica.Blocks.Interfaces.RealInput deltaT_conf_adapt annotation (
      Placement(transformation(extent={{-182,-56},{-140,-14}}),
        iconTransformation(extent={{-182,-56},{-140,-14}})));
  ManualOpeningRatio manualOpeningRatio
    annotation (Placement(transformation(extent={{38,-18},{80,24}})));
  Modelica.Blocks.Interfaces.BooleanInput ouverture_fenetre
    "true if opened window, false if not"
    annotation (Placement(transformation(extent={{-172,100},{-132,140}})));
equation

    if (ouverture_fenetre==true) then
      Rouv=iocc * Pocc * Cpr * Mod_ext_man.ratio_moderation * manualOpeningRatio.Rouv;
    else
      Rouv= 0;
    end if;

  connect(Text, Mod_ext_man.Text) annotation (Line(points={{-163,81},{-84,
          81},{-84,76},{-40,76}},
                         color={0,0,127}));
  connect(Top, Mod_ext_man.Top) annotation (Line(points={{-161,23},{-88,
          23},{-88,56},{-40,56}},
                       color={0,0,127}));
  connect(saison, manualOpeningRatio.saison) annotation (Line(points={{14,160},
          {18,160},{18,13.08},{33.8,13.08}}, color={255,127,0}));
  connect(iocc, manualOpeningRatio.iocc) annotation (Line(points={{-103,161},{-103,
          3},{33.8,3}}, color={255,127,0}));
  connect(manualOpeningRatio.Top, Mod_ext_man.Top) annotation (Line(points={{
          33.8,-6.24},{-88,-6.24},{-88,56},{-40,56}}, color={0,0,127}));
  connect(deltaT_conf_adapt, manualOpeningRatio.deltaT_conf_adapt) annotation (
      Line(points={{-161,-35},{45.98,-35},{45.98,-21.78}}, color={0,0,127}));
  connect(Tcons, manualOpeningRatio.Tcons) annotation (Line(points={{-161,-63},
          {59,-63},{59,-22.2}}, color={0,0,127}));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-140,-100},{120,
            140}})),
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-140,-100},{120,140}}),
        graphics={Rectangle(
          extent={{-140,140},{120,-100}},
          lineColor={28,108,200},
          fillColor={117,244,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-92,88},{66,-24}},
          lineColor={28,108,200},
          fillColor={117,244,255},
          fillPattern=FillPattern.Solid,
          fontSize=48,
          textString="Rouv(h)")}),
    Documentation(info="<html>
<p><i><b> Bay opening ratio</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
One distinguishes the bays of an actually occupied area during the occupancy period from the bays of unoccupied areas through the constant Pocc. By convention, it is assumed that 50% of the bays are operable in a single-family home and 70% in a collective housing unit.
<br>The opening of the bays is managed based on the building's occupancy (iocc), a noise exposure coefficient (Cpr), a coefficient depending on the outside temperature (Mod_ext_man), and a coefficient depending on the inside operative temperature (Rouv_Top). 
Thus,<br>Rouv = iocc x Pocc x Cpr x Mod_ext_man x Rouv_Top\"
<p><u><b>Bibliography</b></u></p>
<p>MEDDE–METL, <i>Th-BCE 2012 calculation method</i>, appendix to the decree, instr. n° 2013/9, May 25, 2013, CSTB, <i>Chap. 7.12 C__BAT_gestion / regulation of bay opening</i></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia, 07/2024</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA, EDF (2021))<br>
--------------------------------------------------------------</b></p>
</html>"));
end BayOpeningRatio;
