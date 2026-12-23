within BuildSysPro.Building.AirFlow.HeatTransfer;
model WindowOverVentilation
parameter Real Orientation = 0 "Window orientation"   annotation(Dialog(group="Windows description"),
    choices(choice=0 "West", choice=1 "North", choice=2 "South", choice=3 "East", radioButtons=true));
  parameter Modelica.Units.SI.Height Httf=1.5
    "Average height of a window"
    annotation (Dialog(group="Windows description"));
parameter Real Rouvmax=0.8  "the maximum window opening ratio";
parameter Real NbFenetres = 1 "Number of open windows"   annotation(Dialog(group="Windows description"));
parameter Real fermeturvolet = 0.5 "Number of closed shutter"   annotation(Dialog(group="Windows description"));
parameter Real Cdgo=0.6 "Discharge coefficient for flows through large openings";
parameter Real dCp=0.75 "Difference in pressure coefficients between windward / downwind facade";
parameter Real Vventmax=3 "maximum wind speed for flow crossing";
parameter Real Cst=0.0035 "Constant of thermal draught";
parameter Real Cw=0.001 "Constant of wind effect";
parameter Real Taux_passage_air_PM=0.5 "the air passage rate of the mobile protections";
parameter Boolean traversant=true "crossing apartment"   annotation(Dialog(group="House description"),
    choices(choice=true "crossing", choice=false "non-crossing", radioButtons=true));
parameter Integer type_GPM=2
                            "Type of mobile protection management";

Real Aouv  "the open area of window";
Real Aouvmax  "the maximum window opening ratio";
Real Aouvmax_ac_PM  "the equivalent area of ​​the window opening";
Real Rouv_corrige "corrected ratio of Rouv";
Real Sors  "equivalent area of crossing phenomenon";

public
  Modelica.Blocks.Interfaces.RealInput V
    "wind speed prependicular to the window (m/s)"
    annotation (Placement(transformation(extent={{-114,54},{-74,94}}),
        iconTransformation(extent={{-114,54},{-74,94}})));
  Modelica.Blocks.Interfaces.BooleanInput ouverture_fenetre
    "true if opened window, false if not" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,100})));
   Modelica.Blocks.Interfaces.RealOutput fermeture_volet "true if closed shutter, false if not" annotation (Placement(
        transformation(extent={{102,-70},{142,-30}}),iconTransformation(extent={{60,-62},
            {100,-22}})));
  Modelica.Blocks.Interfaces.RealOutput Qfenetres
    "Natural flow entering through the windows [m3/h]" annotation (Placement(
        transformation(extent={{102,-98},{142,-58}}),iconTransformation(extent={{60,-110},
            {100,-70}})));
  parameter Modelica.Units.SI.Area Ab=2.5 "Average surface of a window"
    annotation (Dialog(group="Windows description"));

  BayOpeningRatio bayOpeningRatio(Pocc=0.5)
    annotation (Placement(transformation(extent={{-16,-60},{10,-36}})));
 // Ratio_protection_mobile ratio_protection_mobile(Pocc = 0.5, Vvent_lim_manu = 10, Top_max_lim = 26.5,type_GPM=type_GPM, t0 = 0)
  Modelica.Blocks.Interfaces.IntegerInput iocc "Occupancy indicator" annotation (Placement(transformation(extent={{-21,-21},
            {21,21}},
        rotation=-90,
        origin={-27,101}),
                        iconTransformation(
        extent={{21,-21},{-21,21}},
        rotation=90,
        origin={43,99})));
  Modelica.Blocks.Interfaces.RealInput Etot "Incident illumination on the oriented bays [lux]" annotation (Placement(transformation(extent={{-21,-21},
            {21,21}},
        rotation=180,
        origin={101,47}),
                        iconTransformation(
        extent={{21,-21},{-21,21}},
        rotation=90,
        origin={-43,99})));

  Modelica.Blocks.Interfaces.IntegerInput saison "season" annotation (Placement(transformation(extent={{-20,-20},
            {20,20}},
        rotation=-90,
        origin={40,100}),
                        iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={84,100})));

 Modelica.Blocks.Interfaces.RealInput Temperature[3] "{Top, Top_max, Tcons}" annotation (Placement(transformation(extent={{-124,
            -42},{-84,-2}}),
        iconTransformation(extent={{-120,-80},{-80,-40}})));
 Modelica.Blocks.Interfaces.RealInput Tair_1 "Air temperature [°C]" annotation (Placement(transformation(extent={{-120,
            -10},{-80,30}}),
        iconTransformation(extent={{-118,-18},{-78,22}})));
 Modelica.Blocks.Interfaces.RealInput T_ext "Outside temperature [°C]" annotation (Placement(transformation(extent={{-132,
            -122},{-92,-82}}),
        iconTransformation(extent={{114,-34},{74,6}})));
 Modelica.Blocks.Interfaces.RealInput deltaT_conf_adapt annotation (
      Placement(transformation(extent={{-140,-90},{-100,-50}}),
        iconTransformation(extent={{116,10},{76,50}})));
        Real Q1, Q2,Q3;
        Real intQ1,intQ2,intQ3;
  WindowShutterRatio windowShutterRatio
    annotation (Placement(transformation(extent={{-4,12},{22,36}})));
 //  Ratio_protection_mobile_bis ratio_protection_mobile_hb
