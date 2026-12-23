within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.Thermal;
model ForcedConvection_VerticalChannel

  // Parameters //
  parameter Modelica.Units.SI.Area section "Passage section";
  parameter Modelica.Units.SI.Length Dh "hydraulic diameter";
  parameter Modelica.Units.SI.Length H "height of the duct";
  parameter Modelica.Units.SI.Area A "exchange surface";

   //Input//
  Modelica.Blocks.Interfaces.RealInput airflowRate "m3/h" annotation (Placement(
        transformation(extent={{-120,-20},{-80,20}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={50,0})));
  Modelica.Blocks.Interfaces.RealInput Tr "Room temperature" annotation (Placement(transformation(
          extent={{-120,16},{-80,56}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={50,-50})));
  Modelica.Blocks.Interfaces.RealInput Ts "Surface temperature"
                                          annotation (Placement(
        transformation(extent={{-120,48},{-80,88}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={50,52})));
  Modelica.Blocks.Interfaces.RealInput proprietes_air[7] annotation (Placement(
        transformation(extent={{-120,-52},{-80,-12}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,70})));

  //Output//
  Modelica.Blocks.Interfaces.RealOutput G
    annotation (Placement(transformation(extent={{76,-8},{96,12}}),
        iconTransformation(extent={{-10,10},{10,-10}},
        rotation=180,
        origin={-50,0})));
  Modelica.Blocks.Interfaces.RealOutput Q_flow_dyn "Dynamic heat flow"
    annotation (Placement(transformation(extent={{76,48},{96,68}}),
        iconTransformation(extent={{-40,40},{-60,60}})));

  Modelica.Blocks.Interfaces.RealOutput Tout "Outlet air temperature"
                                                               annotation (Placement(
        transformation(extent={{76,22},{96,42}}),     iconTransformation(extent={{-40,-60},
            {-60,-40}})));

  //models used//
  Modelica.Blocks.Math.Gain gain1(k=1/(3600*section))
    annotation (Placement(transformation(extent={{-70,-6},{-58,6}})));
  FluidMechanics.Reynolds_DynProp reynolds(L=Dh)
    annotation (Placement(transformation(extent={{-50,-16},{-16,16}})));
  Modelica.Blocks.Math.Gain gain2(k=A/Dh)
    annotation (Placement(transformation(extent={{54,-4},{66,8}})));
  Modelica.Blocks.Sources.RealExpression nu_cin(y=proprietes_air[4]/
        proprietes_air[1]) "kinematic viscosity"
    annotation (Placement(transformation(extent={{-78,10},{-58,30}})));
  Modelica.Blocks.Math.MultiProduct multiProduct(nu=2)
    annotation (Placement(transformation(extent={{34,8},{46,-4}})));
  FluidMechanics.Nusselt_ForcedConv_Tube_Laminar nusselt_convF_conduite(Dh=Dh, H=
        H) annotation (Placement(transformation(extent={{-16,-16},{18,16}})));

equation
  Tout = (if noEvent(airflowRate/3600<=0) then Tr else Ts - exp(-gain2.y/(airflowRate/3600*proprietes_air[1]*proprietes_air[3]))*(Ts - Tr));

  Q_flow_dyn = (if noEvent(Ts > Tr) then gain2.y*((Tr - Tout)/(log((Ts - Tout)/(Ts - Tr)))) else 0);

  connect(gain2.y,G)  annotation (Line(
      points={{66.6,2},{86,2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(nu_cin.y, reynolds.nu_cin) annotation (Line(points={{-57,20},{-34,20},
          {-34,9.6},{-33,9.6}},
                           color={0,0,127}));
  connect(multiProduct.y, gain2.u) annotation (Line(points={{47.02,2},{47.02,2},
          {52.8,2}},            color={0,0,127}));

  connect(reynolds.Re, nusselt_convF_conduite.Re) annotation (Line(points={{
          -24.5,0},{-18,0},{-18,3.2},{-9.2,3.2}}, color={0,0,127}));
  connect(nusselt_convF_conduite.Nu, multiProduct.u[1]) annotation (Line(
        points={{12.22,0},{22,0},{22,-0.1},{34,-0.1}},
                                                     color={0,0,127}));
  connect(airflowRate, gain1.u)
    annotation (Line(points={{-100,0},{-71.2,0},{-71.2,0}}, color={0,0,127}));
  connect(gain1.y, reynolds.V)
    annotation (Line(points={{-57.4,0},{-43.2,0},{-43.2,0}}, color={0,0,127}));
  connect(proprietes_air[6], nusselt_convF_conduite.Pr) annotation (Line(points={{-100,
          -20.5714},{-56,-20.5714},{-56,-3.2},{-9.2,-3.2}},       color={0,0,127}));
  connect(proprietes_air[2], multiProduct.u[2]) annotation (Line(points={{-100,
          -43.4286},{27,-43.4286},{27,4.1},{34,4.1}},
                                           color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={
        Ellipse(
          extent={{-10,40},{10,-40}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          origin={0,-70},
          rotation=90),
        Ellipse(extent={{-10,40},{10,-40}},lineColor={0,0,0},
          origin={0,70},
          rotation=90),
        Bitmap(extent={{-50,22},{48,-26}}, fileName="modelica://BuildSysPro/Resources/Images/PV-T/images/convection.png"),
        Line(
          points={{-70,-1.62171e-015},{70,7.39489e-015}},
          color={0,0,0},
          smooth=Smooth.None,
          origin={40,0},
          rotation=90),
        Line(
          points={{-70,-1.62171e-015},{70,1.62171e-015}},
          color={0,0,0},
          smooth=Smooth.None,
          origin={-40,0},
          rotation=90)}),        Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}})),
    Documentation(info="<html>
<p><b>Forced convection in a vertical channel</b></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>A vertical channel is formed by two walls and one of them is heated. Air enters this channel with a prescribed flow rate.</p>
<p>It has 3 assumptions:
<ul><li>Straight channel with uniform surface temperatures</li>
<li>Negligible kinetic/potential energy and flow work changes</li>
<li>Air is an ideal gas</li></ul></p>
<p>This model calculates :</p>
<p><b>- Average convective heat transfer coefficient [W/<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-sMFnKXTc.png\" alt=\"m^2\"/>.K]:</b></p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-ad97XQen.png\" alt=\"h_L=NU*lambda/D_h\"/></p>
<p>with:</p>
<p>NU: average nusselt number</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-0Rkx5QIU.png\" alt=\"lambda\"/>: thermal conductivity [W/m.K]</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-C5vClJQa.png\" alt=\"D_h\"/>: hydraulic diameter [m]</p>
<p><b>- Thermal conductance[W/K]:</b></p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-P5Zl0GLw.png\" alt=\"G=h_L*A\"/></p>
<p><b>- Outlet hot air temperature [K]:</p></b>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-0Zv0NRGH.png\" alt=\"T_air_out=T_s-exp((-A*h_L)/(Qv_air*rho_air*Cp_air))*(T_s-T_air_in)\"/></p>
<p><b>- Convective heat release [W]:</p></b>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-4FtXs4TD.png\" alt=\"Q_flow_dyn=h_L*A*((T_air_in-T_air_out)/(ln((T_s-T_air_out)/(T_s-T_air_in))))\"/></p>
<p>with </p>
<p>Ts: hot surface temeprature [K]</p>
<p>A: heat exchange surface [<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-uOOu5H4T.png\" alt=\"m^2\"/>]</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-R0aV4lSY.png\" alt=\"Qv_air\"/>: prescribed airflow rate [<img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-BT0o7DLN.png\" alt=\"m^3
\"/>/h]</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/equations/StorageHeater/equation-v45wax39.png\" alt=\"T_air_in\"/>: inlet air temperature [K] </p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Foundations of Heat Transfer 6th&nbsp;Edition. Frank P. Incropera, David P.Dewitt, Theodore L.Bergmen, Adrienne S.Lavine. 2011. 984p</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Naixin Chen 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Naixin CHEN, EDF (2016)<br>
--------------------------------------------------------------</b></p></html>"));
end ForcedConvection_VerticalChannel;
