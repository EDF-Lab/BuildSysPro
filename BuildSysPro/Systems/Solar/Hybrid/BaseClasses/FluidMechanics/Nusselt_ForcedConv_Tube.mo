within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Nusselt_ForcedConv_Tube
  "Nusselt for forced convection in a pipe"

  parameter Modelica.Units.SI.Length d=0.1 "Pipe diameter";
  parameter Modelica.Units.SI.Length L=1 "Pipe length";

protected
  Real f "facteur de friction de Darcy";
  Real a,b,m,n,Nu_inf "coefficients for laminar Nusselt";

public
  Modelica.Blocks.Interfaces.RealInput Re "Reynolds number"
    annotation (Placement(transformation(extent={{-80,0},{-40,40}}),
        iconTransformation(extent={{-80,0},{-40,40}})));
  Modelica.Blocks.Interfaces.RealInput Pr "Prandtl number"
    annotation (Placement(transformation(extent={{-80,-40},{-40,0}}),
        iconTransformation(extent={{-80,-40},{-40,0}})));
  Modelica.Blocks.Interfaces.RealOutput Nu "Nusselt number"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

equation
  f= if noEvent(Re>0) then (0.79*log(Re)-1.64)^(-2) else 0;

  if noEvent(Pr<2.85) then
    a=0.0791;
    b=0.0331;
    m=1.15;
    n=0.82;
  elseif noEvent(Pr>=2.85 and Pr<10) then
    a=0.0534;
    b=0.0335;
    m=1.15;
    n=0.82;
  else
    a=0.0461;
    b=0.0316;
    m=1.15;
    n=0.84;
  end if;
  Nu_inf=3.7;

  if noEvent(Re>2300) then
    Nu=(f/8)*(Re-1000)*Pr/(1.07+12.7*sqrt(f/8)*(Pr^(2/3)-1));
  else
    Nu=Nu_inf+(a*(Re*Pr*d/L)^m)/(1+b*(Re*Pr*d/L)^n);
  end if;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                                    graphics={Text(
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
<p><i><b>Nusselt number for forced convection in a pipe</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>If the flow is turbulent (Re&gt;2300) :</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/Nu_conv_forcee_turbulent.png\" alt=\"NU=((f/8)*(Re-1000)*Pr)/(1.07+12.7*sqrt(f/8)*(Pr^(2/3)-1))\"/></p>
<p>with </p>
<p align=\"center\"><i>f</i> = (0.79 &middot; ln(<i>Re</i>) - 1.64)<sup>-2</sup></p>
<p>Re Reynolds number</p>
<p>Pr Prandtl number</p>
<p><br>If the flow is laminar (Re&lt;2300) :</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/Nu_conv_forcee_lam.png\" alt=\"NU=NU_inf+(a*(Re*Pr*D_h/L)^m)/(1+b*(Re*Pr*D_h/L)^n)\"/></p>
<p>with </p>
<p><i>Nu</i><sub>&infin;</sub> = 3.7</p>
<p><table cellspacing=\"0\" cellpadding=\"0\" border=\"1\"><tr>
<td valign=\"top\"><p align=\"center\">Prandtl number </p></td>
<td valign=\"top\"><p align=\"center\">a </p></td>
<td valign=\"top\"><p align=\"center\">b </p></td>
<td valign=\"top\"><p align=\"center\">m </p></td>
<td valign=\"top\"><p align=\"center\">n </p></td>
</tr>
<tr>
<td valign=\"top\"><p align=\"center\">0.7 </p></td>
<td valign=\"top\"><p align=\"center\">0.0791 </p></td>
<td valign=\"top\"><p align=\"center\">0.0331 </p></td>
<td valign=\"top\"><p align=\"center\">1.15 </p></td>
<td valign=\"top\"><p align=\"center\">0.82 </p></td>
</tr>
<tr>
<td valign=\"top\"><p align=\"center\">5 </p></td>
<td valign=\"top\"><p align=\"center\">0.0534 </p></td>
<td valign=\"top\"><p align=\"center\">0.0335 </p></td>
<td valign=\"top\"><p align=\"center\">1.15 </p></td>
<td valign=\"top\"><p align=\"center\">0.82 </p></td>
</tr>
<tr>
<td valign=\"top\"><p align=\"center\">infinity </p></td>
<td valign=\"top\"><p align=\"center\">0.0461 </p></td>
<td valign=\"top\"><p align=\"center\">0.0316 </p></td>
<td valign=\"top\"><p align=\"center\">1.15 </p></td>
<td valign=\"top\"><p align=\"center\">0.84 </p></td>
</tr>
</table></p>
<p><i>D</i><sub>h</sub> hydraulic diameter</p>
<p>L tube length</p>
<p>The coefficients in the table above assume a constant pipe wall temperature (conservative hypothesis at the level of the convective coefficient which is lower than in a case where the wall flux is assumed constant).</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006, p. 161</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end Nusselt_ForcedConv_Tube;
