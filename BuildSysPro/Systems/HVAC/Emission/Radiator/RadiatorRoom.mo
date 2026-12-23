within BuildSysPro.Systems.HVAC.Emission.Radiator;
model RadiatorRoom

  BuildSysPro.Systems.HVAC.Emission.Radiator.HotWaterRadiator radiateur(Pnom=Pnom, nNom=nNom)
    annotation (Placement(transformation(extent={{106,0},{186,72}})));
  BuildSysPro.Systems.Distribution.ThermostaticValve rob_TH_PAC(T_sensorZ1(start=293.15))
    annotation (Placement(transformation(extent={{-72,-60},{-30,-18}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b T_room_i annotation (
      Placement(transformation(extent={{-22,66},{24,112}}), iconTransformation(
          extent={{146,86},{180,120}})));
  Modelica.Blocks.Interfaces.RealInput HOT_IN[2] "1:Temp / 2:m_flow"
    annotation (Placement(transformation(extent={{-130,-70},{-110,-50}}),
        iconTransformation(extent={{-152,-82},{-110,-40}})));
  Modelica.Blocks.Interfaces.RealInput COLD_IN[2] "1:Temp / 2:m_flow"
    annotation (Placement(transformation(extent={{-136,-106},{-156,-86}}),
        iconTransformation(extent={{244,-132},{202,-90}})));
  Modelica.Blocks.Interfaces.RealOutput COLD_OUT[2] "1:Temp / 2:m_flow"
    annotation (Placement(transformation(extent={{-102,-104},{-122,-84}}),
        iconTransformation(extent={{21,-21},{-21,21}},
        rotation=0,
        origin={-131,-111})));
  Modelica.Blocks.Interfaces.RealOutput HOT_OUT[2] "1:Temp / 2:m_flow"
    annotation (Placement(transformation(extent={{204,-48},{224,-28}}),
        iconTransformation(extent={{210,-82},{252,-40}})));
  Modelica.Blocks.Interfaces.RealInput T_setpoint
    "TRV temperature setpoint in K" annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-60,-138}), iconTransformation(
        extent={{-24,-24},{24,24}},
        rotation=90,
        origin={0,-156})));
  Modelica.Blocks.Interfaces.RealInput D_max_rad
    "Maximal mass flow rate through radiator [kg/s]" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={18,-140}), iconTransformation(
        extent={{-24,-24},{24,24}},
        rotation=90,
        origin={100,-156})));

  //Pipes changed to avoid minimum flow rate condition

  parameter Modelica.Units.SI.EnergyFlowRate Pnom=1000
    "Radiator rated power. The Certita database gives manufacturer data certified NF standard for a DeltaTnom of 50°C";
  parameter Real nNom=1.29 "Slope of emission line";
  BuildSysPro.Systems.Distribution.HydraulicPipe horizontal_pipe_HOT(U=U, L=
        L_hor/2)
    annotation (Placement(transformation(extent={{46,-55},{98,-23}})));
  BuildSysPro.Systems.Distribution.HydraulicPipe horizontal_pipe_COLD(U=U, L=
        L_hor/2)
    annotation (Placement(transformation(extent={{128,-95},{76,-63}})));
  BuildSysPro.Systems.Distribution.HydraulicPipe pipe_TRV_rad(U=U, L=L_ver/2)
    annotation (Placement(transformation(extent={{-10,35},{42,67}})));
  BuildSysPro.Systems.Distribution.HydraulicPipe rad_pipe(U=U, L=L_ver/2)
    annotation (Placement(transformation(extent={{70,-17},{18,15}})));
  parameter Modelica.Units.SI.Length L_ver=1
    "Length of pipes joining the distribution pipe with the radiator (supply and return)";
  parameter Modelica.Units.SI.Length L_hor=4
    "Length of distribution pipes in the current room (supply and return)";
  parameter Modelica.Units.SI.ThermalConductivity U=0.04
    "Overall heat transfer coefficient, characteristic of the water network";
