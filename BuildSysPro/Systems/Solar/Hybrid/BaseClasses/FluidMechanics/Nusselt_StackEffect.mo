within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.FluidMechanics;
model Nusselt_StackEffect

  // Parameters //
  parameter Modelica.Units.SI.Length s "spacing between two parallel plates";
  parameter Modelica.Units.SI.Length H "plate height";
  parameter Boolean surface=false  annotation(Evaluate=true,HideResult=true,Dialog(group="Boundary condition"),choices(choice=true
        "Isothermal",
  choice=false "Isoflux",   radioButtons=true));
  parameter Boolean adiabatic_plates=false  annotation(Evaluate=true,HideResult=true,Dialog(group="Boundary condition"),choices(choice=true "Yes",
  choice=false "No",   radioButtons=true));
  Real Ra_es;
  Real C1;
  Real C2;

  //Input//
  Modelica.Blocks.Interfaces.RealInput Ra "Rayleigh number"    annotation (
      Placement(transformation(extent={{-100,-20},{-60,20}}),
        iconTransformation(extent={{-100,-20},{-60,20}})));
  //Output//
  Modelica.Blocks.Interfaces.RealOutput Nu "Nusselt number"
    annotation (Placement(transformation(extent={{60,-20},{100,20}}),
        iconTransformation(extent={{60,-20},{100,20}})));

equation
    Ra_es=Ra*s/H;

    if surface and not adiabatic_plates then
      C1 = 576;
      C2 = 2.87;
    elseif surface and adiabatic_plates then
      C1 = 144;
      C2 = 2.87;
    elseif not surface and not adiabatic_plates then
      C1 = 48;
      C2 = 2.51;
    else
      C1 = 24;
      C2 = 2.51;
    end if;

    if surface then
    Nu = if noEvent(Ra_es>0) then ((C1/Ra_es^2)+(C2/Ra_es^(1/2)))^(-1/2) else 0;
    else
    Nu = if noEvent(Ra_es>0) then ((C1/Ra_es)+(C2/Ra_es^(2/5)))^(-1/2) else 0;
    end if;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={
        Ellipse(extent={{-40,40},{40,-40}}, lineColor={0,0,255}),
                                              Text(
          extent={{30,-32},{-28,34}},
          lineColor={0,0,255},
          textString="Nu"),
        Line(
          points={{-40,-7.56993e-015},{120,2.13775e-014},{120,1.78249e-014}},
          color={0,0,0},
          smooth=Smooth.None,
          origin={40,40},
          rotation=-90),
        Line(
          points={{-40,-7.56993e-015},{120,2.13775e-014},{120,1.78249e-014}},
          color={0,0,0},
          smooth=Smooth.None,
          origin={-40,40},
          rotation=-90),
        Ellipse(
          extent={{-40,-70},{40,-90}},
          lineColor={0,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Ellipse(extent={{-40,70},{40,90}}, lineColor={0,0,0})}), Documentation(
        info="<html>
<p><b>Calculation of Nusselt number for internal free convection between two vertical parallel plates</b></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This is a vertical parallel plate channel model for developping and fully developed flow. According to the correlations of Bar-Cohen &AMP; Rohsenou(1984) and Elenbaas(1942), the average nusselt number over whole plate is calculated by:</p>
<p>For <b>isothermal</b> boundary conditions:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-JIejsKkm.png\" alt=\"NU=(C_1/(Ra_s*S/L)^2+C_2/(Ra_s*S/L)^(1/2))^(-1/2)\"/></p>
<p>For <b>isoflux</b> boundary conditions:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-07fivyDV.png\" alt=\"NU=(C_1/(Ra_s*S/L)+C_2/(Ra_s*S/L)^(2/5))^(-1/2)\"/></p>
<p>with:</p>
<p>s: plate spacing</p>
<p>L: plate height</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-RlSwc01C.png\" alt=\"C_1\"/> and <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-9gbTru4o.png\" alt=\"C_2\"/> are given for four different sets of surface boundary conditions:</p>
<p>1) Symmetric isothermal plates (<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-HBjmFYJV.png\" alt=\"Ts_1 = Ts_2\"/>): <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-yTx6Mfbp.png\" alt=\"C_1
\"/> = 576, <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-4lMCyJjj.png\" alt=\"C_2\"/> = 2.87</p>
<p>2) Isothermal and adiabatic plates (<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-iFqYHrVZ.png\" alt=\"Ts_1\"/>, <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-5ilFcgem.png\" alt=\"Qflow_s2 = 0\"/>): <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-S50Ne32t.png\" alt=\"C_1\"/> = 144, <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-xheVQCJf.png\" alt=\"C_2\"/> = 2.87</p>
<p>3) Symmetric isoflux plates (<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-eDI0YZDk.png\" alt=\"Qflow_s1 = Qflow_s2\"/>): <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-za4S4xmV.png\" alt=\"C_1\"/> = 48, <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-KcW6goO9.png\" alt=\"C_2\"/> = 2.51</p>
<p>4) Isoflux and adiabatic plates (<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-7JvBKyVt.png\" alt=\"Qflow_s1\"/>, <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-qnQxCi0W.png\" alt=\"Qflow_s2 = 0\"/>): <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-x07f1tpH.png\" alt=\"C_1\"/> = 24, <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-n5aaDtro.png\" alt=\"C_2\"/> = 2.51</p>
<p><u><b>Instructions for use</b></u></p>
<p>Choose the boundary condition at first.</p>
<p><u><b>Bibliography</b></u></p>
<p>Foundations of Heat Transfer 6th&nbsp;Edition. Frank P. Incropera, David P.Dewitt, Theodore L.Bergmen, Adrienne S.Lavine. 2011. 984p</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>Isothermal boundary condition: Surface temperature known on one or both plates</p>
<p>Isoflux boundary condition: <img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-zNPOCMLz.png\" alt=\"Qflow_s\"/> know on one or both plates</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Naixin Chen 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Naixin CHEN, EDF (2016)<br>
--------------------------------------------------------------</b></p></html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})));
end Nusselt_StackEffect;
