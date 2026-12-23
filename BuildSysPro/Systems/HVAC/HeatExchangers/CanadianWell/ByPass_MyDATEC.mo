within BuildSysPro.Systems.HVAC.HeatExchangers.CanadianWell;
model ByPass_MyDATEC
  parameter Real Tmin = 17.2 + 273.15;
  parameter Real Tmax = 24 + 273.15;

  Modelica.Blocks.Interfaces.RealInput Text  "Outside temperature" annotation (Placement(transformation(
          extent={{-128,20},{-88,60}}), iconTransformation(extent={{-128,20},{-88,
            60}})));
  Modelica.Blocks.Interfaces.RealInput Tsol "Ground temperature in K" annotation (Placement(transformation(
          extent={{-128,-60},{-88,-20}}), iconTransformation(extent={{-128,-60},
            {-88,-20}})));
  Modelica.Blocks.Interfaces.RealOutput Tutile1 "Used temperture" annotation (Placement(transformation(extent={{90,-10},{110,10}})));

protected
  Real Tutile(start=Tmax);

//  • Mode 1 : Heating by air recovery on the well
//  Outdoor Temperature < Heating setpoint temperature
//  and Well Temp. > Outdoor Air Temp.
//
//  • Mode 2 : No recovery
//  Outdoor Temperature < Heating temperature and Well
//  Temp. < Outdoor Air Temp.
//
//  • Mode 3 : No recovery
//  Heating temperature < Outdoor Temperature <
//  Cooling temperature
//
//  • Mode 4 : No recovery
//  Outdoor Temperature > Cooling temperature
//  and Well Temp. > Outdoor Air Temp.
//
//  • Mode 5 : Cooling by air recovery on the well
//  Outdoor Temperature > Cooling temperature
//  and Well Temp. < Outdoor Air Temp.

equation

  if Text < Tmin and Tsol > Text then // mode 1
    Tutile = Tsol;
  elseif Text < Tmin and Tsol < Text then // mode 2
    Tutile = Text;
  elseif Tmin < Text and Text < Tmax then // mode 3
    Tutile = Text;
  elseif Text > Tmax and Tsol> Text then // mode 4
    Tutile = Text;
  elseif Text > Tmax and Tsol < Text then // mode 5
    Tutile = Tsol;
  else
    Tutile = Tsol;
  end if;

  Tutile1 = Tutile;

   annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          fillColor={213,255,170},
          fillPattern=FillPattern.VerticalCylinder),
                                    Text(
          extent={{-76,42},{74,-20}},
          lineColor={28,108,200},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={255,255,170},
          textString="ByPass")}),                      Diagram(coordinateSystem(
          preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model is detailed in <a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">6125-2406-2026-38361</a> (part 3, section 3.4.2).</p>
<p><u><b>Bibliography</b></u></p>
<p>This element corresponds to the control for opening and closing the Canadian well. It is crucial because, during certain periods, it is preferable to directly use outdoor air. To achieve this, it is important to clearly define the periods of interest during which the well should operate or be stopped, and simply ventilate the house using air intakes directly connected to the outside.</p>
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
end ByPass_MyDATEC;