equation
  connect(rob_TH_PAC.T_room, T_room_i) annotation (Line(
      points={{-32.31,-20.31},{-32.31,89},{1,89}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(D_max_rad, rob_TH_PAC.D_max) annotation (Line(
      points={{18,-140},{18,-72},{-46.38,-72},{-46.38,-60}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(radiateur.Rad, radiateur.Conv)                 annotation (Line(
      points={{134,61.2},{136,61.2},{136,66},{142,66},{142,61.2},{158,61.2}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(radiateur.Rad, T_room_i)         annotation (Line(
      points={{134,61.2},{134,92},{1,92},{1,89}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(pipe_TRV_rad.T_int, T_room_i) annotation (Line(
      points={{16,64.3333},{16,92},{1,92},{1,89}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(rad_pipe.T_int, T_room_i) annotation (Line(
      points={{44,12.3333},{44,92},{1,92},{1,89}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(horizontal_pipe_HOT.T_int, T_room_i) annotation (Line(
      points={{72,-25.6667},{72,92},{1,92},{1,89}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(horizontal_pipe_COLD.T_int, T_room_i) annotation (Line(
      points={{102,-65.6667},{102,92},{1,92},{1,89}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(horizontal_pipe_HOT.WaterOut, HOT_OUT) annotation (Line(
      points={{95.4,-39},{170,-39},{170,-38},{214,-38}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(COLD_IN, horizontal_pipe_COLD.WaterIn) annotation (Line(
      points={{-146,-96},{168,-96},{168,-79},{125.4,-79}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(COLD_OUT, rob_TH_PAC.COLD_OUT) annotation (Line(
      points={{-112,-94},{-69.9,-94},{-69.9,-50.76}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(HOT_IN, rob_TH_PAC.HOT_IN) annotation (Line(
      points={{-120,-60},{-78,-60},{-78,-39},{-69.9,-39}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rob_TH_PAC.HOT_OUT, horizontal_pipe_HOT.WaterIn) annotation (Line(
      points={{-31.68,-39},{48.6,-39}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rob_TH_PAC.COLD_IN, horizontal_pipe_COLD.WaterOut) annotation (Line(
      points={{-32.1,-51.18},{54,-51.18},{54,-79},{78.6,-79}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rad_pipe.WaterOut, rob_TH_PAC.RAD_COLD) annotation (Line(
      points={{20.6,-1},{-45.54,-1},{-45.54,-20.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rob_TH_PAC.RAD_HOT, pipe_TRV_rad.WaterIn) annotation (Line(
      points={{-58.14,-20.1},{-58.14,51},{-7.4,51}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(pipe_TRV_rad.WaterOut, radiateur.WaterIn) annotation (Line(
      points={{39.4,51},{73.7,51},{73.7,51.12},{110,51.12}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(radiateur.WaterOut, rad_pipe.WaterIn) annotation (Line(
      points={{182,18},{184,18},{184,-1},{67.4,-1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_setpoint, rob_TH_PAC.T_sp) annotation (Line(points={{-60,-138},{-60,
          -60},{-59.4,-60}}, color={0,0,127}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-120,
            -140},{220,120}})),           Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-120,-140},{220,120}}), graphics={
        Rectangle(
          extent={{-120,-56},{210,-64}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-120,-106},{214,-116}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-22,78},{124,-32}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{32,70},{28,64},{28,-24},{32,-30},{36,-24},{36,64},{32,70}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{52,72},{48,66},{48,-22},{52,-28},{56,-22},{56,66},{52,72}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{72,70},{68,64},{68,-24},{72,-30},{76,-24},{76,64},{72,70}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{92,70},{88,64},{88,-24},{92,-30},{96,-24},{96,64},{92,70}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{112,70},{108,64},{108,-24},{112,-30},{116,-24},{116,64},{112,
              70}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-8,72},{-12,64},{-12,-24},{-8,-30},{-4,-24},{-4,64},{-8,72}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{12,70},{8,64},{8,-24},{12,-30},{16,-24},{16,64},{12,70}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-28,72},{-22,66}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{126,-20},{132,-26}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{-80,82},{-80,48},{-54,66},{-54,66},{-80,82}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-28,84},{-28,48},{-54,66},{-54,66},{-28,84}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{182,-2},{182,-38},{156,-20},{156,-20},{182,-2}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-99,72},{-92,-63}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-97,72},{-81,62}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{186,-14},{194,-114}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{182,-14},{190,-24}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-70,112},{-40,82}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-70,96},{-40,78}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-59,78},{-50,64}},
          lineColor={175,175,175},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{130,-4},{130,-38},{156,-20},{156,-20},{130,-4}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-120,120},{220,-140}},
          lineColor={0,0,0},
          lineThickness=0.5)}),
    Documentation(info="<html>
<p>Radiator room assembly</p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Assembly of a radiator, a thermostatic radiator valve and water distribution pipes.</p>
<p>Model to be used to connect to each zone of a building model.</p>
<p>It is modular so it can be connected to the same model in series.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Model characteristics :</p>
<ul>
<li><b>Pnom </b>: nominal radiator heating power.</li>
<li><b>nNom :</b> radiator emission slope.</li>
<li><b>L_ver :</b> total vertical pipe length (upstream and downstream).</li>
<li><b>L_hor :</b> total horizontal pipe length.</li>
<li><b>U=0.04 :</b> overall heat transfer coefficient for distribution pipes.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Alberto Tejeda 12/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Alberto TEJEDA, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
end RadiatorRoom;
