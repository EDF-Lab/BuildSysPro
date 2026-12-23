within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Nusselt_NatConv_2Plates
  "Nusselt for natural convection between two parallel plates"

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the plates with respect to the horizontal (0° upwards, 180° towards the ground)";

  Modelica.Blocks.Interfaces.RealInput Ra "Rayleigh number"
    annotation (Placement(transformation(extent={{-80,-20},{-40,20}}),
        iconTransformation(extent={{-80,-20},{-40,20}})));
  Modelica.Blocks.Interfaces.RealOutput Nu "Nusselt number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

equation
  Nu= if Ra>0 then (1+1.44*(1-(1708*sin(1.8*incl*Modelica.Constants.pi/180)^1.6)/(Ra*cos(incl*Modelica.Constants.pi/180)))*(if (1-1708/(Ra*cos(incl*Modelica.Constants.pi/180)))<0 then 0 else (1-1708/(Ra*cos(incl*Modelica.Constants.pi/180))))+(if ((Ra*cos(incl*Modelica.Constants.pi/180)/5830)^(1/3)-1)<0 then 0 else ((Ra*cos(incl*Modelica.Constants.pi/180)/5830)^(1/3)-1))) else 0;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                                    graphics={Text(
          extent={{28,-30},{-30,36}},
          lineColor={0,0,255},
          textString="Nu"),
        Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255}),
        Rectangle(
          extent={{-80,80},{80,60}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,-60},{80,-80}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid)}), Documentation(info="<html>
<p><i><b>Nusselt number for natural convection between two plates</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/nusselt_conv_nat_2plaques.png\" alt=\"NU=1+1.44*(1-(1708*(sin(1.8*beta))^1.6)/(Ra*cos(beta)))*A+B\"/></p>
<p>with </p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/A_nu_conv_nat_2plaques.png\" alt=\"A=1-1708/(Ra*cos(beta))\"/>         if this expression is positive, else 0</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/B_nu_conv_nat_2plaques.png\" alt=\"B=(Ra*cos(beta)/5830)^(1/3)-1\"/>         if this expression is positive, else 0</p>
<p>with &beta; the inclination of the plates</p>
<p><br>Ra the Rayleigh number</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006, p. 151</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end Nusselt_NatConv_2Plates;
