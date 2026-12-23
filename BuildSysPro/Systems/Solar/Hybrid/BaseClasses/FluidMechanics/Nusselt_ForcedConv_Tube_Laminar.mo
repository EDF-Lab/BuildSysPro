within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Nusselt_ForcedConv_Tube_Laminar
  "Nusselt for forced convection in a pipe"

  parameter Modelica.Units.SI.Length Dh "Pipe hydraulic diameter";
  parameter Modelica.Units.SI.Length H "Pipe length";

public
  Modelica.Blocks.Interfaces.RealInput Re "Reynolds number"
    annotation (Placement(transformation(extent={{-80,0},{-40,40}}),
        iconTransformation(extent={{-80,0},{-40,40}})));
  Modelica.Blocks.Interfaces.RealInput Pr "Prandtl number"
    annotation (Placement(transformation(extent={{-80,-40},{-40,0}}),
        iconTransformation(extent={{-80,-40},{-40,0}})));
  Modelica.Blocks.Interfaces.RealOutput Nu "Nusselt number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{46,-20},{86,20}})));

equation
  Nu = 3.66 + (0.0668*(Dh/H)*Re*Pr)/(1 + 0.04*((Dh/H)*Re*Pr)^(2/3));

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics={Text(
          extent={{28,-30},{-30,36}},
          lineColor={0,0,255},
          textString="Nu"),
        Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255}),
        Ellipse(
          extent={{-110,40},{-90,-40}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Ellipse(extent={{90,40},{110,-40}}, lineColor={0,0,0}),
        Line(
          points={{-100,40},{98,40},{100,40}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-100,-40},{98,-40},{100,-40}},
          color={0,0,0},
          smooth=Smooth.None)}),
                              Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}), graphics),
    Documentation(info="<html>
Average Nusselt Number in a circular tube with uniform surface temperature
<p><u><b>Hypothesis and equations</b></u></p>
<p>Velocity profilr is fully developped at the inlet, and boundary layer development in the entry region is restricted to thermal effects</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-4ZFqW89o.png\" alt=\"NU = 3.66 + (0.0668*(D_h/L)*Re*Pr)/(1 + (0.04*(D_h/L)*Re*Pr)^(2/3))\"/></p>
<p>With:</p>
<p>Re Reynolds number</p>
<p>Pr Prandtl number</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-Kn1iYtup.png\"/>: hydraulic diameter in [m]</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-yRKxK01S.png\" alt=\"L\"/>: tube length in [m]</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Foundations of Heat Transfer 6th&nbsp;Edition. Frank P. Incropera, David P.Dewitt, Theodore L.Bergmen, Adrienne S.Lavine. 2011. 984p</p>
<p>Convection Heat Transfer 4th Edition. Adrian Bejan. 2013. 658p. ISBN: 978-0-470-90037-6</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Naixin Chen 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Naixin CHEN, EDF (2016)<br>
--------------------------------------------------------------</b></p></html>",
        revisions="<html>
<p>Modifications 01/2016</p>
<p>A. Lindsay, R. Le Berre : vocabulary change (pipe --> duct, and hydraulic diameter)</p>
<p>BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics.Nusselt_conv_forcee_tuyau</p>
</html>"));
end Nusselt_ForcedConv_Tube_Laminar;
