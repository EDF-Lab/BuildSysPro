within BuildSysPro.Building.AirFlow.HeatTransfer;
model ManualOpeningRatio "Manuel opening ratio"

//    Boolean hyst(start=true);
  Modelica.Blocks.Interfaces.IntegerInput iocc "Occupancy indicator"
    annotation (Placement(transformation(extent={{-140,50},{-100,90}}),
        iconTransformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.RealOutput Rouv(start=0) "Opening ration between 0 and 1"
    annotation (Placement(transformation(extent={{100,-10},{120,10}}),
        iconTransformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.IntegerInput saison
    "-1°C heating season else 1°C " annotation (Placement(
        transformation(extent={{-140,28},{-100,68}}), iconTransformation(extent={{-140,28},
            {-100,68}})));
  Modelica.Blocks.Interfaces.RealInput Top "Operative temeprature [K]"
    annotation (Placement(transformation(extent={{-140,-26},{-100,14}}),
        iconTransformation(extent={{-140,-64},{-100,-24}})));
  Modelica.Blocks.Interfaces.RealInput Tcons(unit="K")
    "Cooling setpoint temperature in comfort mode (during occupancy)"
    annotation (Placement(transformation(extent={{-140,-60},{-100,-20}}),
        iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120})));

  // Real deltaT_saison = if saison==2 then 1 else -1;
   Real deltaT_saison1 = 2;
   Real deltaT_saison2 = 1;
   Real DTH;
   Real DTL;
   Real Top_base = if saison==2 then 297.15 else 295.15; // 24°C and 22°C
  Modelica.Blocks.Interfaces.RealInput deltaT_conf_adapt(unit="K")
    annotation (Placement(transformation(extent={{-140,-100},{-100,-60}}),
        iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-62,-118})));

  Real Top1=Top_1.y;// Toperative(t-1)
  Real Top2=Top_2.y;// Toperative(t-2)
  Real Rouv1;//=Rouv_1.y;// Rouv(t-1)
  discrete Real iocc1;// iocc(t-1)

 Real Touv2;// = min(Top_base + deltaT_saison1 + deltaT_saison2, Tcons)+ deltaT_conf_adapt;
 Real Touv1;// = min(Top_base + deltaT_saison1, Tcons - deltaT_saison2) + deltaT_conf_adapt;
 Real Tfer1;// = min(Top_base + deltaT_saison2,Touv2) + deltaT_conf_adapt;
 Real Tfer2;// = min(Top_base,Touv1)+deltaT_conf_adapt;
 Real RouvC;
//
  Modelica.Blocks.Discrete.UnitDelay Top_1(samplePeriod=3600, startTime=0)
    annotation (Placement(transformation(extent={{-60,0},{-40,20}})));
  Modelica.Blocks.Discrete.UnitDelay Top_2(samplePeriod=3600, startTime=0)
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
algorithm
   Touv2 :=min(Top_base + deltaT_saison1 + deltaT_saison2, Tcons) +
    deltaT_conf_adapt;
   Touv1 :=min(Top_base + deltaT_saison1, Tcons - deltaT_saison2) +
    deltaT_conf_adapt;
   Tfer1 :=min(Top_base + deltaT_saison2, Touv2) + deltaT_conf_adapt;
   Tfer2 :=min(Top_base, Touv1) + deltaT_conf_adapt;

  //Top(t-2)
 when sample(0,3600) then
//   Top1 :=pre(Top);
//   Top2 :=pre(Top1);
   Rouv1 :=pre(Rouv);
  iocc1 :=pre(iocc);
 end when;

  DTH :=Touv2 - Touv1;
  DTL:=Tfer1 - Tfer2;

  if Top1<Tfer2 then
     Rouv :=0;
     RouvC:=0;
  elseif Top1 >Touv2 then
      Rouv :=1;
      //Rouv :=if iocc1==1 then 1 else Rouv1;
      RouvC:=1;
  else

    if Top2<=Top1 then

      if Top1<=Touv1 then
        Rouv :=Rouv1;// Rouv(h-1)
      elseif Top1<=Touv2 then
        Rouv :=max(((Top1 - Touv1)/(Touv2 - Touv1)), Rouv1);
      else

        Rouv:=1;
        //Rouv:= if iocc1==1 then 1 else Rouv1;
                                                      // Rouv(h-1)
      end if;
      RouvC:=Rouv;

    else // temperature drop in the solar space
      RouvC:=0;
       if Top1>=Tfer1 then

          if iocc1 == 0 then
            Rouv:=0.5;
          else
            Rouv :=Rouv1;//Rouv(h-1)
          end if;

       elseif Top1>Tfer2 then
          Rouv :=min(((Top1 - Tfer2)/(Tfer1 - Tfer2)), Rouv1);
       else
         Rouv:=0;
                                                        // Rouv(h-1)
       end if;

    end if;
  end if;

equation
  connect(Top_1.y, Top_2.u)
    annotation (Line(points={{-39,10},{-22,10}}, color={0,0,127}));
  connect(Top, Top_1.u) annotation (Line(points={{-120,-6},{-84,-6},{-84,10},{-62,
          10}}, color={0,0,127}));

  annotation (Icon(graphics={       Text(
          extent={{-88,98},{92,-80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,170},
          textString="Rouv"),
          Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={244,125,35}),  Text(
          extent={{-90,90},{90,-88}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,170},
          textString="Rouv")}), Documentation(info="<html>
<p><i><b> Opening ratio</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
none
<p><u><b>Bibliography</b></u></p>
<p>MEDDE–METL, <i>Th‑BCE 2012 calculation method</i>, annex to the decree, instr. No. 2013/9, May 25, 2013, CSTB, <i>Chap. 7.12 C__BAT_management / regulation of the opening of the bays</i></p>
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
Author: Kods GRISSA, EDF (2021))<br>
--------------------------------------------------------------</b></p>
</html>
"));
end ManualOpeningRatio;