equation
  fermeture_volet =windowShutterRatio.Rprot;
  Aouvmax = Ab * Rouvmax;
  Aouvmax_ac_PM =Aouvmax*(windowShutterRatio.Rprot*Taux_passage_air_PM + (1 -
    windowShutterRatio.Rprot));
  Rouv_corrige =min(1, ((bayOpeningRatio.Rouv*Aouvmax)/Aouvmax_ac_PM));
  Aouv = Rouv_corrige * Aouvmax_ac_PM;
  Sors = Aouv; //////
  Q1= NbFenetres*3600*0.5*Aouv*(Cw*V^2)^(1/2);
  Q2= NbFenetres*3600*0.5*Aouv*(Cst*Httf*abs(Tair_1 - T_ext))^(1/2);
  Q3= NbFenetres*3600*(Cdgo*Sors*min(V,Vventmax)*dCp^(1/2));
  der(intQ1)=Q1;
  der(intQ2)=Q2;
  der(intQ3)=Q3;
  if (ouverture_fenetre==true and traversant==false) then
    Qfenetres=NbFenetres*3600*0.5*Aouv*(max(Cw*V^2, Cst*Httf*abs(Tair_1 - T_ext)))^(1/2);

  elseif (ouverture_fenetre==true and traversant==true) then
       Qfenetres=0.511*NbFenetres*3600*max(Cdgo*Sors*min(V,Vventmax)*dCp^(1/2),0.5*Aouv*(Cst*Httf*abs(Tair_1 - T_ext))^(1/2));
  else
    Qfenetres=0;
  end if;
  connect(iocc, bayOpeningRatio.iocc) annotation (Line(points={{-27,101},{-27,-18},
          {-11.7,-18},{-11.7,-33.9}}, color={255,127,0}));
  connect(saison, bayOpeningRatio.saison) annotation (Line(points={{40,100},{50,
          100},{50,-16},{2,-16},{2,-34}}, color={255,127,0}));
  connect(T_ext, bayOpeningRatio.Text) annotation (Line(points={{-112,-102},{-70,
          -102},{-70,-42},{-18.3,-42},{-18.3,-41.9}}, color={0,0,127}));
  connect(Temperature[1], bayOpeningRatio.Top) annotation (Line(points={{-104,
          -28.6667},{-52,-28.6667},{-52,-88},{-7.9,-88},{-7.9,-62.1}},
                                                             color={0,0,127}));
  connect(Temperature[3], bayOpeningRatio.Tcons) annotation (Line(points={{-104,
          -15.3333},{-110,-15.3333},{-110,-56.3},{-18.1,-56.3}}, color={0,0,127}));
  connect(deltaT_conf_adapt, bayOpeningRatio.deltaT_conf_adapt) annotation (
      Line(points={{-120,-70},{-98,-70},{-98,-66},{-18.1,-66},{-18.1,-53.5}},
        color={0,0,127}));
  connect(Temperature[2], windowShutterRatio.Top_max) annotation (Line(points={{
          -104,-22},{-70,-22},{-70,27},{-6.2,27}}, color={0,0,127}));
  connect(saison, windowShutterRatio.saison) annotation (Line(points={{40,100},{
          38,100},{38,58},{-1.1,58},{-1.1,38.1}}, color={255,127,0}));
  connect(windowShutterRatio.Etot, Etot)
    annotation (Line(points={{5.5,38.1},{5.5,47},{101,47}}, color={0,0,127}));
  connect(V, windowShutterRatio.Vvent) annotation (Line(points={{-94,74},{10.9,74},
          {10.9,38.1}}, color={0,0,127}));
  connect(iocc, windowShutterRatio.iocc) annotation (Line(points={{-27,101},{-27,
          70.5},{17.5,70.5},{17.5,38.1}}, color={255,127,0}));
  connect(ouverture_fenetre, bayOpeningRatio.ouverture_fenetre)
    annotation (Line(
      points={{0,100},{-36,100},{-36,-38},{-17.2,-38}},
      color={255,0,255},
      pattern=LinePattern.Dot));
  annotation (
__Dymola_experimentSetupOutput(
events = false),                                Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}})),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}), graphics={
        Polygon(
          points={{-40,60},{40,100},{40,-40},{-40,-80},{-40,60}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={219,238,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-40,60},{20,20},{20,-120},{-40,-80},{-40,-58},{-40,60}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          lineThickness=1),
        Ellipse(
          extent={{-64,18},{-56,26}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-62,42},{-58,24}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-62,42},{-62,62},{-62,64},{-60,66},{-60,66},{-58,64},{-58,62},
              {-58,62},{-58,42},{-62,42}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Line(
          points={{-62,43},{-62,25}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-58,42},{-58,25}},
          color={0,0,0},
          thickness=0.5),
        Line(points={{-68,54},{-62,54}}, color={0,0,0}),
        Line(points={{-68,40},{-62,40}}, color={0,0,0}),
        Line(points={{-68,30},{-62,30}},   color={0,0,0}),
        Ellipse(
          extent={{56,18},{64,26}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{58,42},{62,24}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{58,42},{58,62},{58,64},{60,66},{60,66},{62,64},{62,62},{62,
              62},{62,42},{58,42}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Line(
          points={{58,43},{58,25}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{62,42},{62,25}},
          color={0,0,0},
          thickness=0.5),
        Line(points={{52,54},{58,54}},   color={0,0,0}),
        Line(points={{52,40},{58,40}},   color={0,0,0}),
        Line(points={{52,30},{58,30}},     color={0,0,0}),
        Line(
          points={{-6,-4},{58,-52}},
          color={0,0,0},
          pattern=LinePattern.Dot,
          smooth=Smooth.None),
        Line(
          points={{-12,-12},{52,-60}},
          color={0,0,0},
          pattern=LinePattern.Dot,
          smooth=Smooth.None),
        Line(
          points={{-18,-20},{46,-68}},
          color={0,0,0},
          pattern=LinePattern.Dot,
          smooth=Smooth.None)}),
    Documentation(info="<html>
<p><i><b>Over ventilation model considering windows opening</b></i></p>
<p><u><b>Bibliography</b></u></p>
<p>Calculation method TH-BCE RE 2020 (french building regulation) section  5.13 C_BAT_Surventilation naturelle par ouverture des baies pour le confort thermique</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p> Not Validated model</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA, EDF (2021))<br>
--------------------------------------------------------------</b></p>
</html>
",                                                                           revisions="<html>
</html>"));
end WindowOverVentilation;
