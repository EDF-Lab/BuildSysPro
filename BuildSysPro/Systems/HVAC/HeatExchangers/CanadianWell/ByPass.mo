within BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell;
model ByPass
  parameter Real Tmin = 21 + 273.15;
  parameter Real Tmax = 22 + 273.15;

  Modelica.Blocks.Interfaces.RealInput Text "Outside temperature" annotation (Placement(transformation(
          extent={{-128,20},{-88,60}}), iconTransformation(extent={{-128,20},{-88,
            60}})));
  Modelica.Blocks.Interfaces.RealInput Tsol "Ground temperature in K" annotation (Placement(transformation(
          extent={{-128,-60},{-88,-20}}), iconTransformation(extent={{-128,-60},
            {-88,-20}})));
  Modelica.Blocks.Interfaces.RealInput Tint "Inside temperature" annotation (Placement(transformation(
          extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-40,106}),              iconTransformation(extent={{-20,-20},{20,
            20}},
        rotation=270,
        origin={-42,90})));
  Modelica.Blocks.Interfaces.RealOutput Tutile1 "Used temperture" annotation (Placement(transformation(extent={{90,-10},{110,10}})));
  Modelica.Blocks.Interfaces.RealInput Heatflow "Heat flow" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={40,106}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={38,90})));

  Modelica.Blocks.Discrete.UnitDelay Tint_b(samplePeriod=3600, startTime=0)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-40,62})));
protected
  Real Tutile(start=Tmax);
equation
 if Tint_b.y > Tmax then
   Tutile =  min(Text, Tsol);
 elseif Tint_b.y < Tmin then
   Tutile =  max(Text, Tsol);
 else
  //version using the energy flow from the house to the outside
     if  Heatflow >= 0 then
       Tutile =  max(Text, Tsol);
     else
       Tutile =  min(Text, Tsol);
     end if;
 end if;

   //version calibrated on daily cycles
//     if (time/86400-div(time,86400)) <= 0.3 then
//       Tutile=min(Text, Tsol);
//     else
//       Tutile =  max(Text, Tsol);
//     end if;

 Tutile1 + 0*der(Tutile1) = Tutile;

  connect(Tint, Tint_b.u)
    annotation (Line(points={{-40,106},{-40,74}}, color={0,0,127}));
   annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
            -140,-100},{120,120}}),                              graphics={
          Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          fillColor={85,255,255},
          fillPattern=FillPattern.VerticalCylinder),
                                    Text(
          extent={{-76,42},{74,-20}},
          lineColor={28,108,200},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={255,255,170},
          textString="ByPass")}),                      Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-140,-100},{120,120}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model is detailed in <a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">6125-2406-2026-38361</a> (part 3, section 3.4.2).</p>
<p><u><b>Bibliography</b></u></p>
<p>This element corresponds to the control for opening and closing the Canadian well. It is crucial because, during certain periods, it is preferable to directly use outdoor air. To achieve this, it is important to clearly define the periods of interest during which the well should operate or be stopped, and simply ventilate the house using air intakes directly connected to the outside.</p><p><img src=\"modelica://BuildSysPro/Resources/Images/ByPassModel.png\"/></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">Vial, R. (2022). <i>Modélisation thermique dynamique des systèmes dédiés au confort d'été en résidentiel</i>, 6125-2406-2026-38361-FR, EDF R&D.</a></p>
<p>For more details, see part 3.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p> None.</p>
<p><u><b>Validations</b></u></p>
<p>Non validated model - Rudy VIAL </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA NACIB, EDF (2024)<br>
--------------------------------------------------------------</b></p>
</html>"));
end ByPass;
